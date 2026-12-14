# Commercial Demand: business questions and how the model answers them

Model: **Commercial Demand** (`models/Commercial Demand.yml`). Amounts use the reporting-currency
(the Power BI "$" amounts), EUR or GBP metrics. Local-currency amounts are not modeled because they cannot be added across legal entities.
The fiscal calendar is role-played eleven ways: Order Date, Requested Ship Date, Line Requested
Ship Date, Accounting Date, Invoice Date, Supply ETA Date, Cancel Date, Ship Date, Ship By Date,
Requested Receipt Date and Confirmed Receipt Date.

## Sales Order Demand Fact

| # | Question | Metrics | Slice / filter by |
|---|----------|---------|-------------------|
| 1 | Net sales amounts and demand quantities by warehouse or distribution center | Net Sales Amount EUR/GBP, Gross Demand Quantity | Warehouse > Warehouse by Site / Warehouse Type; Ship-To Location (customer DCs) |
| 2 | Product lines, brands or categories with the highest gross and net demand amounts | Gross Amount EUR/GBP, Net Amount EUR/GBP, Demand Amount EUR/GBP | Product > Product by Brand (Brand > Product Category > Product Line) |
| 3 | Customers with the largest open order values or highest defective return quantities | Open Amount EUR/GBP, Defective Return Quantity, Defective Return Rate | Customer > Customer |
| 4 | Supply ETA vs requested ship date for open lines | Open Lines with Supply ETA After Requested Ship, Open Quantity with Supply ETA After Requested Ship, Avg/Max Days Supply ETA After Requested Ship | Sales Order > Supply ETA vs Requested Ship Status; Sales Order Lines |

## Warehouse Dimension

| # | Question | Metrics | Slice / filter by |
|---|----------|---------|-------------------|
| 5 | Open demand quantity from DCs vs non-DC warehouses | Open Demand Quantity | Warehouse > Warehouse Type > Distribution Center Type |
| 6 | Legal entities with the most open demand, by warehouse site | Open Demand Quantity, Open Sales Order Line Count | Warehouse > Warehouse by Site (Warehouse Legal Entity > Warehouse Site) |
| 7 | Open demand amount by warehouse name and site | Open Amount EUR/GBP | Warehouse Site, Warehouse (or Warehouse Name) |

## Combined Product Dimension

| # | Question | Metrics | Slice / filter by |
|---|----------|---------|-------------------|
| 8 | Open quantity and open amount by brand, gender and category for a season | Open Demand Quantity, Open Amount EUR/GBP | Brand, Product Category, Gender; season = Sales Order Season Code (order) or Product Season (product master) |
| 9 | Product lines or segments with the highest invoiced quantity and net sales | Invoiced Quantity, Net Sales Amount EUR/GBP | Product by Segment (Segment > Product Line), Product Market Segment |
| 10 | Demand by lifecycle stage across legal entities | Gross Demand Quantity, Demand Amount EUR/GBP | Product Lifecycle Stage (or Lifecycle, PLM Item Status) x Legal Entity |
| 11 | Reserved and on-order quantities for sellable vs non-sellable products | Reserved Quantity, Reserve Ordered Quantity, On-Order Quantity | Product > Sellable Status |

## Fiscal Calendar Dimension

| # | Question | Metrics | Slice / filter by |
|---|----------|---------|-------------------|
| 12 | Current open order value by fiscal period of requested ship date, this fiscal year | Open Amount EUR/GBP | Requested Ship Date Fiscal > Fiscal Period; filter Requested Ship Date Relative Fiscal Year = current year |
| 13 | Quantity ordered this fiscal quarter vs the same quarter last year | Gross Demand Quantity, Gross Demand Quantity Same Fiscal Quarter LY, YoY Change, YoY % | Order Date Fiscal > Fiscal Quarter (or Fiscal Quarter Number with Relative Fiscal Year) |

## Open Sales Order Supply Status

| # | Question | Metrics | Slice / filter by |
|---|----------|---------|-------------------|
| 14 | Open lines whose supply ETA is after the requested ship date | Open Supply Lines with ETA After Requested Ship, Open Supply Max Days ETA After Requested Ship | Open Supply Line > Supply ETA vs Requested Ship Date; Open Supply Order Lines |
| 15 | Allocated vs ordered quantity, and the largest shortfalls | Open Supply Allocated Quantity, Open Supply Ordered Quantity, Open Supply Shortfall Quantity, Open Supply Allocation Coverage % | Open Supply Order Lines (Sales Order > Line), Open Order Item Number, Legal Entity; now also Customer, Product, Warehouse |
| 16 | Lines near or past cancel date without a supply reference | Open Supply At-Risk Records, Open Supply Line Count; on the demand fact: At-Risk Open Lines, Open Demand Quantity | Open Supply Line > Cancel Date Risk; Sales Order > Cancel Date Risk (Order Line); Cancel Date Fiscal |
| 17 | Supply references by reference type across legal entities | Open Supply Reference Count, Open Supply Record Count, Open Supply Allocated Quantity | Supply Reference Type x Legal Entity |

