create database bikestore;
use bikestore;
---------------------------------------------------------------------------------------------------
#   Table 1: Brands       #
create table brands (
    brand_id int primary key,
    brand_name varchar(100));
---------------------------------------------------------------------------------------------------
#    Table 2: Categories   #
create table categories (
    category_id int primary key,
    category_name varchar(100));
----------------------------------------------------------------------------------------------------
#    Table 3: Stores       #
create table stores (
    store_id int primary key, 
    store_name varchar(100),
    phone varchar(25),
    email varchar(100),
    street varchar(255),
    city varchar(100),
    state varchar(50),
    zip_code varchar(15));
----------------------------------------------------------------------------------------------------    
#      Table 4: Customers     3
create table customers (
    customer_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    phone varchar(25),
    email varchar(100),
    street varchar(255),
    city varchar(100),
    state varchar(50),
    zip_code varchar(15));
----------------------------------------------------------------------------------------------------
#    Table 5: Staffs    #
create table staffs (
    staff_id int primary key,
    first_name varchar(50),
    last_name varchar(50),
    email varchar(100),
    phone varchar(25),
    active int,
    store_id int,
    manager_id int,
    foreign key (store_id) references stores(store_id),
    foreign key (manager_id) references staffs(staff_id));
-----------------------------------------------------------------------------------------------------------------
#   Table 6: Products      #
create table products (
    product_id int primary key,
    product_name varchar(255),
    brand_id int,
    category_id int,
    model_year int,
    list_price decimal(10,2),
    foreign key (brand_id) references brands(brand_id),
    foreign key (category_id) references categories(category_id));
----------------------------------------------------------------------------------------------------------------------    
#    Table 7: Stocks      #
create table stocks (
    store_id int,
    product_id int,
    quantity int,
    primary key (store_id, product_id),
    foreign key (store_id) references stores(store_id),
    foreign key (product_id) references products(product_id));
----------------------------------------------------------------------------------------------------------------------- 
#        Table 8: Orders     #
create table orders (
    order_id int primary key,
    customer_id int,
    order_status int,
    order_date date,
    required_date date,
    shipped_date date,
    store_id int,
    staff_id int,
    foreign key (customer_id) references customers(customer_id),
    foreign key (store_id) references stores(store_id),
    foreign key (staff_id) references staffs(staff_id));
---------------------------------------------------------------------------------------------------------------------
#       Table 9: order_items           #
create table order_items (
    order_id int,
    item_id int,
    product_id int,
    quantity int,
    list_price decimal(10,2),
    discount decimal(5,2),
    primary key (order_id, item_id),
    foreign key (order_id) references orders(order_id),
    foreign key (product_id) references products(product_id));

# Importing the data by using import wizard and local infile  and checking  the data wheather the data was import or not by using 'select' command  # 
select * from brands;
select * from stores;
select * from staffs;
select * from categories;

# importing the data by using load file # 
set global local_infile = 1;
show global variables like 'local_infile';
    
load data local infile "C:/Users/mundr/Downloads/customers.csv"
into table customers
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(customer_id, first_name, last_name, phone, email,
 street, city, state, zip_code);
 
select * from customers;
---------------------------------------------------------------------------------------------------------------------------------    

load data local infile "C:/Users/mundr/Downloads/products.csv"
into table products
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(product_id, product_name, brand_id, category_id, model_year, list_price);

select * from products;

------------------------------------------------------------------------------------------------------------------------------------------------

load data local infile "C:/Users/mundr/Downloads/stocks.csv"
into table stocks
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(store_id, product_id, quantity);

select * from stocks;

-------------------------------------------------------------------------------------------------------------------------------------------

load data local infile "C:/Users/mundr/Downloads/orders.csv"
into table orders
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(order_id, customer_id, order_status, order_date,
 required_date, shipped_date, store_id, staff_id);
 
 select * from orders;
 
 ------------------------------------------------------------------------------------------------------------------------
 
 load data local infile "C:/Users/mundr/Downloads/order_items.csv"
into table order_items
fields terminated by ','
enclosed by '"'
lines terminated by '\n'
ignore 1 rows
(order_id, item_id, product_id, quantity, list_price, discount);

select * from order_items;

----------------------------------------------------------------------------------------------------------------------------------------------------------------
#                                                           view the structure of the all  Tables                                               #

desc brands;
desc stores;
desc staffs;
desc categories;
desc customers;
desc products;
desc stocks;
desc orders;
desc order_items;


-----------------------------------------------------------------------------------------------------------------------------------
 #                                                                  Analysis Questions                                              #
 # Part 1. SALES INSIGHTS  # 
 
# 1. What is the total number of orders placed by customers?   #
with order_summary as (
    select count(order_id) as total_orders from orders)
select total_orders from order_summary;

# 2. What is the total revenue generated by the company?     # 
with order_summary as (
    select count(order_id) as total_orders from orders
    where order_id in (select order_id from orders))
select * from order_summary;

#   3. How many orders were placed in each store?       #
with store_order_summary as (
    select
        store_id,
        count(order_id) as total_orders
    from orders
    group by store_id)
select * from store_order_summary order by total_orders;

# 4. In which year were the highest number of orders placed?   #

select
    year(order_date) as order_year,
    count(order_id) as total_orders
from orders
group by year(order_date)
order by total_orders desc;

-----------------------------------------------------------------------------------------------------------------------------------------
# Part 2. PRODUCT AND BRAND ANALYSIS       #

