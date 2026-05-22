-- A
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM olist_orders_dataset;

-- B
SELECT TOP (10) t.product_category_name_english, COUNT(*) AS category_count
FROM olist_products_dataset p
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY COUNT(*) DESC;

-- C
SELECT seller_id, sum(price) revenue
FROM olist_order_items_dataset
GROUP BY seller_id
ORDER BY revenue DESC

-- D
SELECT AVG(DATEDIFF(DAY, order_estimated_delivery_date, order_delivered_customer_date)) AS average_delivery_delay
FROM olist_orders_dataset;

-- E
SELECT TOP (1) payment_type AS most_popular_payment_method, COUNT(*) AS count_used
FROM olist_order_payments_dataset
GROUP BY payment_type
ORDER BY COUNT(*) DESC;

-- F
SELECT DATENAME(MONTH, o.order_purchase_timestamp) AS order_month,
    COUNT(DISTINCT o.order_id) AS order_count,
    SUM(oi.price) AS revenue
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id
GROUP BY DATENAME(MONTH, o.order_purchase_timestamp), MONTH(o.order_purchase_timestamp)
ORDER BY MONTH(order_purchase_timestamp);

-- G
SELECT t.product_category_name_english, AVG(r.review_score * 1.0) AS avg_review_score
FROM olist_order_reviews_dataset r
JOIN olist_order_items_dataset oi
    ON r.order_id = oi.order_id
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english
ORDER BY avg_review_score DESC;

-- H
SELECT TOP(20) o.customer_id, SUM(oi.price) as money_spent
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi
    ON o.order_id = oi.order_id
GROUP BY o.customer_id
ORDER BY money_spent DESC

-- I
SELECT c.customer_state, Count(o.order_id) as no_of_orders
FROM olist_customers_dataset c
JOIN olist_orders_dataset o
    ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY no_of_orders DESC

-- J
SELECT s.seller_id, s.seller_state, SUM(oi.price) AS revenue,
RANK() OVER (PARTITION BY s.seller_state ORDER BY SUM(oi.price) DESC) AS revenue_rank
FROM olist_order_items_dataset oi
JOIN olist_sellers_dataset s
    ON oi.seller_id = s.seller_id
GROUP BY s.seller_id, s.seller_state
ORDER BY s.seller_state, revenue_rank;

-- K
WITH seller_performance AS (
    SELECT oi.seller_id, COUNT(*) AS items_sold, SUM(oi.price) AS revenue
    FROM olist_order_items_dataset oi
    JOIN olist_orders_dataset o
        ON oi.order_id = o.order_id
    WHERE YEAR(o.order_purchase_timestamp) = 2018
    GROUP BY oi.seller_id
)
SELECT seller_id, items_sold, revenue,
    CASE 
        WHEN ntile_items = 1 OR ntile_rev = 1 THEN 'Below Target'
        WHEN ntile_items = 2 OR ntile_rev = 2 THEN 'Within Target'
        ELSE 'Above Target'
    END AS target_flag
FROM (
    SELECT *,NTILE(3) OVER (ORDER BY items_sold ASC) AS ntile_items,
            NTILE(3) OVER (ORDER BY revenue ASC) AS ntile_rev
    FROM seller_performance
) ranked;


-- VIEW A
CREATE VIEW CustomerOrderSummary AS
SELECT o.customer_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price) AS total_spent,
    AVG(oi.price) AS avg_order_value
FROM olist_orders_dataset o
JOIN olist_order_items_dataset oi 
    ON o.order_id = oi.order_id
GROUP BY o.customer_id;

SELECT * FROM CustomerOrderSummary WHERE total_spent > 100;


-- VIEW B
CREATE VIEW SellerPerformance AS
SELECT oi.seller_id,
    COUNT(*) AS items_sold,
    SUM(oi.price) AS total_revenue,
    AVG(r.review_score * 1.0) AS avg_review_score
FROM olist_order_items_dataset oi
JOIN olist_orders_dataset o
    ON oi.order_id = o.order_id
LEFT JOIN olist_order_reviews_dataset r
    ON o.order_id = r.order_id
GROUP BY oi.seller_id;

SELECT * FROM SellerPerformance ORDER BY total_revenue DESC;


-- VIEW C
CREATE VIEW ProductCategorySale AS
SELECT 
    t.product_category_name_english,
    COUNT(DISTINCT oi.order_id) AS total_orders,
    COUNT(*) AS items_sold,
    SUM(oi.price) AS total_revenue
FROM olist_order_items_dataset oi
JOIN olist_products_dataset p
    ON oi.product_id = p.product_id
LEFT JOIN product_category_name_translation t
    ON p.product_category_name = t.product_category_name
GROUP BY t.product_category_name_english;

SELECT * FROM ProductCategorySale ORDER BY total_revenue DESC;


-- PROC A
CREATE PROCEDURE GetTop10Customer
AS
BEGIN
    SELECT TOP 10 o.customer_id, SUM(oi.price) AS total_spent
    FROM olist_orders_dataset o
    JOIN olist_order_items_dataset oi
        ON o.order_id = oi.order_id
    GROUP BY o.customer_id
    ORDER BY total_spent DESC;
END;

EXEC GetTop10Customer;


-- PROC B
CREATE PROCEDURE GetTop5Sellers
    @startDate DATE,
    @endDate DATE
AS
BEGIN
    SELECT TOP 5 oi.seller_id, SUM(oi.price) AS total_revenue
    FROM olist_order_items_dataset oi
    JOIN olist_orders_dataset o
        ON oi.order_id = o.order_id
    WHERE o.order_purchase_timestamp BETWEEN @startDate AND @endDate
    GROUP BY oi.seller_id
    ORDER BY total_revenue DESC;
END;

EXEC GetTop5Sellers @startDate = '2017-01-01', @endDate = '2017-12-31';