# olist-ecommerce-management-system
A relational database system for managing e-commerce orders, payments, deliveries, customer reviews, and seller performance analytics using SQL.
## Saad's Contribution – Geolocation & Product Category Translation

Saad was responsible for preparing and inserting data into two database tables:

### 1. Geolocation Table

**Total Records Inserted: 99,802**

The geolocation table contains ZIP code prefixes along with their corresponding latitude, longitude, city, and state information.

The reason for inserting approximately 100,000 records instead of limiting the table to 750 rows is that geolocation data has a different structure from order-based tables.

- A single ZIP code prefix can have multiple geographical coordinate records.
- The 750 selected orders are linked to customers and sellers from different geographical areas.
- All relevant geolocation records for the ZIP codes associated with those selected customers and sellers were retained.
- Multiple coordinates belonging to the same ZIP code were preserved instead of removing them.
- This helps maintain geographical information and supports location-based analysis.

**Why were all 99,802 records necessary?**

Selecting only 750 geolocation rows could exclude important coordinates associated with the customers and sellers in the selected orders. Therefore, relevant geographical records were retained to preserve data completeness.

The ZIP code prefix was not defined as a Primary Key because multiple records can share the same ZIP code.

### 2. Product Category Name Translation Table

**Total Records Inserted: 71**

This table stores product category names in Portuguese and their corresponding English translations.

All 71 original translation records were retained because this is a reference table rather than an order-based transactional table.

It helps make product categories easier to understand and supports category-based analysis.

### Implementation

- Created both tables according to the shared database schema.
- Prepared SQL INSERT statements using the cleaned dataset.
- Inserted 99,802 geolocation records in batches.
- Inserted all 71 product category translation records.
- Preserved repeated ZIP code prefixes and geographical coordinates.

### Summary

| Table | Records Inserted |
|---|---:|
| Geolocation | 99,802 |
| Product Category Translation | 71 |
| **Total** | **99,873** |

The larger geolocation record count is intentional. It preserves the relevant geographical information required by the project rather than forcing every table to contain exactly 750 records.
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
│   ├── schema_reference.sql
│   └── 03_orders_items.sql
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

## Orders and Order Items

`Database/03_orders_items.sql` creates the Orders and Order Items tables when they are not already present, then loads the cleaned sample of 750 orders and 859 order items. Run `schema_reference.sql` first, and load the referenced customer, product, and seller records before running this script so its foreign keys can be enforced. The script also includes queries for order status, monthly item sales, seller sales, and delivery performance.
