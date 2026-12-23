# 🏍️ Bike Store Management and Sales Analysis Using MySQL

**Project Level:** Beginner to Intermediate  
**Project Status:** Completed  
**Database:** BikeStore  
**SQL Language:** MySQL 8.0+  
**Domain:** Retail, Sales & Inventory Analytics

---

## 📌 Project Overview

The **Bike Store Management and Sales Analysis** project focuses on analyzing retail business operations using MySQL. It uses a relational database containing nine interconnected tables related to brands, categories, stores, customers, staff, products, stocks, orders, and order items.

The project demonstrates practical SQL skills to analyze sales performance, customer purchasing behaviour, product performance, staff operations, and inventory management.

## 🎯 Project Objectives

- Design a relational database with nine interconnected tables.
- Import and manage datasets using MySQL.
- Analyze total orders and store-wise sales performance.
- Identify popular products, brands, and categories.
- Analyze customer purchasing behaviour.
- Evaluate staff and store performance.
- Monitor product stock availability.
- Generate meaningful business insights using SQL.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL 8.0+ | Database Management |
| SQL | Data Extraction and Analysis |
| MySQL Workbench | SQL Development |
| CSV | Dataset Storage |
| GitHub | Project Documentation |

## 📚 SQL Concepts Covered

- Database and Table Creation
- Primary Keys and Foreign Keys
- SELECT, WHERE, ORDER BY, LIMIT
- DISTINCT and Filtering Operators
- INNER JOIN and LEFT JOIN
- GROUP BY and HAVING
- Aggregate Functions
- Subqueries
- Common Table Expressions (CTEs)
- CASE Statements
- Views
- Stored Procedures
- Date Functions
- Data Import and Validation

---

## 🗄️ Database Design

**Database Name:** `bikestore`

The database consists of nine tables.

| Table Name | Description |
|---|---|
| brands | Bike brand information |
| categories | Product category information |
| stores | Store details and locations |
| customers | Customer information |
| staffs | Employee and manager details |
| products | Product details and prices |
| stocks | Store-wise inventory information |
| orders | Customer order information |
| order_items | Products and quantities in each order |

### Entity Relationship Diagram (ER Diagram)

The following ER diagram illustrates the database structure and relationships between all nine tables.

## 🗺️ Entity Relationship Diagram

