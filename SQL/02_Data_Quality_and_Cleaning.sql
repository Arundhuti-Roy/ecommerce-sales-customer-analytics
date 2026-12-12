-- 03_missing_values_check

SELECT
    COUNT(*) AS total_rows,
    SUM(InvoiceNo IS NULL) AS missing_invoice_no,
    SUM(StockCode IS NULL) AS missing_stock_code,
    SUM(Description IS NULL) AS missing_description,
    SUM(Quantity IS NULL) AS missing_quantity,
    SUM(InvoiceDate IS NULL) AS missing_invoice_date,
    SUM(UnitPrice IS NULL) AS missing_unit_price,
    SUM(CustomerID IS NULL) AS missing_customer_id,
    SUM(Country IS NULL) AS missing_country
FROM ecommerce_analytics.online_retail_import;

-- Missing CustomerID percentage

SELECT
    COUNT(*) AS total_rows,
    SUM(CustomerID IS NULL) AS missing_customer_ids,
    ROUND(
        SUM(CustomerID IS NULL) * 100.0 / COUNT(*),
        2
    ) AS missing_customer_percentage
FROM ecommerce_analytics.online_retail_import;





-- 04_empty_strings_check

SELECT
    SUM(TRIM(InvoiceNo) = '') AS empty_invoice_no,
    SUM(TRIM(StockCode) = '') AS empty_stock_code,
    SUM(TRIM(Description) = '') AS empty_description,
    SUM(TRIM(InvoiceDate) = '') AS empty_invoice_date,
    SUM(TRIM(CustomerID) = '') AS empty_customer_id,
    SUM(TRIM(Country) = '') AS empty_country
FROM ecommerce_analytics.online_retail_import;




-- 05_duplicate_records_check

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    COUNT(*) AS duplicate_count
FROM ecommerce_analytics.online_retail_import
GROUP BY
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
HAVING COUNT(*) > 1
ORDER BY duplicate_count DESC
LIMIT 20;




-- 06_duplicate_records_summary

SELECT
    COUNT(*) AS duplicate_groups,
    SUM(duplicate_count - 1) AS excess_duplicate_rows
FROM (
    SELECT
        COUNT(*) AS duplicate_count
    FROM ecommerce_analytics.online_retail_import
    GROUP BY
        InvoiceNo,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        CustomerID,
        Country
    HAVING COUNT(*) > 1
) AS duplicate_summary;





-- 07_cancelled_transactions_check

SELECT
    COUNT(*) AS total_rows,
    SUM(LEFT(InvoiceNo, 1) = 'C') AS cancelled_rows,
    COUNT(DISTINCT CASE
        WHEN LEFT(InvoiceNo, 1) = 'C'
        THEN InvoiceNo
    END) AS cancelled_invoices
FROM ecommerce_analytics.online_retail_import;





-- 08_quantity_analysis

SELECT
    COUNT(*) AS total_rows,
    SUM(Quantity > 0) AS positive_quantity_rows,
    SUM(Quantity = 0) AS zero_quantity_rows,
    SUM(Quantity < 0) AS negative_quantity_rows,
    MIN(Quantity) AS minimum_quantity,
    MAX(Quantity) AS maximum_quantity
FROM ecommerce_analytics.online_retail_import;





-- 09_extreme_positive_quantities

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_import
WHERE Quantity > 0
ORDER BY Quantity DESC
LIMIT 10;





-- 10_extreme_negative_quantities

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_import
WHERE Quantity < 0
ORDER BY Quantity ASC
LIMIT 10;





-- 11_negative_quantity_cancellation_comparison

SELECT
    COUNT(*) AS total_negative_rows,
    SUM(LEFT(InvoiceNo, 1) = 'C' AND Quantity < 0)
        AS negative_cancelled_rows,
    SUM(LEFT(InvoiceNo, 1) <> 'C' AND Quantity < 0)
        AS negative_non_cancelled_rows
FROM ecommerce_analytics.online_retail_import
WHERE Quantity < 0;





-- 12_unitprice_analysis

SELECT
    COUNT(*) AS total_rows,
    SUM(UnitPrice > 0) AS positive_price_rows,
    SUM(UnitPrice = 0) AS zero_price_rows,
    SUM(UnitPrice < 0) AS negative_price_rows,
    MIN(UnitPrice) AS minimum_price,
    MAX(UnitPrice) AS maximum_price
