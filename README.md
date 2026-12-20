# Olist E-Commerce Order, Logistics & Seller Analytics Management System

A relational database management project developed using Microsoft SQL Server and the Brazilian E-Commerce Public Dataset by Olist. The project focuses on organizing, managing, and analyzing e-commerce data, including customers, sellers, products, orders, order items, and geographical information.

## 1. Project Overview

The Olist E-Commerce Management System is designed to demonstrate how a real-world e-commerce platform can organize its business data using a relational database.

The project uses SQL Server to create structured tables, establish relationships between entities, insert cleaned dataset records, and retrieve meaningful information through SQL queries.

The database connects customers, orders, products, sellers, and geographical information to support e-commerce data management and analysis.

## 2. Project Objectives

- Design a relational database for an e-commerce business.
- Implement Primary Key and Foreign Key constraints.
- Organize customer, seller, product, and order information.
- Maintain consistency between related datasets.
- Perform SQL queries using INNER JOIN and LEFT JOIN.
- Retrieve customer order and product-selling information.
- Connect geographical information with customer and seller ZIP codes.
- Practice database development using Microsoft SQL Server.
- Collaborate through Git and GitHub.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft SQL Server | Relational Database Management |
| SQL Server Management Studio (SSMS) | Database development and execution |
| SQL | Table creation, data insertion and querying |
| Git | Version control |
| GitHub | Team collaboration and project hosting |
| Olist Dataset | Real-world e-commerce data |

## 4. Dataset Source

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

**Source:** [Kaggle – Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

**License:** CC BY-NC-SA 4.0

The original dataset contains information about Brazilian e-commerce transactions, customers, sellers, products, payments, reviews, and geographical locations.

For this project, a cleaned and related subset was prepared using 750 distinct orders as the main transactional sample.

## 5. Database Structure

The current integrated SQL implementation contains seven tables.

| No. | Table Name | Description |
|---|---|---|
| 1 | customers | Stores customer information |
| 2 | orders | Stores customer order records |
| 3 | order_items | Stores products included in orders |
| 4 | products | Stores product details and categories |
| 5 | sellers | Stores seller information |
| 6 | geolocation | Stores ZIP code-based geographical coordinates |
| 7 | product_category_name_translation | Stores Portuguese-to-English product category translations |

**Note:** Payments and reviews are available in the cleaned dataset files, but they are not included in the current seven-table integrated SQL implementation.

## 6. Entity Relationships

The database uses the following main relationships:

### 6.1 Customers and Orders

- Primary Key: `customers.customer_id`
- Foreign Key: `orders.customer_id`
- Relationship: One-to-Many (1:N)

One customer can place multiple orders, while each order belongs to one customer.

### 6.2 Orders and Order Items

- Primary Key: `orders.order_id`
- Foreign Key: `order_items.order_id`
- Relationship: One-to-Many (1:N)

One order can contain multiple order items.

### 6.3 Products and Order Items

- Primary Key: `products.product_id`
- Foreign Key: `order_items.product_id`
- Relationship: One-to-Many (1:N)

One product can appear in multiple order items.

### 6.4 Sellers and Order Items

- Primary Key: `sellers.seller_id`
- Foreign Key: `order_items.seller_id`
- Relationship: One-to-Many (1:N)

One seller can be associated with multiple order items.

### 6.5 Geolocation and Customers/Sellers

Geolocation is logically connected with customers and sellers through ZIP code prefixes:

- `customers.customer_zip_code_prefix`
- `sellers.seller_zip_code_prefix`
- `geolocation.geolocation_zip_code_prefix`

A ZIP code prefix can have multiple geographical coordinate records. Therefore, the geolocation ZIP code prefix is not used as a unique Primary Key.

These are logical matching relationships rather than direct Foreign Key relationships.

### 6.6 Products and Category Translation

Product categories can be matched with the translation table using:

- `products.product_category_name`
- `product_category_name_translation.product_category_name`

This relationship allows Portuguese product categories to be displayed in English.

## 7. Dataset Cleaning and Preparation

The cleaned dataset was prepared using the following steps:

- Selected 750 distinct orders with valid customer records.
- Included related customer records.
- Included products and sellers referenced by the selected order items.
- Included associated order items.
- Retained relevant geographical records for selected customer and seller ZIP prefixes.
- Preserved all product category translation records.
- Removed exact duplicate rows.
- Trimmed unnecessary leading and trailing whitespace.
- Normalized empty values.
- Preserved IDs and ZIP code prefixes as text to avoid losing leading zeros.
- Maintained relationships between the selected transactional records.

## 8. Cleaned Dataset Record Counts

The current integrated database contains the following records:

| Table | Records |
|---|---:|
| Customers | 750 |
| Orders | 750 |
| Order Items | 859 |
| Products | 721 |
| Sellers | 435 |
| Geolocation | 99,802 |
| Product Category Translation | 71 |
| **Total** | **103,368** |

### Why Does Geolocation Contain 99,802 Records?

Geolocation data has a different structure from order-based transactional tables.

A single ZIP code prefix can have multiple latitude and longitude records. Therefore, restricting geolocation to exactly 750 rows could exclude relevant coordinates.

The project retains relevant geographical records associated with the selected customers and sellers to preserve geographical information for location-based analysis.

The ZIP code prefix is not unique in this table, which is why it is not defined as a Primary Key.

### Why Do Other Tables Have Different Record Counts?

Not every table represents one record per order.

For example:
- One order can contain multiple order items.
- Multiple orders can reference the same product.
- Multiple order items can belong to the same seller.
- Geolocation can contain multiple coordinates for one ZIP code prefix.

Therefore, different record counts are expected in a relational database.

## 9. SQL Implementation

The combined SQL implementation is maintained in:

`Database/OlistDB.sql`

The SQL script includes:

- CREATE TABLE statements.
- Primary Key constraints.
- Foreign Key constraints where applicable.
- INSERT INTO VALUES statements.
- Actual cleaned dataset records.
- Dependency-aware table creation and data insertion order.

The geolocation records are inserted in multiple batches because SQL Server supports a maximum of 1,000 row constructors in a single INSERT statement.

## 10. SQL JOIN Operations

SQL JOIN operations are used to retrieve information from multiple related tables.

The project demonstrates the following important queries:

### 10.1 Customer Order Details

Combines the customers and orders tables to retrieve customer information, order IDs, order status, and purchase timestamps.

### 10.2 Complete Order Product Details

Combines orders, order_items, products, and sellers to identify which products were included in an order, their sellers, and their prices.

### 10.3 Product Category Translation

Uses LEFT JOIN to display English translations of product categories where available.

### 10.4 Customer Geographic Information

Connects customers with geolocation records through ZIP code prefixes to retrieve geographical coordinates.

### 10.5 Seller Geographic Information

Connects sellers with geolocation records through ZIP code prefixes to retrieve seller location information.

These queries demonstrate how SQL JOIN operations can extract meaningful information from a relational database.

## 11. How to Run the Project

### Requirements

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)

