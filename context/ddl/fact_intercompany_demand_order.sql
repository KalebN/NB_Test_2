create or replace view PRD_ENTERPRISE_DATA_PRODUCT.COMMERCIAL_DEMAND.FACT_INTERCOMPANY_DEMAND_ORDER(
	PURCHASE_ORDER_NUMBER,
	INTERCOMPANYINVENTTRANSID,
	CUSTOMER_NAME,
	LEGAL_ENTITY,
	INTERCOMPANY_ORIGINAL_SALES_NUMBER,
	INTERCOMPANY_ORIGINAL_CUSTOMER_ACCOUNT,
	INTERCOMPANY_INVENTTRANSID_LEGAL_ENTITY
) as (
    


SELECT
    purchase_order_number,
    intercompanyinventtransid,
    customer_name,
    legal_entity,
    intercompany_original_sales_number,
    intercompany_original_customer_account,
    intercompany_inventtransid_legal_entity
FROM prd_enterprise_data_product.sales_staging.fact_intercompany_demand_order
  )
/* {"app": "dbt", "dbt_version": "1.10.15", "profile_name": "analytics", "target_name": "prd", "invocation_id": "0e4f091e-eb79-4bd7-98e2-e78a49857483", "file": "models/enterprise/commercial_demand/views/fact_intercompany_demand_order_demand.sql", "node_id": "model.analytics.fact_intercompany_demand_order_demand", "node_name": "fact_intercompany_demand_order_demand", "resource_type": "model", "package_name": "analytics", "relation": {"database": "prd_enterprise_data_product", "schema": "commercial_demand", "identifier": "fact_intercompany_demand_order"}} */;
