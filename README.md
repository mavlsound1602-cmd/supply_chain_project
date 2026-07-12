# 📊 Retail Sales Analytics Dashboard | SQL Server & Power BI

An end-to-end Business Intelligence project that transforms raw retail sales data into actionable insights using **SQL Server**, **Power BI**, **Power Query**, and **DAX**. The project follows a **Star Schema** data warehouse architecture to deliver interactive dashboards for sales, customer, and product analytics.

---

## Dashboard Preview

### 📈 Sales Overview

<p align="center">
<img src="images/sales_overview.png" width="900">
</p>

### 👥 Customer Analysis

<p align="center">
<img src="images/customer_analysis.png" width="900">
</p>

### 📦 Product Analysis

<p align="center">
<img src="images/product_analysis.png" width="900">
</p>

---

# Project Overview

The objective of this project is to design a scalable Business Intelligence solution capable of analyzing retail sales performance from multiple business perspectives.

The solution integrates SQL-based data warehousing with Power BI reporting to help stakeholders monitor KPIs, understand customer purchasing behavior, evaluate product performance, and identify sales trends across different markets.

---

# Business Problem

Retail organizations generate large volumes of transactional data every day. However, raw data alone cannot support strategic decision-making.

This project addresses key business questions such as:

- Which customer segment generates the highest revenue?
- Which products contribute the most to total sales?
- How does sales performance change over time?
- Which geographical regions generate the highest revenue?
- What is the average customer order value?
- Which products are underperforming?

---

# Dashboard Features

## Interactive Filters

- Year
- Customer Segment

## Key Performance Indicators

| KPI | Value |
|------|-------|
| Total Orders | **66K** |
| Total Sales | **$36.78M** |
| Average Order Value | **$559.44** |
| Total Customers | **21K** |

---

# Sales Dashboard

The Sales Overview page provides a high-level view of business performance.

### Includes

- Sales Trend by Year
- Sales by Category
- Geographic Sales Distribution
- Highest Selling Products
- Lowest Selling Products
- Customer Segment Revenue

---

# Customer Dashboard

The Customer Analysis dashboard focuses on customer behavior and purchasing trends.

### Includes

- Customer Segment Distribution
- Customer-wise Sales
- Customer-wise Orders
- Customer Revenue Analysis
- Customer Contribution by Segment

---

# Product Dashboard

The Product Analysis dashboard evaluates product performance across multiple categories.

### Includes

- Category-wise Sales
- Product-wise Revenue
- Average Order Value
- Category Performance Summary
- Product Sales Comparison

---

# Data Warehouse Architecture

The project follows a **Star Schema** dimensional model to improve query performance and reporting efficiency.

## Fact Table

- Fact_Sales

## Dimension Tables

- Dim_Date
- Dim_Product
- Dim_Customer
- Dim_Location

---

# Data Model

<p align="center">
<img src="images/data_model.png" width="850">
</p>

---

# SQL Database

The project was developed using Microsoft SQL Server.

### Database Objects

- Fact Table
- Dimension Tables
- Relationships
- Primary Keys
- Foreign Keys

<p align="center">
<img src="images/sql_database.png" width="450">
</p>

---

# Tech Stack

| Category | Technology |
|------------|------------|
| Database | SQL Server |
| Data Modeling | Star Schema |
| ETL | Power Query |
| Analytics | DAX |
| Dashboard | Power BI |
| Query Language | SQL |

---

# Skills Demonstrated

- SQL
- SQL Server
- Data Warehousing
- Star Schema Design
- Data Modeling
- ETL
- Power Query
- DAX
- Business Intelligence
- Dashboard Design
- KPI Development
- Customer Analytics
- Sales Analytics
- Product Analytics
- Data Visualization

---

# Repository Structure

```
Retail-Sales-Analytics/
│
├── SQL/
│   ├── Database.sql
│   ├── Tables.sql
│   ├── Data_Load.sql
│   └── Analysis.sql
│
├── Dashboard/
│   └── Retail_Sales_Analytics.pbix
│
├── Dataset/
│
├── Images/
│   ├── sales_overview.png
│   ├── customer_analysis.png
│   ├── product_analysis.png
│   ├── data_model.png
│   └── sql_database.png
│
└── README.md
```

---

# Business Value

This dashboard enables decision-makers to:

- Monitor overall sales performance
- Track revenue across customer segments
- Identify top-performing and underperforming products
- Analyze customer purchasing behavior
- Evaluate sales trends over time
- Support strategic business decisions using interactive dashboards

---

# Future Enhancements

- Sales Forecasting
- Profitability Dashboard
- Inventory Analytics
- Customer Lifetime Value (CLV)
- Market Basket Analysis
- Executive KPI Dashboard

---

# Author

**Ayush Nigam**

Mechanical Engineering Undergraduate | Data Analyst | Business Intelligence Enthusiast

- LinkedIn: *Add your LinkedIn profile*
- GitHub: *Add your GitHub profile*
