CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_LoadControl_TableReload`
(
  TargetName STRING NOT NULL,
  LastValue STRING NOT NULL,
  PRIMARY KEY (TargetName) NOT ENFORCED
);