# 1. How many unique products are available in the store?   #

# 1. create or replace view vw_total_products as
select count(distinct p.product_id) as total_products
from products p
join (
    select distinct product_id
    from stocks
) as stock_summary
on p.product_id = stock_summary.product_id;

select * from vw_total_products;

# 2.  Which brands have the highest number of products?   #
select
    b.brand_name,
    count(p.product_id) as total_products
from brands b
join products p
on b.brand_id = p.brand_id
group by b.brand_name
order by total_products desc;

# 3. Which category has the highest number of products?   ##

select
    c.category_name,
    count(p.product_id) as total_products
from categories c
join products p
on c.category_id = p.category_id
group by c.category_name
order by total_products desc;

# 4. What is the average product price for each brand?  ##

create or replace view brand_average as
select
    b.brand_name,
    round(avg(p.list_price), 2) as average_price
from brands b
join products p
on b.brand_id = p.brand_id
group by b.brand_name;

select * from brand_average order by average_price desc;

# 5.Which products have a price higher than the store's average product price?  #

select product_id,product_name,list_price from products
where list_price > (select avg(list_price) from products)
group by product_id, product_name, list_price
order by list_price desc limit 5;

---------------------------------------------------------------------------------------------------------------------------------------------------
# Part 3. CUSTOMER ANALYSIS   #

 # 1. What is the total number of unique customers registered in the store?  #
delimiter //
create procedure total_customer()
begin
    select
        (select count(distinct customer_id)
         from customers) as total_customers;
end //
delimiter ;

call total_customer();

#  2. Which cities have the highest number of customers?   #

with city_customer_count as (
    select
        c.city,
        count(DISTINCT c.customer_id) as total_customers
    from customers c
    join orders o
    on c.customer_id = o.customer_id
    group by c.city)
select * from city_customer_count order by total_customers desc;

# 3.  Top 10 customers who placed the highest number of orders ?         ##

select
    c.customer_id,
    concat(c.first_name, ' ', c.last_name) as customer_name,
    count(o.order_id) as total_orders
from customers c
join orders o
on c.customer_id = o.customer_id
group by c.customer_id, c.first_name, c.last_name
order by total_orders desc limit 10;


# 4. How can we classify products based on their selling price using CASE and VIEW?  ##

create or replace view vw_product_price as
select
    product_id,
    product_name,
    list_price,
    case
        when list_price >= 1000 then 'High Price'
        when list_price >= 500 then 'Medium Price'
        else 'Low Price'
    end as price_category
from products;

select * from vw_product_price;

------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
# Part  4. STORE AND STAFF ANALYSIS # 

# 1.How many stores does the company operate in total? #
delimiter //
create procedure total_store()
begin
    select(select count(*) as total_stores
    from stores) as total_stores;
end //
delimiter ;

call total_store();

# 2. Which stores have the highest number of orders?   ##

select
    s.store_name,
    count(o.order_id) as total_orders
from stores s
join orders o
on s.store_id = o.store_id
group by s.store_name
order by total_orders desc;

# 3. How many employees are working in each store?  ##

delimiter //
create procedure get_total_staff_by_store()
begin
    select
        s.store_name,
        count(st.staff_id) as total_staff
    from stores s
    join staffs st
    on s.store_id = st.store_id
    group by s.store_name
    order by total_staff desc;
end //
delimiter ;

call get_total_staff_by_store();

# 4. Which staff members have not processed any orders?    # 
select st.staff_id,concat(st.first_name, ' ', st.last_name) as staff_name
from staffs st
left join orders o
on st.staff_id = o.staff_id
group by st.staff_id, st.first_name, st.last_name
having count(o.order_id) = 0;

------------------------------------------------------------------------------------------------------------------------------------
# Part 5. INVENTORY AND ORDER ANALYSIS # 

# 1. What is the total quantity of stock available across all stores? #
create or replace view total_stock as
select s.store_id,s.store_name,sum(st.quantity) as total_stock from stores s
join stocks st
on s.store_id = st.store_id
group by s.store_id, s.store_name;

select sum(total_stock) as overall_stock from total_stock;

# 2. Which products have the highest total stock quantity across all stores?        # 
select
    p.product_id,
    p.product_name,
    sum(st.quantity) as total_stock
from products p
join stocks st
on p.product_id = st.product_id
group by p.product_id, p.product_name
order by total_stock desc;

# 3. Which products are currently out of stock in each store?  #
select s.store_name, p.product_name,st.quantity
from stocks st
join stores s
on st.store_id = s.store_id
join products p
on st.product_id = p.product_id
where st.quantity = 0
group by s.store_name,p.product_name,st.quantity;

# 4. Which products have never been ordered?  ###

create or replace view unsold_products as
select
    p.product_id,
    p.product_name
from products p
left join order_items oi
on p.product_id = oi.product_id
where oi.product_id is null;

select * from unsold_products;

# 5.How can we classify products based on their stock availability? ##

select
    p.product_name,
    sum(st.quantity) as total_stock,
    case
        when sum(st.quantity) = 0 then 'Out of Stock'
        when sum(st.quantity) <= 10 then 'Low Stock'
        when sum(st.quantity) <= 50 then 'Medium Stock'
        else 'High Stock'
    end as stock_status
from products p
join stocks st
on p.product_id = st.product_id
group by p.product_id, p.product_name
order by total_stock;

