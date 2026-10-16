CREATE OR REPLACE PROCEDURE `${PROJECT_ID}.${SP_DATASET_ID}.sp_load_Staging_ZEN_Ticket_Stg`(
  LastDate DATETIME
)
BEGIN
  --  FROM Fastway_dbo_ZEN_Tickets
  --WHERE SysLastUpdatedUtc > LastDate

  INSERT INTO `${PROJECT_ID}.${TARGET_DATASET_ID}.Staging_ZEN_Ticket_Stg`
  SELECT 
         ZenDeskTicketId
        ,LabelNo
        ,Subject
        ,CreatedDate
        ,CreatedTime
        ,TicketType
        ,Issue
        ,CAST(Solved AS INT64) AS Solved
        ,SysLastUpdatedUtc
    FROM `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_ZEN_Tickets`
  WHERE  SysLastUpdatedUtc > LastDate
  ;

END;