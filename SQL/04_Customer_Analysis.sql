-- 74_top_10_customers_by_revenue

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    SUM(Quantity) AS total_units_purchased,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_spending
FROM ecommerce_analytics.merchandise_sales
WHERE CustomerID IS NOT NULL
GROUP BY CustomerID
ORDER BY total_spending DESC
LIMIT 10;





-- 75_customer_kpi_analysis

WITH customer_orders AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS order_count
    FROM ecommerce_analytics.merchandise_sales
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)

SELECT
    ROUND(
        (SELECT SUM(Quantity * UnitPrice)
         FROM ecommerce_analytics.merchandise_sales)
        /
        (SELECT COUNT(DISTINCT InvoiceNo)
         FROM ecommerce_analytics.merchandise_sales),
        2
    ) AS average_order_value,

    ROUND(
        (SELECT SUM(Quantity * UnitPrice)
         FROM ecommerce_analytics.merchandise_sales
         WHERE CustomerID IS NOT NULL)
        /
        COUNT(*),
        2
    ) AS average_revenue_per_customer,

    ROUND(
        SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_rate

FROM customer_orders;



-- 79_repeat_vs_one_time_customers

WITH customer_orders AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_orders
    FROM ecommerce_analytics.merchandise_sales
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
)

SELECT
    CASE
        WHEN total_orders = 1 THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type,

    COUNT(*) AS customer_count,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (),
        2
    ) AS customer_percentage

FROM customer_orders
GROUP BY customer_type;


-- 83_monthly_customer_trends

SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS sales_month,

    COUNT(DISTINCT CustomerID) AS unique_customers,

    COUNT(DISTINCT InvoiceNo) AS total_orders,

    ROUND(
        SUM(Quantity * UnitPrice) * 120.79, 2
    ) AS monthly_revenue_inr

FROM ecommerce_analytics.merchandise_sales

WHERE CustomerID IS NOT NULL

GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')

ORDER BY sales_month;