## Intercompany Open Supply Status

| # | Question | Metrics | Slice / filter by |
|---|----------|---------|-------------------|
| 18 | Intercompany open lines with supply ETA after the requested ship date | IC Open Supply Lines with ETA After Requested Ship | IC Open Supply Line > Intercompany Supply ETA vs Requested Ship Date, or vs Customer Requested Ship Date (IC Open Supply Max Days ETA After Customer Requested); Intercompany Purchase and Sales Orders; end Customer |
| 19 | Allocated vs ordered quantity on intercompany open lines, by item or legal entity | IC Open Supply Allocated Quantity, IC Open Supply Ordered Quantity, IC Open Supply Shortfall Quantity, IC Open Supply Allocation Coverage % | Intercompany Open Order Item Number; Legal Entity |

## Intercompany Demand Orders

| # | Question | Metrics | Slice / filter by |
|---|----------|---------|-------------------|
| 20 | Open customer lines fulfilled through intercompany supply, and the fulfilling legal entity | Open Demand Quantity, Open Sales Order Line Count | Intercompany Demand Order > Intercompany Fulfillment (Sourcing Channel = Intercompany Sourced > Fulfilling Legal Entity); Sales Order Lines |
| 21 | Open demand quantity and amount sourced via intercompany, by customer or legal entity | Open Demand Quantity, Open Amount EUR/GBP | Sourcing Channel = Intercompany Sourced; Customer or Fulfilling Legal Entity / Intercompany Customer Name |
| 22 | Intercompany POs with no active sales demand line | Intercompany Orders Without Active Sales Demand, Intercompany Demand Order Line Count | Intercompany Demand Order > Sales Demand Match Status; Intercompany Purchase Order |

## Assumptions to confirm against the warehouse

1. **Customer join (confirmed).** `FACT_SALES_ORDER_DEMAND.CUSTACCOUNT_LE_KEY` joins to
   `DIM_CUSTOMER.ACCOUNT_NUMBER_LE_KEY`. The Power BI model uses the same relationship.
2. **Intercompany join.** `FACT_INTERCOMPANY_DEMAND_ORDER.INTERCOMPANYINVENTTRANSID =
   FACT_SALES_ORDER_DEMAND.INVENTTRANSID`, as stated in the description. The model assumes
   INTERCOMPANYINVENTTRANSID is unique in that table.
3. **"Open" line** = OPEN_QUANTITY > 0. "Active" demand line for question 22 = matching line with
   open quantity > 0.
4. **Distribution center flag.** IS_DISTRIBUTION_CENTER values 1/Y/YES/TRUE count as Distribution
   Center; anything else counts as Non-Distribution Center.
5. **At-risk window** for question 16 is 14 days before the cancel date (in the
   `fact_open_so_supply_status` and `fact_ic_open_so_supply_status` dataset SQL).
6. **Supply status grain.** These tables can hold several supply records per order line. Ordered
   quantity, line count and shortfall are therefore counted once per line, on the supply record
   with the latest ETA.
7. **Fiscal calendar columns.** Fiscal Year = YEAR (Power BI: Accounting Year; v1 used CURRENT_FISCAL_YEAR), Quarter = QUARTER, Period =
   PERIOD, Half = HALF_YEAR_FISCAL, based on the column descriptions.

FACT_OPEN_SALES_ORDER_SUPPLY is not modeled: Power BI does not use it either, and the supply-status
views and the ETA on the demand fact cover the supply questions.

## Version 2 changes (from the view DDL and the Power BI model)

Sources: `context/ddl/` (the dbt-generated view DDL) and `context/powerbi/` (the Power BI
"Commercial Demand Semantic Model", TMDL).

**Structure**

- **Supply facts linked to the demand line.** Power BI relates the stock-status views to the
  demand fact on `SUPPLY_KEY`. v2 does the same in the dataset SQL:
  - Open supply status: `SUPPLY_KEY = FACT_SALES_ORDER_DEMAND.SUPPLY_KEY`.
  - Intercompany open supply status: `SUPPLY_KEY = FACT_INTERCOMPANY_SUPPLY_ORDER.SUPPLY_COMPANY_SUPPLY_KEY`,
    then `DEMAND_COMPANY_SUPPLY_KEY = FACT_SALES_ORDER_DEMAND.SUPPLY_KEY`.
  - Both supply facts now share the Customer, Product, Warehouse and Ship-To dimensions with demand.
  - Demand rows are deduplicated per SUPPLY_KEY so the join cannot multiply supply rows.
