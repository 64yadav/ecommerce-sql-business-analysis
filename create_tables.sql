CREATE DATABASE ecommerce_analysis;
USE ecommerce_analysis;

CREATE TABLE customers (
 customer_id INT PRIMARY KEY, customer_name VARCHAR(100) NOT NULL,
 gender VARCHAR(10), city VARCHAR(60), signup_date DATE
);
CREATE TABLE products (
 product_id INT PRIMARY KEY, product_name VARCHAR(100) NOT NULL,
 category VARCHAR(60), price DECIMAL(10,2)
);
CREATE TABLE orders (
 order_id INT PRIMARY KEY, customer_id INT NOT NULL, order_date DATE,
 order_status VARCHAR(20), payment_mode VARCHAR(30),
 FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
CREATE TABLE order_details (
 order_detail_id INT PRIMARY KEY, order_id INT NOT NULL, product_id INT NOT NULL,
 quantity INT, discount DECIMAL(5,2),
 FOREIGN KEY (order_id) REFERENCES orders(order_id),
 FOREIGN KEY (product_id) REFERENCES products(product_id)
);
