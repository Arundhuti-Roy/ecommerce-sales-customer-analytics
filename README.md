# E-Commerce Sales & Customer Analytics

An end-to-end data analytics project focused on analysing e-commerce sales performance, customer behaviour, product performance, and geographical revenue distribution using **MySQL and Power BI**.

## 1. Project Overview

This project analyses transactional data from an online retail business to uncover meaningful patterns in sales, customer purchasing behaviour, and product performance.

The project follows an end-to-end analytics workflow, covering dataset inspection, data quality assessment, SQL-based data cleaning, exploratory analysis, KPI validation, and interactive dashboard development.

The ultimate objective is to translate raw transactional data into actionable business insights that support data-driven decision-making.

## 2. Business Objectives

- Analyse overall sales and revenue performance.
- Identify monthly revenue and order volume trends.
- Evaluate customer purchasing behaviour and repeat customer activity.
- Identify top-performing products and countries.
- Examine order value distribution.
- Develop actionable recommendations to improve business performance.

## 3. Dataset

**Dataset:** Online Retail  
**Source:** UCI Machine Learning Repository  
**File:** `Online Retail.xlsx`

The dataset contains transactional records from a UK-based online retail business.

Key attributes include:

- InvoiceNo – Invoice number identifying each transaction.
- StockCode – Product code.
- Description – Product description.
- Quantity – Number of units purchased.
- InvoiceDate – Date and time of transaction.
- UnitPrice – Price per unit.
- CustomerID – Unique customer identifier.
- Country – Customer's country.

The original dataset is stored in the `Data` folder.

## 4. Tools & Technologies

| Tool | Purpose |
|---|---|
| MySQL | Database setup, data cleaning, transformation, and SQL analysis |
| Microsoft Power BI | Interactive dashboard development and visualization |

## 5. Project Workflow

### 5.1 Database Setup and Data Import
- Set up the MySQL database.
- Imported the original retail dataset.
- Prepared the data for quality assessment and analysis.

### 5.2 Data Quality Assessment and Cleaning
- Examined dataset structure and data quality.
- Identified missing values, duplicates, and invalid records.
- Performed data cleaning and preparation using SQL.
- Created a cleaned dataset for subsequent analysis.

### 5.3 SQL Analysis
Performed SQL-based analysis across different business areas:

- Sales and revenue analysis.
- Customer behaviour and repeat purchasing analysis.
- Product performance analysis.
- Geographic revenue analysis.
- KPI calculation and final validation.

### 5.4 Power BI Dashboard Development
- Connected Power BI to the prepared MySQL dataset.
- Developed DAX measures for key performance indicators.
- Created interactive visualizations.
- Added slicers to enable filtering and exploration of the data.

## 6. Power BI Dashboard

The interactive dashboard presents six key performance indicators:

1. Total Revenue
2. Total Orders
3. Total Customers
4. Repeat Customer Rate
5. Average Order Value
6. Units Sold

The dashboard also includes:

- Monthly Revenue Trend
- Top 10 Countries by Revenue
- Monthly Order Volume
- Order Value Distribution
- Top 10 Products by Revenue

### Dashboard Overview

![Dashboard Overview](Screenshots/Dashboard_Overview.png)

### Revenue Analysis

![Revenue Analysis](Screenshots/Revenue_Analysis.png)

### Customer Analysis

![Customer Analysis](Screenshots/Customer_Analysis.png)

## 7. Key Business Insights

The analysis focuses on the following areas:

- **Sales Performance:** Evaluating monthly revenue trends and identifying fluctuations in sales.
- **Geographical Performance:** Comparing revenue contributions across countries and identifying important markets.
- **Customer Behaviour:** Examining customer activity and repeat purchasing patterns.
- **Order Value Distribution:** Understanding how orders are distributed across different order value categories.
- **Product Performance:** Identifying products that contribute significantly to overall revenue.

Detailed findings and supporting analysis are available in the `Documentation` folder.

## 8. Business Recommendations

Based on the analysis, the project explores opportunities to:

- Strengthen customer retention through targeted engagement and loyalty initiatives.
- Explore growth opportunities in international markets.
- Use monthly sales trends to improve campaign planning.
- Monitor high-performing products to support inventory decisions.
- Introduce product bundles and upselling strategies to improve order value.
- Monitor key business KPIs regularly to evaluate performance.

The detailed insights and recommendations are documented separately in the project files.

## 9. Repository Structure

```text
ecommerce-sales-customer-analytics/
│
├── Data/
│   └── Online Retail.xlsx
│
├── Documentation/
│   ├── 01_Dataset_Information.txt
│   ├── 02_Business_Problem_Statement.txt
│   ├── 03_Data_Quality_Assessment.txt
│   ├── 04_SQL_Analysis_Findings.txt
│   └── 05_Business_Insights_and_Recommendations.txt
│
├── SQL/
│   ├── 01_Database_Setup_and_Import.sql
│   ├── 02_Data_Quality_and_Cleaning.sql
│   ├── 03_Sales_Analysis.sql
│   ├── 04_Customer_Analysis.sql
│   ├── 05_Product_and_Geographic_Analysis.sql
│   └── 06_KPIs_and_Final_Validation.sql
│
├── Power BI/
│   └── E-Commerce_Sales_and_Customer_Analytics.pbix
│
├── Screenshots/
│   ├── Dashboard_Overview.png
│   ├── Revenue_Analysis.png
│   ├── Customer_Analysis.png
│   └── Key_Insights_and_Recommendations.png
│
└── README.md
```

### Folder Description

| Folder | Contents |
|---|---|
| `Data` | Original Online Retail dataset |
| `Documentation` | Business problem, dataset information, data quality assessment, SQL findings, and recommendations |
| `SQL` | Six SQL scripts covering database setup, cleaning, analysis, and KPI validation |
| `Power BI` | Interactive Power BI dashboard file |
| `Screenshots` | Dashboard and analysis screenshots |

## 10. Conclusion

This project demonstrates an end-to-end data analytics workflow, from working with raw transactional data to preparing a cleaned dataset, performing SQL analysis, validating business KPIs, and developing an interactive Power BI dashboard.

It showcases the use of SQL and Power BI to explore business performance, understand customer behaviour, and derive insights that can support informed business decisions.

**Technologies:** MySQL | Microsoft Power BI 
