# ClassicModels SQL Sales & Business Analytics

End-to-end exploratory and business performance analysis on the **ClassicModels** retail dataset using **SQL**. The project is structured into five progressive rounds covering macro revenue trends, customer and product performance, order-level behavior, sales organization efficiency, and business/payment health.

## Tech Stack
* **Database & Querying:** MySQL, MySQL Workbench, SQL (Aggregations, CTEs/Joins, KPI & AOV analysis)

---

## Project Overview by Round

### Round 1: Executive & Macro Sales Overview
**Objective:** Establish baseline revenue performance across time, order fulfillment status, and geographic markets.

* **Yearly Sales Performance:** 2004 led all three analyzed years with **$4,515,905.51** in sales.
* **Order Status Performance:** **Shipped** orders generated **$8,865,094.64**, accounting for the largest share of overall revenue.
* **Geographic Performance:** The **USA** ranked #1 in total sales (**$3,273,280.05**), ahead of **Spain** and **France**.

---

### Round 2: Customer & Product Analysis
**Objective:** Evaluate customer purchasing concentration and product/product-line performance.

* **Key Findings:**
  * **Customer 141** drove the highest total sales.
  * **Ferrari 360 Spider Red** was the top-selling individual item by volume (**1,808 units**).
  * **Classic Cars** was the top-performing product line by revenue (**$3,853,922.49**).
  * Identified **1 product** in the catalog with zero orders.
* **Business Insights:**
  * Revenue is skewed toward high-value accounts rather than evenly distributed.
  * Demand varies substantially across product lines, requiring tailored inventory allocation.
  * High top-line revenue does not automatically guarantee high profit margins.

---

### Round 3: Order & Basket Analysis
**Objective:** Examine order-level granularity, basket size, high-value transactions, and monthly seasonality.

* **Key Findings:**
  * Averaged **9.19 items per order**.
  * Flagged high-value orders exceeding **$5,000**.
  * Tracked **2004 monthly sales** progression.
  * Ranked top accounts by **Average Order Value (AOV)**.
* **Business Insights:**
  * Order sizes and values fluctuate widely across transactions.
  * Monthly tracking surfaces seasonal peaks and troughs for better forecasting.
  * AOV helps distinguish bulk/high-ticket buyers from frequent small-basket buyers.

---

### Round 4: Employee & Office Performance
**Objective:** Measure sales team workload, territory output, and customer coverage gaps.

* **Tracked KPIs:**
  * Total Employees & Total Customers
  * Sales per Employee & Sales per Office
  * Orders per Sales Representative
* **Business Insights:**
  * Customer load is uneven across sales representatives.
  * Revenue output differs across office locations.
  * Unassigned customers (no sales rep) represent an immediate coverage and conversion opportunity.

---

### Round 5: Business & Payment Performance Analysis
**Objective:** Assess payment health, order momentum, product-line share, and country-level economics.

* **Scope & Analysis Areas:**
  1. Customer Payment Analysis
  2. Customer Order Analysis
  3. Average Order Value (AOV) by Country
  4. Top Customers by Sales
  5. Product Line Performance
  6. Product Sales Analysis
  7. Monthly Order Trends
  8. Sales Contribution by Product Line
  9. Customer Payment Status
  10. Country-wise Payment Analysis

---

## Repository Structure (Suggested)
```text
├── README.md
├── round_1_overview.sql
├── round_2_customer_product.sql
├── round_3_order_sales.sql
├── round_4_employee_office.sql
└── round_5_business_payments.sql
