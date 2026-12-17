DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_AmazonDomesticSLA`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_AmazonDomesticSLA`
(
  SuburbPostcode STRING OPTIONS(description="A composite structural tracking attribute merging the target localized locality/suburb name with its specific regulatory postal code. Acts as the destination geographic dimension key."),
  Suburb STRING OPTIONS(description="The formal localized name of the target destination suburb or locality."),
  Postcode STRING OPTIONS(description="The specific official regulatory postal code corresponding to the destination suburb or locality."),
  From_SYD STRING OPTIONS(description="The formal operational transit duration standard or baseline Service Level Agreement (SLA) target (measured in net business days or hours) required to move a parcel from the core Sydney (SYD) distribution center fulfillment hub to this destination suburb."),
  From_MEL STRING OPTIONS(description="The formal operational transit duration baseline standard or target Service Level Agreement (SLA) window (measured in net business days or hours) required to transport freight from the primary Melbourne (MEL) distribution center gateway to this destination suburb."),
  From_BRI STRING OPTIONS(description="The formal operational transit duration baseline standard or target Service Level Agreement (SLA) window (measured in net business days or hours) required to distribute packages from the primary Brisbane (BRI) distribution hub warehouse node to this destination suburb.")
)
CLUSTER BY Suburb, SuburbPostcode, Postcode;
<<<<<<< HEAD
=======
----
>>>>>>> dev
