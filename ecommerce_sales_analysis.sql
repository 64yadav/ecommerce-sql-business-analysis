use ecommerce_analysis;
--                                                              Basics Questions (Basic Analasis)  
-- Q1.Total Customers

SELECT COUNT(*) as Total_Customers from customers;

-- Q2. Total Products
SELECT count(*) as Total_Products from products;

-- Q3. Total Orders
SELECT COUNT(*) as Total_Orders from orders;

-- Q4. Total Unique Cities
SELECT count(DISTINCT city) as Unique_City FROM customers;

-- Q5. Products Category
SELECT distinct category from products;

-- Q6. Payments Modes
select DISTINCT payment_mode from orders;

-- Q7. Highest Price Product
SELECT product_id, product_name, category, price FROM products ORDER BY price DESC LIMIT 1;

-- Q8 Total Delivered Orders
SELECT count(*) as Delivered_Order FROM orders WHERE order_status = 'Delivered';                                                                                 



--                                                       Mid Questions (Bussiness Questions)


CREATE TEMPORARY TABLE allinfoo AS
    SELECT
        o.order_id,
        o.customer_id,
        c.customer_name,
        c.city,
        o.order_status,
        o.order_date,
        o.payment_mode,
        od.product_id,
        od.quantity,
        od.discount,
        p.product_name,
        p.category,
        p.price
    FROM orders o
    JOIN customers c
        ON o.customer_id = c.customer_id
    JOIN order_details od
        ON o.order_id = od.order_id
    JOIN products p
        ON od.product_id = p.product_id;


-- Q9. Highest selling product

SELECT product_id,product_name,sum(quantity) as qty,round(sum(quantity * price - (quantity * price * discount/100)),2) as total_rev 
FROM allinfoo 
GROUP BY product_id,product_name
ORDER BY qty desc LIMIT 1;

-- Q10. Highest Revenue Category

select category,sum(quantity) as qty, round(sum(quantity * price - (quantity * price * discount/100)),2) as total_rev  from allinfoo group by category order by total_rev desc;

-- Q11. Top 10 Customers by Spending

select customer_id, customer_name, city, round(sum(quantity * price - (quantity * price * discount/100)),2) as total_spent from allinfoo where order_status = 'Delivered' group by customer_id,customer_name,city order by total_spent desc limit 10;

-- Q12. Monthly Revenue

select date_format(order_date, '%Y-%m') as Month, 
round(sum(quantity * price - (quantity * price * discount/100)),2) as total_rev  
from allinfoo group by date_format(order_date, '%Y-%m') order by total_rev desc;


--                                                                      Hard Lavel ( Advance Bussiness Analasis )

-- Q13.Month Over Month Groth

CREATE TEMPORARY TABLE months AS
select date_format(order_date, '%Y - %M') as month,date_format(order_date, '%Y - %m') as mon,
round(sum(quantity * price - (quantity * price * discount/100)),2) as revenue from order_details od 
JOIN products p on p.product_id = od.product_id  join orders o on od.order_id = o.order_id group by month,mon;

SELECT month, revenue, lag(revenue) over (order by mon) as prev_rev, concat(ROUND((revenue - lag(revenue) over (order by mon)) / lag(revenue) over (order by mon) * 100,2),'%') as MOM_pct from months;

-- Q14. Top 3 Products per Category

with product_rnk as(
select product_id,product_name,category,sum(quantity) as qty,
round(sum(quantity * price - (quantity * price * discount/100)),2) as revenue,
 rank() over (partition by category order by sum(quantity) desc) as rnk from allinfoo group by product_id,product_name,category)

 SELECT * from product_rnk where rnk <= 3;

--  Q15. Repeat Customers Analysis

select customer_id,customer_name,city,
round(sum(quantity * price - (quantity * price * discount/100)),2) as total_spent,
count(distinct order_id) as total_ord from allinfoo 
group by customer_id,customer_name,city HAVING count(distinct order_id) > 1 order by total_ord desc;


