CREATE OR REPLACE TABLE `chicory-mds.mapper_enriched.product_performance_mapper` AS
SELECT 
  ProductKey as product_id,
  Product as product_name,
  Category as product_category,
  Subcategory as product_subcategory,
  Color as product_color,
  `Standard Cost` as standard_cost,
  
  CASE 
    WHEN `Standard Cost` >= 2000 THEN 'Premium'
    WHEN `Standard Cost` >= 1000 THEN 'Mid-Range'
    WHEN `Standard Cost` >= 100 THEN 'Standard'
    WHEN `Standard Cost` > 0 THEN 'Budget'
    ELSE 'No Cost Data'
  END as price_tier,
  
  CASE 
    WHEN UPPER(Category) LIKE '%BIKE%' THEN 'Bikes'
    WHEN UPPER(Category) LIKE '%COMPONENT%' THEN 'Components'
    WHEN UPPER(Category) LIKE '%CLOTHING%' THEN 'Apparel'
    WHEN UPPER(Category) LIKE '%ACCESSORY%' THEN 'Accessories'
    ELSE COALESCE(Category, 'Other')
  END as product_group,
  
  CASE 
    WHEN Color IS NULL OR Color = '' THEN 'No Color'
    WHEN UPPER(Color) IN ('BLACK', 'WHITE', 'GREY', 'GRAY') THEN 'Neutral'
    WHEN UPPER(Color) IN ('RED', 'BLUE', 'GREEN', 'YELLOW') THEN 'Primary Colors'
    ELSE 'Specialty Colors'
  END as color_category,
  
  PERCENT_RANK() OVER (ORDER BY `Standard Cost`) as cost_percentile,
  CURRENT_TIMESTAMP() as created_at,
  'product_mapper' as source_system
FROM `chicory-mds.raw_adventureworks.dim_product`
WHERE Product IS NOT NULL;