--Creating Tables
--1.City
CREATE TABLE CITIES (
	CITY_ID INT PRIMARY KEY,
	CITY_NAME VARCHAR(50) NOT NULL,
	STATE VARCHAR(50) NOT NULL,
	REGION VARCHAR(50) NOT NULL,
	HAS_EXPRESS INT
);

--2.Consultant
CREATE TABLE CONSULTANT (
	CONSULT_ID INT PRIMARY KEY,
	FOREIGCUSTOMER_ID INT NOT NULL,
	SPECIALTY VARCHAR(100) NOT NULL,
	CONSULT_DATETIME DATE,
	CONSULT_MODE VARCHAR(50),
	FEE INT,
	CONSULT_STATUS VARCHAR(100)
);

--3.Lab Test
CREATE TABLE LAB_TEST (
	TEST_ID INT PRIMARY KEY,
	TEST_NAME VARCHAR(100) NOT NULL,
	TEST_CATEGORY VARCHAR(50) NOT NULL,
	PRICE NUMERIC(10, 2)
);

--4.Phlebotomists
CREATE TABLE PHLEBOTOMISTS (
	PHLEBOTOMIST_ID INT PRIMARY KEY,
	PHLEBOTOMIST_NAME VARCHAR(100) NOT NULL,
	CITY_ID INT NOT NULL,
	JOINING_DATE DATE NOT NULL
);

--5.Lab Booking
CREATE TABLE LAB_BOOKINGS (
	BOOKING_ID INT PRIMARY KEY,
	CUSTOMER_ID INT NOT NULL,
	TEST_ID INT NOT NULL,
	PHLEBOTOMIST_ID INT NOT NULL,
	BOOKING_DATETIME DATE,
	COLLECTION_STATUS VARCHAR(50),
	BOOKING_AMOUNT NUMERIC(10, 2),
	CONSTRAINT FK_LAB_BOKING_CUSTOMER FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMER (CUSTOMER_ID),
	CONSTRAINT FK_LAB_BOOKING_LAB_TEST FOREIGN KEY (TEST_ID) REFERENCES LAB_TEST (TEST_ID),
	CONSTRAINT FK_LAB_BOOKING_PHLEBOTOMIST FOREIGN KEY (PHLEBOTOMIST_ID) REFERENCES PHLEBOTOMISTS (PHLEBOTOMIST_ID)
);
--6.Product
CREATE TABLE PRODUCT (
	PRODUCT_ID INT PRIMARY KEY,
	PRODUCT_NAME VARCHAR(200) NOT NULL,
	CATEGORY VARCHAR(100) NOT NULL,
	BRAND_TYPE VARCHAR(50) NOT NULL,
	COMPOSITION VARCHAR(200),
	MRP NUMERIC(10, 2) NOT NULL,
	SELLING_PRICE NUMERIC(10, 2) NOT NULL,
	REQUIRES_RX INT NOT NULL
);

--7.Orders
CREATE TABLE ORDERS (
	ORDER_ID INT PRIMARY KEY,
	CUSTOMER_ID INT,
	ORDER_DATETIME DATE,
	DELIVERY_TYPE VARCHAR(50),
	DELIVERED_DATETIME DATE,
	ORDER_STATUS VARCHAR(50),
	PAYMENT_MODE VARCHAR(20),
	ORDER_VALUE NUMERIC(10, 2),
	CONSTRAINT FK_ORDER_CUSTOMER FOREIGN KEY (CUSTOMER_ID) REFERENCES CUSTOMER (CUSTOMER_ID)
);

--8.Order item
CREATE TABLE ORDER_ITEM (
	ORDER_ITEM_ID INT PRIMARY KEY,
	ORDER_ID INT,
	PRODUCT_ID INT,
	QUANTITY INT,
	UNIT_PRICE NUMERIC(10, 2),
	ITEM_STATUS VARCHAR(50),
	SUBSTITUTED_FROM_PRODUCT_ID INT,
	CONSTRAINT FK_ORDER_ITEM_ORDERS FOREIGN KEY (ORDER_ID) REFERENCES ORDERS (ORDER_ID),
	CONSTRAINT FK_ORDER_ITEM_PRODUCT FOREIGN KEY (PRODUCT_ID) REFERENCES PRODUCT (PRODUCT_ID)
);

