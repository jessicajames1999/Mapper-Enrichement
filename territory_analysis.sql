CREATE OR REPLACE TABLE `chicory-mds.mapper_enriched.territory_analysis_mapper` AS
SELECT 
  CAST(SalesTerritoryKey AS INT64) as territory_key,
  Region as region_name,
  Country as country_name,
  `Group` as region_group,
  
  CASE 
    WHEN Country = 'United States' THEN 'Domestic Market'
    WHEN `Group` = 'North America' THEN 'NAFTA Region'
    WHEN `Group` = 'Europe' THEN 'European Union'
    WHEN `Group` = 'Pacific' THEN 'Asia Pacific'
    ELSE 'Emerging Market'
  END as market_classification,
  
  CASE 
    WHEN Region IN ('Central', 'Northwest', 'Northeast') THEN 'High Priority'
    WHEN Region IN ('Southwest', 'Southeast') THEN 'Medium Priority'
    ELSE 'Standard Priority'
  END as regional_priority,
  
  CASE 
    WHEN Country = 'United States' THEN 'Mature Market'
    WHEN `Group` = 'Europe' THEN 'Established Market'
    ELSE 'Growth Market'
  END as market_maturity,
  
  CONCAT(`Group`, '_', CASE WHEN Country = 'United States' THEN 'US' ELSE 'INTL' END) as territory_group_code,
  ROW_NUMBER() OVER (PARTITION BY `Group` ORDER BY Region) as region_rank,
  CURRENT_TIMESTAMP() as created_at,
  'territory_analysis' as source_system
FROM `chicory-mds.raw_adventureworks.dim_region`;