# Tata 1mg – Healthcare E-commerce & Business Analytics using PostgreSQL

## 📌 Project Overview

This project focuses on analysing a simulated healthcare e-commerce business case inspired by Tata 1mg using PostgreSQL.
The objective is to analyse customer behaviour, sales performance, product trends, delivery operations, and healthcare services to generate meaningful business insights and support data-driven decision-making.

## 🎯 Business Objectives

- Analyse customer demographics and purchasing behaviour.
- Identify the highest revenue-generating cities and products.
- Evaluate sales trends and revenue performance.
- Understand customer preferences for payment methods and delivery options.
- Compare express and non-express delivery performance.
- Analyse online consultation patterns and performance.
- Identify popular laboratory tests and booking trends.

## 🗂️ Database Structure

The project uses a relational database consisting of the following tables:

Table Name	   Description
Customer	-    Customer details and demographics
Cities	  -    City information and express delivery availability
Product	  -    Product details, categories, and pricing
Orders	  -    Customer order and payment information
Order_Item	-  Individual products purchased in each order
Consultant	-  Online consultation details
Lab_Test	  -  Laboratory test information
Lab_Bookings-  Customer laboratory booking details
Phlebotomists- Phlebotomist information


## 🛠️ Tools & Technologies

- PostgreSQL
- pgAdmin 4

## 📊 Analytical Areas

### 1. Customer Analytics
- Customer distribution by age group and acquisition channel.
- Customer distribution across cities.
- Identification of repeat customers.
- Customer lifetime spending analysis.
- Customer spending segmentation.

### 2. Sales & Revenue Analytics
- Revenue analysis by month and product category.
- Identification of top revenue-generating products.
- Revenue contribution by city.
- Average order value by payment method.
- Month-over-month revenue growth analysis.

### 3. Product & Operational Analytics
- Product sales performance.
- Prescription-required vs non-prescription product analysis.
- Express vs non-express delivery comparison.
- Order status and delivery preference analysis.

### 4. Healthcare Services Analytics
- Consultation preferences by mode.
- Consultation performance by specialty.
- Consultation completion rate analysis.
- Most frequently booked laboratory tests.
- Phlebotomist sample collection performance.

## 💡 SQL Concepts Applied

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions (SUM, COUNT, AVG)
- Joins (INNER JOIN)
- Common Table Expressions (CTEs)
- Window Functions (RANK, DENSE_RANK, LAG)
- CASE WHEN statements
- Date and Time Functions
- Subqueries
- Revenue and Percentage Calculations

## 📈 Key Insights

The project explores business questions such as:

- Which cities contribute the most to overall revenue?
- Which products generate the highest revenue?
- Which customer acquisition channel brings in the most customers?
- How does monthly revenue change over time?
- Do cities offering express delivery generate different order volumes and revenue?
- Which consultation mode has the highest completion rate?
- Which laboratory tests are most frequently booked?


## 📁 Project Structure

```text
Tata-1mg-Healthcare-Ecommerce-Analytics/
│
├── Dataset/
│   ├── Customer.csv
│   ├── Cities.csv
│   ├── Product.csv
│   ├── Orders.csv
│   ├── Order_Item.csv
│   ├── Consultant.csv
│   ├── Lab_Test.csv
│   ├── Lab_Bookings.csv
│   └── Phlebotomists.csv
│
├── SQL_Schema.sql
├── SQL_Analysis_Queries.sql
└── README.md
```

## 🚀 Project Outcome

Through this project, I gained practical experience in relational database analysis, writing complex SQL queries, applying window functions and CTEs, and solving business-oriented analytical problems using PostgreSQL.
This project demonstrates how SQL can be used to transform raw business data into meaningful insights that support business decisions.
