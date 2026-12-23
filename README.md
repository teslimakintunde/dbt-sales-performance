# End-to-End E-Commerce & Financial Analytics Pipeline (dbt v2 + BigQuery + Looker Studio)

An automated, production-grade ELT data engineering pipeline built with dbt (v2), Google BigQuery, and Looker Studio. This project transforms raw, inconsistent e-commerce operational records into tested, partitioned, and business-ready dimensional marts that drive executive decision-making across finance, logistics, marketing, and inventory management.

### End-to-End dbt Lineage Graphs (DAGs)
The lineage graphs below trace each raw BigQuery source table (products, sales, and customers) through the staging views (stg_*) and intermediate enrichment layer (int_sales_enriched) into the five final business fact tables (fct_*):

### 1. Products Source Pipeline (raw_sales_data.products ➡️ Marts)
<p align="left">
  <img src="https://cdn.prod.website-files.com/650ad291fd6cf342753e6a79/6b2b9a95388c20ec60da44d8_products.png" alt="Profile Banner" width="100%"/>
</p>

### 2. Sales Source Pipeline (raw_sales_data.sales ➡️ Marts)
<p align="left">
  <img src="https://cdn.prod.website-files.com/650ad291fd6cf342753e6a79/6b2b9a950428ff4e8d402661_sales_pipeline.png" alt="Profile Banner" width="100%"/>
</p>

### 3. Customers Source Pipeline (raw_sales_data.customers ➡️ Marts)
<p align="left">
  <img src="https://cdn.prod.website-files.com/650ad291fd6cf342753e6a79/6b2b9a95cd7ccc56f2fe86e2_customers_pipeline.png" alt="Profile Banner" width="100%"/>
</p>





## Business Problems Solved

Raw data rarely answers executive questions directly. This pipeline models five core commercial domains to give leadership actionable visibility into company health:

1. **Financial Performance (`fct_financial_performance`)**: Strips away discount leakages, COGS, and shipping costs to isolate true Net Profit and Profit Margin % across product categories.
2. **Operations & Logistics (`fct_shipping_logistics`)**: Evaluates delivery SLA compliance by calculating delivery variance in days (actual_delivery vs. estimated_delivery) and flagging late shipments by region.
3. **Customer Loyalty Analytics (`fct_customer_loyalty_analytics`)**: Tests whether high-tier members (Platinum, Gold) drive genuine Average Order Value (AOV) growth or simply exploit discount codes.
4. **Marketing Campaign ROI (`fct_marketing_campaign_roi`)**: Traces customer transactions back to their original acquisition_campaign_id and acquisition_channel to measure true Customer Lifetime Value (LTV).
5. **Inventory Risk & Restocking (`fct_inventory_restock_alerts`)**: Joins historical sales velocity with live stock thresholds to generate a prioritized daily restocking alert list for active SKUs.

## Tech Stack & Engineering Highlights

- **Transformation Engine**: dbt Core / dbt Cloud (v2 Engine)
- **Cloud Data Warehouse**: Google BigQuery
- **Orchestration & CI/CD**: dbt Cloud Scheduled Jobs (dbt build) & Git-based branch workflows (development ➡️ main)
- **Business Intelligence**: Google Looker Studio
- **Key Data Engineering Practices**:
  - **Modular Medallion-Style Structure**: Clean separation between raw sources, ephemeral/view-based models/staging/, and materialized models/marts/.
  - **Defensive Data Cleaning**: Multi-format date parsing (SAFE.PARSE_DATE), string standardization, and explicit schema type casting (INT64, NUMERIC, BOOL) to prevent downstream runtime failures.
  - **Warehouse Optimization**: Implemented incremental materialization (is_incremental()) on high-volume logistics tables, alongside BigQuery date partitioning and clustering to minimize slot usage and query costs.
  - **DRY Code with Jinja & Macros**: Built reusable Jinja macros (e.g., convert_to_naira) to standardize currency transformations across models without duplicating SQL logic.
  - **Automated Data Quality & Governance**: Enforced not_null, unique, and v2-nested accepted_values tests, supplemented by custom singular SQL tests and dbt_utils row-count assertions.


# End-to-End dbt Lineage Graph (DAG)

The graph below illustrates how raw BigQuery source tables (customers, products, sales) flow through the standardized staging views and fan out into the five core business mart tables:


## How to Run Locally

1. Clone the repository:
```bash
git clone https://github.com
cd dbt-sales-performance/dbt_sales_performance
```

## Getting Started

1. **Install dbt packages:**

   ```bash
   dbt deps
   ```

2. **Configure BigQuery profile:**

3. **Build and test the entire pipeline:**

   ```bash
   dbt build
   ```

---

## Author

**Teslim Akinmuyiwa**  
Data & Analytics Engineer

Connect with me on LinkedIn | View more projects on GitHub