FROM ecommerce_analytics.online_retail_import;





-- 13_zero_price_inspection

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_import
WHERE UnitPrice = 0
ORDER BY Quantity DESC
LIMIT 20;





-- 14_zero_price_patterns

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count,
    SUM(Quantity) AS total_quantity
FROM ecommerce_analytics.online_retail_import
WHERE UnitPrice = 0
GROUP BY
    StockCode,
    Description
ORDER BY record_count DESC
LIMIT 20;





-- 15_negative_price_inspection

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_import
WHERE UnitPrice < 0;





-- 16_high_unitprice_inspection

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_import
WHERE UnitPrice > 0
ORDER BY UnitPrice DESC
LIMIT 10;





-- 17_special_entry_summary

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count,
    SUM(Quantity) AS total_quantity,
    MIN(UnitPrice) AS minimum_price,
    MAX(UnitPrice) AS maximum_price
FROM ecommerce_analytics.online_retail_import
WHERE UPPER(TRIM(Description)) IN ('AMAZON FEE', 'MANUAL')
GROUP BY
    StockCode,
    Description
ORDER BY record_count DESC;





-- 18_manual_entries_inspection

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_import
WHERE StockCode = 'M'
ORDER BY UnitPrice DESC
LIMIT 10;





-- 19_high_price_non_special_entries

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_import
WHERE StockCode <> 'M'
  AND StockCode <> 'AMAZONFEE'
  AND UnitPrice > 0
ORDER BY UnitPrice DESC
LIMIT 10;





-- 20_special_stockcode_summary

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count,
    SUM(Quantity) AS total_quantity,
    MIN(UnitPrice) AS minimum_price,
    MAX(UnitPrice) AS maximum_price
FROM ecommerce_analytics.online_retail_import
WHERE StockCode IN ('B', 'POST', 'DOT', 'D')
GROUP BY
    StockCode,
    Description
ORDER BY record_count DESC;





-- 21_high_price_remaining_records

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_import
WHERE StockCode NOT IN ('M', 'AMAZONFEE', 'POST', 'DOT', 'D', 'B')
  AND UnitPrice > 1000
ORDER BY UnitPrice DESC;





-- 22_invoice_date_validation

SELECT
    COUNT(*) AS total_rows,
    MIN(InvoiceDate) AS earliest_raw_date,
    MAX(InvoiceDate) AS latest_raw_date,
    MIN(STR_TO_DATE(InvoiceDate, '%d-%m-%Y %H:%i')) AS earliest_datetime,
    MAX(STR_TO_DATE(InvoiceDate, '%d-%m-%Y %H:%i')) AS latest_datetime,
    SUM(STR_TO_DATE(InvoiceDate, '%d-%m-%Y %H:%i') IS NULL)
        AS invalid_date_rows
FROM ecommerce_analytics.online_retail_import;





-- 23_invoice_date_string_length

SELECT
    LENGTH(InvoiceDate) AS date_string_length,
    COUNT(*) AS record_count,
    MIN(InvoiceDate) AS example_min_value,
    MAX(InvoiceDate) AS example_max_value
FROM ecommerce_analytics.online_retail_import
GROUP BY LENGTH(InvoiceDate)
ORDER BY date_string_length;





-- 24_invoice_number_prefix_analysis
SELECT
    LEFT(InvoiceNo, 1) AS invoice_prefix,
    COUNT(*) AS record_count,
    COUNT(DISTINCT InvoiceNo) AS unique_invoice_count
FROM ecommerce_analytics.online_retail_import
GROUP BY LEFT(InvoiceNo, 1)
ORDER BY record_count DESC;





-- 25_a_prefix_invoice_inspection

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_import
WHERE LEFT(InvoiceNo, 1) = 'A'
ORDER BY InvoiceNo;





-- 26_stockcode_description_consistency
SELECT
    StockCode,
    COUNT(DISTINCT Description) AS distinct_descriptions,
    COUNT(*) AS total_records
FROM ecommerce_analytics.online_retail_import
GROUP BY StockCode
HAVING COUNT(DISTINCT Description) > 1
ORDER BY distinct_descriptions DESC, total_records DESC;





