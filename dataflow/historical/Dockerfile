# Stage 1: Copy the template launcher from the official launcher base
FROM gcr.io/dataflow-templates-base/python310-template-launcher-base:latest AS launcher

# Stage 2: Use Beam SDK as the worker base
FROM apache/beam_python3.10_sdk:2.55.0

# Copy the launcher binary from stage 1
COPY --from=launcher /opt/google/dataflow/python_template_launcher /opt/google/dataflow/python_template_launcher

WORKDIR /dataflow

# Install system deps needed for pymssql
RUN apt-get update && \
    apt-get install -y gcc freetds-dev freetds-bin unixodbc-dev && \
    rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY main.py .

ENV FLEX_TEMPLATE_PYTHON_PY_FILE="/dataflow/main.py"
ENTRYPOINT ["/opt/apache/beam/boot"]