Electronics Online Store Database

This is a university assignment for a database course. The project is a relational database for an electronics online store, written for Oracle Database.

About the project

The database stores everything a small online store needs: customers, product categories, products, orders, the items inside each order, and payments. It is made of 6 tables: customers, categories, products, orders, order_items and payments.

The tables are connected with foreign keys. Each product belongs to one category, each order belongs to one customer, and each order can contain many products. The order_items table links orders and products. One order can also have several payments. If an order is deleted, its items are deleted automatically.

The data is protected by constraints. For example, prices and quantities must be greater than zero, stock cannot be negative, an email address can be used only once, an order status must be one of NEW, PAID, SHIPPED, DELIVERED or CANCELLED, a payment method must be CARD, SBP or CASH, and the delivery date cannot be earlier than the order date. The order_items table also stores the price at the time of purchase, so old orders do not change when a product price changes.

Files

schema.sql creates all tables with their constraints and inserts sample data: 2 categories, 2 customers, 2 products, 2 orders and 1 payment.

diagram.dbml is the description of the same schema in DBML. It can be pasted into dbdiagram.io to get an ER diagram.

How to run

Open schema.sql in an Oracle client such as SQL Developer, SQL*Plus or DBeaver, and run the whole script on an empty schema. The sample data assumes that the tables are empty, so if you want to run the script again, drop the tables first.
# SQL_homework
niversity database &amp; SQL homework assignments (Oracle SQL, DBML, ER diagrams).