### Execution Steps

1. Open SQL Server Management Studio.
2. Connect to your SQL Server instance.
3. Create the database:

```sql
CREATE DATABASE OlistDB;
GO
```

4. Refresh the Databases folder.
5. Open `Database/OlistDB.sql`.
6. Select the `OlistDB` database.
7. Execute the SQL script in its provided order.
8. After successful execution, run the SQL JOIN queries to retrieve information.

**Note:** If the database already exists, do not create it again. Make sure the correct database is selected before executing the SQL script.

## 12. Repository Structure

```text
olist-ecommerce-management-system/
│
├── Database/
│   └── OlistDB.sql
│
├── ScreenShots/
│   └── Database and SQL execution screenshots
│
├── data/
│   ├── Original Dataset/
│   │   └── Original Olist CSV files
│   │
│   └── Cleaned Dataset/
│       └── Cleaned and related CSV files
│
└── README.md
```

### Folder Description

| Folder/File | Description |
|---|---|
| Database/ | Contains the combined SQL database implementation. |
| ScreenShots/ | Contains screenshots of database creation, SQL execution, tables, and query results. |
| data/ | Contains original and cleaned Olist datasets. |
| README.md | Contains project overview, database structure, relationships, dataset details, and team contributions. |

## 13. Team Contributions

This project was developed collaboratively, with team members responsible for different parts of database implementation and documentation.

| Team Member | Contribution |
|---|---|
| Saad | Geolocation and Product Category Translation tables, data preparation, and insertion of records. |
| Ali Ahmed | Customers, Sellers, and Products tables, including data preparation and insertion. |
| Ali Hussain | Orders and Order Items tables, including table creation and data insertion. |
| Meelad Habib | Preparation and compilation of the complete project report, including project documentation, database explanations, and report formatting. |

### Team Collaboration

Git and GitHub were used to manage project files, maintain individual branches, and integrate contributions into the main branch.

## 14. Project Screenshots

The `ScreenShots/` folder contains visual evidence of the project implementation, including:

- Database creation in SQL Server.
- Table creation and data insertion.
- Database tables and their records.
- SQL JOIN query execution.
- Query results displayed in SSMS.

These screenshots provide evidence of the implemented database and its functionality.

## 15. Learning Outcomes

Through this project, the team gained practical experience in:

- Relational database design.
- SQL Server table creation and data insertion.
- Primary Key and Foreign Key constraints.
- One-to-Many relationships.
- Data cleaning and relational consistency.
- INNER JOIN and LEFT JOIN operations.
- Handling large datasets in SQL Server.
- GitHub collaboration and version control.
- Technical documentation and project reporting.

## 16. Project Links

- **GitHub Repository:** https://github.com/saadbuildweb/olist-ecommerce-management-system
- **GitDiagram:** https://gitdiagram.com/saadbuildweb/olist-ecommerce-management-system

## 17. Conclusion

The Olist E-Commerce Order, Logistics & Seller Analytics Management System demonstrates the practical implementation of a relational database using real-world e-commerce data.

The project organizes customer, order, product, seller, and geographical information into structured SQL Server tables. Through relational constraints and SQL JOIN operations, the system demonstrates how multiple datasets can be connected to retrieve meaningful business information.

It provides practical experience in database design, data preparation, SQL implementation, team collaboration, and technical documentation.