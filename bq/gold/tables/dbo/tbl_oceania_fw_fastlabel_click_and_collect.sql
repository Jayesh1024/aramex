DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_FWFastlabel_ClickAndCollect`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_FWFastlabel_ClickAndCollect`
(
  Id INT64 OPTIONS(description="Primary surrogate key uniquely identifying the Click & Collect order record."),
  LabelNo STRING OPTIONS(description="Unique physical barcode tracking label number printed on the parcel."),
  ToContactName STRING OPTIONS(description="Full name of the recipient contact person at the pickup/collection point."),
  ToStreetAddress STRING OPTIONS(description="Street address of the destination pickup/collection location."),
  ToLocality STRING OPTIONS(description="Locality or suburb name of the destination pickup location."),
  ToStateOrProvince STRING OPTIONS(description="State, territory, or province code of the destination pickup location."),
  ToPostalCode STRING OPTIONS(description="Postal code of the destination pickup location."),
  ToCountry STRING OPTIONS(description="Country code of the destination pickup location."),
  ToPhoneNumber STRING OPTIONS(description="Contact phone number of the recipient."),
  ToEmail STRING OPTIONS(description="Contact email address of the recipient."),
  WeightDead FLOAT64 OPTIONS(description="Physical scale dead weight of the parcel in kilograms."),
  WeightCubic FLOAT64 OPTIONS(description="Volumetric cubic weight of the parcel in kilograms."),
  Length FLOAT64 OPTIONS(description="Length dimension of the parcel in centimeters."),
  Width FLOAT64 OPTIONS(description="Width dimension of the parcel in centimeters."),
  Height FLOAT64 OPTIONS(description="Height dimension of the parcel in centimeters."),
  FromRf STRING OPTIONS(description="Origin Regional Franchisee (RF) depot short-code dispatching the parcel."),
  FromStreetAddress STRING OPTIONS(description="Street address of origin sender location."),
  FromLocality STRING OPTIONS(description="Locality or suburb name of origin sender location."),
  FromStateOrProvince STRING OPTIONS(description="State or province code of origin sender location."),
  FromPostalCode STRING OPTIONS(description="Postal code of origin sender location."),
  FromCountry STRING OPTIONS(description="Country code of origin sender location."),
  FromPhoneNumber STRING OPTIONS(description="Contact phone number of origin sender."),
  FromEmail STRING OPTIONS(description="Contact email address of origin sender."),
  CreatedOn DATETIME OPTIONS(description="System timestamp recording when the Click & Collect booking was created."),
  CreatedBy STRING OPTIONS(description="User account or system service account that created the booking."),
  Processed INT64 OPTIONS(description="Boolean or status flag indicating whether the Click & Collect order has been processed."),
  ProcessedOn DATETIME OPTIONS(description="Timestamp recording when the Click & Collect order was processed.")
)
PARTITION BY DATE(ProcessedOn)
CLUSTER BY Id, LabelNo;
