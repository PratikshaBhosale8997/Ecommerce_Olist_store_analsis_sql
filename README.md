# 🛒 Olist E-commerce Sales Analysis — SQL

> An end-to-end SQL project analyzing the Olist Brazilian 
E-commerce dataset across 5 business KPIs — covering 
payment behavior, delivery performance, customer 
satisfaction, and shipping trends.

---

## 📌 Overview
This project uses MySQL to analyze the Olist Store 
dataset — a real-world Brazilian e-commerce dataset 
containing orders, payments, reviews, products, and 
customer data. The analysis focuses on 5 key business 
KPIs to extract actionable insights.

---

## ❓ Problem Statement
E-commerce businesses need to understand payment 
patterns, delivery efficiency, customer satisfaction, 
and regional trends to make data-driven decisions. 
This project answers 5 critical business questions 
using SQL queries on the Olist dataset.

---

## 📂 Dataset
- **Source:** Olist Brazilian E-commerce Dataset (Kaggle)
- **Database:** Olist_Store_Project
- **Tables Used:** orders, order_items, order_payments,
  order_reviews, customers, products

---

## 🛠️ Tools & Technology
| Tool | Purpose |
|------|---------|
| MySQL | Data extraction & KPI analysis |
| MySQL Workbench | Query execution & result validation |
| JOIN, CASE, DATEDIFF | Advanced SQL operations |
| Aggregate Functions | SUM, AVG, COUNT, MIN, MAX |

---

## 🗃️ KPIs Analyzed

### KPI 1 — Weekday vs Weekend Payment Statistics
```sql
SELECT
  CASE
    WHEN DAYOFWEEK(o.order_purchase_timestamp) 
    IN (1,7) THEN 'Weekend'
    ELSE 'Weekday'
  END AS day_type,
  COUNT(DISTINCT o.order_id) AS total_orders,
  COUNT(op.payment_sequential) AS total_payments,
  SUM(op.payment_value) AS total_payment_value,
  AVG(op.payment_value) AS avg_payment_value
FROM orders o
JOIN order_payments op ON o.order_id = op.order_id
GROUP BY day_type;
```
**Result:** Weekday orders (76,593) far exceed Weekend 
orders (22,847) with similar avg payment values (~154 vs ~153)

---

### KPI 2 — Orders with Review Score 5 & Credit Card Payment
```sql
SELECT COUNT(o.order_id) AS orders_count
FROM order_payments o
JOIN order_reviews orv ON o.order_id = orv.order_id
JOIN order_payments op ON o.order_id = op.order_id
WHERE orv.review_score = 5
AND op.payment_type = 'credit_card';
```
**Result:** 28,732 orders had review score 5 and 
were paid via credit card

---

### KPI 3 — Avg Delivery Days for Pet Shop Category
```sql
SELECT ROUND(AVG(DATEDIFF(
  order_delivered_customer_date,
  order_purchase_timestamp)),0) AS avg_delivery_days
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
WHERE p.product_category_name = 'pet_shop'
AND order_delivered_customer_date IS NOT NULL;
```
**Result:** Average delivery time for Pet Shop 
category is **11 days**

---

### KPI 4 — Avg Price & Payment for Sao Paulo Customers
```sql
-- Avg Item Price
SELECT ROUND(AVG(oi.price),1) AS avg_price
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN customers c ON o.customer_id = c.customer_id
WHERE c.customer_city = 'sao paulo';

-- Avg Payment Value
SELECT ROUND(AVG(order_total),0) AS avg_payment_value
FROM (
  SELECT op.order_id, SUM(op.payment_value) AS order_total
  FROM order_payments op
  JOIN orders o ON op.order_id = o.order_id
  JOIN customers c ON o.customer_id = c.customer_id
  WHERE c.customer_city = 'sao paulo'
) AS order_totals;
```
**Result:** Avg item price = **109.8** | 
Avg payment value = **144** for Sao Paulo customers

---

### KPI 5 — Shipping Days vs Review Scores
```sql
SELECT
  orv.review_score,
  ROUND(AVG(DATEDIFF(
    o.order_delivered_customer_date,
    o.order_purchase_timestamp)),0) AS avg_shipping_days,
  MIN(DATEDIFF(
    o.order_delivered_customer_date,
    o.order_purchase_timestamp)) AS min_shipping_days,
  MAX(DATEDIFF(
    o.order_delivered_customer_date,
    o.order_purchase_timestamp)) AS max_shipping_days,
  COUNT(DISTINCT o.order_id) AS orders_count
FROM orders o
JOIN order_reviews orv ON o.order_id = orv.order_id
GROUP BY orv.review_score;
```
**Result:** Lower review scores directly correlate 
with higher shipping days (Score 1 = 21 days avg 
vs Score 5 = 11 days avg)

---

## 💡 Key Insights
- 📅 **Weekdays** drive 77% of total orders vs weekends
- 💳 **28,732 orders** had perfect review score with credit card payment
- 🐾 **Pet Shop** category averages **11 days** delivery
- 🏙️ **Sao Paulo** customers pay avg **144 BRL** per order
- ⭐ **Faster shipping = Higher review scores** — clear inverse relationship between shipping days and customer satisfaction

---

## ✅ Results & Conclusion
The analysis reveals that weekday shopping dominates 
Olist's platform, credit card is the preferred payment 
method among satisfied customers, and delivery speed 
is the strongest driver of customer satisfaction. 
These insights can help Olist optimize logistics, 
target high-value cities like Sao Paulo, and improve 
category-wise delivery SLAs.

---


---

## 👩‍💻 Author & Contact
**Pratiksha Subhash Bhosale**
- 📧 pratikshabhosale1501@gmail.com
- 💼 LinkedIn: [linkedin.com/in/profile](https://www.linkedin.com/in/pratiksha-bhosale-6b433837b/)
