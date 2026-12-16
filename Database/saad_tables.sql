
-- OLIST E-COMMERCE MANAGEMENT SYSTEM
-- Saad's Assigned Tables
-- Based on Original Kaggle Dataset

-- 1. GEOLOCATION TABLE

CREATE TABLE geolocation (
    geolocation_zip_code_prefix CHAR(5) NOT NULL,
    geolocation_lat FLOAT,
    geolocation_lng FLOAT,
    geolocation_city NVARCHAR(100),
    geolocation_state CHAR(2)
);

-- 2. PRODUCT CATEGORY TRANSLATION TABLE

CREATE TABLE product_category_name_translation (
    product_category_name VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(100)
);