--Display the Data
select * from Cities;
select * from Consultant;
select * from Customer;
select * from lab_test;
select * from phlebotomists;
select * from Lab_bookings;
select * from Product;
select * from orders;
select * from order_item;

--Basic Queries
--A.Customer Analytics
--1.Which acquisition channel has brought the highest number of customers?
select acquisition_channel,count(customer_id)as Number_of_Customers
from Customer
group by acquisition_channel
order by Number_of_Customers desc
limit 1;

--2.Which age group has the highest number of registered customers?
select age_group,count(customer_id)as Number_of_Customers
from Customer
group by age_group
order by Number_of_Customers desc 
limit 1;

--3.Top 5 cities have the highest number of registered customers?
select distinct(c.city_name),count(cus.customer_id)as Number_of_Customers
from Cities c
inner join Customer cus
on c.city_id=cus.city_id
group by c.city_name 
order by Number_of_Customers desc
limit 5;

--B.Sales & Product Analytics
--1.How many products are available in each product category?
select category,count(product_id)as Number_of_Products
from Product 
group by category;

--2.What are the top 5 most expensive products available on the platform?
select product_name,mrp,selling_price
from Product
order by mrp desc
limit 5;

--3.Which 10 products have been ordered the most?
select p.product_name,sum(quantity)as Total_quantity_Ordered
from Product p
inner join Order_item o
on p.product_id=o.product_id
group by p.product_name
order by Total_quantity_Ordered desc
limit 10;

--4.What is the distribution of orders across different order statuses?
select order_status,count(order_id)as Total_orders
from orders
group by order_status;

--C.Delivery & Payment Analytics
--1.Which cities offer express delivery?
select city_name from Cities
where has_express=1;

--2.Which delivery type is most commonly selected by customers?
select delivery_type,count(order_id) as Total_Orders
from orders
group by delivery_type
order by Total_Orders desc 
limit 1;

--3.How many orders are distributed across each payment method?
select payment_mode,count(order_id)as Total_Orders
from Orders
group by payment_mode;

--D.Healthcare Services Analytics
--1.Which consultation mode is most preferred by customers?
select consult_mode ,count(distinct customer_id)as Total_count
from Consultant
group by consult_mode
order by Total_count desc
limit 1;

--2.Which consultant specialty receives the highest number of consultations?
select specialty,count(customer_id)as Total_Consultations
from Consultant
group by specialty
order by Total_Consultations desc
limit 1;

--3.What is the distribution of consultations across different statuses?
select consult_status,count(customer_id)as Total_Consultations
from Consultant
group by consult_status;

--4.Which laboratory test is the most expensive?
select test_name ,price 
from  Lab_test
order by price desc
limit 1;

--5.Which phlebotomist has collected the highest number of lab test samples?
WITH phlebotomist_ranking AS (
    SELECT
        phlebotomist_id,
        COUNT(test_id) AS total_collections,
        RANK() OVER (
            ORDER BY COUNT(test_id) DESC
        ) AS rnk
    FROM Lab_bookings
    WHERE collection_status = 'Collected'
    GROUP BY phlebotomist_id
)
SELECT
    p.phlebotomist_id,
    p.phlebotomist_name,
    pr.total_collections
FROM phlebotomists p
JOIN phlebotomist_ranking pr
    ON p.phlebotomist_id = pr.phlebotomist_id
WHERE pr.rnk = 1;


