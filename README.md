# 🏪 Contoso Sales Analysis — SQL Portfolio

> **Data Analyst Portfolio Project** | PostgreSQL | Business Intelligence | Sales & Customer Analytics

---

## 📌 Project Overview

This project demonstrates end-to-end SQL analysis on the **Contoso retail dataset** — a real-world-style database covering sales transactions, products, customers, and store channels.

The analysis is organized across **5 modules** with **15 SQL queries** covering everything from revenue performance to advanced customer segmentation.

**Database Source:** [Contoso Analytics](https://brain.data-intelligences.com/Contoso/)

---

## 🗂️ Repository Structure

```
contoso_database/
│
├── 📁 Module 1 — Sales Performance
│   ├── 1_1.sql   — Q1 2025 Revenue KPIs
│   ├── 1_2.sql   — Year-over-Year Growth (2016 vs 2017)
│   └── 1_3.sql   — Month-to-Date (MTD) Achievement vs Target
│
├── 📁 Module 2 — Product Analytics
│   ├── 2_1.sql   — Revenue & Profit Margin by Category
│   ├── 2_2.sql   — Top 10 Best-Selling Products
│   ├── 2_3.sql   — BCG Product Portfolio Matrix
│   └── 2_4.sql   — Slow-Moving Product Detection
│
├── 📁 Module 3 — Customer Analytics
│   ├── 3_1.sql   — Customer Lifetime Value (CLV) — Top 50
│   ├── 3_2.sql   — RFM Segmentation & Marketing Strategy
│   ├── 3_3.sql   — Online vs. In-Store Channel Comparison
│   └── 3_4.sql   — Geographic Revenue Distribution
│
├── 📁 Module 4 — Advanced Analytics
│   ├── 4_4.sql   — Running Revenue vs. Target (Daily Tracking)
│   └── 6_4.sql   — Customer Cohort Analysis (2016)
│
└── 📁 Module 11 — Market Basket Analysis
    └── 11_1.sql  — Product Pair Co-Purchase Analysis
```

---

## 📊 Queries & Business Insights

---

### 🔷 Module 1 — Sales Performance

#### `1_1.sql` — Q1 2025 Revenue KPIs
**Business Question:** How did we perform in Q1 2025 overall?

**What it does:** Calculates total revenue, total cost, unique customer count, order count, and total units sold for Q1 2025, then derives Gross Profit, Profit Margin %, and Average Order Value.

**Key Metrics Produced:**
- `total_revenue` / `total_cost` / `Gross_Profit`
- `Profit_margin` (%)
- `avg_order_value`
- `customer_count` / `order_count`

**Techniques Used:** `CTE`, `SUM`, `COUNT DISTINCT`, date filtering with `TO_DATE`, calculated fields

---

#### `1_2.sql` — Year-over-Year Growth (2016 vs 2017)
**Business Question:** Did we grow vs. last year?

**What it does:** Compares total revenue and order count between 2016 and 2017, computing both revenue growth % and order volume growth %.

**Key Metrics Produced:**
- `revenue_2016` / `revenue_2017`
- `revenue_growth` (%)
- `orders_no_2016` / `orders_no_2017`
- `order_growth` (%)

**Techniques Used:** Multiple `CTEs`, `DATE_PART`, subqueries, percentage change calculation

---

#### `1_3.sql` — Month-to-Date Achievement vs Target
**Business Question:** Are we on track to hit the monthly target?

**What it does:** Measures June 2016 revenue against a 50M target, calculates average daily revenue, and produces an MTD achievement percentage.

**Key Metrics Produced:**
- `MTD_revenue`
- `Average_per_day`
- `MTD_ACH` (% of monthly target achieved)

**Techniques Used:** `CTE`, `DATE_TRUNC`, `EXTRACT`, `INTERVAL`, target comparison

---

### 🔷 Module 2 — Product Analytics

#### `2_1.sql` — Revenue & Profit Margin by Category
**Business Question:** Which product categories are most profitable?

**What it does:** Groups all products by category and calculates total revenue, units sold, number of products, average price point, and profit margin per category.

**Key Metrics Produced:**
- `total_revenue` / `total_unit_sold`
- `product_per_cat`
- `average_price_point`
- `profit_margin`

**Techniques Used:** `CTE`, `JOIN` (product ↔ sales), `GROUP BY`, margin calculation

---

#### `2_2.sql` — Top 10 Best-Selling Products
**Business Question:** What are our top-performing products by units sold?

**What it does:** Joins sales with product data, aggregates by product name, and returns the top 10 products ranked by quantity sold along with their revenue and order count.

**Key Metrics Produced:**
- `units_sold`
- `total_rev`
- `distinct_order`

**Techniques Used:** `JOIN`, `GROUP BY`, `ORDER BY`, `LIMIT`

---

#### `2_3.sql` — BCG Product Portfolio Matrix
**Business Question:** How should we classify our products strategically?

**What it does:** Applies the classic BCG Matrix framework to all products using revenue (>100K threshold) and profit margin (>50% threshold), classifying each as Star, Cash Cow, Question Mark, or Dog.

**Portfolio Categories:**
- ⭐ **Star** — High revenue + High margin
- 🐄 **Cash Cow** — High revenue + Low margin
- ❓ **Question Mark** — Low revenue + High margin
- 🐕 **Dog** — Low revenue + Low margin

**Techniques Used:** `CTE`, `JOIN`, `CASE WHEN`, `GROUP BY`

---

#### `2_4.sql` — Slow-Moving Product Detection
**Business Question:** Which products need to be reviewed or discontinued?

**What it does:** Flags products as slow-moving if they have fewer than 10 units sold OR haven't been ordered since Oct 2025.

**Key Metrics Produced:**
- `last_order_date`
- `units_sold`
- `Slow_moving` flag (yes/no)

**Techniques Used:** `CTE`, `JOIN`, `MAX`, `CASE WHEN`

---

### 🔷 Module 3 — Customer Analytics

#### `3_1.sql` — Customer Lifetime Value (CLV) — Top 50
**Business Question:** Who are our most valuable customers?

**What it does:** Calculates each customer's total CLV, order count, average order value (AOV), and purchase timeline, returning the top 50 by CLV.

**Key Metrics Produced:**
- `CLV` (total lifetime revenue)
- `order_number`
- `aov` (average order value)
- `first_order_date` / `last_order_date`

**Techniques Used:** `LEFT JOIN`, `COALESCE`, `GROUP BY`, `ORDER BY`, `LIMIT`

---

#### `3_2.sql` — RFM Segmentation & Marketing Strategy
**Business Question:** How do we target different customers effectively?

**What it does:** Segments every customer using the RFM model (Recency, Frequency, Monetary), then maps each segment combination to an actionable marketing strategy.

**Recency Tiers:** Recent / Moderate / Lapsed / Lost  
**Frequency Tiers:** One Order / Occasional / Regular / Loyal  
**Monetary Tiers:** Low / Medium / High / VIP

**Marketing Strategies Generated:**
- 🎯 VIP Loyalty Program
- 📣 Upsell Campaign
- 🚨 Win-Back Campaign (Urgently!)
- ❌ Probably Not Worth Pursuing

**Techniques Used:** `CTE`, date arithmetic, `CASE WHEN`, multi-condition segmentation, `GROUP BY`

---

#### `3_3.sql` — Online vs. In-Store Channel Comparison
**Business Question:** Which channel drives more value per customer?

**What it does:** Classifies all transactions as Online or In-Store, then computes customer count, total revenue, average revenue per customer, and average orders per customer by channel.

**Key Metrics Produced:**
- `customers_number` per channel
- `total_revenue` per channel
- `avg_rev_per_customer`
- `avg_order_customer`

**Techniques Used:** `CTE`, `JOIN` (store ↔ sales), `CASE WHEN`, `GROUP BY`

---

#### `3_4.sql` — Geographic Revenue Distribution
**Business Question:** Which regions contribute the most revenue?

**What it does:** Breaks down revenue by country and state, calculates average revenue per customer per region, and shows each region's share of total company revenue.

**Key Metrics Produced:**
- `customers_number`
- `total_revenue` / `avg_per_cust`
- `percentage_of_total_revenue`

**Techniques Used:** Multiple `CTEs`, cross-join for percentage calculation, `GROUP BY`

---

### 🔷 Module 4 — Advanced Analytics

#### `4_4.sql` — Running Revenue vs. Target (Daily Tracking)
**Business Question:** Are we on track to hit 100M annual target in 2016?

**What it does:** Generates a complete calendar for 2016 using `generate_series`, distributes the 100M annual target equally across all days, then tracks cumulative (running) revenue vs. running target with a daily achievement ratio.

**Key Metrics Produced:**
- `running_revenue` (cumulative)
- `running_target` (cumulative)
- `achievement` ratio per day

**Techniques Used:** `generate_series`, `LEFT JOIN`, `SUM() OVER()` (Window Functions), `CTE`

---

#### `6_4.sql` — Customer Cohort Analysis (2016)
**Business Question:** How do customers behave over time after their first purchase?

**What it does:** Assigns each customer to a cohort based on their first purchase month in 2016, then tracks their activity in each subsequent month — the foundation for calculating retention rates.

**Output:** Customer-level cohort month vs. activity month mapping, ready for retention analysis

**Techniques Used:** Multiple `CTEs`, `DATE_TRUNC`, `JOIN` with date dimension table, `DISTINCT`

---

### 🔷 Module 11 — Market Basket Analysis

#### `11_1.sql` — Product Pair Co-Purchase Analysis
**Business Question:** Which products are most frequently bought together?

**What it does:** Performs a self-join on the sales table to find all pairs of products that appear in the same order, then counts how often each pair occurs together. Only pairs bought together more than 10 times are returned, ranked by frequency.

**Key Metrics Produced:**
- `product_A` / `product_B` — the co-purchased pair
- `count_together` — number of orders containing both products

**Techniques Used:** `CTE`, self-`JOIN` on `orderkey`, inequality join (`productkey >`) to avoid duplicate pairs, `GROUP BY`, `HAVING`, `ORDER BY`

**Business Value:** Powers product recommendation engines, cross-sell strategies, and bundle promotions — e.g. "Customers who bought X also bought Y."

---

## 🛠️ Tech Stack

| Tool | Usage |
|------|-------|
| **PostgreSQL** | Primary query engine |
| **Contoso DB** | Retail dataset (Sales, Product, Customer, Store, Date tables) |
| **CTEs** | Used extensively for readable, layered logic |
| **Window Functions** | Running totals, cohort analysis |
| **CASE WHEN** | Segmentation, classification, business logic |

---

## 💡 Skills Demonstrated

- ✅ Business KPI design and measurement (Revenue, Profit, AOV, CLV)
- ✅ Year-over-Year and MTD performance tracking
- ✅ Product portfolio analysis (BCG Matrix)
- ✅ Customer segmentation (RFM model)
- ✅ Cohort analysis & retention foundation
- ✅ Geographic revenue breakdown
- ✅ Running totals & target tracking with Window Functions
- ✅ Market Basket Analysis (product co-purchase pairs)
- ✅ Clean, readable SQL with well-structured CTEs

---

## 👤 About

**Hassan Handal** — Data Analyst  
📧 hassanhamdyfarid@gmail.com  
🔗 [linkedin.com/in/hassan-handal](https://www.linkedin.com/in/hassan-handal/)

---

*Dataset: Contoso Retail — a Microsoft sample database widely used for business analytics practice.*
