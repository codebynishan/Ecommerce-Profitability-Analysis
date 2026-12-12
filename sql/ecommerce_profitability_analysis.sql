USE ecommerce_profitability_analysis;
SELECT * FROM superstore;

-- What are the total sales, total profit, and total quantity sold?
SELECT 
SUM(sales) as total_sales,
SUM(profit)  as total_profit,
SUM(quantity) as total_quantity 
FROM superstore;

-- What is the overall profit margin of the business?
SELECT 
SUM(profit) as total_profit,
SUM(sales) as total_sales,
   ROUND(
        (SUM(profit) / SUM(sales)) * 100,
        2
    ) AS profit_margin
FROM superstore;

-- How many unique orders and customers does the company have?
SELECT COUNT(
DISTINCT order_id) as total_order,
 COUNT(DISTINCT customer_id )
FROM superstore;


-- What is the average order value (AOV)? 
SELECT
    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id),
        2
    ) AS average_ordervalue
FROM superstore;


-- How has sales and profit performance changed year over year?

SELECT
    YEAR(order_date) AS order_year,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY YEAR(order_date)
ORDER BY order_year;


-- Q: Which months generate the highest and lowest sales?

    SELECT
    MONTHNAME(MIN(order_date)) AS order_month,
    ROUND(SUM(sales),2) AS total_sales
    FROM superstore
    GROUP BY MONTH(order_date)
    ORDER BY total_sales DESC;


-- Which months generate the highest and lowest profit?

SELECT 
MONTHNAME(MIN(order_date)) AS month_name,
ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY MONTH(order_date)
ORDER BY total_profit DESC;


-- Which products generate the highest total sales?

SELECT 
category,
sub_category,
product_name,
ROUND(SUM(sales),2) AS total_sales
FROM superstore
GROUP BY product_name,
category,
sub_category
ORDER BY total_sales DESC LIMIT 1;



-- Which products generate the highest total profit?

SELECT 
category,
sub_category,
product_name,
ROUND(SUM(profit),2) AS total_profit
FROM superstore
GROUP BY product_name,
category,
sub_category
ORDER BY total_profit DESC LIMIT 1;


-- Which products consistently generate losses?
SELECT category,
sub_category,
product_name,
ROUND(SUM(profit), 2) AS total_loss
FROM superstore
GROUP BY category,
sub_category,
product_name
HAVING SUM(profit)<0
ORDER BY total_loss ASC;


-- Which products have high sales but low profit margins?
SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_sales DESC;

-- Which product categories generate the highest sales and profit?

SELECT 
category,
ROUND(SUM(sales),0) as total_sales,
ROUND(SUM(profit),0) as total_profit
FROM superstore
GROUP BY category;


-- Which sub-categories generate the highest and lowest profit?

SELECT 
sub_category,
ROUND(SUM(profit),0) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC;


-- Which products contribute the most to overall business losses?

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;


-- How do different discount levels affect total sales and profit?

SELECT
    discount,
    COUNT(*) AS total_transactions,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY discount
ORDER BY discount;



-- Which discount levels generate the highest losses?
SELECT
    discount,
    COUNT(*) AS total_transactions,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY discount
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;



-- How many products are sold at a discount of 30% or higher?

SELECT
    COUNT(*) AS total_product_transactions
FROM superstore
WHERE discount >= 0.30;


-- Which products receive the highest average discounts?
SELECT
    product_id,
    product_name,
    category,
    sub_category,
    COUNT(*) AS total_transactions,
    ROUND(AVG(discount) * 100, 2) AS average_discount
FROM superstore
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY average_discount DESC;


-- Are heavily discounted products generating positive or negative profits?

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(AVG(discount) * 100, 2) AS average_discount,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    CASE
        WHEN SUM(profit) > 0 THEN 'Positive Profit'
        WHEN SUM(profit) < 0 THEN 'Negative Profit'
        ELSE 'No Profit'
    END AS profit_status
FROM superstore
WHERE discount >= 0.30
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_profit ASC;



-- Which product categories are most affected by high discounts?
SELECT
    category,
    COUNT(*) AS total_transactions,
    ROUND(AVG(discount) * 100, 2) AS average_discount,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
WHERE discount >= 0.30
GROUP BY category
ORDER BY total_profit ASC;


-- Which products have high discounts but low sales performance?

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    COUNT(*) AS total_transactions,
    ROUND(AVG(discount) * 100, 2) AS average_discount,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
WHERE discount >= 0.30
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_sales ASC;