-- Q16. Customer Purchase Frequency

select customer_id,customer_name,
count(distinct order_id) as total_ord,
round(DATEDIFF(max(order_date),min(order_date)) / (count(distinct order_id)-1),2) as average_order_gap from allinfoo
 group by customer_id,customer_name having count(distinct order_id) > 1; 


-- Q17. City-wise Revenue Ranking

with city_rnk as(select city,count(distinct order_id) as total_ord, sum(quantity) as qty,
round(sum(quantity * price - (quantity * price * discount/100)),2) as revenue,
rank() OVER (order by round(sum(quantity * price - (quantity * price * discount/100)),2) DESC) as rnk from allinfoo GROUP BY city)

SELECT * from city_rnk order by rnk;


-- Q18. Customer Contribution (% of Total Revenue)


with cont AS
(select customer_id,customer_name,city,
round(sum(quantity * price - (quantity * price * discount/100)),2) as total_spent,
sum(round(sum(quantity * price - (quantity * price * discount/100)),2)) over() as total_revenue from allinfoo 
group by customer_id,customer_name,city)

select customer_id,customer_name,city,total_spent,round((total_spent / total_revenue) * 100,2) as cont_pct from cont ORDER BY total_spent desc;


-- Q19 — Payment Mode Analysis

with pay_cont as(
    select payment_mode,count(distinct order_id) as total_ord, 
    round(sum(quantity * price - (quantity * price * discount/100)),2) as revenue,
    sum(round(sum(quantity * price - (quantity * price * discount/100)),2)) OVER() as total_revenue
    from allinfoo group by payment_mode)
select payment_mode,total_ord,revenue,total_revenue,round(revenue / total_revenue * 100,2) as cont_pct from pay_cont order by revenue desc;


-- Q20. Order Value Analysis — Top 10 Orders

select order_id,customer_id,customer_name,city,sum(quantity) as qty,
round(sum(quantity * price - (quantity * price * discount/100)),2) as revenue 
from allinfoo group by order_id,customer_id,customer_name,city order by revenue desc limit 10;


-- Q21. First and Latest Purchase per Customer


with purchase_rank as(
    select customer_id,customer_name,product_name,order_date,
    ROW_NUMBER() over(partition by customer_id order by order_date,order_id) as 1st_rnk,
    row_number() over(partition by customer_id order by order_date desc,order_id desc) as last_rnk
    from allinfoo 
)
select customer_id,customer_name,
max(case when 1st_rnk = 1 then product_name end) as 1st_purchase_prod,
max(case when 1st_rnk = 1 then order_date end) as 1st_order_date,
max(case when last_rnk = 1 then product_name end) as last_purchase_prod,
max(case when last_rnk = 1 then order_date end) as last_order_date
from purchase_rank group by customer_id,customer_name order by customer_id;


-- Q22 – One-Time Customers Analysis

select customer_id,customer_name,city,count(distinct order_id) as total_order from allinfoo group by customer_id,customer_name,city HAVING total_order = 1;


-- Q23 – Product Performance Analysis

select product_id,product_name,sum(quantity) as qty from allinfoo group by product_id,product_name ORDER BY qty ASC limit 10;
select p.product_id,p.product_name,coalesce(sum(quantity),0) as qty from products p left JOIN order_details od on p.product_id = od.product_id group by p.product_id, p.product_name having qty = 0;


-- Q24 – Order Status Analysis

with ord_stat AS (select order_status, count(distinct order_id) as total_ord, sum(quantity) as total_qty, 
round(sum(quantity * price - (quantity * price * discount/100)),2) as total_rev 
from allinfoo group by order_status)
select order_status,total_ord,total_qty,total_rev,
round(total_ord / sum(total_ord) OVER() * 100,2) as order_pct  from ord_stat group by order_status order by total_ord desc;
