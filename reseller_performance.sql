CREATE OR REPLACE TABLE `chicory-mds.mapper_enriched.reseller_performance_mapper` AS
SELECT 
  ResellerKey as reseller_id,
  Reseller as reseller_name,
  `Business Type` as business_type,
  City as city,
  `State-Province` as state_province,
  `Country-Region` as country_region,
  
  CASE 
    WHEN UPPER(`Business Type`) LIKE '%SPECIALTY%' THEN 'Specialty Retail'
    WHEN UPPER(`Business Type`) LIKE '%WAREHOUSE%' THEN 'Volume Retail'
    WHEN UPPER(`Business Type`) LIKE '%VALUE%' THEN 'Value Retail'
    ELSE 'General Retail'
  END as retail_category,
  
  CASE 
    WHEN `Country-Region` = 'United States' THEN 'Domestic Partner'
    WHEN `Country-Region` IN ('Canada', 'Mexico') THEN 'NAFTA Partner'
    ELSE 'International Partner'
  END as geographic_tier,
  
  CASE 
    WHEN `State-Province` IN ('California', 'Texas', 'New York', 'Florida') THEN 'Major Market'
    WHEN `State-Province` IN ('Illinois', 'Pennsylvania', 'Ohio', 'Georgia') THEN 'Secondary Market'
    WHEN `Country-Region` = 'United States' THEN 'Tertiary Market'
    ELSE 'International Market'
  END as market_classification,
  
  CONCAT(`Country-Region`, '_', COALESCE(`State-Province`, 'Unknown')) as location_key,
  CURRENT_TIMESTAMP() as created_at,
  'reseller_mapper' as source_system
FROM `chicory-mds.raw_adventureworks.dim_reseller`;
