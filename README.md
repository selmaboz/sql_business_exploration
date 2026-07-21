# sql_business_exploration

# Magist Business Expansion Analysis: Brazilian E-Commerce Viability

## Project Overview
This project evaluates whether a tech corporation should sign a strategic partnership deal with Magist, a Brazilian e-commerce marketplace. By exploring an un-documented, partially anonymized database dump using SQL, I analyzed order volume, user growth, product variety, and transactional values to assess market health. The final insights provide a data-driven recommendation on the business viability and potential risks of entering the Brazilian marketplace.

---

## Dataset & Sources
* **Source:** External Magist database dump (provided via SaaS platform / course materials).
* **Data Scale:** Multiple relational tables containing historical e-commerce data (including `orders`, `products`, `order_items`, and `order_payments`). All monetary values are recorded in Euros (€).
* **Key Tables Utilized:** 
  * `orders`: Order statuses and purchase timestamps.
  * `products`: Product unique IDs and product categories.
  * `order_items`: Price data and transactional mapping.
  * `order_payments`: Payment values per order.
* **Limitations:** The dataset is partially anonymized (missing explicit product names, relying on category IDs) and arrived completely un-documented, requiring exploratory reverse-engineering.

---

## Key Findings & SQL Explorations

### 1. Business Scale & Order Delivery Reliability
* **Total Order Volume:** `[Insert total count from Q1]` total orders were processed in the dataset.
* **Fulfillment Rate:** The vast majority of orders successfully reached the status of `delivered`. However, a minor friction point exists with `[Insert count/traffic for cancelled/unavailable]` orders being cancelled or marked unavailable, which represents an operational risk to monitor.

### 2. Market Growth Trends
* **User Growth:** Grouping orders by `YEAR()` and `MONTH()` revealed that Magist's transactional volume is `[insert trend here: e.g., growing steadily month-over-month / stagnating / seasonal]`. This helps determine whether the platform is actively expanding its user base.

### 3. Product Catalog & Transaction Dynamics
* **Offerings vs. Sales:** There are `[Insert unique count from Q4]` unique products listed in the catalog. Crucially, checking the `order_items` table revealed that `[Insert count from Q6]` of these products were involved in actual customer transactions, indicating a `[High/Low]` inventory turnover rate.
* **Top Product Categories:** The categories dominating the marketplace by sheer volume are `[Insert top 2-3 categories from Q5]`.

### 4. Pricing Structure & Financial Outliers
* **Product Price Range:** The cheapest item on the platform sells for **€`[Insert Min Price]`**, while the most expensive single item hits **€`[Insert Max Price]`**.
* **Order Payment Values:** Due to multi-item baskets, the highest single transaction value reached an absolute peak of **€`[Insert Max Payment]`**, proving the platform handles high-ticket transactions alongside low-cost retail.

---

## Technologies Used
* **Database Engine:** MySQL / PostgreSQL `[Choose the one you used]`
* **Language:** SQL (Structured Query Language)
* **Techniques:** Aggregations (`COUNT`, `SUM`, `MIN`, `MAX`), Data Grouping (`GROUP BY`, `ORDER BY`), Date/Time Functions (`YEAR()`, `MONTH()`), and Data Filtering.

---

## Project Structure
```text
├── README.md               # Project overview and business summary
├── sql_queries/
│   └── exploration.sql     # Clean, documented SQL scripts answering the core questions
└── presentation/
    └── magist_deck.pdf     # Final presentation slide deck with business recommendations
