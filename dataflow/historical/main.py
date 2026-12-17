
import apache_beam as beam
from apache_beam.options.pipeline_options import PipelineOptions
from google.cloud import storage
import pymssql
import pyarrow as pa
from decimal import Decimal
from google.cloud import secretmanager
from google.cloud import bigquery
from apache_beam.options.pipeline_options import WorkerOptions



# -------------------------------------------------------
# Custom Options
# -------------------------------------------------------
class CustomOptions(PipelineOptions):
    @classmethod
    def _add_argparse_args(cls, parser):
        parser.add_argument('--batch_id', required=True)
        parser.add_argument('--server_ip', required=True)
        parser.add_argument('--port', default='1433')
        parser.add_argument('--db_name', required=True)
        parser.add_argument('--username', required=True)
        parser.add_argument('--secret_name', required=True)
        parser.add_argument('--image_name', required=True)


# -------------------------------------------------------
# SQL → PyArrow Type Mapping
# -------------------------------------------------------
def sql_to_arrow_type(sql_type):
    sql_type = sql_type.lower()

    if sql_type in ("int", "bigint", "smallint", "tinyint"):
        return pa.int64()

    elif sql_type in ("float", "real"):
        return pa.float64()

    elif sql_type in ("decimal", "numeric", "money", "smallmoney"):
        return pa.float64()

    elif sql_type in ("bit",):
        return pa.bool_()

    elif sql_type in ("datetime", "datetime2", "smalldatetime"):
        return pa.timestamp("ms")

    elif sql_type in ("date",):
        return pa.date32()

    elif sql_type in ("varchar", "nvarchar", "text", "ntext", "char", "uniqueidentifier"):
        return pa.string()

    else:
        return pa.string()  # safe fallback


# ------------------------------------------------
#  Fetch the Secret from GCP Secret Manager
# ----------------------------------------
def get_secret(project, secret_name):
    
    client = secretmanager.SecretManagerServiceClient()
    name = f"projects/{project}/secrets/{secret_name}/versions/latest"
    response = client.access_secret_version(request={"name": name})
    return response.payload.data.decode("UTF-8")


# ----------------------------------------
#  Read BQ CONFIG
# ----------------------------------------
def read_config_from_bq(batch_id,config_dataset="bq_ds_prod_euw2_config_tables", config_table="oceania_historical_table_metadata"):
    client = bigquery.Client()
    query = f"""
        SELECT *
        FROM {config_dataset}.{config_table}
        WHERE batch_id = '{batch_id}'
        AND is_active = TRUE
    """
    return list(client.query(query))

# -------------------------------------------------------
# Generate Partition Ranges
# -------------------------------------------------------


