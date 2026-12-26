# Week-2-SQL-Retail-Sales-Analysis
SQL-based analysis of retail sales data using PostgreSQL
# Retail Sales Analysis Using SQL

## Project Overview

This project was completed as part of the **WeIntern Data Analytics Internship – Week 2**.

The objective was to analyse retail sales data using PostgreSQL. The project involved creating a database, importing the cleaned dataset, writing SQL queries, and analysing business performance across product categories, regions, and individual products.

The analysis focuses on sales, profitability, transaction patterns, and product performance.

## Tools Used

- PostgreSQL 17
- pgAdmin 4
- SQL

## Dataset Information

- **Dataset:** Superstore Retail Sales Dataset
- **Total Records:** 700
- **Original Columns:** 21
- **Data Source:** Cleaned dataset prepared during the Excel analysis phase.

The same cleaned dataset was used for SQL analysis to maintain consistency across the project.

## Database Information

| Component | Name |
|---|---|
| Database | `Sakshi_Bhandari_Retail_Analysis_Week_2` |
| Table | `retail_sales` |
| Records Imported | 700 |
| Import Status | Successful |

## SQL Concepts Practised

A total of 20 SQL queries were completed using the following concepts:

- SELECT and FROM
- WHERE
- DISTINCT
- ORDER BY
- COUNT
- SUM
- AVG
- MIN and MAX
- GROUP BY
- AS (Column Aliases)

## Analysis Performed

The SQL queries covered the following areas:

1. **Basic Data Retrieval:** Displayed sales records, product names, and categories.
2. **Unique Values:** Retrieved distinct product categories and regions.
3. **Filtering and Sorting:** Filtered records using conditions and sorted results.
4. **Transaction Analysis:** Calculated transaction counts, total sales, average sales, and transaction value ranges.
5. **Category Analysis:** Compared sales and profit across product categories.
6. **Regional Analysis:** Evaluated sales performance across different regions.
7. **Product Analysis:** Analysed product quantities and sales performance.

## Key Results

### Overall Business Metrics

| Metric | Result |
|---|---:|
| Total Records | 700 |
| Unique Transactions | 647 |
| Total Sales | 180,910.21 |
| Total Profit | 15,189.85 |
| Average Transaction Sales | 279.61 |
| Highest Transaction Sales | 8,167.42 |
| Lowest Transaction Sales | 1.08 |

### Category-wise Performance

| Category | Total Sales | Total Profit |
|---|---:|---:|
| Technology | 71,188.40 | 4,869.11 |
| Furniture | 60,224.00 | 489.25 |
| Office Supplies | 49,497.81 | 9,831.49 |

### Region-wise Sales

| Region | Total Sales |
|---|---:|
| East | 57,294.30 |
| West | 47,298.69 |
| Central | 43,743.05 |
| South | 32,574.17 |

## Key Business Findings

1. **Technology recorded the highest sales**, generating 71,188.40 in revenue.
2. **East was the highest-performing region**, with total sales of 57,294.30.
3. **Office Supplies generated the highest profit**, contributing 9,831.49.
4. **Furniture showed a profitability concern**, generating only 489.25 in profit despite sales of 60,224.00.
5. **Staples recorded the highest quantity sold**, with 23 units.

## Important Product-Level Finding

The highest-sales product shown in the Power BI product table was the **Lexmark MX611dhe Monochrome Laser Printer**.

- Sales: 8,159.95
- Profit: -1,359.99

This indicates that high sales revenue does not necessarily mean high profitability.

## Repository Structure

```text
Week-2-SQL-Retail-Sales-Analysis/
│
├── SQL Analysis/
│   ├── Retail_Sales_Queries.sql
│   └── Superstore_Week2_700_Records(Cleaned_Dataset).csv
│
└── README.md
```

## Conclusion

This project provided practical experience in database creation, data importing, SQL querying, and business data analysis using PostgreSQL.

The analysis helped identify the strongest sales category and region, compare category profitability, and recognise products and business areas that require further attention.

SQL made it possible to retrieve and summarise large amounts of structured data into meaningful business insights.

---

**Internship:** WeIntern Pvt. Ltd.  
**Project:** Week 2 – SQL Retail Sales Analysis  
**Database:** PostgreSQL  
**Completed by:** Sakshi Bhandari
