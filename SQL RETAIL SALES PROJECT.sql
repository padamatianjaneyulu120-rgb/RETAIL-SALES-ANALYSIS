

select * from Retail_sales

select count(*) from Retail_sales

--data cleaning
select * from Retail_sales where transactions_id is null
select * from Retail_sales where sale_date is null

select * from Retail_sales
where
     transactions_id is null
	 or
	 sale_time is null
	 or
	 sale_date is null
	 or
	 gender is null
	 or 
	 category is null
	 or
	 quantiy is null
	 or
	 cogs is null
	 or
	 total_sale is null


delete from Retail_sales
where
       transactions_id is null
	 or
	 sale_time is null
	 or
	 sale_date is null
	 or
	 gender is null
	 or 
	 category is null
	 or
	 quantiy is null
	 or
	 cogs is null
	 or
	 total_sale is null

---data exploration

--how many sales we have
select count(*) as total_sale from Retail_sales

--how many unique customers we have
select count(distinct customer_id) as total_sale from Retail_sales

select distinct category from Retail_sales


-- Data Analysis & Business Key Problems & Answers

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)


-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
select * from Retail_sales where sale_date = '2022-11-05'

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 10 in the month of Nov-2022
select * from Retail_sales
where
     category = 'clothing'
	 and
	 quantiy >= 4
	 and
	 CONVERT( VARCHAR(7), sale_date, 120) = '2022-11'

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
SELECT CATEGORY,
SUM(TOTAL_SALE) AS NET_SALE,
COUNT(*) AS TOTAL_ORDERS
FROM Retail_sales
group by category

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
select 
  ROUND(avg(age), 2) AS AVG_AGE
from Retail_sales
where category = 'beauty'

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
SELECT
    *
	FROM Retail_sales
	where total_sale > 1000

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select 
     category,
	 gender,
	 count(*) as total_transactions
     from Retail_sales
group by
      category,
	  gender

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
SELECT 
       year,
       month,
    avg_sale
FROM 
(    
SELECT 
    EXTRACT(YEAR FROM sale_date) as year,
    EXTRACT(MONTH FROM sale_date) as month,
    AVG(total_sale) as avg_sale,
    RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as rank
FROM retail_sales
GROUP BY 1, 2
) as t1
WHERE rank = 1
    
-- ORDER BY 1, 3 DESC

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
select TOP 5
     customer_id,
   sum(total_sale) as total_sale
from Retail_sales
group by
      customer_id
order by 2 desc

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
SELECT
     CATEGORY,
	 count(distinct customer_id) as cnt_unique_cs
FROM Retail_sales
group by
      category


-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

WITH hourly_sale
AS
(
SELECT *,
    CASE
        WHEN datepart(HOUR FROM sale_time) < 12 THEN 'Morning'
        WHEN  datepart (HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END as shift
FROM Retail_sales
  )
SELECT 
    shift,
    COUNT(*) as total_orders    
FROM hourly_sale
GROUP BY shift