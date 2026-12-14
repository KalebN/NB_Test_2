create or replace view PRD_ENTERPRISE_DATA_PRODUCT.COMMERCIAL_DEMAND.FACT_INTERCOMPANY_SUPPLY_ORDER(
	PURCHASE_ORDER_NUMBER,
	LEGAL_ENTITY,
	INTERCOMPANY_SALES_ORDER,
	INTERCOMPANY_SALES_ORDER_WAREHOUSE,
	ON_ORDER_QUANTITY,
	RESERVE_ORDERED_QUANTITY,
	RESERVED_QUANTITY,
	SHIPPED_NOT_INVOICED_QUANTITY,
	RELEASED_TO_WHS,
	INVOICED_QUANTITY,
	INVOICE_NUMBER,
	INVENTREFTRANSID,
	INVENTTRANSID,
	INVENTREFTRANSID_LEGAL_ENTITY,
	DEMAND_COMPANY_SUPPLY_KEY,
	SUPPLY_COMPANY_SUPPLY_KEY
) as (
    


SELECT
    purchase_order_number,
    legal_entity,
    intercompany_sales_order,
    intercompany_sales_order_warehouse,
    on_order_quantity,
    reserve_ordered_quantity,
    reserved_quantity,
    shipped_not_invoiced_quantity,
    released_to_whs,
    invoiced_quantity,
    invoice_number,
    inventreftransid,
    inventtransid,
    inventreftransid_legal_entity,
    demand_company_supply_key,
    supply_company_supply_key
FROM prd_enterprise_data_product.sales_staging.fact_intercompany_supply_order
  )
/* {"app": "dbt", "dbt_version": "1.10.15", "profile_name": "analytics", "target_name": "prd", "invocation_id": "0e4f091e-eb79-4bd7-98e2-e78a49857483", "file": "models/enterprise/commercial_demand/views/fact_intercompany_supply_order_demand.sql", "node_id": "model.analytics.fact_intercompany_supply_order_demand", "node_name": "fact_intercompany_supply_order_demand", "resource_type": "model", "package_name": "analytics", "relation": {"database": "prd_enterprise_data_product", "schema": "commercial_demand", "identifier": "fact_intercompany_supply_order"}} */;
