# ☕ Venkata Coffee - Expansion Analysis Project

![Coffee Cover](cofee_coverpage.png)

**Start Your Day with a Sip!**

---

## 📌 Project Overview

Venkata Coffee aims to expand by opening new coffee shops in the top three major cities in the United States. Since its online launch in January 2023, the company has experienced significant success. The goal of this project is to analyze sales data and provide insights to recommend the best cities for physical expansion.

---

## 🎯 Project Objectives

- Analyze historical sales data using SQL
- Identify the top three U.S. cities for physical store expansion based on:
  - Total revenue
  - Customer base size
  - Average sales per customer
  - Rent affordability

---

## ❓ Key Questions Solved

1. **Coffee Consumers Count**
   - How many people in each city are estimated to consume coffee, given that 25% of the population does?

2. **Total Revenue from Coffee Sales**
   - What is the total revenue generated from coffee sales across all cities in the last quarter of 2023?

3. **Sales Count for Each Product**
   - How many units of each coffee product have been sold?

4. **Average Sales Amount per City**
   - What is the average sales amount per customer in each city?

5. **City Population and Coffee Consumers (25%)**
   - Provide a list of cities along with their populations and estimated coffee consumers.

6. **Average Sale vs Rent**
   - Find each city's average sale per customer and average rent per customer.

7. **Market Potential Analysis**
   - Identify top 3 cities based on highest sales and return city name, total sales, total rent, total customers, and estimated coffee consumers.

---

## 📂 Project Structure

```
venkata-coffee-analysis/
├── data/                   # Raw and processed datasets
├── scripts/                # SQL scripts used for data analysis
├── analysis/               # Analytical outputs, intermediate results
├── reports/                # Generated reports and visualizations
└── docs/                   # Documentation, presentations, images
```

---

## 🛠️ Database Schema

The project uses the following database schema:

### Tables:

- `City` (city_id, city_name, population, estimated_rent, city_rank)
- `Customers` (customer_id, customer_name, city_id)
- `Products` (product_id, product_name, price)
- `Sales` (sale_id, sale_date, product_id, customer_id, total, rating)

---

## 🚀 Analysis and Insights

Key reports and analyses include:

- **Coffee Consumers Count**
- **Total Revenue from Coffee Sales**
- **Sales Count for Each Product**
- **Average Sales Amount per City**
- **City Population and Coffee Consumers**
- **Average Sale vs. Rent**
- **Market Potential Analysis**

---

## 📊 Recommended Cities for Expansion

Based on comprehensive analysis, the top recommended cities are:

1. **Chicago**
   - Highest revenue ($1,258,290)
   - Average sales per customer: $24,197.88
   - Rent per customer: $294.23 (high profitability)

2. **Phoenix**
   - Large coffee consumer base (~7.75 million coffee drinkers)
   - Total revenue: $750,420
   - Moderate average sales ($11,035.59) and rent ($330.88)

3. **Houston**
   - Total revenue: $803,450
   - Largest customer count (69 customers)
   - Low rent per customer ($156.52)

---

## 💻 Technologies Used

- **SQL**: Data querying and analysis
- **Git/GitHub**: Version control
- **PowerPoint**: Presentation of insights

---

## 👤 Maintainers

- **Venkata Krishna Sai** 