- **New fact: Intercompany Supply Orders** (`FACT_INTERCOMPANY_SUPPLY_ORDER`), with the Power BI
  intercompany quantities: Open Quantity (O/s), Reserved Ordered, Reserved, Released to Warehouse,
  Shipped Not Invoiced and Invoiced. It is linked to the end-customer demand line through
  `DEMAND_COMPANY_SUPPLY_KEY`.
- **Open Supply Line hierarchies restructured.** The hierarchy is now Sales Order > Sales Order
  Line. Item Number has its own hierarchy, because one order holds many items. The intercompany
  version adds Intercompany Purchase Order > Intercompany Sales Order and the supply-company
  warehouse.

**Measures**

- **Reporting currency.** Power BI's headline "$" measures use the REPORTING_* columns. v2 adds 13
  reporting-currency metrics, a reporting gross-to-net discount and standard margin per invoiced
  unit. EUR and GBP stay, with list, invoice, non-defective return and line-discount amounts added.
- **Order management exceptions.** The OMR_IS_* flags (Hold Code, Direct Delivery, Cancel Date
  Ext Needed, BOPR, DDIES, ESO, No Flag) are Sales Order attributes in an "Order Management
  Exceptions" folder. Measures follow Power BI's Exception Summary:
  - Open quantity and amount with exception or no flag.
  - Orders with exception.
  - Exception share %.
- **Lateness.** "Late to Cancel Date" and "Late to Shipping Requested Date" become maximum-days
  metrics. The intercompany version compares against the *customer's* requested ship date, as
  Power BI does.

**Attributes and the calendar**

- **Attributes.** Order, hold, invoice, return and ship-to fields from the Power BI field
  parameters: SKU, Size, Width, Barcode, Order Classification, Holds levels, Carrier, Delivery
  Mode/Terms, Sales Rep, Invoice Number, RMA, Return reason/disposition, and others.
- **Product attributes.** Line Plan Business, Item Type, Stocking Policy, intro/phase-out dates
  and others.
- **Customer attribute.** Customer Service Representative ("Employee Responsible").
- **Calendar.** Fiscal Year uses YEAR (Power BI's Accounting Year). Accounting Month was added.

**Question 16 on the demand fact.** The stock-status views keep only rows that have a supply
reference (see the DDL). Open lines *without* any supply are therefore missing from them. v2 adds
these to the Sales Order dimension:
- Cancel Date Risk (Order Line), the attribute.
- At-Risk Open Lines, the metric.

## Findings from the DDL and Power BI model

1. **The two stock-status views are identical.** Both
   `FACT_INVENTORY_STOCK_STATUS_OPEN_SALES_ORDERS` and `..._INTERCOMPANY_OPEN_SALES_ORDERS`:
   - select from `value_chain_staging.fact_inventory_stock_status_d365`;
   - use the same filter (`DATASOURCE = 'allocation'`, sales order and supply reference not null).

   Unless a later layer filters them, the intercompany view holds the same rows as the open view.
   Confirm with the data owner.
2. **SALES_ORDER_LINE_QUANTITY is the reserve-ordered quantity** (`RESERVE_ORDERED_QUANTITY` in
   the source), not the full ordered quantity. The Ordered / Shortfall metrics on the supply
   facts are relative to that quantity. A row-sum variant is included for reconciliation.
3. **Power BI measures with a missing table.** "Local/Reporting Header Discount Amount" reference
   FACT_SALES_ORDER_HEADER_DISCOUNT. That table is not in the model or the DDL, so these measures
   are not reproduced.
4. **Power BI "Gross Margin $"** sums REPORTING_GROSS_AMOUNT, and "Reporting Standard Margin
   Percentage" divides margin by invoiced quantity. The v2 labels describe what they compute:
   Gross Demand Amount (Reporting) and Standard Margin per Invoiced Unit (Reporting).
5. **DIM_WAREHOUSE** keeps only warehouses where `is_sales_order_warehouse = 'Yes'`. Supply
   warehouses that are not sales-order warehouses do not appear in it. The intercompany warehouse
   is an attribute on the intercompany facts instead.
6. **Calendar joins.** Power BI joins the calendar only on ACCOUNTING_DATE. v2 keeps the
   role-played date dimensions, so Accounting Date matches Power BI's default date.
7. **Local currency.** Power BI shows local amounts through a formatting calculation group, and
   they are only correct within a single currency. v2 still leaves them out.
