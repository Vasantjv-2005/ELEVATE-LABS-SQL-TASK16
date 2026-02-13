# Task 16 – Sales System Analytics Project

## Overview
This project implements a sales system database using MySQL. 
It models customers, products, orders, and order items. 
The project focuses on analytical queries for business reporting.

---

## Database Tables

1. customers
   Stores customer details such as name, email, and city.

2. products
   Stores product information and price.

3. orders
   Stores customer orders with order dates.

4. order_items
   Stores product-level details for each order.

---

## Business Queries Implemented

1. Top-Selling Products
   Identifies products with the highest quantity sold.

2. Monthly Revenue Trends
   Calculates total revenue per month.

3. Inactive Customers
   Finds customers who never placed an order.

4. High-Value Customers
   Identifies customers who spent the most money.

---

## Performance Optimization

Indexes created:
- idx_orderitems_product
- idx_orders_customer

These indexes improve join performance and analytical query speed.

---

## Business Insights

- Laptop and Headphones are strong-performing products.
- Revenue trends help understand monthly sales growth.
- High-value customers can be targeted for loyalty programs.
- Inactive customers can be re-engaged using marketing campaigns.

---

## Conclusion

This project demonstrates:
- Relational database design
- Foreign key relationships
- Aggregation and analytics
- Query optimization using indexes
- Business reporting from transactional data

Task successfully completed without errors.