-- Which states generate the highest and lowest profit?
SELECT 
state,
ROUND(SUM(profit),0) AS total_profit 
FROM superstore
GROUP BY state
ORDER BY total_profit DESC;


-- Which states are operating at a loss?
SELECT 
state,
ROUND(SUM(profit),0) AS total_profit 
FROM superstore
GROUP BY state
HAVING SUM(profit) < 0
ORDER BY total_profit ;


-- Which cities contribute the most to total sales?
SELECT 
city,
ROUND(SUM(sales),0) AS total_sales
FROM superstore
GROUP BY city 
ORDER BY total_sales DESC;


-- Which cities have negative profit margins?
SELECT 
city,
ROUND(SUM(sales),0) AS total_sales,
ROUND(SUM(profit), 2) AS total_profit,
ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY city 
HAVING SUM(profit) < 0
ORDER BY profit_margin ASC;


-- Which customer segments generate the highest sales?
SELECT 
segment,
ROUND(SUM(sales),0) AS total_sales
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;


-- Which customer segments generate the highest profit?

SELECT 
segment,
ROUND(SUM(profit),0) AS total_profit
FROM superstore
GROUP BY segment
ORDER BY total_profit DESC;


-- Which segment has the highest average order value?

SELECT
    segment,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id), 2
    ) AS average_order_value
FROM superstore
GROUP BY segment
ORDER BY average_order_value DESC;


-- Which customer segments have the lowest profit margins?
SELECT 
segment,
ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY segment 
ORDER BY profit_margin ASC;



-- Who are the top 10 most profitable customers?
SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY
    customer_id,
    customer_name
ORDER BY total_profit DESC
LIMIT 10;


-- Which customers generate the highest losses?

-- Which customers generate the highest losses?

SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY
    customer_id,
    customer_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
LIMIT 10;

-- What is the average shipping duration for each shipping mode?

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(shipping_days), 2) AS average_shipping_days
FROM superstore
GROUP BY ship_mode
ORDER BY average_shipping_days ASC;


-- Which shipping mode generates the highest sales and profit?

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY ship_mode
ORDER BY total_profit DESC;


-- Does shipping duration vary across regions?
SELECT
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(shipping_days), 2) AS average_shipping_days,
    MIN(shipping_days) AS minimum_shipping_days,
    MAX(shipping_days) AS maximum_shipping_days
FROM superstore
GROUP BY region
ORDER BY average_shipping_days ASC;


-- Which shipping modes are associated with lower profit margins?

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY ship_mode
ORDER BY profit_margin ASC;


-- Which shipping mode is most frequently used?
SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY ship_mode
ORDER BY total_orders DESC;

-- What percentage of total sales comes from the top 10 products?
SELECT
    ROUND(
        (SUM(top_products.product_sales) /
        (SELECT SUM(sales) FROM superstore)) * 100,
        2
    ) AS top_10_sales_percentage
FROM (
    SELECT
        product_id,
        SUM(sales) AS product_sales
    FROM superstore
    GROUP BY product_id
    ORDER BY product_sales DESC
    LIMIT 10
) AS top_products;



-- What percentage of total losses comes from the top 10 loss-making products?
SELECT
    ROUND(
        (ABS(SUM(top_losses.product_loss)) /
        (SELECT ABS(SUM(profit))
         FROM superstore
         WHERE profit < 0)) * 100,
        2
    ) AS top_10_loss_percentage
FROM (
    SELECT
        product_id,
        SUM(profit) AS product_loss
    FROM superstore
    GROUP BY product_id
    HAVING SUM(profit) < 0
    ORDER BY product_loss ASC
    LIMIT 10
) AS top_losses;



-- Which category and sub-category combinations have the highest profit margins?
SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY
    category,
    sub_category
ORDER BY profit_margin DESC;



-- Which products have high sales volume but consistently negative profits?
SELECT
    product_id,
    product_name,
    category,
    sub_category,
    SUM(quantity) AS total_quantity_sold,
    COUNT(*) AS total_transactions,
    SUM(CASE WHEN profit < 0 THEN 1 ELSE 0 END) AS loss_transactions,
    SUM(CASE WHEN profit > 0 THEN 1 ELSE 0 END) AS profitable_transactions,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
HAVING SUM(profit) < 0
ORDER BY total_quantity_sold DESC;



-- Which customer segments and regions together generate the most profit?
SELECT
    segment,
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY
    segment,
    region
ORDER BY total_profit DESC;


-- What are the biggest sources of profit leakage in the business?
SELECT
    discount,
    COUNT(*) AS total_transactions,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND((SUM(profit) / SUM(sales)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY discount
ORDER BY total_profit ASC;