-- 27_stockcode_23084_description_inspection

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count
FROM ecommerce_analytics.online_retail_import
WHERE StockCode = '23084'
GROUP BY StockCode, Description
ORDER BY record_count DESC;





-- 28_stockcode_20713_description_inspection

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count
FROM ecommerce_analytics.online_retail_import
WHERE StockCode = '20713'
GROUP BY StockCode, Description
ORDER BY record_count DESC;





-- 29_stockcode_85175_description_inspection

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count
FROM ecommerce_analytics.online_retail_import
WHERE StockCode = '85175'
GROUP BY StockCode, Description
ORDER BY record_count DESC;





-- 30_stockcode_21830_description_inspection

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count
FROM ecommerce_analytics.online_retail_import
WHERE StockCode = '21830'
GROUP BY StockCode, Description
ORDER BY record_count DESC;





-- 31_stockcode_21181_description_inspection

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count
FROM ecommerce_analytics.online_retail_import
WHERE StockCode = '21181'
GROUP BY StockCode, Description
ORDER BY record_count DESC;






-- 32_stockcode_23131_description_inspection

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count
FROM ecommerce_analytics.online_retail_import
WHERE StockCode = '23131'
GROUP BY StockCode, Description
ORDER BY record_count DESC;






-- 33_stockcode_82583_description_inspection

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count
FROM ecommerce_analytics.online_retail_import
WHERE StockCode = '82583'
GROUP BY StockCode, Description
ORDER BY record_count DESC;





-- 34_stockcode_23343_description_inspection

SELECT
    StockCode,
    Description,
    COUNT(*) AS record_count
FROM ecommerce_analytics.online_retail_import
WHERE StockCode = '23343'
GROUP BY StockCode, Description
ORDER BY record_count DESC;





-- 35_stockcode_inconsistency_summary

SELECT
    COUNT(*) AS stockcodes_with_multiple_descriptions,
    SUM(total_records) AS affected_transaction_rows
FROM (
    SELECT
        StockCode,
        COUNT(DISTINCT Description) AS distinct_descriptions,
        COUNT(*) AS total_records
    FROM ecommerce_analytics.online_retail_import
    GROUP BY StockCode
    HAVING COUNT(DISTINCT Description) > 1
) AS inconsistent_stockcodes;





-- 36_customerid_length_check
SELECT
    LENGTH(TRIM(CustomerID)) AS customer_id_length,
    COUNT(*) AS record_count
FROM ecommerce_analytics.online_retail_import
WHERE CustomerID IS NOT NULL
GROUP BY LENGTH(TRIM(CustomerID))
ORDER BY customer_id_length;





-- 37_create_clean_table

USE ecommerce_analytics;

CREATE TABLE online_retail_clean AS
SELECT *
FROM online_retail_import;





-- 38_verify_clean_table

SELECT COUNT(*) AS total_rows
FROM ecommerce_analytics.online_retail_clean;





-- 39_check_clean_table_structure

DESCRIBE ecommerce_analytics.online_retail_clean;




-- 40_convert_invoice_date


ALTER TABLE ecommerce_analytics.online_retail_clean
ADD COLUMN InvoiceDate_new DATETIME;

SET SQL_SAFE_UPDATES = 0;


UPDATE ecommerce_analytics.online_retail_clean
SET InvoiceDate_new = STR_TO_DATE(InvoiceDate, '%d-%m-%Y %H:%i');

SET SQL_SAFE_UPDATES = 1;





-- 41_verify_converted_dates

DESCRIBE ecommerce_analytics.online_retail_clean;
SELECT
    InvoiceDate,
    InvoiceDate_new
FROM ecommerce_analytics.online_retail_clean
LIMIT 10;




-- 42_replace_invoice_date

-- Remove the original VARCHAR date column
ALTER TABLE ecommerce_analytics.online_retail_clean
DROP COLUMN InvoiceDate;

-- Rename the converted DATETIME column
ALTER TABLE ecommerce_analytics.online_retail_clean
RENAME COLUMN InvoiceDate_new TO InvoiceDate;



-- 43_verify_final_date_structure

DESCRIBE ecommerce_analytics.online_retail_clean;




-- 44_duplicate_records_check_clean

SELECT
    COUNT(*) AS duplicate_groups,
    SUM(record_count - 1) AS excess_duplicate_rows
