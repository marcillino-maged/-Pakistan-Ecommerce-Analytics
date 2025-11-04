select * from output_data
------------------------------------------------
--1. Retrieve all orders with a status of "completed".
select* from output_data o
where o.status='complete'
-------------------------------------------------------------------------
--2. Calculate the total number of orders for each order status.
select status,sum(qty_ordered) as total_orders
from output_data
group by status
order by total_orders
-------------------------------------------------------------------------
--3. Show the top 5 products by total quantity sold (qty_ordered).
select top 5 category_name_1,sum(qty_ordered) as total_orders
from output_data
group by category_name_1
order by sum(qty_ordered) desc
------------------------------------------------------------------------
--4. What is the average price for each product category (category_name_1)?
select category_name_1,round(AVG(price),2) as avg_price
from output_data
group by category_name_1
-------------------------------------------------------------------------
--5. Display the total sales amount (grand_total) for each month in 2018.
select sum(grand_total) as total_amount, month
from output_data
where year=2018
group by month
order by month
--------------------------------------------------------------------------
--Calculate the total discount amount (discount_amount) applied during the fiscal year 2023.
select round(sum(discount_amount),2) as total_discount
from output_data
where year=2017
---------------------------------------------------------------------------
--7. Show the number of orders made using the payment method "cash on delivery".
select COUNT(qty_ordered) as num_orders
from output_data
where payment_method='cash on delivery'
--------------------------------------------------------------------------
--9. Display the top 3 categories (category_name_1) with the highest sales (grand_total) in Q1 of 2024.
select top 3 grand_total,category_name_1
from output_data
where year=2018 and quarter='2018Q1'
order by grand_total desc
--------------------------------------------------------------------------
--10. What is the total quantity sold (qty_ordered) for each SKU?
select sku,sum(qty_ordered) as total_quantity
from output_data
group by sku
--------------------------------------------------------------------------
--11. Extract orders where the discount amount (discount_amount) is greater than 100 EGP.
select qty_ordered,round(discount_amount,2)
from output_data
where discount_amount>100
---------------------------------------------------------------------------
--12 How many cancelled orders (status = 'cancelled') are there in each month?
select sum(qty_ordered) as count_orders,MONTH,status
from output_data
where status='canceled'
group by month,status
order by month
----------------------------------------------------------------------------
--13. Count the number of orders for each payment method and compare them.
select count(qty_ordered) as count_orders,payment_method
from output_data
group by payment_method
order by count(qty_ordered)
----------------------------------------------------------------------------
--14. Extract the total Market Value (MV) for each Fiscal Year (FY).
select sum(MV) as sum_market_value,FY
from output_data
group by FY
----------------------------------------------------------------------------
--16. What is the highest order number (increment_id) for each month?
select top 1 max(increment_id) as highest_order_num ,month
from output_data
group by month
---------------------------------------------------------------------------
--17. Show the total sales for each sales commission code (sales_commission_code) in 2024.
select round(sum(grand_total),2) as total_sales, sales_commission_code
from output_data
where year=2017
group by sales_commission_code
order by sum(grand_total) desc
-------------------------------------------------------------------------
--18. Extract orders where the grand_total is greater than the average grand_total of all orders.
select qty_ordered,grand_total
from output_data
where grand_total>(select  avg(grand_total) as avg_grand_total from output)
--------------------------------------------------------------------------
--19. Calculate the order refund rate (status = 'refunded') as a percentage of all orders for each month.
SELECT 
    month,
    ROUND(
        100.0 * SUM(CASE WHEN status = 'refunded' THEN 1 ELSE 0 END) 
        / COUNT(*), 
        2
    ) AS refund_rate_percent
FROM output_data
GROUP BY month
ORDER BY month;

----------------------------------------------------------------------------
--20. Display the count of orders distributed by month and year in a table format.
SELECT *
FROM (
    SELECT 
        month,
        year,
        increment_id
    FROM output_data
) AS src
PIVOT (
    COUNT(increment_id)
    FOR year IN ([2016], [2017], [2019])
) AS pvt
ORDER BY month;