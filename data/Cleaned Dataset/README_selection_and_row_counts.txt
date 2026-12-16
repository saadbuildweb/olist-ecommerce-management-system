OLIST CLEANED DATASET — CONSISTENT 750-ORDER SAMPLE
==================================================

Source: Original Olist Brazilian E-Commerce dataset supplied by the user.
Selection rule:
- The first 750 distinct orders in source-file order that have a matching customer.
- All matching customer rows for those orders.
- All order-item, payment, and review rows linked to those 750 order IDs.
- Products and sellers referenced by retained order items.
- Geolocation coordinate rows for ZIP prefixes used by the selected customers and sellers.
- All product-category translation rows are retained (this is a reference table, not a 750-row sample).

Cleaning:
- Trimmed leading/trailing whitespace in text fields.
- Converted empty strings to blank/null values.
- Removed exact duplicate rows from source files.
- Kept identifiers as text to preserve leading zeros.
- Removed order-item rows if their referenced product or seller record was absent.
- No fabricated records were added.

Important:
- Only the orders table is exactly 750 rows.
- Related tables naturally have different row counts because one order can have multiple items/payments/reviews.
- Geolocation is not unique by ZIP prefix; multiple coordinate records for one ZIP are preserved.
- Category translations are not sampled; all source rows are retained.
- All team members should use this exact ZIP and must not independently choose a different 750-order sample.

Row counts:
- olist_orders_750.csv: 750
- olist_customers_sample.csv: 750
- olist_order_items_sample.csv: 859
- olist_order_payments_sample.csv: 780
- olist_order_reviews_sample.csv: 747
- olist_products_sample.csv: 721
- olist_sellers_sample.csv: 435
- olist_geolocation_relevant.csv: 99,802
- product_category_name_translation.csv: 71