create database walmart;
use walmart;
desc walmartsalesdata;
select * from walmartsalesdata;

 -- modifying the tables--
 
update walmartsalesdata set Date=str_to_date(Date,'%d-%m-%Y');
alter table walmartsalesdata modify column Date date ;
alter table walmartsalesdata modify column Time time; 


-- 1. Total Sales per Branch--

select branch,round(sum(total),2)
from walmartsalesdata
group by branch;

-- 2. Best selling product line

select product_type, 
sum(quantity) as total_quantity
from walmartsalesdata
group by product_type
order by total_quantity desc;

-- 3.Average rating by city

select city,round(avg(rating),2) as avg_rating
from walmartsalesdata
group by city
order by avg_rating desc; 

-- 4.payment method contribution

select payment,round(sum(total),2) as revenue
from walmartsalesdata
group by payment
order by revenue desc;

-- 5. Monthly sales trend
 
select MONTH(date) as Month,
round(sum(total),2) as monthly_sales
from walmartsalesdata
group by MONTH(date)
order by monthly_sales desc;

-- 6.Find different payment method and number of transactions, number of qty sold

select payment,
count(*) as no_of_trans,
sum(quantity) as no_of_qty_sold
from walmartsalesdata
group by payment;

-- 7. Total Sales By City
select City,
round(sum(Total),2) as sales_by_city
from walmartsalesdata
group by City;  

-- 8.Avg Rating By Product
select Product_type,
round(Avg(Rating),2) as AVg_Rating
from walmartsalesdata
group by Product_type;

-- 9.Highest Revenue Product Category
select Product_type,
round(sum(Total),2) as revenue
from walmartsalesdata 
group by Product_type
order by revenue desc;

-- 10.No of Customer by gender
select Gender,
count(*) as customer
from walmartsalesdata
group by Gender;

-- 11.Most used payment method
SELECT Payment,
COUNT(*) Transactions
FROM walmartsalesdata
GROUP BY Payment
ORDER BY Transactions DESC;

-- 12.Top 5 Highest Rated Products
SELECT Product_type,
round(AVG(Rating),2) Rating
FROM walmartsalesdata
GROUP BY Product_type
ORDER BY Rating DESC
LIMIT 5;

-- 13.Revenue by customer type
select `Customer type`,
round(sum(Total),2) as revenue_by_customer 
from walmartsalesdata
group by `Customer type`;

-- 14.Total Tax Collected for product_type
SELECT Product_type, 
round(SUM(`Tax 5%`),2) as total_tax
FROM walmartsalesdata
group by Product_type;

-- 15.Rank product by revenue
select Product_type,
sum(Total) Revenue,
rank() over (order by sum(total) desc) Rank_no
from walmartsalesdata
group by Product_type;

-- 16.Running total sales
SELECT `Date`,
round(SUM(Total),2) DailySales,
SUM(SUM(Total))
OVER(ORDER BY Date) RunningTotal
FROM walmartsalesdata
GROUP BY Date;

-- 17.Top Selling Product in Each City
SELECT *
FROM
(
SELECT City,
Product_type,
SUM(Quantity) Qty,
RANK() OVER(PARTITION BY City ORDER BY SUM(Quantity) DESC) rnk
FROM walmartsalesdata
GROUP BY City,Product_type
)t
WHERE rnk=1;

-- 18. Find Customer paying above avg bill
select * from walmartsalesdata
where Total>(select avg(Total)
from walmartsalesdata);

-- 19.highest revenue day
SELECT Date,
round(SUM(Total),2) Revenue
FROM walmartsalesdata
GROUP BY Date
ORDER BY Revenue DESC
LIMIT 1;

-- 20.Month wise revenue
select month(`Date`) Monthno,
round(sum(Total),2) 
from walmartsalesdata
group by month(`Date`);

-- 21. which city generated highest revenue?
select City,
round(sum(Total),2) revenue
from walmartsalesdata
group by City
order by revenue desc; 

-- 22.Which product category has the highest profit?
select Product_type,
round(sum(Total),2) as highest_profit
from walmartsalesdata
group by Product_type
order by highest_profit;

-- 23. Which payment method is most perferred?
select Payment,
count(*) as perferred_trans
from walmartsalesdata
group by Payment
order by perferred_trans desc;

-- 24. which branch perform best?
select Branch ,
round(sum(Total),2) as revenue
from walmartsalesdata
group by Branch
order by revenue;

-- 25.which customer type spends more?
select `Customer type`,
round(avg(Total),2) as avgbill
from walmartsalesdata
group by `Customer type`;

-- 26. which time of day has the highest sales?
select
case
when hour(Time)<12 then 'Mrng'
when hour(Time)<17 then 'An'
else 'Evng'
end period,
round(sum(Total),2)
from walmartsalesdata
group by period;

-- 27. which product has high rating?
SELECT Product_type,
AVG(Rating)
FROM walmartsalesdata
GROUP BY Product_type
HAVING AVG(Rating)>6;

-- 28. Unique city
select distinct City
from walmartsalesdata;

-- 29.Total no of transaction
select count(*) as no_of_trans
from walmartsalesdata;

-- 30. Find purchase where quantity >?
select * 
from walmartsalesdata 
where Quantity >5;

-- 31.product costing more than 80
select *
from walmartsalesdata 
where `Unit price`>80;

-- 32. top 10 highest bills
select * 
from walmartsalesdata
order by Total desc
limit 10;

-- 33.payment by credit card
select * 
from walmartsalesdata 
where Payment='Credit card';