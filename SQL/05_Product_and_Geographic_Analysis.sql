
-- 72_top_10_best_selling_products

SELECT
    StockCode,
    Description,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM ecommerce_analytics.merchandise_sales
GROUP BY
    StockCode,
    Description
ORDER BY total_units_sold DESC
LIMIT 10;




-- 73_top_10_products_by_revenue

SELECT
    StockCode,
    Description,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM ecommerce_analytics.merchandise_sales
GROUP BY
    StockCode,
    Description
ORDER BY total_revenue DESC
LIMIT 10;



-- 76_country_sales_analysis

SELECT
    Country,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    COUNT(DISTINCT CustomerID) AS total_customers,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(Quantity * UnitPrice), 2) AS revenue_gbp,
    ROUND(SUM(Quantity * UnitPrice) * 120.79, 2) AS revenue_inr
FROM ecommerce_analytics.merchandise_sales
GROUP BY Country
ORDER BY revenue_gbp DESC;




-- 77_uk_revenue_contribution

SELECT
    ROUND(
        SUM(CASE
            WHEN Country = 'United Kingdom'
            THEN Quantity * UnitPrice
            ELSE 0
        END), 2
    ) AS uk_revenue_gbp,

    ROUND(
        SUM(Quantity * UnitPrice), 2
    ) AS total_revenue_gbp,

    ROUND(
        SUM(CASE
            WHEN Country = 'United Kingdom'
            THEN Quantity * UnitPrice
            ELSE 0
        END) * 100.0
        / SUM(Quantity * UnitPrice), 2
    ) AS uk_revenue_percentage

FROM ecommerce_analytics.merchandise_sales;


-- 80_top_10_countries_by_customers

SELECT
    Country,
    COUNT(DISTINCT CustomerID) AS total_customers,
    COUNT(DISTINCT InvoiceNo) AS total_orders,
    ROUND(SUM(Quantity * UnitPrice), 2) AS revenue_gbp,
    ROUND(SUM(Quantity * UnitPrice) * 120.79, 2) AS revenue_inr
FROM ecommerce_analytics.merchandise_sales
WHERE CustomerID IS NOT NULL
GROUP BY Country
ORDER BY total_customers DESC
LIMIT 10;



-- 81_country_revenue_per_customer

SELECT
    Country,
    COUNT(DISTINCT CustomerID) AS total_customers,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue_gbp,

    ROUND(
        SUM(Quantity * UnitPrice) * 120.79, 2
    ) AS total_revenue_inr,

    ROUND(
        SUM(Quantity * UnitPrice)
        / COUNT(DISTINCT CustomerID), 2
    ) AS revenue_per_customer_gbp,

    ROUND(
        SUM(Quantity * UnitPrice) * 120.79
        / COUNT(DISTINCT CustomerID), 2
    ) AS revenue_per_customer_inr

FROM ecommerce_analytics.merchandise_sales
WHERE CustomerID IS NOT NULL
GROUP BY Country
ORDER BY revenue_per_customer_gbp DESC;



-- 82_high_value_markets

SELECT
    Country,
    COUNT(DISTINCT CustomerID) AS total_customers,

    ROUND(
        SUM(Quantity * UnitPrice) * 120.79, 2
    ) AS total_revenue_inr,

    ROUND(
        SUM(Quantity * UnitPrice) * 120.79
        / COUNT(DISTINCT CustomerID), 2
    ) AS revenue_per_customer_inr

FROM ecommerce_analytics.merchandise_sales
WHERE CustomerID IS NOT NULL

GROUP BY Country

HAVING COUNT(DISTINCT CustomerID) >= 10

ORDER BY revenue_per_customer_inr DESC;


-- 84_product_revenue_contribution

SELECT
    StockCode,
    Description,

    ROUND(
        SUM(Quantity * UnitPrice) * 120.79, 2
    ) AS product_revenue_inr,

    ROUND(
        SUM(Quantity * UnitPrice) * 100.0
        / (SELECT SUM(Quantity * UnitPrice)
           FROM ecommerce_analytics.merchandise_sales),
        2
    ) AS revenue_contribution_percentage

FROM ecommerce_analytics.merchandise_sales

GROUP BY StockCode, Description

ORDER BY product_revenue_inr DESC

LIMIT 10;



