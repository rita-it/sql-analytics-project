# Project Overview

This project simulates an e-commerce business and analyzes customer purchasing behavior using SQL.  
The goal is to extract meaningful business insights such as customer value, revenue trends, and retention.

---

## Dashboard
![Dashboard](image/dashboard.png)

---

## Database Schema

The database is designed using a star schema:

- customers  
- orders  
- order_items (fact table)  
- products  

---

## Relationships

- customers → orders (1:N)  
- orders → order_items (1:N)  
- products → order_items (1:N)  

---

## Star Schema
![StarSchema](image/er_diagram_StarSchema.png)

---

## Data Pipeline (ETL)

Data is processed using Python:

- **Extract:** Load raw CSV dataset  
- **Transform:**  
  - Remove null customer IDs  
  - Filter invalid transactions (negative quantity, price)  
  - Convert data types (e.g. datetime)  
- **Load:** Data is loaded into PostgreSQL using SQLAlchemy  

---

## Key SQL Analysis

1. Monthly Revenue  
2. Revenue by Country  
3. Top Products  

---

## Tech Stack

- PostgreSQL  
- SQL (JOIN, GROUP BY, WINDOW FUNCTIONS)  
- Python (pandas, SQLAlchemy)  
- pgAdmin4  

---

## Data Cleaning Notes

Outliers were detected in the dataset (e.g., extremely high quantities up to 80,995).  
These were treated as anomalies and filtered (quantity <= 1000) to ensure realistic business analysis.