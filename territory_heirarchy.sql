CREATE OR REPLACE VIEW `chicory-mds.mapper_enriched.vw_territory_hierarchy` AS
SELECT 
  CAST(SalesTerritoryKey AS INT64) as territory_key,
  Region as region_name,
  Country as country_name,
  `Group` as region_group,
  
  CASE 
    WHEN Country = 'United States' THEN 'Domestic'
    ELSE 'International'
  END as market_type,
  
  CASE 
    WHEN Region IN ('Northwest', 'Northeast') THEN 'North'
    WHEN Region IN ('Southwest', 'Southeast') THEN 'South'
    WHEN Region = 'Central' THEN 'Central'
    ELSE 'Other'
  END as region_division,
  
  ROW_NUMBER() OVER (PARTITION BY `Group` ORDER BY Region) as territory_rank_in_group,
  CURRENT_TIMESTAMP() as created_at
FROM `chicory-mds.raw_adventureworks.dim_region`;