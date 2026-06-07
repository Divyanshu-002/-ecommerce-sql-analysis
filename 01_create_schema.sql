-- ============================================================
--  SNAPDEAL E-COMMERCE DATABASE
--  Project: Sales & Seller Performance Analysis
--  Author  : Divyanshu
--  Tool    : MySQL Workbench
-- ============================================================

CREATE DATABASE IF NOT EXISTS snapdeal_db;
USE snapdeal_db;

-- ─────────────────────────────────────────────
--  TABLE 1 : customers
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS customers (
    customer_id  INT          PRIMARY KEY AUTO_INCREMENT,
    name         VARCHAR(100) NOT NULL,
    email        VARCHAR(100) UNIQUE,
    city         VARCHAR(50),
    joined_date  DATE
);

-- ─────────────────────────────────────────────
--  TABLE 2 : sellers
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS sellers (
    seller_id    INT          PRIMARY KEY AUTO_INCREMENT,
    seller_name  VARCHAR(100) NOT NULL,
    rating       DECIMAL(3,1),
    city         VARCHAR(50),
    joined_date  DATE
);

-- ─────────────────────────────────────────────
--  TABLE 3 : products
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS products (
    product_id   INT           PRIMARY KEY AUTO_INCREMENT,
    name         VARCHAR(150)  NOT NULL,
    category     VARCHAR(50),
    price        DECIMAL(10,2),
    seller_id    INT,
    FOREIGN KEY (seller_id) REFERENCES sellers(seller_id)
);

-- ─────────────────────────────────────────────
--  TABLE 4 : orders
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS orders (
    order_id      INT           PRIMARY KEY AUTO_INCREMENT,
    customer_id   INT,
    order_date    DATE,
    status        VARCHAR(20),   -- delivered / returned / cancelled
    total_amount  DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

-- ─────────────────────────────────────────────
--  TABLE 5 : order_items
-- ─────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS order_items (
    item_id     INT  PRIMARY KEY AUTO_INCREMENT,
    order_id    INT,
    product_id  INT,
    quantity    INT,
    unit_price  DECIMAL(10,2),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
