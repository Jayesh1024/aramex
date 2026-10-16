CREATE OR REPLACE VIEW `${PROJECT_ID}.${TARGET_DATASET_ID}.dv_SAT_Assura_AffectedPerson` AS
SELECT
  ObjectId,
  EventObjectId,
  Person,
  ReportingClassification,
  AffectedPersonType,
  CausedBy
FROM ${PROJECT_ID}.${VEGETA_SILVER_DATASET_ID}.FastwayReports_dbo_Assura_AffectedPerson