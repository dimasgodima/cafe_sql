-- The total amount for each sold drink is calculated.
SELECT coffee_name, count(*) AS sales_count 
from coffe_table
GROUP by coffee_name
order by sales_count DESC; 

-- The total revenue for each drink is calculated.
SELECT 
    coffee_name,
    COUNT(*) AS sales_count,
    SUM(money) AS total_revenue
FROM coffe_table
GROUP BY coffee_name
ORDER BY total_revenue DESC;

-- The total count for each payment method is calculated.
SELECT  cash_type, COUNT(*) AS count_cash_type
from coffe_table
GROUP by  cash_type ; 

-- Sales statistics for each hour of the coffee shop’s operation are calculated.
SELECT hour,  COUNT(*) AS sales_count 
from coffe_table
GROUP by hour 
ORDER BY  sales_count  DESC; 

-- The top days by number of sales are identified.
select dates, COUNT(*) AS sales_count 
FROM coffe_table
GROUP by dates
ORDER BY  sales_count  DESC 
LIMIT 10; 

-- The total number of drinks sold is calculated for each day of the week.
SELECT 
    CASE strftime('%w', '20' || substr(dates, 7, 2) || '-' || substr(dates, 4, 2) || '-' || substr(dates, 1, 2))
        WHEN '0' THEN 'Sunday'
        WHEN '1' THEN 'Monday'
        WHEN '2' THEN 'Tuesday'
        WHEN '3' THEN 'Wednesday'
        WHEN '4' THEN 'Thursday'
        WHEN '5' THEN 'Friday'
        WHEN '6' THEN 'Saturday'
    END AS day_of_week,
    COUNT(*) AS drinks_sold
FROM coffe_table
GROUP BY day_of_week
ORDER BY day_of_week;

-- Checking for changes in product prices over the entire period 
SELECT
    coffee_name,
    GROUP_CONCAT(money, ', ') AS prices,
    CASE
        WHEN COUNT(*) > 1 THEN 'Yes'
        ELSE 'No'
    END AS price_changed
FROM (
    SELECT DISTINCT coffee_name, money
    FROM coffe_table
) AS sub
GROUP BY coffee_name
ORDER BY coffee_name;
