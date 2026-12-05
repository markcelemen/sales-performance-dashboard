-- Demographic Distribution
SELECT 
	region, 
    state, 
    city, 
    COUNT(customer_key) AS total_customers
FROM customer
GROUP BY region, state, city
ORDER BY total_customers DESC;

-- Segment Performance
SELECT 
    c.segment, 
    SUM(s.sales) AS total_sales, 
    SUM(s.profit) AS total_profit, 
    SUM(s.quantity) AS total_quantity
FROM customer c
    JOIN orders o ON c.customer_key = o.customer_key
    JOIN sales s ON o.order_key = s.order_key
GROUP BY c.segment
ORDER BY total_sales DESC;

-- Geographic Insights
SELECT 
    c.region, 
    c.state, 
    c.city, 
    SUM(s.sales) AS total_sales, 
    SUM(s.profit) AS total_profit, 
    SUM(s.quantity) AS total_quantity
FROM customer c
    JOIN orders o ON c.customer_key = o.customer_key
    JOIN sales s ON o.order_key = s.order_key
GROUP BY c.region, c.state, c.city
ORDER BY total_sales DESC, total_profit DESC, total_quantity DESC;

-- Purchase Patterns
SELECT 
    c.name, 
    COUNT(DISTINCT o.order_key) AS order_frequency, 
    SUM(s.sales) / COUNT(DISTINCT o.order_key) AS avg_order_value
FROM customer c
    JOIN orders o ON c.customer_key = o.customer_key
    JOIN sales s ON o.order_key = s.order_key
GROUP BY c.customer_key, c.name
ORDER BY order_frequency DESC, avg_order_value DESC;

-- Preferred Product (most units bought per customer; needs MySQL 8+)
SELECT name, preferred_product, units
FROM (
    SELECT 
        c.customer_key, 
        c.name, 
        p.name AS preferred_product, 
        SUM(s.quantity) AS units,
        ROW_NUMBER() OVER (
            PARTITION BY c.customer_key 
            ORDER BY SUM(s.quantity) DESC, p.name
        ) AS rn
    FROM customer c
        JOIN orders o ON c.customer_key = o.customer_key
        JOIN sales s ON o.order_key = s.order_key
        JOIN product p ON s.product_key = p.product_key
    GROUP BY c.customer_key, c.name, p.product_key, p.name
) ranked
WHERE rn = 1
ORDER BY units DESC, name;
