```mermaid
%%{init: {"theme":"base","fontFamily":"Inter, sans-serif","themeVariables":{"background":"#1e1f22","primaryColor":"#2b2e33","primaryTextColor":"#e6e8eb","primaryBorderColor":"#2b2e33","lineColor":"#f26b21","tertiaryColor":"#2b2e33","rowOdd":"#2b2e33","rowEven":"#26292d","attributeBackgroundColorOdd":"#2b2e33","attributeBackgroundColorEven":"#26292d","fontFamily":"Inter, sans-serif"}}}%%
erDiagram
  dim_calendar {
    DateTime CALENDAR_DATE PK
  }
  dim_combined_product {
    String ITEM_COLOR_LE_KEY PK
  }
  dim_customer {
    String ACCOUNT_NUMBER_LE_KEY PK
  }
  dim_customer_ship_to {
    String SHIP_TO PK
  }
  dim_legal_entity {
    String LEGAL_ENTITY PK
  }
  dim_warehouse {
    String WAREHOUSE_LE_KEY PK
  }
  fact_ic_demand_order {
    String INTERCOMPANYINVENTTRANSID PK
    String LEGAL_ENTITY FK
    MEASURES ⠀ "3 measures"
    String IC_Demand_Order_Line_Count "IC Demand Order Line Count · metric count non-null"
    Long IC_Orders_Without_Active_Demand "IC Orders Without Active Demand · metric sum"
    String IC_Purchase_Order_Count "IC Purchase Order Count · metric count distinct"
  }
  fact_ic_open_so_supply_status {
    String WAREHOUSE_LE_KEY FK
    String ITEM_COLOR_LE_KEY FK
    String CUSTACCOUNT_LE_KEY FK
    String SHIP_TO FK
    String LEGAL_ENTITY FK
    DateTime SHIPPING_DATE_REQUESTED FK
    DateTime SUPPLY_ETA_DATE FK
    DateTime SALES_ORDER_CANCEL_DATE FK
    MEASURES ⠀ "14 measures"
    Decimal IC_Open_Supply_Allocated_Quantity "IC Open Supply Allocated Quantity · metric sum"
    Long IC_Open_Supply_At_Risk_Record_Count "IC Open Supply At-Risk Record Count · metric sum"
    Decimal IC_Open_Supply_Late_Allocated_Quantity "IC Open Supply Late Allocated Quantity · metric sum"
    Long IC_Open_Supply_Late_Line_Count "IC Open Supply Late Line Count · metric sum"
    Long IC_Open_Supply_Line_Count "IC Open Supply Line Count · metric sum"
    Decimal IC_Open_Supply_Line_Quantity_Row_Sum "IC Open Supply Line Quantity Row Sum · metric sum"
    Long IC_Open_Supply_Max_Days_ETA_After_Cancel "IC Open Supply Max Days ETA After Cancel · metric maximum"
    Long IC_Open_Supply_Max_Days_ETA_After_Customer_Requested "IC Open Supply Max Days ETA After Customer Requested · metric maximum"
    Long IC_Open_Supply_Max_Days_ETA_After_Requested "IC Open Supply Max Days ETA After Requested · metric maximum"
    Decimal IC_Open_Supply_Ordered_Quantity "IC Open Supply Ordered Quantity · metric sum"
    String IC_Open_Supply_Record_Count "IC Open Supply Record Count · metric count non-null"
    Long IC_Open_Supply_Records_ETA_After_Cancel "IC Open Supply Records ETA After Cancel · metric sum"
    String IC_Open_Supply_Reference_Count "IC Open Supply Reference Count · metric count distinct"
    Decimal IC_Open_Supply_Shortfall_Quantity "IC Open Supply Shortfall Quantity · metric sum"
    String SALES_ORDER_NUMBER "degenerate IC Open Supply Line"
    String SALES_ORDER_LINE_KEY "degenerate IC Open Supply Line"
    String SUPPLY_REFERENCE_TYPE "degenerate IC Open Supply Line"
    String SUPPLY_REFERENCE_NUMBER "degenerate IC Open Supply Line"
    String ITEM_NUMBER "degenerate IC Open Supply Line"
    String SUPPLY_TIMING_STATUS "degenerate IC Open Supply Line"
    String CUSTOMER_TIMING_STATUS "degenerate IC Open Supply Line"
    String CANCEL_RISK_STATUS "degenerate IC Open Supply Line"
    String SALES_STATUS "degenerate IC Open Supply Line"
    String IC_PURCHASE_ORDER_NUMBER "degenerate IC Open Supply Line"
    String IC_SALES_ORDER "degenerate IC Open Supply Line"
    String IC_SALES_ORDER_WAREHOUSE "degenerate IC Open Supply Line"
  }
  fact_ic_supply_order {
    String WAREHOUSE_LE_KEY FK
    String ITEM_COLOR_LE_KEY FK
    String CUSTACCOUNT_LE_KEY FK
    String SHIP_TO FK
    String LEGAL_ENTITY FK
    DateTime DEMAND_SHIPPING_DATE_REQUESTED FK
    MEASURES ⠀ "8 measures"
    Decimal IC_Supply_Invoiced_Quantity "IC Supply Invoiced Quantity · metric sum"
    Decimal IC_Supply_On_Order_Quantity "IC Supply On-Order Quantity · metric sum"
    String IC_Supply_PO_Count "IC Supply PO Count · metric count distinct"
    String IC_Supply_PO_Line_Count "IC Supply PO Line Count · metric count non-null"
    Decimal IC_Supply_Released_to_Warehouse "IC Supply Released to Warehouse · metric sum"
    Decimal IC_Supply_Reserve_Ordered_Quantity "IC Supply Reserve Ordered Quantity · metric sum"
    Decimal IC_Supply_Reserved_Quantity "IC Supply Reserved Quantity · metric sum"
    Decimal IC_Supply_Shipped_Not_Invoiced "IC Supply Shipped Not Invoiced · metric sum"
    String PURCHASE_ORDER_NUMBER "degenerate IC Supply Order"
    String IC_PO_LINE_KEY "degenerate IC Supply Order"
    String INTERCOMPANY_SALES_ORDER "degenerate IC Supply Order"
    String INTERCOMPANY_SALES_ORDER_WAREHOUSE "degenerate IC Supply Order"
    String DEMAND_LINK_STATUS "degenerate IC Supply Order"
  }
  fact_open_so_supply_status {
    String WAREHOUSE_LE_KEY FK
    String ITEM_COLOR_LE_KEY FK
    String CUSTACCOUNT_LE_KEY FK
    String SHIP_TO FK
    String LEGAL_ENTITY FK
    DateTime SHIPPING_DATE_REQUESTED FK
    DateTime SUPPLY_ETA_DATE FK
    DateTime SALES_ORDER_CANCEL_DATE FK
    MEASURES ⠀ "14 measures"
    Decimal Open_Supply_Allocated_Quantity "Open Supply Allocated Quantity · metric sum"
    Long Open_Supply_At_Risk_Record_Count "Open Supply At-Risk Record Count · metric sum"
    Decimal Open_Supply_Late_Allocated_Quantity "Open Supply Late Allocated Quantity · metric sum"
    Long Open_Supply_Late_Line_Count "Open Supply Late Line Count · metric sum"
    Long Open_Supply_Line_Count "Open Supply Line Count · metric sum"
    Decimal Open_Supply_Line_Quantity_Row_Sum "Open Supply Line Quantity Row Sum · metric sum"
    Long Open_Supply_Max_Days_ETA_After_Cancel "Open Supply Max Days ETA After Cancel · metric maximum"
    Long Open_Supply_Max_Days_ETA_After_Customer_Requested "Open Supply Max Days ETA After Customer Requested · metric maximum"
    Long Open_Supply_Max_Days_ETA_After_Requested "Open Supply Max Days ETA After Requested · metric maximum"
    Decimal Open_Supply_Ordered_Quantity "Open Supply Ordered Quantity · metric sum"
    String Open_Supply_Record_Count "Open Supply Record Count · metric count non-null"
    Long Open_Supply_Records_ETA_After_Cancel "Open Supply Records ETA After Cancel · metric sum"
    String Open_Supply_Reference_Count "Open Supply Reference Count · metric count distinct"
    Decimal Open_Supply_Shortfall_Quantity "Open Supply Shortfall Quantity · metric sum"
    String SALES_ORDER_NUMBER "degenerate Open Supply Line"
    String SALES_ORDER_LINE_KEY "degenerate Open Supply Line"
    String SUPPLY_REFERENCE_TYPE "degenerate Open Supply Line"
    String SUPPLY_REFERENCE_NUMBER "degenerate Open Supply Line"
    String ITEM_NUMBER "degenerate Open Supply Line"
    String SUPPLY_TIMING_STATUS "degenerate Open Supply Line"
    String CUSTOMER_TIMING_STATUS "degenerate Open Supply Line"
    String CANCEL_RISK_STATUS "degenerate Open Supply Line"
    String SALES_STATUS "degenerate Open Supply Line"
  }
  fact_sales_order_demand {
    String WAREHOUSE_LE_KEY FK
    String ITEM_COLOR_LE_KEY FK
    String CUSTACCOUNT_LE_KEY FK
    String SHIP_TO FK
    String LEGAL_ENTITY FK
    String INVENTTRANSID FK
    DateTime ORDER_DATE FK
    DateTime SHIPPING_DATE_REQUESTED FK
    DateTime SHIPPING_DATE_REQUESTED_LINE FK
    DateTime ACCOUNTING_DATE FK
    DateTime INVOICE_DATE FK
    DateTime SUPPLY_ETA_DATE FK
    DateTime CANCEL_DATE FK
    DateTime SHIP_DATE FK
    DateTime SHIP_BY_DATE FK
    DateTime RECEIPT_DATE_REQUESTED FK
    DateTime RECEIPT_DATE_CONFIRMED FK
    MEASURES ⠀ "65 measures"
    Long At_Risk_Open_Lines "At-Risk Open Lines · metric sum"
    Decimal Cancelled_Quantity "Cancelled Quantity · metric sum"
    Double Defective_Return_Amount_EUR "Defective Return Amount EUR · metric sum"
    Double Defective_Return_Amount_GBP "Defective Return Amount GBP · metric sum"
    Double Defective_Return_Amount_Reporting "Defective Return Amount Reporting · metric sum"
    Decimal Defective_Return_Quantity "Defective Return Quantity · metric sum"
    Double Demand_Amount_EUR "Demand Amount EUR · metric sum"
    Double Demand_Amount_GBP "Demand Amount GBP · metric sum"
    Double Demand_Amount_Reporting "Demand Amount Reporting · metric sum"
    Double Gross_Amount_EUR "Gross Amount EUR · metric sum"
    Double Gross_Amount_GBP "Gross Amount GBP · metric sum"
    Double Gross_Amount_Reporting "Gross Amount Reporting · metric sum"
    Decimal Gross_Demand_Quantity "Gross Demand Quantity · metric sum"
    Decimal Gross_Ordered_Quantity "Gross Ordered Quantity · metric sum"
    Double Invoice_Line_Amount_EUR "Invoice Line Amount EUR · metric sum"
    Double Invoice_Line_Amount_GBP "Invoice Line Amount GBP · metric sum"
    Double Invoice_Line_Amount_Reporting "Invoice Line Amount Reporting · metric sum"
    Double Invoice_Line_Amount_Tax_EUR "Invoice Line Amount Tax EUR · metric sum"
    Double Invoice_Line_Amount_Tax_GBP "Invoice Line Amount Tax GBP · metric sum"
    Double Invoice_Line_Amount_Tax_Reporting "Invoice Line Amount Tax Reporting · metric sum"
    Decimal Invoiced_Quantity "Invoiced Quantity · metric sum"
    Double Line_Discount_Extended_EUR "Line Discount Extended EUR · metric sum"
    Double Line_Discount_Extended_GBP "Line Discount Extended GBP · metric sum"
    Double Line_Discount_Extended_Reporting "Line Discount Extended Reporting · metric sum"
    Double List_Amount_EUR "List Amount EUR · metric sum"
    Double List_Amount_GBP "List Amount GBP · metric sum"
    Double List_Amount_Reporting "List Amount Reporting · metric sum"
    Long Max_Open_Supply_ETA_Days_Late "Max Open Supply ETA Days Late · metric maximum"
    Double Net_Amount_EUR "Net Amount EUR · metric sum"
    Double Net_Amount_GBP "Net Amount GBP · metric sum"
    Double Net_Amount_Reporting "Net Amount Reporting · metric sum"
    Decimal Net_Order_Quantity "Net Order Quantity · metric sum"
    Double Net_Sales_Amount_EUR "Net Sales Amount EUR · metric sum"
    Double Net_Sales_Amount_GBP "Net Sales Amount GBP · metric sum"
    Double Net_Sales_Amount_Reporting "Net Sales Amount Reporting · metric sum"
    Decimal Net_Sales_Quantity "Net Sales Quantity · metric sum"
    Double Non_Defective_Return_Amount_EUR "Non-Defective Return Amount EUR · metric sum"
    Double Non_Defective_Return_Amount_GBP "Non-Defective Return Amount GBP · metric sum"
    Double Non_Defective_Return_Amount_Reporting "Non-Defective Return Amount Reporting · metric sum"
    Decimal Non_Defective_Return_Quantity "Non-Defective Return Quantity · metric sum"
    Decimal On_Order_Quantity "On-Order Quantity · metric sum"
    Double Open_Amount_EUR "Open Amount EUR · metric sum"
    Double Open_Amount_GBP "Open Amount GBP · metric sum"
    Double Open_Amount_No_Flag_Reporting "Open Amount No Flag Reporting · metric sum"
    Double Open_Amount_Reporting "Open Amount Reporting · metric sum"
    Double Open_Amount_with_Exception_Reporting "Open Amount with Exception Reporting · metric sum"
    Decimal Open_Demand_Quantity "Open Demand Quantity · metric sum"
    Long Open_Lines_ETA_After_Requested_Ship "Open Lines ETA After Requested Ship · metric sum"
    Decimal Open_Quantity_ETA_After_Requested_Ship "Open Quantity ETA After Requested Ship · metric sum"
    Decimal Open_Quantity_No_Flag "Open Quantity No Flag · metric sum"
    Decimal Open_Quantity_with_Exception "Open Quantity with Exception · metric sum"
    Long Open_Sales_Order_Line_Count "Open Sales Order Line Count · metric sum"
    Long Open_Supply_ETA_Days_Late_Total "Open Supply ETA Days Late Total · metric sum"
    String Orders_with_Exception "Orders with Exception · metric count distinct"
    String Orders_with_No_Flag "Orders with No Flag · metric count distinct"
    Decimal Released_to_Warehouse_Quantity "Released to Warehouse Quantity · metric sum"
    Decimal Reserve_Ordered_Quantity "Reserve Ordered Quantity · metric sum"
    Decimal Reserved_Quantity "Reserved Quantity · metric sum"
    String Sales_Order_Count "Sales Order Count · metric count distinct"
    String Sales_Order_Line_Count "Sales Order Line Count · metric count non-null"
    Decimal Shipped_Not_Invoiced_Quantity "Shipped Not Invoiced Quantity · metric sum"
    Double Standard_Cost_Reporting "Standard Cost Reporting · metric sum"
    Double Standard_Margin_EUR "Standard Margin EUR · metric sum"
    Double Standard_Margin_GBP "Standard Margin GBP · metric sum"
    Double Standard_Margin_Reporting "Standard Margin Reporting · metric sum"
    String SALES_ORDER_NUMBER "degenerate Sales Order"
    String SALES_ORDER_LINE_KEY "degenerate Sales Order"
    String SALES_STATUS_LINE "degenerate Sales Order"
    String SALES_STATUS "degenerate Sales Order"
    String DOCUMENT_STATUS "degenerate Sales Order"
    String OPEN_LINE_STATUS "degenerate Sales Order"
    String SUPPLY_VS_REQUESTED_STATUS "degenerate Sales Order"
    String CANCEL_RISK_STATUS "degenerate Sales Order"
    String SUPPLY_TYPE "degenerate Sales Order"
    String EXCEPTION_STATUS "degenerate Sales Order"
    String OMR_IS_HOLD_CODE "degenerate Sales Order"
    String HOLD_CODE_STATUS "degenerate Sales Order"
    String OMR_IS_DIRECT_DELIVERY "degenerate Sales Order"
    String OMR_IS_DIRECT_DELIVERY_CANCEL_DATE "degenerate Sales Order"
    String OMR_IS_CANCEL_DATE_EXT_DIRECT_DELIVERY "degenerate Sales Order"
    String OMR_IS_CANCEL_DATE_EXT_NEEDED "degenerate Sales Order"
    String OMR_IS_DIRECT_DELIVERY_INVOICE_ERROR_SUM "degenerate Sales Order"
    String OMR_IS_EARLY_SHIP_OPPORTUNITY "degenerate Sales Order"
    String OMR_IS_BULK_ORDER_PENDING_RELEASE "degenerate Sales Order"
    String OMR_IS_NO_FLAG "degenerate Sales Order"
    String SEASON_CODE "degenerate Sales Order"
    String SALES_TYPE "degenerate Sales Order"
    String CURRENCY_CODE "degenerate Sales Order"
    String TERRITORY "degenerate Sales Order"
    String CUSTOMER_GROUP "degenerate Sales Order"
    String ORDER_CLASSIFICATION "degenerate Sales Order"
    String SALES_ORIGIN_ID "degenerate Sales Order"
    String SALES_REPRESENTATIVE "degenerate Sales Order"
    String SALES_REP_CURRENT "degenerate Sales Order"
    String DELIVERY_MODE "degenerate Sales Order"
    String DELIVERY_TERMS "degenerate Sales Order"
    String CARRIER_CODE "degenerate Sales Order"
    String DEMAND_CONFIRMATION_TYPE "degenerate Sales Order"
    String HOLDS_HEADER_LEVEL "degenerate Sales Order"
    String HOLDS_LINEGROUP_LEVEL "degenerate Sales Order"
    String HOLDS_LINE_LEVEL "degenerate Sales Order"
    String IN_CREDIT_MANAGEMENT "degenerate Sales Order"
    String CONSUMER_PRICE_HOLD "degenerate Sales Order"
    String BILLING_CODE "degenerate Sales Order"
    String BILLING_CLASSIFICATION "degenerate Sales Order"
    String LEDGER_TRANSACTION_TYPE "degenerate Sales Order"
    String SALES_ORDER_PAYMENT_TERMS "degenerate Sales Order"
    String RETURN_REASON_CODE_ID "degenerate Sales Order"
    String RETURN_DISPOSITION_CODE "degenerate Sales Order"
    String RETURN_STATUS_HEADER "degenerate Sales Order"
    String CANCEL_CODE "degenerate Sales Order"
  }
  Customer {
    HIERARCHY Customer_Geography "Customer Geography · 3 levels"
    String Customer_Global_Region "Customer Global Region · level 1 · GLOBAL_REGION"
    String Customer_Country "Customer Country · level 2 · GLOBAL_REGION, COUNTRY"
    String Customer PK "level 3 · ACCOUNT_NUMBER_LE_KEY"
  }
  Fiscal_Calendar["Fiscal Calendar"] {
    HIERARCHY Fiscal "5 levels"
    Long Fiscal_Year "Fiscal Year · level 1 · YEAR"
    String Fiscal_Half "Fiscal Half · level 2 · HALF_YEAR_FISCAL"
    String Fiscal_Quarter "Fiscal Quarter · level 3 · QUARTER"
    String Fiscal_Period "Fiscal Period · level 4 · PERIOD"
    DateTime Date PK "level 5 · CALENDAR_DATE"
    HIERARCHY Calendar "4 levels"
    Long Calendar_Year "Calendar Year · level 1 · CALENDAR_YEAR"
    Long Calendar_Quarter "Calendar Quarter · level 2 · CALENDAR_YEAR, CALENDAR_QUARTER"
    Long Calendar_Month "Calendar Month · level 3 · CALENDAR_YEAR, CALENDAR_PERIOD"
    DateTime Date PK "level 4 · CALENDAR_DATE"
  }
  IC_Open_Supply_Line["degenerate dimension IC Open Supply Line"] {
    HIERARCHY IC_Open_Supply_Order_Lines "IC Open Supply Order Lines · 2 levels"
    String IC_Open_Supply_Sales_Order "IC Open Supply Sales Order · level 1 · SALES_ORDER_NUMBER"
    String IC_Open_Supply_Sales_Order_Line "IC Open Supply Sales Order Line · level 2 · SALES_ORDER_NUMBER, SALES_ORDER_LINE_KEY"
    HIERARCHY IC_Open_Supply_Reference "IC Open Supply Reference · 2 levels"
    String IC_Open_Supply_Reference_Type "IC Open Supply Reference Type · level 1 · SUPPLY_REFERENCE_TYPE"
    String IC_Open_Supply_Reference_Number "IC Open Supply Reference Number · level 2 · SUPPLY_REFERENCE_TYPE, SUPPLY_REFERENCE_NUMBER"
    HIERARCHY IC_Open_Supply_Item_Number_Hierarchy "IC Open Supply Item Number Hierarchy · 1 level"
    String IC_Open_Supply_Item_Number "IC Open Supply Item Number · level 1 · ITEM_NUMBER"
    HIERARCHY IC_Open_Supply_Timing_Status_Hierarchy "IC Open Supply Timing Status Hierarchy · 1 level"
    String IC_Open_Supply_Timing_Status "IC Open Supply Timing Status · level 1 · SUPPLY_TIMING_STATUS"
    HIERARCHY IC_Open_Supply_Customer_Timing_Status_Hierarchy "IC Open Supply Customer Timing Status Hierarchy · 1 level"
    String IC_Open_Supply_Customer_Timing_Status "IC Open Supply Customer Timing Status · level 1 · CUSTOMER_TIMING_STATUS"
    HIERARCHY IC_Open_Supply_Cancel_Risk_Status_Hierarchy "IC Open Supply Cancel Risk Status Hierarchy · 1 level"
    String IC_Open_Supply_Cancel_Risk_Status "IC Open Supply Cancel Risk Status · level 1 · CANCEL_RISK_STATUS"
    HIERARCHY IC_Open_Supply_Fulfillment_Status_Hierarchy "IC Open Supply Fulfillment Status Hierarchy · 1 level"
    String IC_Open_Supply_Fulfillment_Status "IC Open Supply Fulfillment Status · level 1 · SALES_STATUS"
    HIERARCHY IC_Open_Supply_Intercompany_Orders "IC Open Supply Intercompany Orders · 2 levels"
    String IC_Open_Supply_IC_Purchase_Order "IC Open Supply IC Purchase Order · level 1 · IC_PURCHASE_ORDER_NUMBER"
    String IC_Open_Supply_IC_Sales_Order "IC Open Supply IC Sales Order · level 2 · IC_PURCHASE_ORDER_NUMBER, IC_SALES_ORDER"
    HIERARCHY IC_Open_Supply_IC_Sales_Order_Warehouse_Hierarchy "IC Open Supply IC Sales Order Warehouse Hierarchy · 1 level"
    String IC_Open_Supply_IC_Sales_Order_Warehouse "IC Open Supply IC Sales Order Warehouse · level 1 · IC_SALES_ORDER_WAREHOUSE"
  }
  IC_Supply_Order["degenerate dimension IC Supply Order"] {
    HIERARCHY IC_Supply_Purchase_Orders "IC Supply Purchase Orders · 2 levels"
    String IC_Supply_Purchase_Order "IC Supply Purchase Order · level 1 · PURCHASE_ORDER_NUMBER"
    String IC_Supply_PO_Line "IC Supply PO Line · level 2 · PURCHASE_ORDER_NUMBER, IC_PO_LINE_KEY"
    HIERARCHY IC_Supply_Sales_Order_Hierarchy "IC Supply Sales Order Hierarchy · 1 level"
    String IC_Supply_Sales_Order "IC Supply Sales Order · level 1 · INTERCOMPANY_SALES_ORDER"
    HIERARCHY IC_Supply_Warehouse_Hierarchy "IC Supply Warehouse Hierarchy · 1 level"
    String IC_Supply_Sales_Order_Warehouse "IC Supply Sales Order Warehouse · level 1 · INTERCOMPANY_SALES_ORDER_WAREHOUSE"
    HIERARCHY IC_Supply_Demand_Link_Hierarchy "IC Supply Demand Link Hierarchy · 1 level"
    String IC_Supply_Demand_Link_Status "IC Supply Demand Link Status · level 1 · DEMAND_LINK_STATUS"
  }
  Intercompany_Demand_Order["Intercompany Demand Order"] {
    HIERARCHY Intercompany_Fulfillment "Intercompany Fulfillment · 4 levels"
    String Sourcing_Channel "Sourcing Channel · level 1 · SOURCING_CHANNEL"
    String Fulfilling_Legal_Entity "Fulfilling Legal Entity · level 2 · SOURCING_CHANNEL, LEGAL_ENTITY"
    String Intercompany_Purchase_Order "Intercompany Purchase Order · level 3 · SOURCING_CHANNEL, LEGAL_ENTITY, PURCHASE_ORDER_NUMBER"
    String Intercompany_Transaction PK "Intercompany Transaction · level 4 · INTERCOMPANYINVENTTRANSID"
    HIERARCHY Sales_Demand_Match "Sales Demand Match · 2 levels"
    String Sales_Demand_Match_Status "Sales Demand Match Status · level 1 · DEMAND_MATCH_STATUS"
    String Intercompany_Transaction PK "Intercompany Transaction · level 2 · INTERCOMPANYINVENTTRANSID"
  }
  Legal_Entity["Legal Entity"] {
    HIERARCHY Legal_Entities "Legal Entities · 1 level"
    String Legal_Entity PK "Legal Entity · level 1 · LEGAL_ENTITY"
  }
  Open_Supply_Line["degenerate dimension Open Supply Line"] {
    HIERARCHY Open_Supply_Order_Lines "Open Supply Order Lines · 2 levels"
    String Open_Supply_Sales_Order "Open Supply Sales Order · level 1 · SALES_ORDER_NUMBER"
    String Open_Supply_Sales_Order_Line "Open Supply Sales Order Line · level 2 · SALES_ORDER_NUMBER, SALES_ORDER_LINE_KEY"
    HIERARCHY Open_Supply_Reference "Open Supply Reference · 2 levels"
    String Open_Supply_Reference_Type "Open Supply Reference Type · level 1 · SUPPLY_REFERENCE_TYPE"
    String Open_Supply_Reference_Number "Open Supply Reference Number · level 2 · SUPPLY_REFERENCE_TYPE, SUPPLY_REFERENCE_NUMBER"
    HIERARCHY Open_Supply_Item_Number_Hierarchy "Open Supply Item Number Hierarchy · 1 level"
    String Open_Supply_Item_Number "Open Supply Item Number · level 1 · ITEM_NUMBER"
    HIERARCHY Open_Supply_Timing_Status_Hierarchy "Open Supply Timing Status Hierarchy · 1 level"
    String Open_Supply_Timing_Status "Open Supply Timing Status · level 1 · SUPPLY_TIMING_STATUS"
    HIERARCHY Open_Supply_Customer_Timing_Status_Hierarchy "Open Supply Customer Timing Status Hierarchy · 1 level"
    String Open_Supply_Customer_Timing_Status "Open Supply Customer Timing Status · level 1 · CUSTOMER_TIMING_STATUS"
    HIERARCHY Open_Supply_Cancel_Risk_Status_Hierarchy "Open Supply Cancel Risk Status Hierarchy · 1 level"
    String Open_Supply_Cancel_Risk_Status "Open Supply Cancel Risk Status · level 1 · CANCEL_RISK_STATUS"
    HIERARCHY Open_Supply_Fulfillment_Status_Hierarchy "Open Supply Fulfillment Status Hierarchy · 1 level"
    String Open_Supply_Fulfillment_Status "Open Supply Fulfillment Status · level 1 · SALES_STATUS"
  }
  Product {
    HIERARCHY Product_by_Brand "Product by Brand · 4 levels"
    String Brand "level 1 · BRAND"
    String Product_Category "Product Category · level 2 · BRAND, CATEGORY"
    String Product_Line "Product Line · level 3 · BRAND, CATEGORY, PRODUCT_LINE"
    String Item_Color PK "Item Color · level 4 · ITEM_COLOR_LE_KEY"
    HIERARCHY Product_by_Segment "Product by Segment · 3 levels"
    String Segment_Level "Segment Level · level 1 · SEGMENT"
    String Segment_Product_Line "Segment Product Line · level 2 · SEGMENT, PRODUCT_LINE"
    String Item_Color PK "Item Color · level 3 · ITEM_COLOR_LE_KEY"
  }
  Sales_Order["degenerate dimension Sales Order"] {
    HIERARCHY Sales_Order_Lines "Sales Order Lines · 2 levels"
    String Sales_Order_Number "Sales Order Number · level 1 · SALES_ORDER_NUMBER"
    String Sales_Order_Line "Sales Order Line · level 2 · SALES_ORDER_NUMBER, SALES_ORDER_LINE_KEY"
    HIERARCHY Sales_Order_Line_Status_Hierarchy "Sales Order Line Status Hierarchy · 1 level"
    String Sales_Order_Line_Status "Sales Order Line Status · level 1 · SALES_STATUS_LINE"
    HIERARCHY Sales_Order_Status_Hierarchy "Sales Order Status Hierarchy · 1 level"
    String Sales_Order_Status "Sales Order Status · level 1 · SALES_STATUS"
    HIERARCHY Sales_Order_Document_Status_Hierarchy "Sales Order Document Status Hierarchy · 1 level"
    String Sales_Order_Document_Status "Sales Order Document Status · level 1 · DOCUMENT_STATUS"
    HIERARCHY Open_Line_Status_Hierarchy "Open Line Status Hierarchy · 1 level"
    String Open_Line_Status "Open Line Status · level 1 · OPEN_LINE_STATUS"
    HIERARCHY Supply_ETA_vs_Requested_Ship_Status_Hierarchy "Supply ETA vs Requested Ship Status Hierarchy · 1 level"
    String Supply_ETA_vs_Requested_Ship_Status "Supply ETA vs Requested Ship Status · level 1 · SUPPLY_VS_REQUESTED_STATUS"
    HIERARCHY Order_Cancel_Risk_Status_Hierarchy "Order Cancel Risk Status Hierarchy · 1 level"
    String Order_Cancel_Risk_Status "Order Cancel Risk Status · level 1 · CANCEL_RISK_STATUS"
    HIERARCHY Supply_Type_Hierarchy "Supply Type Hierarchy · 1 level"
    String Supply_Type "Supply Type · level 1 · SUPPLY_TYPE"
    HIERARCHY Exception_Status_Hierarchy "Exception Status Hierarchy · 1 level"
    String Exception_Status "Exception Status · level 1 · EXCEPTION_STATUS"
    HIERARCHY Is_Hold_Code_Hierarchy "Is Hold Code Hierarchy · 1 level"
    String Is_Hold_Code "Is Hold Code · level 1 · OMR_IS_HOLD_CODE"
    HIERARCHY Has_Hold_Code_Hierarchy "Has Hold Code Hierarchy · 1 level"
    String Has_Hold_Code "Has Hold Code · level 1 · HOLD_CODE_STATUS"
    HIERARCHY Is_Direct_Delivery_Hierarchy "Is Direct Delivery Hierarchy · 1 level"
    String Is_Direct_Delivery "Is Direct Delivery · level 1 · OMR_IS_DIRECT_DELIVERY"
    HIERARCHY Is_Direct_Delivery_Cancel_Date_Hierarchy "Is Direct Delivery Cancel Date Hierarchy · 1 level"
    String Is_Direct_Delivery_Cancel_Date "Is Direct Delivery Cancel Date · level 1 · OMR_IS_DIRECT_DELIVERY_CANCEL_DATE"
    HIERARCHY Is_Cancel_Date_Ext_Direct_Delivery_Hierarchy "Is Cancel Date Ext Direct Delivery Hierarchy · 1 level"
    String Is_Cancel_Date_Ext_Direct_Delivery "Is Cancel Date Ext Direct Delivery · level 1 · OMR_IS_CANCEL_DATE_EXT_DIRECT_DELIVERY"
    HIERARCHY Is_Cancel_Date_Ext_Needed_Hierarchy "Is Cancel Date Ext Needed Hierarchy · 1 level"
    String Is_Cancel_Date_Ext_Needed "Is Cancel Date Ext Needed · level 1 · OMR_IS_CANCEL_DATE_EXT_NEEDED"
    HIERARCHY Is_Direct_Delivery_Invoice_Error_Hierarchy "Is Direct Delivery Invoice Error Hierarchy · 1 level"
    String Is_Direct_Delivery_Invoice_Error "Is Direct Delivery Invoice Error · level 1 · OMR_IS_DIRECT_DELIVERY_INVOICE_ERROR_SUM"
    HIERARCHY Is_Early_Ship_Opportunity_Hierarchy "Is Early Ship Opportunity Hierarchy · 1 level"
    String Is_Early_Ship_Opportunity "Is Early Ship Opportunity · level 1 · OMR_IS_EARLY_SHIP_OPPORTUNITY"
    HIERARCHY Is_Bulk_Order_Pending_Release_Hierarchy "Is Bulk Order Pending Release Hierarchy · 1 level"
    String Is_Bulk_Order_Pending_Release "Is Bulk Order Pending Release · level 1 · OMR_IS_BULK_ORDER_PENDING_RELEASE"
    HIERARCHY Is_No_Flag_Hierarchy "Is No Flag Hierarchy · 1 level"
    String Is_No_Flag "Is No Flag · level 1 · OMR_IS_NO_FLAG"
    HIERARCHY Sales_Order_Season_Code_Hierarchy "Sales Order Season Code Hierarchy · 1 level"
    String Sales_Order_Season_Code "Sales Order Season Code · level 1 · SEASON_CODE"
    HIERARCHY Sales_Type_Hierarchy "Sales Type Hierarchy · 1 level"
    String Sales_Type "Sales Type · level 1 · SALES_TYPE"
    HIERARCHY Order_Currency_Code_Hierarchy "Order Currency Code Hierarchy · 1 level"
    String Order_Currency_Code "Order Currency Code · level 1 · CURRENCY_CODE"
    HIERARCHY Sales_Territory_Hierarchy "Sales Territory Hierarchy · 1 level"
    String Sales_Territory "Sales Territory · level 1 · TERRITORY"
    HIERARCHY Order_Customer_Group_Hierarchy "Order Customer Group Hierarchy · 1 level"
    String Order_Customer_Group "Order Customer Group · level 1 · CUSTOMER_GROUP"
    HIERARCHY Order_Classification_Hierarchy "Order Classification Hierarchy · 1 level"
    String Order_Classification "Order Classification · level 1 · ORDER_CLASSIFICATION"
    HIERARCHY Sales_Origin_Hierarchy "Sales Origin Hierarchy · 1 level"
    String Sales_Origin "Sales Origin · level 1 · SALES_ORIGIN_ID"
    HIERARCHY Sales_Representative_Hierarchy "Sales Representative Hierarchy · 1 level"
    String Sales_Representative "Sales Representative · level 1 · SALES_REPRESENTATIVE"
    HIERARCHY Current_Sales_Representative_Hierarchy "Current Sales Representative Hierarchy · 1 level"
    String Current_Sales_Representative "Current Sales Representative · level 1 · SALES_REP_CURRENT"
    HIERARCHY Delivery_Mode_Hierarchy "Delivery Mode Hierarchy · 1 level"
    String Delivery_Mode "Delivery Mode · level 1 · DELIVERY_MODE"
    HIERARCHY Delivery_Terms_Hierarchy "Delivery Terms Hierarchy · 1 level"
    String Delivery_Terms "Delivery Terms · level 1 · DELIVERY_TERMS"
    HIERARCHY Carrier_Code_Hierarchy "Carrier Code Hierarchy · 1 level"
    String Carrier_Code "Carrier Code · level 1 · CARRIER_CODE"
    HIERARCHY Demand_Confirmation_Type_Hierarchy "Demand Confirmation Type Hierarchy · 1 level"
    String Demand_Confirmation_Type "Demand Confirmation Type · level 1 · DEMAND_CONFIRMATION_TYPE"
    HIERARCHY Holds_Header_Level_Hierarchy "Holds Header Level Hierarchy · 1 level"
    String Holds_Header_Level "Holds Header Level · level 1 · HOLDS_HEADER_LEVEL"
    HIERARCHY Holds_Line_Group_Level_Hierarchy "Holds Line Group Level Hierarchy · 1 level"
    String Holds_Line_Group_Level "Holds Line Group Level · level 1 · HOLDS_LINEGROUP_LEVEL"
    HIERARCHY Holds_Line_Level_Hierarchy "Holds Line Level Hierarchy · 1 level"
    String Holds_Line_Level "Holds Line Level · level 1 · HOLDS_LINE_LEVEL"
    HIERARCHY In_Credit_Management_Hierarchy "In Credit Management Hierarchy · 1 level"
    String In_Credit_Management "In Credit Management · level 1 · IN_CREDIT_MANAGEMENT"
    HIERARCHY Consumer_Price_Hold_Hierarchy "Consumer Price Hold Hierarchy · 1 level"
    String Consumer_Price_Hold "Consumer Price Hold · level 1 · CONSUMER_PRICE_HOLD"
    HIERARCHY Billing_Code_Hierarchy "Billing Code Hierarchy · 1 level"
    String Billing_Code "Billing Code · level 1 · BILLING_CODE"
    HIERARCHY Billing_Classification_Hierarchy "Billing Classification Hierarchy · 1 level"
    String Billing_Classification "Billing Classification · level 1 · BILLING_CLASSIFICATION"
    HIERARCHY Ledger_Transaction_Type_Hierarchy "Ledger Transaction Type Hierarchy · 1 level"
    String Ledger_Transaction_Type "Ledger Transaction Type · level 1 · LEDGER_TRANSACTION_TYPE"
    HIERARCHY Sales_Order_Payment_Terms_Hierarchy "Sales Order Payment Terms Hierarchy · 1 level"
    String Sales_Order_Payment_Terms "Sales Order Payment Terms · level 1 · SALES_ORDER_PAYMENT_TERMS"
    HIERARCHY Return_Reason_Code_Hierarchy "Return Reason Code Hierarchy · 1 level"
    String Return_Reason_Code "Return Reason Code · level 1 · RETURN_REASON_CODE_ID"
    HIERARCHY Return_Disposition_Code_Hierarchy "Return Disposition Code Hierarchy · 1 level"
    String Return_Disposition_Code "Return Disposition Code · level 1 · RETURN_DISPOSITION_CODE"
    HIERARCHY Return_Status_Hierarchy "Return Status Hierarchy · 1 level"
    String Return_Status "Return Status · level 1 · RETURN_STATUS_HEADER"
    HIERARCHY Cancel_Code_Hierarchy "Cancel Code Hierarchy · 1 level"
    String Cancel_Code "Cancel Code · level 1 · CANCEL_CODE"
  }
  Ship_To_Location["Ship-To Location"] {
    HIERARCHY Ship_To_by_Store_or_DC "Ship-To by Store or DC · 2 levels"
    String Store_or_DC_Code "Store or DC Code · level 1 · STORE_DC"
    String Ship_To_Location PK "Ship-To Location · level 2 · SHIP_TO"
  }
  Warehouse {
    HIERARCHY Warehouse_by_Site "Warehouse by Site · 3 levels"
    String Warehouse_Legal_Entity "Warehouse Legal Entity · level 1 · LEGAL_ENTITY"
    String Warehouse_Site "Warehouse Site · level 2 · LEGAL_ENTITY, SITE"
    String Warehouse PK "level 3 · WAREHOUSE_LE_KEY"
    HIERARCHY Warehouse_Type "Warehouse Type · 2 levels"
    String Distribution_Center_Type "Distribution Center Type · level 1 · DC_TYPE"
    String Warehouse PK "level 2 · WAREHOUSE_LE_KEY"
  }
  fact_sales_order_demand }o--|| dim_warehouse : WAREHOUSE_LE_KEY
  fact_sales_order_demand }o--|| dim_combined_product : ITEM_COLOR_LE_KEY
  fact_sales_order_demand }o--|| dim_customer : CUSTACCOUNT_LE_KEY
  fact_sales_order_demand }o--|| dim_customer_ship_to : SHIP_TO
  fact_sales_order_demand }o--|| dim_legal_entity : LEGAL_ENTITY
  fact_sales_order_demand }o--|| fact_ic_demand_order : INVENTTRANSID
  fact_sales_order_demand }o--|| dim_calendar : "Order Date ORDER_DATE"
  fact_sales_order_demand }o--|| dim_calendar : "Requested Ship Date SHIPPING_DATE_REQUESTED"
  fact_sales_order_demand }o--|| dim_calendar : "Line Requested Ship Date SHIPPING_DATE_REQUESTED_LINE"
  fact_sales_order_demand }o--|| dim_calendar : "Accounting Date ACCOUNTING_DATE"
  fact_sales_order_demand }o--|| dim_calendar : "Invoice Date INVOICE_DATE"
  fact_sales_order_demand }o--|| dim_calendar : "Supply ETA Date SUPPLY_ETA_DATE"
  fact_sales_order_demand }o--|| dim_calendar : "Cancel Date CANCEL_DATE"
  fact_sales_order_demand }o--|| dim_calendar : "Ship Date SHIP_DATE"
  fact_sales_order_demand }o--|| dim_calendar : "Ship By Date SHIP_BY_DATE"
  fact_sales_order_demand }o--|| dim_calendar : "Requested Receipt Date RECEIPT_DATE_REQUESTED"
  fact_sales_order_demand }o--|| dim_calendar : "Confirmed Receipt Date RECEIPT_DATE_CONFIRMED"
  fact_open_so_supply_status }o--|| dim_warehouse : WAREHOUSE_LE_KEY
  fact_open_so_supply_status }o--|| dim_combined_product : ITEM_COLOR_LE_KEY
  fact_open_so_supply_status }o--|| dim_customer : CUSTACCOUNT_LE_KEY
  fact_open_so_supply_status }o--|| dim_customer_ship_to : SHIP_TO
  fact_open_so_supply_status }o--|| dim_legal_entity : LEGAL_ENTITY
  fact_open_so_supply_status }o--|| dim_calendar : "Requested Ship Date SHIPPING_DATE_REQUESTED"
  fact_open_so_supply_status }o--|| dim_calendar : "Supply ETA Date SUPPLY_ETA_DATE"
  fact_open_so_supply_status }o--|| dim_calendar : "Cancel Date SALES_ORDER_CANCEL_DATE"
  fact_ic_open_so_supply_status }o--|| dim_warehouse : WAREHOUSE_LE_KEY
  fact_ic_open_so_supply_status }o--|| dim_combined_product : ITEM_COLOR_LE_KEY
  fact_ic_open_so_supply_status }o--|| dim_customer : CUSTACCOUNT_LE_KEY
  fact_ic_open_so_supply_status }o--|| dim_customer_ship_to : SHIP_TO
  fact_ic_open_so_supply_status }o--|| dim_legal_entity : LEGAL_ENTITY
  fact_ic_open_so_supply_status }o--|| dim_calendar : "Requested Ship Date SHIPPING_DATE_REQUESTED"
  fact_ic_open_so_supply_status }o--|| dim_calendar : "Supply ETA Date SUPPLY_ETA_DATE"
  fact_ic_open_so_supply_status }o--|| dim_calendar : "Cancel Date SALES_ORDER_CANCEL_DATE"
  fact_ic_supply_order }o--|| dim_warehouse : WAREHOUSE_LE_KEY
  fact_ic_supply_order }o--|| dim_combined_product : ITEM_COLOR_LE_KEY
  fact_ic_supply_order }o--|| dim_customer : CUSTACCOUNT_LE_KEY
  fact_ic_supply_order }o--|| dim_customer_ship_to : SHIP_TO
  fact_ic_supply_order }o--|| dim_legal_entity : LEGAL_ENTITY
  fact_ic_supply_order }o--|| dim_calendar : "Requested Ship Date DEMAND_SHIPPING_DATE_REQUESTED"
  fact_ic_demand_order }o--|| dim_legal_entity : LEGAL_ENTITY
  dim_customer ||--|| Customer : "dimension Customer"
  dim_calendar ||--|| Fiscal_Calendar : "dimension Fiscal Calendar"
  fact_ic_open_so_supply_status ||--|| IC_Open_Supply_Line : "dimension IC Open Supply Line"
  fact_ic_supply_order ||--|| IC_Supply_Order : "dimension IC Supply Order"
  fact_ic_demand_order ||--|| Intercompany_Demand_Order : "dimension Intercompany Demand Order"
  dim_legal_entity ||--|| Legal_Entity : "dimension Legal Entity"
  fact_open_so_supply_status ||--|| Open_Supply_Line : "dimension Open Supply Line"
  dim_combined_product ||--|| Product : "dimension Product"
  fact_sales_order_demand ||--|| Sales_Order : "dimension Sales Order"
  dim_customer_ship_to ||--|| Ship_To_Location : "dimension Ship-To Location"
  dim_warehouse ||--|| Warehouse : "dimension Warehouse"
  classDef fact fill:#2f5f7a,stroke:#2f5f7a,color:#e6e8eb
  class fact_ic_demand_order,fact_ic_open_so_supply_status,fact_ic_supply_order,fact_open_so_supply_status,fact_sales_order_demand fact
  classDef dimension fill:#0f7c78,stroke:#0f7c78,color:#e6e8eb
  class Customer,Fiscal_Calendar,Intercompany_Demand_Order,Legal_Entity,Product,Ship_To_Location,Warehouse dimension
  classDef degenerate fill:#3a5f5c,stroke:#3a5f5c,color:#e6e8eb
  class IC_Open_Supply_Line,IC_Supply_Order,Open_Supply_Line,Sales_Order degenerate
  classDef plain fill:#4a4f55,stroke:#4a4f55,color:#e6e8eb
  class dim_calendar,dim_combined_product,dim_customer,dim_customer_ship_to,dim_legal_entity,dim_warehouse plain
```
