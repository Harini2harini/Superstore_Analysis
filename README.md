# Superstore Sales Analysis - SQL Project

## Overview
This project analyzes the Superstore Sales dataset using MySQL.
It covers sales, customer, profit, and time-based analysis.

## Tool Used
- MySQL 9.5

## Dataset
- Source: Kaggle - Superstore Sales Dataset
- Records: 9,994 rows
- Columns: Order ID, Customer, Region, Category, Sales, Profit, etc.

## Project Structure
superstore_analysis.sql - All SQL queries organized by section

## Sections Covered

### Section 1: Basic Exploration
- Total orders and customers
- Row count by region and category

### Section 2: Sales Analysis
- Total sales by region
- Total sales by category
- Top 10 products by sales

### Section 3: Customer Analysis
- Top 10 customers by sales
- Sales by segment
- Average order value by segment

### Section 4: Profit Analysis
- Most profitable category
- Top 10 states by profit
- Loss-making products
- Profit margin by category

### Section 5: Time Analysis
- Sales by year
- Sales by month
- Best month each year
- Year over year growth

## Key Insights
- West region has the highest sales at $725K
- Technology is the most profitable category at $145K
- Furniture has a very low profit margin of only 2.49%
- November, September and December are consistently the strongest months
- Sales grew from $484K in 2014 to $733K in 2017

## Skills Demonstrated
- SELECT, WHERE, ORDER BY, LIMIT
- GROUP BY, HAVING
- Aggregate functions: SUM, AVG, COUNT, ROUND
- Date functions: YEAR(), MONTH(), STR_TO_DATE()
- Window functions: LAG()