create or replace view PRD_ENTERPRISE_DATA_PRODUCT.COMMERCIAL_DEMAND.FACT_INVENTORY_STOCK_STATUS_INTERCOMPANY_OPEN_SALES_ORDERS(
	SALES_ORDER_NUMBER,
	SALES_LINE_NUMBER,
	ITEM_NUMBER,
	SALES_STATUS,
	INVENTTRANSID,
	SUPPLY_INVENTTRANSID,
	LEGAL_ENTITY,
	SUPPLY_REFERENCE_TYPE,
	SUPPLY_REFERENCE_NUMBER,
	SUPPLY_ETA_DATE,
	SALES_ORDER_CANCEL_DATE,
	SHIPPING_DATE_REQUESTED,
	SALES_ORDER_LINE_QUANTITY,
	QUANTITY_ALLOCATED,
	SUPPLY_KEY
) as (
    SELECT
    SALES_ORDER_NUMBER,
    SALES_LINE_NUMBER,
    ITEM_NUMBER,
    SALES_STATUS,
    SALES_ORDER_INVENTTRANSID AS INVENTTRANSID,
    SUPPLY_INVENTTRANSID,
    LEGAL_ENTITY,
    SUPPLY_TYPE AS SUPPLY_REFERENCE_TYPE,
    SUPPLY_ORDER_NUMBER AS SUPPLY_REFERENCE_NUMBER,
    SUPPLY_ETA_DATE,
    SALES_ORDER_CANCEL_DATE,
    SHIPPING_DATE_REQUESTED,
    RESERVE_ORDERED_QUANTITY AS SALES_ORDER_LINE_QUANTITY,
    ALLOCATED_SUPPLY_QUANTITY AS QUANTITY_ALLOCATED,
    SUPPLY_KEY
FROM prd_enterprise_data_product.value_chain_staging.fact_inventory_stock_status_d365
WHERE
    DATASOURCE = 'allocation'
    AND SALES_ORDER_NUMBER IS NOT NULL
    AND SUPPLY_REFERENCE_NUMBER IS NOT NULL
  )
/* {"app": "dbt", "dbt_version": "1.10.15", "profile_name": "analytics", "target_name": "prd", "invocation_id": "0e4f091e-eb79-4bd7-98e2-e78a49857483", "file": "models/enterprise/commercial_demand/views/fact_inventory_stock_status_intercompany_open_sales_orders.sql", "node_id": "model.analytics.fact_inventory_stock_status_intercompany_open_sales_orders", "node_name": "fact_inventory_stock_status_intercompany_open_sales_orders", "resource_type": "model", "package_name": "analytics", "relation": {"database": "prd_enterprise_data_product", "schema": "commercial_demand", "identifier": "fact_inventory_stock_status_intercompany_open_sales_orders"}} */;