FROM (
    SELECT COUNT(*) AS record_count
    FROM ecommerce_analytics.online_retail_clean
    GROUP BY
        InvoiceNo,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        CustomerID,
        Country
    HAVING COUNT(*) > 1
) AS duplicates;



-- 45_inspect_duplicate_examples

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country,
    COUNT(*) AS occurrences
FROM ecommerce_analytics.online_retail_clean
GROUP BY
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country
HAVING COUNT(*) > 1
ORDER BY occurrences DESC
LIMIT 10;



-- 46_add_row_identifier

ALTER TABLE ecommerce_analytics.online_retail_clean
ADD COLUMN row_id BIGINT AUTO_INCREMENT PRIMARY KEY FIRST;




-- 47_verify_row_identifier

SELECT
    COUNT(*) AS total_rows,
    COUNT(row_id) AS rows_with_id,
    COUNT(DISTINCT row_id) AS unique_ids
FROM ecommerce_analytics.online_retail_clean;






-- 48_remove_exact_duplicates.

CREATE TABLE ecommerce_analytics.online_retail_deduplicated
LIKE ecommerce_analytics.online_retail_clean;

INSERT INTO ecommerce_analytics.online_retail_deduplicated
(
    row_id,
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    UnitPrice,
    CustomerID,
    Country,
    InvoiceDate
)
SELECT
    MIN(row_id),
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    UnitPrice,
    CustomerID,
    Country,
    InvoiceDate
FROM ecommerce_analytics.online_retail_clean
GROUP BY
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    Country;



-- 49_verify_duplicate_removal

SELECT
    COUNT(*) AS duplicate_groups,
    COALESCE(SUM(record_count - 1), 0) AS excess_duplicate_rows
FROM (
    SELECT COUNT(*) AS record_count
    FROM ecommerce_analytics.online_retail_deduplicated
    GROUP BY
        InvoiceNo,
        StockCode,
        Description,
        Quantity,
        InvoiceDate,
        UnitPrice,
        CustomerID,
        Country
    HAVING COUNT(*) > 1
) AS duplicates;




-- 50_backup_original_clean_table

RENAME TABLE
    ecommerce_analytics.online_retail_clean
TO
    ecommerce_analytics.online_retail_clean_backup;




-- 51_rename_deduplicated_table

RENAME TABLE
    ecommerce_analytics.online_retail_deduplicated
TO
    ecommerce_analytics.online_retail_clean;




-- 52_verify_final_clean_table

SELECT
    COUNT(*) AS total_rows
FROM ecommerce_analytics.online_retail_clean;




-- 53_missing_customerid_check_clean

SELECT
    COUNT(*) AS total_rows,
    SUM(CustomerID IS NULL) AS missing_customer_ids,
    ROUND(
        SUM(CustomerID IS NULL) * 100.0 / COUNT(*),
        2
    ) AS missing_percentage
FROM ecommerce_analytics.online_retail_clean;




-- 54_empty_description_check_clean

SELECT
    COUNT(*) AS total_rows,
    SUM(Description IS NULL) AS null_descriptions,
    SUM(TRIM(Description) = '') AS empty_descriptions
FROM ecommerce_analytics.online_retail_clean;




-- 55_quantity_check_clean

SELECT
    COUNT(*) AS total_rows,
    SUM(Quantity > 0) AS positive_quantity_rows,
    SUM(Quantity = 0) AS zero_quantity_rows,
    SUM(Quantity < 0) AS negative_quantity_rows,
    MIN(Quantity) AS minimum_quantity,
    MAX(Quantity) AS maximum_quantity
FROM ecommerce_analytics.online_retail_clean;




-- 56_negative_quantity_cancellation_check

SELECT
    COUNT(*) AS total_negative_rows,
    SUM(InvoiceNo LIKE 'C%') AS cancellation_rows,
    SUM(InvoiceNo NOT LIKE 'C%') AS non_cancellation_rows
FROM ecommerce_analytics.online_retail_clean
WHERE Quantity < 0;




-- 57_unitprice_check_clean

SELECT
    COUNT(*) AS total_rows,
    SUM(UnitPrice > 0) AS positive_price_rows,
    SUM(UnitPrice = 0) AS zero_price_rows,
    SUM(UnitPrice < 0) AS negative_price_rows,
    MIN(UnitPrice) AS minimum_unit_price,
    MAX(UnitPrice) AS maximum_unit_price
