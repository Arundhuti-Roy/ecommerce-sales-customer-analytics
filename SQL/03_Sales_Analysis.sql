-- 71_monthly_sales_analysis

SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS sales_month,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    SUM(Quantity) AS units_sold,
    ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue
FROM ecommerce_analytics.merchandise_sales
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY sales_month;


-- 78_monthly_average_order_value

SELECT
    DATE_FORMAT(InvoiceDate, '%Y-%m') AS sales_month,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    ROUND(SUM(Quantity * UnitPrice), 2) AS monthly_revenue_gbp,
    ROUND(
        SUM(Quantity * UnitPrice)
        / COUNT(DISTINCT InvoiceNo), 2
    ) AS average_order_value_gbp,
    ROUND(
        SUM(Quantity * UnitPrice)
        / COUNT(DISTINCT InvoiceNo) * 120.79, 2
    ) AS average_order_value_inr
FROM ecommerce_analytics.merchandise_sales
GROUP BY DATE_FORMAT(InvoiceDate, '%Y-%m')
ORDER BY sales_month;



-- 85_order_value_distribution

WITH order_values AS (
    SELECT
        InvoiceNo,
        SUM(Quantity * UnitPrice) AS order_value_gbp
    FROM ecommerce_analytics.merchandise_sales
    GROUP BY InvoiceNo
),

categorized_orders AS (
    SELECT
        CASE
            WHEN order_value_gbp < 100 THEN 'Low Value'
            WHEN order_value_gbp < 500 THEN 'Medium Value'
            ELSE 'High Value'
        END AS order_category,
        order_value_gbp
    FROM order_values
),

category_summary AS (
    SELECT
        order_category,
        COUNT(*) AS total_orders,
        SUM(order_value_gbp) AS total_revenue_gbp
    FROM categorized_orders
    GROUP BY order_category
)

SELECT
    order_category,
    total_orders,

    ROUND(
        total_orders * 100.0 /
        SUM(total_orders) OVER (),
        2
    ) AS order_percentage,

    ROUND(total_revenue_gbp * 120.79, 2)
        AS total_revenue_inr

FROM category_summary

ORDER BY
    CASE order_category
        WHEN 'Low Value' THEN 1
        WHEN 'Medium Value' THEN 2
        WHEN 'High Value' THEN 3
    END;