--Advanced Analysis
--A. Customer Intelligence & Behaviour
--1.Identify customers who have placed more than one order and calculate their total number of orders.
with customers as(
 select customer_id,count(customer_id)as Total_number_of_orders,
 rank() over(
    order by count(customer_id) desc 
 )as rnk
 from orders
 group by customer_id
 having count(customer_id)>1
)
select c.customer_id,c.customer_name,customers.Total_number_of_orders
from Customer c
inner join customers 
on c.customer_id=customers.customer_id;

--2.Calculate the total revenue generated by each customer and rank customers based on their lifetime spending.
with orders as(
select customer_id,sum(order_value)as Total_Revenue,
dense_rank()over(order by sum(order_value)desc)as Ranking
from Orders
group by customer_id
)

select o.customer_id,c.customer_name,o.Total_Revenue,o.Ranking
from Customer c
inner join orders o
on c.customer_id=o.customer_id
order by o.Ranking ;

--3.Which customer acquisition channel generates the highest revenue and average order value?
select c.acquisition_channel ,sum(o.order_value)as Total_revenue,round(avg(o.order_value),2)as Average_order_value
from Customer c
inner join Orders o
on c.customer_id=o.customer_id
group by c.acquisition_channel;

--4.Segment customers into High, Medium and Low-value customers based on their total spending.
select c.customer_name,sum(o.order_value)as Total_spending,
case
 when sum(o.order_value)>40000 then 'High'
 when sum(o.order_value)>20000 then 'Medium'
 else 'Low'
end as Spending_CAtegory

from Customer c
inner join Orders o
on c.customer_id=o.customer_id
group by c.customer_name;

--5.Identify the top 3 cities generating the highest revenue and calculate their contribution to overall revenue.
with order_revenue as(
select customer_id,
sum(order_value)as Total_revenue
from Orders 
group by customer_id
),
city_revenue as(
select cr.city_id,
sum(o.Total_revenue)as Total_City_Revenue
from Customer cr
inner join order_revenue o
on cr.customer_id=o.customer_id
group by cr.city_id
),
ranked_cities as(
select city_id,Total_City_Revenue,
rank()over(order by Total_City_Revenue desc)as rnk,
sum(Total_City_Revenue)over()as Overall_Revenue
from city_revenue
)
select ct.city_name,rc.Total_City_Revenue,
round((rc.Total_City_Revenue*100.0)/nullif(rc.Overall_Revenue,0),2)as Revenue_Contributes_Percentage
from Cities ct
inner join ranked_cities rc
on ct.city_id=rc.city_id
where rnk<=3
order by rc.rnk;

--B. Sales & Revenue Intelligence
--1.Calculate monthly revenue and identify the month with the highest revenue.
select extract (month from order_datetime)as Month_Name ,sum(order_value)as Total_Revenue
from orders
group by Month_Name
order by sum(order_value) desc
limit 1;

--2.Calculate the percentage change in revenue compared with the previous month.
with monthly_revenue as(
select  date_trunc('month',order_datetime)as Month_Name ,
sum(order_value)as Total_Revenue
from orders
group by Month_Name
order by Month_Name
),

previous_month as(
select Month_Name,Total_Revenue,
lag(Total_Revenue)over(order by Month_Name)as Previous_Month_Revenue
from monthly_revenue
)
select to_char(Month_Name,'YYYY-MM')as months,
Total_Revenue,Previous_Month_Revenue,
round((Total_Revenue-Previous_month_Revenue)*100/nullif(previous_month_Revenue,0),2)as percentage_Change
from previous_month
order by months;

--3.Calculate revenue generated by each product category and its percentage contribution to total revenue.
with crv as(
select p.category,sum(o.quantity*o.unit_price) as Total_Revenue
from order_item o
inner join product p
on o.product_id=p.product_id
group by p.category
)
select category,Total_Revenue,
round((Total_Revenue*100)/sum(Total_Revenue)over(),2)as Percentage_Contribution
from crv;

