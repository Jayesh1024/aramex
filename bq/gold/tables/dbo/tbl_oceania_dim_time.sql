DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Time`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Time`
(
  Date_Key INT64 OPTIONS(description="Primary numeric surrogate key formatted as YYYYMMDD identifying the calendar date."),
  Calendar_Date DATETIME OPTIONS(description="Official calendar tracking date timestamp formatted as YYYY-MM-DD."),
  cal_day_in_week STRING OPTIONS(description="Abbreviated day name of the week (e.g., Mon, Tue, Sun)."),
  cal_day_in_week_no INT64 OPTIONS(description="Numeric day index of the week (1 for Sunday/Monday through 7)."),
  cal_day_in_month INT64 OPTIONS(description="Numeric day of the month (1 through 28/30/31)."),
  cal_day_in_year INT64 OPTIONS(description="Ordinal day number of the year (1 through 365/366)."),
  cal_week_in_year INT64 OPTIONS(description="Calendar week number of the year (1 through 52/53)."),
  cal_month_no INT64 OPTIONS(description="Numeric calendar month number (1 for January through 12 for December)."),
  cal_month INT64 OPTIONS(description="Numeric month-year code formatted as YYYYMM."),
  cal_month_name STRING OPTIONS(description="Abbreviated English month name (e.g., Jan, Feb, Mar)."),
  cal_quarter_no INT64 OPTIONS(description="Numeric calendar quarter index of the year (1 through 4)."),
  cal_quarter INT64 OPTIONS(description="Numeric quarter-year code formatted as YYYY0Q (e.g., 201501)."),
  cal_year INT64 OPTIONS(description="Four-digit calendar year (e.g., 2015, 2026)."),
  week_day_flag STRING OPTIONS(description="Boolean indicator flag (Y/N) specifying whether the date falls on a standard weekday."),
  week_end_flag STRING OPTIONS(description="Boolean indicator flag (Y/N) specifying whether the date falls on a weekend.")
)
PARTITION BY DATETIME_TRUNC(Calendar_Date, MONTH)
CLUSTER BY cal_year, cal_month_no;
