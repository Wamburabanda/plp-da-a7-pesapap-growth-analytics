-- ==========================================
-- VALIDATION QUERY
-- Business Question:
-- Do signup dates fall within the expected range?
-- ==========================================

SELECT
    MIN(signup_date) AS earliest_signup,
    MAX(signup_date) AS latest_signup,
    COUNT(*) AS total_users
FROM users;


-- ==========================================
-- QUESTION A
-- Business Question:
-- How many users came from each acquisition channel?
-- ==========================================

SELECT
    acquisition_channel,
    COUNT(*) AS users
FROM users
GROUP BY acquisition_channel
ORDER BY users DESC;


-- ==========================================
-- QUESTION B
-- Business Question:
-- Which counties have the most registered users?
-- ==========================================

SELECT
    county,
    COUNT(*) AS users
FROM users
GROUP BY county
ORDER BY users DESC;


-- ==========================================
-- QUESTION C
-- Business Question:
-- Which products generate the highest revenue?
-- ==========================================

SELECT
    product,
    SUM(amount) AS revenue,
    COUNT(*) AS transactions
FROM transactions
GROUP BY product
ORDER BY revenue DESC;


-- ==========================================
-- QUESTION D
-- Business Question:
-- Which products have more than 2,000 transactions?
-- ==========================================

SELECT
    product,
    COUNT(*) AS transactions
FROM transactions
GROUP BY product
HAVING COUNT(*) > 2000
ORDER BY transactions DESC;


-- ==========================================
-- QUESTION E
-- Business Question:
-- What is the average transaction value per product?
-- ==========================================

SELECT
    product,
    ROUND(AVG(amount), 2) AS avg_transaction_value
FROM transactions
GROUP BY product
ORDER BY avg_transaction_value DESC;


-- ==========================================
-- QUESTION F
-- Business Question:
-- Which counties generate the highest transaction value?
-- ==========================================

SELECT
    u.county,
    SUM(t.amount) AS revenue,
    COUNT(t.txn_id) AS transactions
FROM transactions t
JOIN users u
    ON t.user_id = u.user_id
GROUP BY u.county
ORDER BY revenue DESC;


-- ==========================================
-- QUESTION G
-- Business Question:
-- What percentage of revenue comes from each product?
-- Uses CTE
-- ==========================================

WITH product_revenue AS (

    SELECT
        product,
        SUM(amount) AS revenue

    FROM transactions

    GROUP BY product

)

SELECT
    product,
    revenue,

    ROUND(
        100.0 * revenue
        /
        (
            SELECT SUM(revenue)
            FROM product_revenue
        ),
        1
    ) AS pct_share

FROM product_revenue

ORDER BY revenue DESC;


-- ==========================================
-- QUESTION H
-- Business Question:
-- How does monthly revenue change over time?
-- Uses CTE + CASE WHEN + LAG
-- ==========================================

WITH monthly_revenue AS (

    SELECT
        strftime('%Y-%m', txn_date) AS month,
        SUM(amount) AS revenue

    FROM transactions

    GROUP BY month

)

SELECT

    month,

    revenue,

    LAG(revenue)
    OVER (
        ORDER BY month
    ) AS previous_month,

    revenue
    -
    LAG(revenue)
    OVER (
        ORDER BY month
    ) AS revenue_change,

    CASE

        WHEN revenue >= 3500000
            THEN 'High Revenue'

        WHEN revenue >= 2500000
            THEN 'Medium Revenue'

        ELSE 'Low Revenue'

    END AS revenue_category

FROM monthly_revenue

ORDER BY month;
