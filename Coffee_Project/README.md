# ☕ Coffee Sales Data Analysis (SQL + Tableau)

An end-to-end data analysis project that transforms raw coffee sales data into actionable business insights using SQL and Tableau.
This project covers the full data workflow:
**Raw Data → Data Cleaning (SQL) → Analysis → Visualization (Tableau) → Business Insights**

---

## 🧠 Project Overview

This project analyzes coffee shop sales data to understand customer behavior, product performance, and revenue patterns.
The goal is to help business owners make better decisions based on real data insights.

---

## 🎯 Objectives

- Analyze sales performance over time  
- Identify best-selling products  
- Find peak transaction hours  
- Understand payment behavior  
- Build an interactive dashboard for business monitoring  

---

## 📑 Dataset Information

| Information      | Value               |
|------------------|---------------------|
| Data Source      | Kaggle Dataset      |
| Period           | Mar 2023 – Mar 2024 |
| Data Type        | Transactional Data  |
| Format           | CSV                 |

### Main Columns:
- Date  
- DateTime  
- Coffee Name  
- Cash Type (Payment Method)  
- Money (Revenue)  

---

## 🛠 Tools & Technologies

- **SQL (PostgreSQL)** → Data cleaning & transformation  
- **Microsoft Excel** → Data handling  
- **Tableau** → Data visualization & dashboard  

---

## 🧹 Data Cleaning (SQL)

Data was cleaned and transformed using SQL:

- Removed null values  
- Standardized date & time format  
- Extracted hour and month from datetime  
- Created aggregated datasets (for KPI & charts)  
- Generated cleaned dataset for visualization  

---

## 📊 Key Analysis

- Monthly Revenue Trend  
- Peak Transaction Hours  
- Top Selling Products  
- Payment Method Distribution  
- Total Revenue  
- Average Order Value (AOV)  

---

## 📈 Dashboard Features

- KPI Summary (Revenue, Orders, AOV)  
- Peak Hour Analysis  
- Product Performance (Top Products)  
- Monthly Revenue Trend  
- Clean and minimal UI design  

---

## 🖼 Dashboard Preview
![Dashboard](dashboard/Dashboard_Coffee_Sales.png)

---

## 🔍 Key Insights

- The **peak transaction hour is at 10:00 AM**, indicating strong morning demand.  
- **Latte is the best-selling product**, generating the highest revenue.  
- **Card payments dominate (≈98%)**, showing strong customer preference for cashless transactions.  
- Sales show consistent patterns with slight fluctuations across months.  
- Peak hours are concentrated in morning to midday periods.  

---

## 🚀 Business Recommendations

- Focus marketing efforts during **morning hours** to maximize sales.  
- Promote best-selling items (like Latte) as flagship products.  
- Optimize staffing during peak hours (10:00–11:00).  
- Encourage upselling during high-traffic periods.  
- Maintain strong digital payment systems due to high card usage.  

---

## 📂 Project Structure
coffee-sales-analysis/ 
│ 
├── data/ 
│   ├── raw_data/ 
│   │   ├── index_1.csv 
│   │   └── index_2.csv 
│   │ 
│   └── clean_data/ 
│       └── clean_all_data.csv 
│ 
├── sql/ 
│   └── sql_analysis.sql 
│ 
├── dashboard/ 
│   ├── dashboard_tableau.twb 
│   └── dashboard_coffee_sales.png 
│ 
└── README.md

---

## 📬 Contact

- Email: 1mraffaizzelh@gmail.com  
- GitHub: https://github.com/RaffaHmii  

---

## 💡 About The Author

A high school student and aspiring Data Analyst with a strong interest in data analysis, business insights, and real-world projects.

---

## ⭐ Final Note

This project demonstrates the ability to:

- Work with raw datasets  
- Perform data cleaning using SQL  
- Build structured analysis  
- Create professional dashboards using Tableau  
- Deliver actionable business insights  

This reflects a complete **data analyst workflow in a real-world scenario**.
