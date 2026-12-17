<<<<<<< HEAD
DECLARE year_start INT64 DEFAULT 2010;
DECLARE year_end INT64 DEFAULT 2034;
=======
DECLARE year_start INT64 DEFAULT 2000;
DECLARE year_end INT64 DEFAULT 2030;
>>>>>>> dev
DECLARE curr_year INT64;

SET curr_year = year_start;
WHILE curr_year <= year_end DO
  CALL `${PROJECT_ID}.${SP_DATASET_ID}.dbo_Load_Dim_Time`(1, curr_year, FALSE);
  SET curr_year = curr_year + 1;
END WHILE;