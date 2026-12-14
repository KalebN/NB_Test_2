create or replace view PRD_ENTERPRISE_DATA_PRODUCT.COMMERCIAL_DEMAND.DIM_CUSTOMER_SHIP_TO(
	STORE_DC_NAME,
	CUSTOMER_ACCOUNT,
	STORE_DC_ACCOUNT_NUMBER,
	LEGAL_ENTITY,
	STORE_DC,
	SHIP_TO
) as (
    


SELECT
    store_dc_name,
    customer_account,
    store_dc_account_number,
    legal_entity,
    store_dc,
    ship_to
FROM prd_enterprise_data_product.sales_staging.dim_customer_ship_to
  )
/* {"app": "dbt", "dbt_version": "1.10.15", "profile_name": "analytics", "target_name": "prd", "invocation_id": "0e4f091e-eb79-4bd7-98e2-e78a49857483", "file": "models/enterprise/commercial_demand/views/dim_customer_ship_to_demand.sql", "node_id": "model.analytics.dim_customer_ship_to_demand", "node_name": "dim_customer_ship_to_demand", "resource_type": "model", "package_name": "analytics", "relation": {"database": "prd_enterprise_data_product", "schema": "commercial_demand", "identifier": "dim_customer_ship_to"}} */;