def generate_ranges(lower, upper, partitions):
    print(f"Generating ranges: lower={lower}, upper={upper}, partitions={partitions}")

    if partitions <= 0:
        partitions = 1

    step = max(1, (upper - lower) // partitions)
    ranges = []
    start = lower

    for i in range(partitions):
        end = start + step
        if i == partitions - 1:
            end = upper
        ranges.append((start, end))
        start = end

    return ranges


# -------------------------------------------------------
# MSSQL Reader DoFn
# -------------------------------------------------------
class ReadFromMSSQLDoFn(beam.DoFn):

    def __init__(self, server_ip, port, db_name, username, password):
        self.server_ip = server_ip
        self.port = port
        self.db_name = db_name
        self.username = username
        self.password = password

    # - Runs once per worker to set up the connection
    def setup(self):
        import pymssql         
        import datetime         
        from decimal import Decimal

        self._pymssql = pymssql
        self._datetime = datetime
        self._Decimal = Decimal

        self.conn = pymssql.connect(
            server=self.server_ip,
            port=int(self.port),
            user=self.username,
            password=self.password,
            database=self.db_name,
            login_timeout=60,
            timeout=0
        )
        self.cursor = self.conn.cursor(as_dict=True)

    # - Runs for each query, yielding cleaned rows
    def process(self, query):

        Decimal = self._Decimal
        datetime = self._datetime


        self.cursor.execute(query)

        while True:
            rows = self.cursor.fetchmany(2000)
            if not rows:
                break

            for row in rows:
                cleaned = {}

                for k, v in row.items():

                    if isinstance(v, Decimal):
                        cleaned[k] = float(v)

                    elif isinstance(v, datetime.datetime):
                        cleaned[k] = v

                    elif isinstance(v, datetime.date):
                        cleaned[k] = v

                    elif isinstance(v, int):
                        cleaned[k] = v

                    elif isinstance(v, float):
                        cleaned[k] = v

                    elif isinstance(v, bool):
                        cleaned[k] = v

                    elif v is None:
                        cleaned[k] = None

                    else:
                        cleaned[k] = str(v)

                yield cleaned

    # - Runs once per worker to clean up the connection
    def teardown(self):
        self.cursor.close()
        self.conn.close()


# -------------------------------------------------------
# Main
# -------------------------------------------------------
def run():
    print("Starting Dataflow pipeline with typed Parquet output...")

    pipeline_options = PipelineOptions()
    custom_options = pipeline_options.view_as(CustomOptions)
    worker_options = pipeline_options.view_as(WorkerOptions)

    if custom_options.image_name:
        print(f"Using custom worker image: {custom_options.image_name}")
        worker_options.sdk_container_image = custom_options.image_name
    else:
        print("No custom image provided. Using default Beam SDK environment (Local/Standard).")

    tables = read_config_from_bq(custom_options.batch_id)


    project_id = "prj-drgfly-prod-sp-01"
    SQL_PASSWORD = get_secret(project_id, custom_options.secret_name)
    


    with beam.Pipeline(options=pipeline_options) as p:

        for table in tables:
    
            table_name = table.table_name
            schema_name = table.schema_name
            partition_column = table.primary_column
            lower_bound = table.lower_bound
            upper_bound = table.upper_bound
            output_path = table.target_path
            num_partitions = table.num_partitions

            # -------------------------------
            # Fetch column metadata
            # -------------------------------
            metadata_query = f"""
            SELECT COLUMN_NAME, DATA_TYPE
            FROM INFORMATION_SCHEMA.COLUMNS
            WHERE TABLE_SCHEMA = '{schema_name}'
            AND TABLE_NAME = '{table_name}'
            ORDER BY ORDINAL_POSITION
            """

            conn = pymssql.connect(
                server=custom_options.server_ip,
                port=int(custom_options.port),
                user=custom_options.username,
                password=SQL_PASSWORD,
                database=custom_options.db_name,
            )

            cursor = conn.cursor(as_dict=True)
            cursor.execute(metadata_query)
            columns = cursor.fetchall()
            cursor.close()
            conn.close()

            if not columns:
                raise ValueError(f"No metadata found for {schema_name}.{table_name}")

            fields = []
            for col in columns:
                arrow_type = sql_to_arrow_type(col["DATA_TYPE"])
                fields.append(pa.field(col["COLUMN_NAME"], arrow_type))

            parquet_schema = pa.schema(fields)

            # -------------------------------
            # Partition Queries
            # -------------------------------
            full_table_name = f"[{schema_name}].[{table_name}]"

            queries = []

            # FULL LOAD CASE (batch2)
            if not partition_column:

                print(f"{table_name} FULL LOAD")

                query = f"SELECT * FROM {full_table_name}"
                queries.append(query)

            # PARTITION LOAD CASE (batch1)
            else:

                print(f"{table_name} PARTITION LOAD")

                if lower_bound is None or upper_bound is None:
                    raise ValueError(f"Partition bounds missing for {table_name}")

                table_partitions = (
                    1 if lower_bound >= upper_bound else num_partitions
                )

                ranges = generate_ranges(lower_bound, upper_bound, table_partitions)

                for i, (start, end) in enumerate(ranges):
                    is_last = (i == len(ranges) - 1)
                    
                    if is_last:
                        query = f"""
                            SELECT *
                            FROM {full_table_name}
                            WHERE {partition_column} >= {start}
                            AND {partition_column} <= {end}
                        """
                    else:
                        query = f"""
                            SELECT *
                            FROM {full_table_name}
                            WHERE {partition_column} >= {start}
                            AND {partition_column} < {end}
                        """
                    queries.append(query)

            # -------------------------------
            # Pipeline Execution
            # -------------------------------
            (
                p
                | f"CreateQueries_{table_name}" >> beam.Create(queries)
                | f"ReadMSSQL_{table_name}" >> beam.ParDo(
                    ReadFromMSSQLDoFn(
                        custom_options.server_ip,
                        custom_options.port,
                        custom_options.db_name,
                        custom_options.username,
                        SQL_PASSWORD,
                    )
                )
                | f"Write_{table_name}" >> beam.io.WriteToParquet(
                    file_path_prefix=output_path,
                    schema=parquet_schema,
                    file_name_suffix=".parquet",
                )
            )


if __name__ == "__main__":
    run()