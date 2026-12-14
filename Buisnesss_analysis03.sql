-- Buisness analysis starts from here 

use superstore_db;
	
USE superstore_db;


-- total_orders ,total_customers,total_unit_sold,total_Sales,total_profit,profit_margin_pct
SELECT 
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(quantity) AS total_units_sold,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
FROM superstore_orders;

-- category and subcategory profitability analysis 

select category,sub_category,
count(distinct order_id)as total_orders,
sum(quantity)as total_units,
round(sum(sales),2)as total_sales,
round(sum(profit),2)as total_profit,
round((sum(profit)/sum(sales))*100,2)as profit_margin_pct
from superstore_orders 
group by category,sub_category
order by total_profit desc;

-- Discount impact analysis 

select 
case 
when discount = 0 then '0% (No discount)'
when discount > 0 and discount <= 0.20 then '1% - 20% (Low Discount)'
when discount > 0.20 and discount <=0.40 then '21% - 40% (medium Discount)'
else 'Above 40% (High Discount)'
end as discount_bucket,
COUNT(*) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(profit), 2) AS avg_profit_per_order,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin_pct
    FROM superstore_orders 
    group by discount_bucket 
    order by profit_margin_pct desc;
    
-- market and shipping mode performance (operations + profitability ) 

SELECT 
    market,
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(DATEDIFF(ship_date, order_date)), 1) AS avg_delivery_days,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(shipping_cost), 2) AS total_shipping_cost
FROM superstore_orders
GROUP BY market, ship_mode
ORDER BY market ASC, total_profit DESC;


-- Top 3 Best-Selling Products in Each Category 

WITH product_sales AS (
    SELECT 
        category,
        product_name,
        ROUND(SUM(sales), 2) AS total_sales,
        ROUND(SUM(profit), 2) AS total_profit,
        DENSE_RANK() OVER (
            PARTITION BY category 
            ORDER BY SUM(sales) DESC
        ) AS sales_rank
    FROM superstore_orders
    GROUP BY category, product_name
)
SELECT 
    category,
    sales_rank,
    product_name,
    total_sales,
    total_profit
FROM product_sales
WHERE sales_rank <= 3
ORDER BY category ASC, sales_rank ASC;

-- Year-over-Year (YoY) Sales Growth calculation 
WITH yearly_performance AS (
    SELECT 
        YEAR(order_date) AS order_year,
        COUNT(DISTINCT order_id) AS total_orders,
        ROUND(SUM(sales), 2) AS current_year_sales,
        ROUND(SUM(profit), 2) AS current_year_profit
    FROM superstore_orders
    GROUP BY YEAR(order_date)
)
SELECT 
    order_year,
    total_orders,
    current_year_sales,
    LAG(current_year_sales) OVER (ORDER BY order_year ASC) AS prev_year_sales,
    ROUND(
        ((current_year_sales - LAG(current_year_sales) OVER (ORDER BY order_year ASC)) 
        / LAG(current_year_sales) OVER (ORDER BY order_year ASC)) * 100, 
    2) AS yoy_sales_growth_pct,
    current_year_profit
FROM yearly_performance
ORDER BY order_year ASC;