--4.Identify the top 5 products generating the highest revenue, considering both quantity sold and selling price.
select p.product_name,sum(o.quantity)as Total_Quantity,sum(o.quantity*o.unit_price)as Total_Revenue
from order_item o
inner join product p
on o.product_id=p.product_id
group by p.product_id
order by sum(o.quantity*o.unit_price) desc
limit 5;

--5.Compare revenue, number of orders and average order value across different payment methods.
select payment_mode,sum(order_value)as Total_Revenue,count(order_id),
round(sum(order_value)/nullif(count(order_id),0),2)as Average_Revenue
from Orders 
group by payment_mode;

--C. Product & Operational Intelligence
--1.Compare the sales performance of prescription-required and non-prescription products.
with Product_Revenue as
(select product_id,sum(quantity*unit_price)as Total_revenue
from order_item
group by product_id
)

select p.requires_rx,sum(pr.Total_revenue )
from product p
inner join Product_Revenue pr
on p.product_id=pr.product_id
group by p.requires_rx;

select * from order_item;

--2.Compare order volumes and revenue between cities offering express delivery and cities that do not.
WITH order_item AS (
    SELECT
        order_id,
        SUM(quantity) AS Total_Quantity,
        SUM(quantity * unit_price) AS Total_Revenue
    FROM order_item
    GROUP BY order_id
),

orders_selected AS (
    SELECT
        o.customer_id,
        COUNT(DISTINCT o.order_id) AS Total_Orders,
        SUM(oi.Total_Quantity) AS Total_Quantity_by_customer,
        SUM(oi.Total_Revenue) AS Total_Revenue_by_customer
    FROM Orders o
    INNER JOIN order_item oi
        ON o.order_id = oi.order_id
    GROUP BY o.customer_id
),

customer AS (
    SELECT
        c.city_id,
        SUM(os.Total_Orders) AS Total_Orders_City_Wise,
        SUM(os.Total_Quantity_by_customer) AS Total_Quantity_City_Wise,
        SUM(os.Total_Revenue_by_customer) AS Total_Revenue_City_Wise
    FROM Customer c
    INNER JOIN orders_selected os
        ON c.customer_id = os.customer_id
    GROUP BY c.city_id
)

SELECT
    ct.has_express,
    SUM(cs.Total_Orders_City_Wise) AS Total_Orders,
    SUM(cs.Total_Quantity_City_Wise) AS Total_Quantity,
    SUM(cs.Total_Revenue_City_Wise) AS Total_Revenue
FROM customer cs
INNER JOIN Cities ct
    ON cs.city_id = ct.city_id
GROUP BY ct.has_express;


--D. Healthcare Services Intelligence
--1.Rank consultation specialties based on the number of consultations handled and total consultation fees generated.
select specialty,count(consult_id)as Total_Consultations,
sum(fee) as Total_Fee_Generated,
rank() over (order by sum(fee)Desc)as Rnk
from Consultant
group by specialty
order by Rnk;

--2.Identify which consultation mode generates the highest revenue and has the best completion rate.
SELECT consult_mode,COUNT(consult_id) AS Total_Consultations,
COUNT(*) FILTER (WHERE consult_status = 'Completed') AS Completed_Consultations,
SUM(fee) FILTER (WHERE consult_status = 'Completed') AS Total_Fee_Generated,
ROUND(COUNT(*) FILTER (WHERE consult_status = 'Completed') * 100.0 /NULLIF(COUNT(*), 0),2) AS Completion_Rate

FROM Consultant
GROUP BY consult_mode
ORDER BY Total_Fee_Generated DESC, Completion_Rate DESC
LIMIT 1;


--3.Identify the top 5 most frequently booked laboratory tests and calculate their booking share.
with Lab as(
select test_id,count(test_id)as frequency,
sum(booking_amount)as booking_share,rank()over(order by sum(booking_amount)desc)as rnk
from Lab_bookings
group by test_id
)
select t.test_name,frequency,booking_share
from Lab 
inner join Lab_test t
on Lab.test_id=t.test_id
where rnk<=5;


