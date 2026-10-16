DROP TABLE IF EXISTS `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Country`;
CREATE TABLE `${PROJECT_ID}.${TARGET_DATASET_ID}.dbo_Dim_Country`
(
  CountryCode INT64 OPTIONS(description="Standard numeric or ISO code identifying the country context."),
  CountryName STRING OPTIONS(description="Official localized name of the country entity."),
  CountryDisabled INT64 OPTIONS(description="Boolean status indicator defining whether the country context is active or disabled."),
  HideInWebsite INT64 OPTIONS(description="Visibility configuration flag indicating whether the country is hidden on web portals."),
  CurrencySymbol STRING OPTIONS(description="Official currency symbol character (e.g., '$', '€') used in localized financial display."),
  LanguageCode STRING OPTIONS(description="ISO language standard code assigned for localized communication and UI rendering."),
  CurrencyCode STRING OPTIONS(description="Standard 3-character ISO currency code (e.g., 'AUD', 'NZD', 'USD')."),
  CubicConversion INT64 OPTIONS(description="Volumetric conversion factor standard applied to freight cubic weight calculations in this territory."),
  TimeZone STRING OPTIONS(description="Official regional standard time zone designation mapped to the country territory.")
)
CLUSTER BY CountryCode, CountryName;
