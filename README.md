# commercial_demand_v2

An AtScale SML semantic model of the `COMMERCIAL_DEMAND` schema in database `PRD_ENTERPRISE_DATA_PRODUCT`, through
the AtScale data connection `Snowflake`.

- `catalog.yml` and `connections/` are the SML repository files.
- `context/` holds the inputs that the semantic model was built from;
  v2 adds the view DDL (`context/ddl/`) and the Power BI semantic model (`context/powerbi/`)
  to the Alation export. The v2 changes and findings are at the end of `docs/QUESTIONS.md`.
  `context/manifest.yaml` says where they came from.
- `build.yaml` holds the project settings. `comodel` finds the project by this file.

Publish through git and AtScale Design Center.



## Model contents

- **Model:** `models/Commercial Demand.yml`
- **Facts:** sales order demand, open sales order supply status, intercompany open supply status,
  intercompany supply orders (new in v2), intercompany demand orders (`datasets/`)
- **Dimensions:** Fiscal Calendar (role-played eleven ways), Warehouse, Product, Customer, Ship-To
  Location, Legal Entity (conformed), Intercompany Demand Order, plus the degenerate dimensions
  Sales Order, Open Supply Line, IC Open Supply Line and IC Supply Order
- **Metrics:** 104 base metrics and 14 calculations (`metrics/`)
- `docs/QUESTIONS.md` maps each business question to metrics and attributes, and lists the
  assumptions to confirm. `docs/model-diagram.md` is the ER diagram.


