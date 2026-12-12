-- 86_revenue_reconciliation_check

SELECT
    COUNT(DISTINCT InvoiceNo) AS total_orders,

    ROUND(
        SUM(Quantity * UnitPrice), 2
    ) AS total_revenue_gbp,

    ROUND(
        SUM(Quantity * UnitPrice) * 120.79, 2
    ) AS total_revenue_inr

FROM ecommerce_analytics.merchandise_sales;





-- 87_order_category_reconciliation

WITH order_values AS (
    SELECT
        InvoiceNo,
        SUM(Quantity * UnitPrice) AS order_value_gbp
    FROM ecommerce_analytics.merchandise_sales
    GROUP BY InvoiceNo
)

SELECT
    CASE
        WHEN order_value_gbp < 100 THEN 'Low Value'
        WHEN order_value_gbp < 500 THEN 'Medium Value'
        ELSE 'High Value'
    END AS order_category,

    COUNT(*) AS total_orders,

    ROUND(SUM(order_value_gbp), 2) AS category_revenue_gbp,

    ROUND(SUM(order_value_gbp) * 120.79, 2) AS category_revenue_inr

FROM order_values

GROUP BY order_category
ORDER BY category_revenue_gbp DESC;




-- 88_overall_business_kpi_summary

WITH customer_orders AS (
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS total_orders
    FROM ecommerce_analytics.merchandise_sales
    WHERE CustomerID IS NOT NULL
    GROUP BY CustomerID
),

customer_revenue AS (
    SELECT
        SUM(Quantity * UnitPrice) AS identifiable_customer_revenue
    FROM ecommerce_analytics.merchandise_sales
    WHERE CustomerID IS NOT NULL
)

SELECT
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CustomerID) AS total_customers,
    SUM(Quantity) AS total_units_sold,

    ROUND(SUM(Quantity * UnitPrice), 2)
        AS total_revenue_gbp,

    ROUND(SUM(Quantity * UnitPrice) * 120.79, 2)
        AS total_revenue_inr,

    ROUND(SUM(Quantity * UnitPrice) /
        COUNT(DISTINCT InvoiceNo), 2)
        AS average_order_value_gbp,

    ROUND(SUM(Quantity * UnitPrice) * 120.79 /
        COUNT(DISTINCT InvoiceNo), 2)
        AS average_order_value_inr,

    ROUND((SELECT identifiable_customer_revenue
        FROM customer_revenue) /
        COUNT(DISTINCT CustomerID), 2)
        AS average_revenue_per_customer_gbp,

    ROUND((SELECT identifiable_customer_revenue
        FROM customer_revenue) * 120.79 /
        COUNT(DISTINCT CustomerID), 2)
        AS average_revenue_per_customer_inr,

    (SELECT ROUND(
        SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*), 2)
     FROM customer_orders)
        AS repeat_customer_rate

FROM ecommerce_analytics.merchandise_sales;





-- 89_database_table_verification

SHOW TABLES FROM ecommerce_analytics;




-- 90_table_row_count_verification

SELECT
    'online_retail_import' AS table_name,
    COUNT(*) AS total_rows
FROM ecommerce_analytics.online_retail_import

UNION ALL

SELECT
    'online_retail' AS table_name,
    COUNT(*) AS total_rows
FROM ecommerce_analytics.online_retail

UNION ALL

SELECT
    'online_retail_clean' AS table_name,
    COUNT(*) AS total_rows
FROM ecommerce_analytics.online_retail_clean

UNION ALL

SELECT
    'online_retail_clean_backup' AS table_name,
    COUNT(*) AS total_rows
FROM ecommerce_analytics.online_retail_clean_backup

UNION ALL

SELECT
    'merchandise_sales' AS table_name,
    COUNT(*) AS total_rows
FROM ecommerce_analytics.merchandise_sales;




-- 91_merchandise_sales_structure_verification

DESCRIBE ecommerce_analytics.merchandise_sales;




-- 92_final_sales_data_validation

SELECT
    COUNT(*) AS total_rows,

    SUM(CASE
        WHEN Quantity <= 0 THEN 1
        ELSE 0
    END) AS non_positive_quantity_rows,

    SUM(CASE
        WHEN UnitPrice <= 0 THEN 1
        ELSE 0
    END) AS non_positive_price_rows,

    SUM(CASE
        WHEN InvoiceDate IS NULL THEN 1
        ELSE 0
    END) AS missing_invoice_dates,

    SUM(CASE
        WHEN StockCode IS NULL OR TRIM(StockCode) = ''
        THEN 1
        ELSE 0
    END) AS missing_stock_codes

FROM ecommerce_analytics.merchandise_sales;




-- 93_final_duplicate_verification

SELECT
    COUNT(*) AS total_rows,

    COUNT(DISTINCT CONCAT(
        InvoiceNo, '|',
        StockCode, '|',
        COALESCE(Description, ''), '|',
        Quantity, '|',
        InvoiceDate, '|',
        UnitPrice, '|',
        COALESCE(CustomerID, ''), '|',
        Country
    )) AS unique_transaction_records

FROM ecommerce_analytics.merchandise_sales;

