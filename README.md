# HNG Stage 3 — Global Sales Dashboard & Dimensional Data Model

This project was completed as part of the HNG Data Analytics Internship Stage 3 task. Stage 3 consisted of two separate tasks designed to test both data visualization and data engineering skills. Both tasks were completed independently.

---

## Task A: Northwind Traders Global Sales & Operations Dashboard

### Overview

Northwind Traders is a global gourmet food supplier that sells products to customers across multiple countries. As a Data Analyst, the goal was to build a business intelligence dashboard that gives the executive team a clear view of global sales performance, shipping efficiency, and salesforce productivity.

The dashboard was built using **Microsoft Excel**, combining data from seven separate tables using VLOOKUP to create a unified dataset for analysis.

### Dataset

| Detail | Value |
|--------|-------|
| Total Orders | 830 |
| Total Order Items | 2,155 |
| Products | 77 (across 8 categories) |
| Customers | 91 |
| Employees | 9 |
| Shippers | 3 |
| Period Covered | 2013 – 2015 |

### Dashboard Structure

The dashboard contains three pages:

**Page 1 — Sales & Revenue Overview**
- Revenue trends from 2013 to 2015 showing consistent year-on-year growth
- Monthly revenue analysis identifying seasonal peaks and low periods
- Highest monthly revenue: April 2015 (~$123,798)
- Lowest monthly revenue: July 2013 (~$27,860)
- Total orders processed: 830

**Page 2 — Product & Category Intelligence**
- Beverages identified as the top revenue-generating category (~$268,000)
- Analysis of 8 discontinued products and their impact on potential sales
- Discount analysis across product categories and the effect on profit margins

**Page 3 — Regional, Operational & People Performance**
- United States identified as the top market (~$245,000 in revenue)
- Employee performance ranking with Margaret Peacock as top salesperson (~$233,000 in sales)
- Shipper comparison by cost and delivery efficiency

### Key Findings

- Beverages are the company's highest-earning product category at ~$268,000 in total sales
- The United States accounts for the largest share of revenue at ~$245,000
- Revenue grew consistently from 2013 to 2015, with the strongest sales at the start of 2015
- Discount strategies vary across categories and directly impact overall profit margins

### Recommendations

- Invest further in the beverages category through product expansion and stock availability
- Reduce over-reliance on the US market by building stronger sales in underperforming regions
- Review discontinued products to assess whether any should be reintroduced
- Optimize shipper selection based on cost-efficiency data

### Tools Used

- Microsoft Excel (VLOOKUP, Pivot Tables, Charts, Slicers, Dashboard Design)

---

## Task B: Dimensional Data Model for Palladium Bank

### Overview

Palladium Bank operates across Lagos, Abuja, Kano, Port Harcourt, and Ibadan, and holds 18 months of raw transaction data. Reports were previously generated directly from transaction logs, resulting in slow and inconsistent outputs across teams.

The task was to design a dimensional data model to support a new retail analytics platform capable of answering key business questions around customer behaviour, product performance, branch activity, and churn signals.

### Why a Star Schema

A star schema was chosen for its simplicity, query efficiency, and consistency. It uses one central fact table surrounded by dimension tables, making it faster to query than raw logs and easier for all teams to use consistently.

### Fact Table

**Fact_Transactions** — grain: one row per transaction

| Column | Description |
|--------|-------------|
| transaction_id | Primary key |
| customer_key | Foreign key to Dim_Customer |
| branch_key | Foreign key to Dim_Branch |
| product_key | Foreign key to Dim_Product |
| date_key | Foreign key to Dim_Date |
| transaction_amount | Amount in Naira |
| account_balance | Balance after transaction |
| transaction_type | Degenerate dimension (e.g., deposit, withdrawal) |
| channel | Degenerate dimension (e.g., mobile, POS, branch) |

### Dimension Tables

| Dimension | Key Attributes |
|-----------|---------------|
| Dim_Date | Day, Month, Quarter, Year |
| Dim_Customer | Customer name, Tier (Bronze, Silver, Gold), SCD Type 2 |
| Dim_Branch | Branch name, State, SCD Type 1 |
| Dim_Product | Product name, Product type |

### Slowly Changing Dimensions (SCD)

- **Dim_Customer — SCD Type 2**: Customer tiers can change over time (e.g., Bronze to Gold). A new record is inserted with `valid_from` and `valid_to` dates to preserve historical accuracy.
- **Dim_Branch — SCD Type 1**: Branch detail changes are overwritten. Historical tracking is not required for branch-level changes.

### ETL Strategy

**Initial Load**
1. Load dimension tables first: Dim_Date → Dim_Customer → Dim_Branch → Dim_Product
2. Load Fact_Transactions last after all foreign keys are in place
3. Clean and transform 18 months of historical data to match schema requirements

**Incremental Loads**
- New transactions detected using transaction date and ID
- SCD Type 2 triggered when customer tier changes (new record inserted)
- Duplicate facts prevented by checking existing transaction IDs before insert

### Data Quality Checks

| Check | How to Detect | Action if Failed |
|-------|--------------|-----------------|
| Transaction amount > 0 | Flag negative or null values | Reject record |
| Foreign key integrity | Validate all keys against dimension tables | Flag orphan records |
| Date within 18-month window | Check transaction date range | Flag out-of-range records |
| Customer tier validity | Allow only Bronze, Silver, Gold | Reject invalid tier values |

### Performance & Scalability

- **Partitioning**: Fact table partitioned by year to speed up time-based queries
- **Indexing**: Indexes applied to all foreign key columns for faster joins
- **Aggregation Table**: Monthly revenue by branch recommended to allow dashboards to load without scanning the full fact table

### Tools Used

- SQL (PostgreSQL)
- Schema design and written documentation

---

## Repository Structure

```
HNG-Stage3/
├── Task-A/
│   └── Northwind_HNGstage3.xlsx        # Excel dashboard file
│   └── Northwind_Traders_Report.pdf    # Project report
├── Task-B/
│   └── palladium_bank_schema.sql       # Full star schema SQL file
│   └── Dimensional_Model_Report.pdf    # Written explanation
│   └── schema_diagram.png              # Star schema diagram
└── README.md
```

---

## Author

**Lucky Ogolo** — Data Analyst

- Portfolio: [luckyogolo.my.canva.site](https://luckyogolo.my.canva.site)
- GitHub: [github.com/Lucky-ogolo](https://github.com/Lucky-ogolo)
- LinkedIn: [linkedin.com/in/lucky-ogolo](https://linkedin.com/in/lucky-ogolo)
