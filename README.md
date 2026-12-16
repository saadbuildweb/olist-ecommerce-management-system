# Olist E-Commerce Order, Logistics & Seller Analytics Management System

## Project Overview
This project is a Database Systems Lab project based on the Brazilian E-Commerce Public Dataset by Olist. It focuses on managing and analyzing e-commerce data, including customers, sellers, products, orders, payments, reviews, and geographical information.

**Database Management System:** Microsoft SQL Server

## Dataset Source
The original dataset is obtained from Kaggle:

[ Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

**License:** CC BY-NC-SA 4.0

## Repository Structure

```text
Olist Ecom/
│
├── data/
│   ├── Original Dataset/
│   │   └── Original Olist CSV files
│   │
│   └── Cleaned Dataset/
│       ├── olist_orders_750.csv
│       ├── olist_customers_sample.csv
│       ├── olist_order_items_sample.csv
│       ├── olist_order_payments_sample.csv
│       ├── olist_order_reviews_sample.csv
│       ├── olist_products_sample.csv
│       ├── olist_sellers_sample.csv
│       ├── olist_geolocation_relevant.csv
│       └── product_category_name_translation.csv
│
├── Database/
│   └── schema_reference.sql
│
├── Documentation/
│
└── README.md
```

## Data Cleaning and Selection

The cleaned dataset was prepared using the following rules:

- Selected 750 distinct orders with valid customer records.
- Included all related order items, payments, and reviews for the selected orders.
- Included only the products and sellers referenced by the selected order items.
- Retained relevant geolocation records for the selected customers and sellers.
- Preserved all product category translation records.
- Removed exact duplicate rows.
- Trimmed unnecessary leading and trailing whitespace.
- Converted empty values into null values.
- Preserved IDs and ZIP codes as text to avoid losing leading zeros.
- Maintained relationships between the related tables.

**Note:** Only the orders table contains exactly 750 records. Other tables have different row counts because their relationships are one-to-many.

## Cleaned Dataset Row Counts

| Table | Records |
|---|---:|
| Orders | 750 |
| Customers | 750 |
| Order Items | 859 |
| Payments | 780 |
| Reviews | 747 |
| Products | 721 |
| Sellers | 435 |
| Geolocation | 99,802 |
| Category Translation | 71 |

## Database Tables

The project contains the following nine main tables:

1. Customers
2. Sellers
3. Products
4. Orders
5. Order Items
6. Order Payments
7. Order Reviews
8. Geolocation
9. Product Category Name Translation

## Team Collaboration

This project is developed collaboratively using Git and GitHub. Team members work on separate branches and submit Pull Requests for integration into the main branch.

## Project Purpose

The main objective is to design and implement a relational database that maintains data consistency, establishes relationships between entities, and supports meaningful e-commerce queries and seller performance analysis.