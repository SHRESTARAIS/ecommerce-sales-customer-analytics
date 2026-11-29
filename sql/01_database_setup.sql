-- Project: E-Commerce Sales & Customer Analytics
-- Step 1.2: Database Creation

CREATE DATABASE IF NOT EXISTS olist_ecommerce
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE olist_ecommerce;

-- Verify the selected database
SELECT DATABASE();

-- Check existing tables
SHOW TABLES;