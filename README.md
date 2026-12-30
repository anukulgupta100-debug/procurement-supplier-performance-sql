# Procurement & Supplier Performance Analysis using SQL

A practical Operations and Supply Chain Analytics project using MySQL to analyse procurement expenditure, supplier delivery performance and purchase order delays.

## Project Overview

This project uses a simulated manufacturing procurement dataset containing 8 suppliers and 30 purchase orders.

The objective is to evaluate supplier performance, identify delivery delays and analyse purchasing expenditure using SQL.

## Tools Used

- MySQL 8.0
- MySQL Workbench
- SQL

## Database Structure

Two relational tables were created:

**1. Suppliers**
- Supplier ID
- Supplier Name
- City
- Contact Person
- Payment Terms

**2. Purchase Orders**
- Purchase Order ID
- Supplier ID
- Product Name
- Quantity
- Unit Price
- Order Date
- Expected Delivery Date
- Actual Delivery Date

The tables are connected using a foreign key relationship.

## SQL Concepts Applied

- CREATE DATABASE and CREATE TABLE
- Primary and Foreign Keys
- INSERT INTO and SELECT
- WHERE and ORDER BY
- GROUP BY and aggregate functions
- INNER JOIN
- CASE WHEN
- DATEDIFF
- SUM, COUNT, AVG and ROUND

## Key Analysis

1. Supplier-wise procurement expenditure
2. Identification of delayed purchase orders
3. Supplier on-time delivery percentage
4. Average supplier delivery delay
5. Supplier performance classification
6. Product-wise procurement expenditure
7. Overall procurement KPIs

## Key Findings

| KPI | Result |
|---|---:|
| Total Purchase Orders | 30 |
| Total Procurement Spending | ₹32,70,500 |
| Delayed Orders | 15 |
| On-Time Delivery | 50% |
| Suppliers Analysed | 8 |

- Classic Metals recorded the highest procurement spending at ₹5,74,000.
- Four suppliers recorded 100% on-time delivery.
- Four suppliers recorded 0% on-time delivery.
- Electric Motor recorded the highest product-wise procurement expenditure at ₹4,00,000.

## Business Recommendations

- Monitor supplier delivery performance regularly.
- Review suppliers with repeated delivery delays.
- Consider delivery reliability alongside procurement expenditure when evaluating suppliers.
- Monitor high-value products to support procurement planning.

## Project Limitations

The dataset is simulated and contains illustrative supplier and purchase order records. Findings do not represent actual company performance.

## Repository Structure

- `SQL_Scripts/` – SQL queries and database creation scripts.
- `Documentation/` – Project report.
- `Screenshots/` – SQL result screenshots.

## Conclusion

This project demonstrates the use of relational database design and SQL-based analytics to evaluate procurement expenditure, supplier delivery reliability and purchasing patterns.

**Project Type:** Self-Learning Portfolio Project  
**Domain:** Procurement, Supplier Management and Operations Analytics