FROM ecommerce_analytics.online_retail_clean;




-- 58_verify_clean_table_structure

DESCRIBE ecommerce_analytics.online_retail_clean;




-- 59_cancellation_invoice_check_clean

SELECT
    COUNT(*) AS cancellation_rows,
    COUNT(DISTINCT InvoiceNo) AS unique_cancellation_invoices
FROM ecommerce_analytics.online_retail_clean
WHERE InvoiceNo LIKE 'C%';


-- 61_negative_unitprice_inspection

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_clean
WHERE UnitPrice < 0;


-- 63_high_unitprice_inspection

SELECT
    InvoiceNo,
    StockCode,
    Description,
    Quantity,
    UnitPrice,
    CustomerID,
    Country
FROM ecommerce_analytics.online_retail_clean
WHERE UnitPrice > 1000
  AND StockCode NOT IN (
      'M',
      'AMAZONFEE',
      'POST',
      'DOT',
      'D',
      'B'
  )
ORDER BY UnitPrice DESC;




-- 64_invoice_date_range_check

SELECT
    MIN(InvoiceDate) AS earliest_invoice_date,
    MAX(InvoiceDate) AS latest_invoice_date,
    COUNT(*) AS total_rows
FROM ecommerce_analytics.online_retail_clean;




-- 65_customerid_format_check

SELECT
    COUNT(*) AS total_non_null_customer_ids,
    SUM(LENGTH(TRIM(CustomerID)) = 5) AS five_character_ids,
    SUM(LENGTH(TRIM(CustomerID)) <> 5) AS other_length_ids
FROM ecommerce_analytics.online_retail_clean
WHERE CustomerID IS NOT NULL;



-- 66_final_null_value_check

SELECT
    COUNT(*) AS total_rows,
    SUM(InvoiceNo IS NULL) AS missing_invoice_no,
    SUM(StockCode IS NULL) AS missing_stock_code,
    SUM(Description IS NULL) AS missing_description,
    SUM(Quantity IS NULL) AS missing_quantity,
    SUM(InvoiceDate IS NULL) AS missing_invoice_date,
    SUM(UnitPrice IS NULL) AS missing_unit_price,
    SUM(CustomerID IS NULL) AS missing_customer_id,
    SUM(Country IS NULL) AS missing_country
FROM ecommerce_analytics.online_retail_clean;



-- 67_final_cleaning_summary

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT InvoiceNo) AS unique_invoices,
    COUNT(DISTINCT StockCode) AS unique_stock_codes,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    COUNT(DISTINCT Country) AS unique_countries,
    MIN(InvoiceDate) AS first_transaction,
    MAX(InvoiceDate) AS last_transaction
FROM ecommerce_analytics.online_retail_clean;



-- 68_merchandise_sales_eligibility_check

SELECT
    COUNT(*) AS eligible_sales_rows,
    COUNT(DISTINCT InvoiceNo) AS unique_sales_invoices,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM ecommerce_analytics.online_retail_clean
WHERE InvoiceNo NOT LIKE 'C%'
  AND Quantity > 0
  AND UnitPrice > 0
  AND StockCode NOT IN (
      'M',
      'POST',
      'DOT',
      'D',
      'AMAZONFEE',
      'B',
      'CRUK',
      'BANK CHARGES'
  );




-- 69_create_merchandise_sales_table

CREATE TABLE ecommerce_analytics.merchandise_sales AS
SELECT *
FROM ecommerce_analytics.online_retail_clean
WHERE InvoiceNo NOT LIKE 'C%'
  AND Quantity > 0
  AND UnitPrice > 0
  AND StockCode NOT IN (
      'M',
      'POST',
      'DOT',
      'D',
      'AMAZONFEE',
      'B',
      'CRUK',
      'BANK CHARGES'
  );




-- 70_verify_merchandise_sales_table

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT InvoiceNo) AS unique_invoices,
    COUNT(DISTINCT CustomerID) AS unique_customers,
    SUM(Quantity) AS total_units_sold,
    ROUND(SUM(Quantity * UnitPrice), 2) AS total_revenue
FROM ecommerce_analytics.merchandise_sales;

