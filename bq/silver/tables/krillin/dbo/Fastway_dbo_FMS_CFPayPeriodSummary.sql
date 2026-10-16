DROP TABLE IF EXISTS `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_CFPayPeriodSummary`;
CREATE TABLE `${PROJECT_ID}.${KRILLIN_SILVER_DATASET_ID}.Fastway_dbo_FMS_CFPayPeriodSummary`
(
  RFCode STRING NOT NULL,
  PayPeriodId INT64 NOT NULL,
  CF STRING NOT NULL,
  Name STRING,
  AddressOne STRING,
  AddressTwo STRING,
  AddressThree STRING,
  AddressFour STRING,
  CompanyNumber STRING,
  DeliveryAmountAtPeriodClose FLOAT64,
  DeliveryCount INT64,
  PickupAmountAtPeriodClose FLOAT64,
  PickupCount INT64,
  AllowanceAmountIncTax FLOAT64,
  AllowanceAmountNoTax FLOAT64,
  DeductionAmountIncTax FLOAT64,
  DeductionAmo FLOAT64,
  CommissionAmount FLOAT64,
  RFTaxPercentageAtPeriodClose FLOAT64,
  CFTaxPercentageAtPeriodClose FLOAT64,
  GuaranteedIncome FLOAT64,
  GuaranteedIncomeAgreedTotalAmt FLOAT64,
  CFPaySummaryLocked BOOL,
  CFPaySummaryViewed BOOL,
  BaseRateAmountNZ FLOAT64,
  ingestion_time TIMESTAMP
)
PARTITION BY DATE(ingestion_time);