![Bike Store ER Diagram](https://raw.githubusercontent.com/vedavedyaram/Bike-Store-Management-and-Sales-Analysis/main/images/bike-store-ER.png)

### Database Relationships

- Brands → Products
- Categories → Products
- Stores → Stocks
- Products → Stocks
- Customers → Orders
- Stores → Orders
- Staffs → Orders
- Orders → Order Items
- Products → Order Items
- Stores → Staffs
- Staffs → Staffs (Manager Relationship)

---

## 📂 Project Structure

```text
Bike-Store-Management-and-Sales-Analysis/
│
├── README.md
│
├── database/
│   └── Bike Store Management and Sales Analysis Using MySQL.sql
│
├── data/
│   ├── brands.csv
│   ├── categories.csv
│   ├── customers.csv
│   ├── order_items.csv
│   ├── orders.csv
│   ├── products.csv
│   ├── staffs.csv
│   ├── stocks.csv
│   └── stores.csv
│
└── images/
    └── bike-store-ER.png
```

---

## ⚙️ Database Setup

### Step 1: Create Database

```sql
CREATE DATABASE bikestore;

USE bikestore;
```

### Step 2: Create Tables

```sql
CREATE TABLE brands (
    brand_id INT PRIMARY KEY,
    brand_name VARCHAR(100)
);

CREATE TABLE categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE stores (
    store_id INT PRIMARY KEY,
    store_name VARCHAR(100),
    phone VARCHAR(25),
    email VARCHAR(100),
    street VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(15)
);

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    phone VARCHAR(25),
    email VARCHAR(100),
    street VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    zip_code VARCHAR(15)
);

CREATE TABLE staffs (
    staff_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100),
    phone VARCHAR(25),
    active INT,
    store_id INT,
    manager_id INT,
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (manager_id) REFERENCES staffs(staff_id)
);

CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(255),
    brand_id INT,
    category_id INT,
    model_year INT,
    list_price DECIMAL(10,2),
    FOREIGN KEY (brand_id) REFERENCES brands(brand_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE stocks (
    store_id INT,
    product_id INT,
    quantity INT,
    PRIMARY KEY (store_id, product_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_status INT,
    order_date DATE,
    required_date DATE,
    shipped_date DATE,
    store_id INT,
    staff_id INT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (store_id) REFERENCES stores(store_id),
    FOREIGN KEY (staff_id) REFERENCES staffs(staff_id)
);

CREATE TABLE order_items (
    order_id INT,
    item_id INT,
    product_id INT,
    quantity INT,
    list_price DECIMAL(10,2),
    discount DECIMAL(5,2),
    PRIMARY KEY (order_id, item_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);
```

### Step 3: Import CSV Files

Import all nine CSV datasets into their respective tables using MySQL Workbench Table Data Import Wizard.

Recommended import order:

1. brands
2. categories
3. stores
4. customers
5. staffs
6. products
7. stocks
8. orders
9. order_items

### Step 4: Verify Imported Data

```sql
SHOW TABLES;

SELECT * FROM brands;
SELECT * FROM categories;
SELECT * FROM stores;
SELECT * FROM customers;
SELECT * FROM staffs;
SELECT * FROM products;
SELECT * FROM stocks;
SELECT * FROM orders;
SELECT * FROM order_items;
```

---

## 📊 Business Questions & SQL Analysis

### 1. Sales Analysis

**Q1. Find the total number of orders.**

```sql
SELECT COUNT(*) AS Total_Orders
FROM orders;
```

**Q2. Calculate total revenue from order items.**

Assuming discount is stored as a decimal fraction:

```sql
SELECT
    ROUND(
        SUM(quantity * list_price * (1 - discount)),
        2
    ) AS Total_Revenue
FROM order_items;
```

If discount is stored as a whole percentage, use `(1 - discount / 100)` instead.

**Q3. Find the total orders placed in each store.**

```sql
SELECT
    store_id,
    COUNT(*) AS Total_Orders
FROM orders
GROUP BY store_id
ORDER BY Total_Orders DESC;
```

**Q4. Find the year with the highest number of orders.**

```sql
SELECT
    YEAR(order_date) AS Order_Year,
    COUNT(*) AS Total_Orders
FROM orders
GROUP BY YEAR(order_date)
ORDER BY Total_Orders DESC;
```

### 2. Product and Brand Analysis

**Q5. Find the total number of products.**

```sql
SELECT COUNT(*) AS Total_Products
FROM products;
```

**Q6. Find the brands with the highest number of products.**

```sql
SELECT
    b.brand_name,
    COUNT(p.product_id) AS Total_Products
FROM brands b
JOIN products p
ON b.brand_id = p.brand_id
GROUP BY b.brand_id, b.brand_name
ORDER BY Total_Products DESC;
```

**Q7. Find the category with the highest number of products.**

```sql
SELECT
    c.category_name,
    COUNT(p.product_id) AS Total_Products
FROM categories c
JOIN products p
ON c.category_id = p.category_id
GROUP BY c.category_id, c.category_name
ORDER BY Total_Products DESC;
```

**Q8. Calculate average product price for each brand.**

```sql
SELECT
    b.brand_name,
    ROUND(AVG(p.list_price), 2) AS Average_Price
FROM brands b
JOIN products p
ON b.brand_id = p.brand_id
GROUP BY b.brand_id, b.brand_name
ORDER BY Average_Price DESC;
```

**Q9. Find products priced above the average price.**

```sql
SELECT
    product_name,
    list_price
FROM products
WHERE list_price > (
    SELECT AVG(list_price)
    FROM products
)
ORDER BY list_price DESC;
```

### 3. Customer Analysis

**Q10. Find the total number of customers.**

```sql
SELECT COUNT(*) AS Total_Customers
FROM customers;
```

**Q11. Find the cities with the highest number of customers.**

```sql
SELECT
    city,
    COUNT(*) AS Total_Customers
FROM customers
GROUP BY city
ORDER BY Total_Customers DESC;
```

**Q12. Find the top 10 customers based on total orders.**

```sql
SELECT
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS Customer_Name,
    COUNT(o.order_id) AS Total_Orders
FROM customers c
JOIN orders o
ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY Total_Orders DESC
LIMIT 10;
```

### 4. Store and Staff Analysis

**Q13. Find the total number of stores.**

```sql
SELECT COUNT(*) AS Total_Stores
FROM stores;
```

**Q14. Find the store with the highest number of orders.**

```sql
SELECT
    s.store_name,
    COUNT(o.order_id) AS Total_Orders
FROM stores s
JOIN orders o
ON s.store_id = o.store_id
GROUP BY s.store_id, s.store_name
ORDER BY Total_Orders DESC;
```

**Q15. Find the number of employees in each store.**

```sql
SELECT
    s.store_name,
    COUNT(st.staff_id) AS Total_Staff
FROM stores s
LEFT JOIN staffs st
ON s.store_id = st.store_id
GROUP BY s.store_id, s.store_name;
```

**Q16. Find staff members who have not processed any orders.**

```sql
SELECT
    st.staff_id,
    st.first_name,
    st.last_name
FROM staffs st
LEFT JOIN orders o
ON st.staff_id = o.staff_id
WHERE o.order_id IS NULL;
```

### 5. Inventory Analysis

**Q17. Calculate total stock quantity across all stores.**

```sql
SELECT
    SUM(quantity) AS Total_Stock
FROM stocks;
```

**Q18. Find products with the highest stock quantity.**

```sql
SELECT
    p.product_name,
    SUM(s.quantity) AS Total_Stock
FROM products p
JOIN stocks s
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name
ORDER BY Total_Stock DESC;
```

**Q19. Find products that are out of stock.**

```sql
SELECT
    s.store_id,
    p.product_name,
    s.quantity
FROM stocks s
JOIN products p
ON s.product_id = p.product_id
WHERE s.quantity = 0;
```

**Q20. Find products that have never been ordered.**

```sql
SELECT
    p.product_id,
    p.product_name
FROM products p
LEFT JOIN order_items oi
ON p.product_id = oi.product_id
WHERE oi.product_id IS NULL;
```

**Q21. Categorize products based on stock quantity using CASE.**

```sql
SELECT
    p.product_name,
    SUM(s.quantity) AS Total_Stock,
    CASE
        WHEN SUM(s.quantity) = 0 THEN 'Out of Stock'
        WHEN SUM(s.quantity) <= 10 THEN 'Low Stock'
        WHEN SUM(s.quantity) <= 50 THEN 'Medium Stock'
        ELSE 'High Stock'
    END AS Stock_Status
FROM products p
JOIN stocks s
ON p.product_id = s.product_id
GROUP BY p.product_id, p.product_name;
```

**Q22. Create a VIEW for average brand prices.**

```sql
CREATE OR REPLACE VIEW Brand_Average AS
SELECT
    b.brand_name,
    ROUND(AVG(p.list_price), 2) AS Average_Price
FROM brands b
JOIN products p
ON b.brand_id = p.brand_id
GROUP BY b.brand_id, b.brand_name;
```

Display the view:

```sql
SELECT *
FROM Brand_Average;
```

---

## 💡 Key Business Insights

The analysis focuses on five major business areas.

| Business Area | Insights |
|---|---|
| Sales Performance | Order volumes and yearly order trends |
| Product Analysis | Popular products, brands and categories |
| Customer Analysis | Customer locations and purchasing patterns |
| Staff Analysis | Employee distribution and order processing |
| Inventory Analysis | Stock availability and out-of-stock products |

Actual numerical findings should be added after executing the queries against the imported datasets.

---

## 🚀 Future Improvements

- Build an interactive Bike Store Analytics Dashboard using Power BI.
- Analyze monthly and yearly sales trends.
- Identify top-performing products and brands.
- Perform customer segmentation.
- Create inventory monitoring dashboards.
- Integrate Python for advanced data analysis.

---

## 👨‍💻 About the Author

**Mundru Veda Vedya Ram**  
**B.Tech Graduate | Aspiring Data Analyst**

I am passionate about Data Analytics, SQL, Python, and Business Intelligence. I enjoy working with real-world datasets, analyzing business performance, developing dashboards, and generating meaningful insights to support data-driven decisions.

### Connect With Me

- **LinkedIn:** https://www.linkedin.com/in/mvvram/
- **GitHub:** https://github.com/vedavedyaram

---

## ⭐ Support & Feedback

If you find this project useful:

- ⭐ Star this repository.
- 🍴 Fork the repository.
- 💬 Share your feedback and suggestions.
- 🤝 Connect with me for collaboration.

---

**Turning Data into Insights. Building Skills Through Real-World Projects.**

**Created by Mundru Veda Vedya Ram | MySQL | SQL | Data Analytics | Business Intelligence**
