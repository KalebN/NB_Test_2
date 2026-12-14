create or replace view PRD_ENTERPRISE_DATA_PRODUCT.COMMERCIAL_DEMAND.FACT_OPEN_SALES_ORDER_SUPPLY(
	SALES_ORDER_NUMBER,
	SALES_LINE_NUMBER,
	ITEM_NUMBER,
	SALES_STATUS,
	INVENTDIMID,
	INVENTTRANSID,
	LEGAL_ENTITY,
	SUPPLY_REFERENCE_TYPE,
	SUPPLY_REFERENCE_NUMBER,
	SUPPLY_ETA_DATE,
	CANCEL_DATE,
	SALES_ORDER_LINE_QUANTITY,
	QUANTITY_ALLOCATED,
	SUPPLY_KEY
) as (
    


SELECT 
sales_order_number,
sales_line_number,
item_number,
sales_status,
inventdimid,
INVENTTRANSID,
legal_entity,
SUPPLY_REFERENCE_TYPE,
SUPPLY_REFERENCE_NUMBER, 
SUPPLY_ETA_DATE, 
cancel_date,
sales_order_line_quantity,
quantity_allocated,
supply_key
FROM prd_enterprise_data_product.sales_staging.fact_open_sales_order_supply
  )
/* {"app": "dbt", "dbt_version": "1.10.15", "profile_name": "analytics", "target_name": "prd", "invocation_id": "d8080e2b-7d4a-4e85-a5e3-c0f523e7789f", "file": "models/enterprise/commercial_demand/views/fact_open_sales_order_supply_demand.sql", "node_id": "model.analytics.fact_open_sales_order_supply_demand", "node_name": "fact_open_sales_order_supply_demand", "resource_type": "model", "package_name": "analytics", "relation": {"database": "prd_enterprise_data_product", "schema": "commercial_demand", "identifier": "fact_open_sales_order_supply"}} */;
