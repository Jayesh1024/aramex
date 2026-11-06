DROP TABLE IF EXISTS `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_Assura_EventDetail`;
CREATE TABLE `${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_Assura_EventDetail`
(
  ObjectID INT64 NOT NULL,
  LoggedInMyAramexBy STRING,
  Country STRING,
  FullDetails STRING,
  DescribeWhatHappened STRING,
  CurrentStateName STRING,
  EnvironmentType STRING,
  CurrentStateNumber INT64,
  InjuryQuestion STRING,
  IsActive BOOL,
  IsNotifiable STRING,
  EnvironmentQuestion STRING,
  BusinessUnit STRING,
  InterimMeasuresTaken STRING,
  EventDateTime DATETIME,
  Location STRING,
  BriefDescription STRING,
  PropertyQuestion STRING,
  NearMissQuestion STRING,
  LevelOfInvestigation STRING,
  LocationAbbreviation STRING,
  NonConformanceEhsed STRING,
  NameOfEhsedProcedureNotConformed STRING,
  AnyKnownRisksInvolved STRING,
  RisksInvolved STRING,
  RiskRating INT64,
  RiskCategory STRING,
  RiskAssessmentGuide STRING,
  DetailsOfNewHazardOrRisk STRING,
  DisplayId INT64,
  ingestion_time TIMESTAMP,
  PRIMARY KEY (ObjectID) NOT ENFORCED
)
PARTITION BY DATE(ingestion_time)
OPTIONS(
  friendly_name="FastwayReports_dbo_Assura_EventDetail",
  description="BigQuery table for oceania Krillin Silver - FastwayReports_dbo_Assura_EventDetail",
  labels=[("datasource", "oceania_vegeta"), ("environment", "prod"), ("goog-terraform-provisioned", "true"), ("program", "dragonfly")]
);