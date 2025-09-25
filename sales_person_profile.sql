CREATE OR REPLACE VIEW `chicory-mds.mapper_enriched.vw_salesperson_profile` AS
SELECT 
  CAST(EmployeeKey AS INT64) as employee_key,
  EmployeeID as employee_id,
  Salesperson as salesperson_name,
  Title as job_title,
  UPN as email_address,
  
  CASE 
    WHEN UPPER(Title) LIKE '%DIRECTOR%' THEN 'Executive'
    WHEN UPPER(Title) LIKE '%MANAGER%' THEN 'Management'
    WHEN UPPER(Title) LIKE '%REPRESENTATIVE%' THEN 'Individual Contributor'
    ELSE 'Other'
  END as role_level,
  
  CASE 
    WHEN UPPER(Title) LIKE '%NORTH AMERICAN%' THEN 'Regional'
    WHEN UPPER(Title) LIKE '%DIRECTOR%' THEN 'Multi-Territory'
    WHEN UPPER(Title) LIKE '%MANAGER%' THEN 'Limited Territory'
    ELSE 'Individual Territory'
  END as territory_scope,
  
  REGEXP_EXTRACT(UPN, r'@(.+)') as email_domain,
  CURRENT_TIMESTAMP() as created_at
FROM `chicory-mds.raw_adventureworks.dim_salesperson`;