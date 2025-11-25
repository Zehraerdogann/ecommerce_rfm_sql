
# 📊 E-Commerce RFM Analysis (PostgreSQL)

This project performs an advanced **RFM Analysis (Recency, Frequency, Monetary)** on the Brazilian Olist E-Commerce dataset using **PostgreSQL** and **SQL-based analytics**.  
It is designed as a real-world level data analytics project suitable for portfolio demonstration.

---

## 📁 Project Structure

```
ecommerce_rfm_analysis/
│
├── sql/
│   ├── recency.sql
│   ├── frequency.sql
│   ├── monetary.sql
│   ├── rfm_combined.sql
│   ├── segmentation.sql
│
├── README.md
```

---

## 📦 Dataset Description

The dataset comes from the Olist Brazilian E-Commerce public Kaggle dataset.

Main tables used:

| Table Name                  | Description |
|----------------------------|-------------|
| olist_orders_dataset       | Order timestamps & status |
| olist_order_items_dataset  | Order item prices & freight |
| olist_customers_dataset    | Customer ID & geographic info |

---

## 🧠 RFM Model Overview

RFM analysis helps identify customer purchasing behavior based on:

- **Recency (R):** How recently the customer placed an order  
- **Frequency (F):** How many orders they made  
- **Monetary (M):** How much money they spent  

Each metric is assigned a score from **1 to 5**, where **5 = best**.

The concatenated code (e.g., *532*) gives a customer's segment pattern.

---

## 🔍 SQL Scripts Explained

### ✓ Recency (recency.sql)

- Finds the most recent date in the dataset  
- Calculates last order date per customer  
- Computes how many days have passed since last purchase  

Uses:  
`MAX()`, `CAST()`, `DATE_PART()`, `CROSS JOIN`

---

### ✓ Frequency (frequency.sql)

- Counts total orders per customer  
- Assigns frequency score  

Uses:  
`COUNT()`, grouping, CASE scoring

---

### ✓ Monetary (monetary.sql)

- Sums purchase price + freight for every order  
- Aggregates spend per customer  
- Assigns monetary score  

Uses:  
`SUM()`, subqueries, CASE scoring

---

### ✓ Combined RFM (rfm_combined.sql)

- Merges all three scores  
- Generates `rfm_code` (e.g., **532**)  
- Produces the final RFM table used for segmentation

---

### ✓ Customer Segmentation (segmentation.sql)

Assigns customers to:

🔝 **Champions**  
💛 **Loyal Customers**  
💰 **Big Spenders**  
⚠️ **At Risk**  
💤 **Hibernating**  
✨ **Promising**  
🌱 **Potential Loyalists**  
🔧 **Need Attention**  
📦 **Other**

This is the final business-ready output.

---

## 🚀 How to Run

1. Import CSV files into PostgreSQL  
2. Use DBeaver or VS Code SQL Tools  
3. Run SQL scripts in this order:

```
1 → recency.sql  
2 → frequency.sql  
3 → monetary.sql  
4 → rfm_combined.sql  
5 → segmentation.sql
```

---

## 📈 Purpose of the Project

This project demonstrates:

- Relational SQL mastery  
- Window functions (optional)  
- Data aggregation & scoring  
- Marketing analytics  
- Customer lifecycle segmentation  
- Real portfolio-level SQL project structure  

---

## 👩‍💻 Author

**Zehra Erdoğan**  
Data Analyst (in progress)  

---

# ecommerce_rfm_sql
