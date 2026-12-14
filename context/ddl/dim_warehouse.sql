create or replace view PRD_ENTERPRISE_DATA_PRODUCT.COMMERCIAL_DEMAND.DIM_WAREHOUSE(
	WAREHOUSE,
	WAREHOUSE_NAME,
	SITE,
	LEGAL_ENTITY,
	IS_DISTRIBUTION_CENTER,
	WAREHOUSE_LE_KEY
) as (
    

select
    warehouse,
    warehouse_name,
    site,
    legal_entity,
    is_distribution_center,
    warehouse_le_key
from prd_enterprise_data_product.warehouse_staging.dim_warehouse
where is_sales_order_warehouse = 'Yes'
  )
/* {"app": "dbt", "dbt_version": "1.10.15", "profile_name": "analytics", "target_name": "prd", "invocation_id": "0e4f091e-eb79-4bd7-98e2-e78a49857483", "file": "models/enterprise/commercial_demand/views/dim_warehouse_demand.sql", "node_id": "model.analytics.dim_warehouse_demand", "node_name": "dim_warehouse_demand", "resource_type": "model", "package_name": "analytics", "relation": {"database": "prd_enterprise_data_product", "schema": "commercial_demand", "identifier": "dim_warehouse"}} */;
