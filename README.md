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