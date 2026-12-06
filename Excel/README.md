# Excel Analysis – Tarry Company
🌐 **Language:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> **English** | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> <a href="./README_PL.md">Polski</a>


## 1. Overview

The Excel module is part of the TarryCompany Analytics project and focuses on data preparation, ad hoc analysis, and identifying business trends and patterns.

Power Query, Power Pivot, and PivotTables were used to work with a multi-table data model, analyze sales performance, and derive business insights.

## 2. Tools & Data Preparation

The following tools were used for data preparation and analysis:

- **Power Query** – importing data from 11 source tables, validating and changing data types, and performing transformations required for further analysis.
- **Power Pivot** – building a multi-table data model and defining relationships between tables.
- **PivotTables** – analyzing data from the data model and creating summaries and visualizations.

### Power Query Transformations

Additional queries were created in Power Query to support sales and target achievement analysis:

- **Sales_Monthly** – preparing sales data for 2022–2024 and aggregating it by sales representative, year, and month. Three aggregated values were calculated: `TotalSales`, `TransactionsCount`, and `TotalQuantity`.
- **Sales_Target_Analysis** – merging data from `FactTargets` and `Sales_Monthly` using a Left Outer Join based on sales representative ID, year, and month. All 540 rows from the `FactTargets` table were successfully matched.

## 3. Data Model

The Power Pivot data model consists of 11 source tables from the SQL database: 7 dimension tables and 4 fact tables.

Relationships between tables are based on keys defined in the database. Their correctness was verified against the database metadata.

<img width="1891" height="791" alt="Excel_Data_Model" src="https://github.com/user-attachments/assets/1710e2cd-fda0-4138-8aa5-c7ff962575af" />


## 4. Calculated Column

A calculated column named `NetSales` was added directly to the `FactSales` table in Excel using structured references:

```excel
=[@Quantity]*[@UnitPrice]*(1-[@Discount])
```

The column calculates net sales based on quantity, unit price, and discount.

## 5. Business Analyses

Three analyses were conducted using PivotTables and charts based on the data model.

### Monthly Sales

Analysis of monthly net sales values from 2022 to 2024.

![Monthly Sales Analysis](./Month_Sales_Pivot.png)

**Key Findings:**
- Net sales increased year over year across all analyzed months.
- The highest monthly net sales were recorded in July 2024, reaching approximately PLN 1.59 million.
- A similar seasonal sales pattern was observed in each of the analyzed years.

### Regional Sales

Comparison of net sales across regions from 2022 to 2024.

![Regional Sales Analysis](./Regions_Sales_Pivot.png)

**Key Findings:**
- Net sales increased across all regions between 2022 and 2024.
- The highest sales value in 2024 was recorded in the "Other" category, reaching approximately PLN 3.98 million.
- The Opolskie region recorded the lowest sales value throughout the analyzed period.

### Sales Rep Performance

Analysis of sales representatives' performance, taking team membership into account and comparing results across 2022–2024.

![Sales Rep Performance](./SalesRep_Sales_Pivot.png)

**Key Findings:**
- Natalia Zamojska achieved the highest cumulative sales value, approximately PLN 5.79 million.
- The Add-on Sales team generated higher sales values than the other teams.
- Most sales representatives recorded higher sales in 2024 than in 2022.

## 6. Scope of the Excel Stage

The Excel module covers data preparation in Power Query, data modeling in Power Pivot, calculations, and business analysis using PivotTables and charts.

Its purpose was to perform ad hoc analysis and data exploration, while establishing a foundation for further reporting and visualization in Power BI using DAX measures.
