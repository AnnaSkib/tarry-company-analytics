# Tarry Company Analytics
🌐 **Language:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> **English** | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> <a href="./README_PL.md">Polski</a>


## Project Overview

**Tarry Company Analytics** is an end-to-end Business Intelligence project designed and developed from scratch to simulate the analytical environment of a fictional accommodation marketplace with multiple revenue streams.

Unlike portfolio projects built around publicly available datasets, Tarry Company Analytics is based on an original business concept and a custom-designed synthetic dataset. The business model, database architecture, analytical requirements, and underlying data were created specifically for this project.

The project reflects my professional experience in business analysis, sales operations, customer management, performance monitoring, and KPI reporting. These areas shaped the business scenarios, analytical requirements, and reporting logic applied throughout the project.

The project covers the entire Business Intelligence workflow, from defining business requirements and designing a relational database to data transformation, analytical modeling, business analysis, and interactive reporting.

[▶ Watch the Dashboard Demo](https://github.com/AnnaSkib/tarry-company-analytics/blob/main/Power%20BI/Dashboard_navigation.md)

<img width="1600" height="754" alt="Power BI report preview" src="https://github.com/user-attachments/assets/9c2e8958-f618-4e15-8958-3949d992bedc" />



## Explore the Project

The project is organized into three complementary analytical modules, each covering a different stage of the Business Intelligence workflow.

- **SQL – Database Development & Analysis:** Relational database design, SQL views, and business-oriented analytical queries. [Explore SQL Module](./SQL/)
- **Excel – Data Preparation & Business Analysis:** Power Query transformations, Power Pivot data modeling, and PivotTable-based analysis. [Explore Excel Module](./Excel/)
- **Power BI – Data Modeling & Reporting:** Analytical data modeling, DAX measures, interactive reporting, and business performance analysis. [Explore Power BI Module](./Power%20BI/)

## Business Context & Objectives

### Business Context

**Tarry Company** is a fictional accommodation marketplace that publishes and promotes accommodation listings on behalf of property owners.

### Revenue Streams

The company's business model is based on two revenue streams:

- **Annual Subscriptions** – property owners pay an annual fee to list their properties on the platform.
- **Additional Listing Promotion Services** – during the subscription period, property owners can purchase additional promotion points to improve the visibility and ranking of their listings.

### Sales Teams

The company's sales operations are organized into three dedicated teams, each responsible for a distinct area of the business:

- **Subscription Sales** - responsible for acquiring new customers and selling annual subscriptions.
- **Customer Retention** - responsible for subscription renewals and customer retention.
- **Add-on Sales** - responsible for selling additional listing promotion points.

### Analytical Objectives

The project focuses on providing analytical support for sales performance monitoring and business decision-making across the company's main revenue streams and sales operations.

The key analytical objectives include:

- Monitoring revenue performance across subscription sales and additional promotion services.
- Evaluating sales target achievement at company, team, and individual sales representative levels.
- Analyzing customer activity, revenue contribution, and performance across property segments and regions.
- Identifying sales trends, seasonal patterns, and changes in transaction volumes.
- Monitoring subscription renewals, customer retention, and conversion performance.
- Comparing sales team and individual performance to identify differences and areas requiring attention.

## Project Highlights

### 1. End-to-End BI Solution

Designed and developed an end-to-end Business Intelligence solution covering the entire analytical lifecycle — from defining business requirements and database design to data preparation, analytical modeling, reporting, and business insights.

### 2. Custom Business Model & Synthetic Dataset

Created an original business model for a fictional accommodation marketplace and a custom-designed synthetic dataset representing multiple business processes, including annual subscription sales, customer retention, and additional listing promotion services.

### 3. Relational Database Design & Data Modeling

Designed a relational SQL Server database consisting of 11 interconnected tables, including 4 fact tables and 7 dimension tables, with primary and foreign key constraints and relationships supporting multiple business processes.

### 4. SQL Development & Business Analysis

Developed 9 reusable SQL views and 4 analytical business queries using T-SQL, CTEs, window functions, and multi-table joins.

### 5. Excel Data Preparation & Analysis

Built an analytical data model in Excel using Power Query for data transformation and Power Pivot for relational modeling. Created 3 PivotTable-based analyses to examine monthly sales trends, regional performance, and sales representative results.

### 6. Power BI Data Modeling & DAX

Designed an analytical data model and developed 20 DAX measures to support KPI calculations, sales performance monitoring, target achievement analysis, and multi-dimensional business analysis.

### 7. Interactive Reporting & Business Insights

Designed an interactive four-page Power BI report providing insights into sales performance, revenue growth, KPI attainment, customer retention, and business trends.

## Technologies Used

- **Database & Querying:** Microsoft SQL Server, T-SQL
- **Data Preparation & Analysis:** Excel, Power Query, PivotTables
- **Data Modeling:** Power Pivot, Power BI
- **Business Intelligence & Calculations:** Power BI, DAX
- **Version Control:** Git, GitHub

## Key Business Insights

### 1. Customer Value Across Property Segments

Apartments generated the highest total Net Sales (PLN 7.84M) and served the largest customer base (984 customers). However, Resorts achieved 16% higher average revenue per customer (PLN 9,249.95 vs. PLN 7,969.38), despite having only 231 customers. This suggests an opportunity to investigate the factors driving higher customer value in the Resorts segment, such as transaction frequency, average transaction value, and product mix.

### 2. Persistent Revenue Target Gaps in Subscription Sales

Subscription Sales remained below its revenue targets throughout 2022–2024, with target achievement improving only slightly from 98.02% to 98.47%. The recurring gap points to an area requiring further management attention. A closer review of the team's sales process and performance drivers could help identify the reasons behind the shortfall.

### 3. Recurring Seasonality in Transaction Volume

Transaction volume consistently peaked in July before declining towards October. The July–October decrease amounted to 33.7% in 2022, 37.0% in 2023, and 39.8% in 2024, followed by a recovery towards year-end. This recurring pattern highlights the importance of incorporating seasonality into monthly target setting, resource allocation, and sales planning.

*For more detailed analyses and findings, explore the [Excel](./Excel/) and [Power BI](./Power%20BI/) modules.*

## Solution Architecture & BI Workflow

The Tarry Company Analytics project follows an end-to-end Business Intelligence workflow, combining data preparation, relational database development, analytical processing, and business reporting.

The solution is built around SQL Server as the central data source, with Excel and Power BI serving as separate analytical environments.

### Architecture Overview

The project workflow consists of the following stages:

1. **Synthetic Data Preparation** – the original synthetic dataset was prepared in Excel and used as the foundation for developing the relational SQL Server database.
2. **Database Development & SQL Analytics** – the dataset was structured into a relational database consisting of fact and dimension tables. SQL views and analytical queries were developed to support business reporting and analysis.
3. **Excel Analysis** – data from SQL Server was used in a separate Excel analytical module, involving Power Query transformations, Power Pivot data modeling, and PivotTable-based business analysis.
4. **Power BI Reporting** – data was imported directly from SQL Server into Power BI, where the analytical data model, DAX measures, interactive reports, and business insights were developed.

### End-to-End Workflow

```mermaid
flowchart TD
    A["Synthetic Dataset Preparation<br/>Excel"] --> B["SQL Server<br/>Relational Database"]
    B --> C["SQL Views &<br/>Analytical Queries"]
    B --> D["Excel Analysis<br/>Power Query · Power Pivot · PivotTables"]
    B --> E["Power BI<br/>Data Modeling & DAX"]
    E --> F["Interactive Reporting<br/>Business Insights"]
``` 

## Data Model & Architecture

The relational database consists of 11 tables: four fact tables and seven dimension tables. The fact tables capture the company's core business processes, while the dimension tables provide descriptive context for analyzing them across relevant business entities and attributes.

<img width="1891" height="791" alt="Tarry Company Database Schema" src="https://github.com/user-attachments/assets/408830e3-9209-40a6-a21f-48cd1c9576fd" />



### Key Modeling Highlights

- **Fact Tables:** `FactSales` (sales transactions and revenue), `FactTargets` (monthly sales targets), `FactSubscription` (active and historical subscriptions), and `FactRenewalOpportunities` (subscription renewal opportunities).

- **Dimension Tables:** The model includes seven dimension tables: `DimCalendar`, `DimCustomer`, `DimSalesRep`, `DimProducts`, `DimTeams`, `DimRegion`, and `DimPropertyType`. Shared dimensions enable consistent filtering and integrated analysis across the relevant business processes.

- **Relationship Design:** Most relationships follow a one-to-many cardinality with single-direction filtering. An inactive one-to-one bidirectional relationship between `DimProducts` and `DimTeams` is retained to avoid competing filter paths. Team-level analysis is handled through the active relationship path between `DimSalesRep` and `DimTeams`.

- **Inactive Date Relationships:** Inactive relationships between `DimCalendar` and `FactRenewalOpportunities` (via `DueDate`) and between `DimCalendar` and `FactSubscription` (via `EndDate`) provide alternative date-filtering paths for specific analytical scenarios.

## Intellectual Property & Project Access

Tarry Company Analytics is an independently designed and developed portfolio project. To protect its original business concept, custom-designed synthetic dataset, data model, and report implementation, the complete SQL Server database and Power BI `.pbix` source file are not publicly shared.

The repository provides documentation and selected implementation materials for review, including SQL scripts, DAX measures, data model diagrams, and report screenshots.

An interactive walkthrough of the Power BI report can be arranged upon request during the recruitment process.

## Project Scope & Data Disclaimer

The primary reporting period covers 2022–2024. Data from 2021 are retained solely to provide historical context for subscription renewal analysis in 2022 and are excluded from standard business performance reporting.

Tarry Company Analytics is an entirely fictional portfolio project. The business model, organizational structure, database schema, and synthetic dataset were independently designed and created specifically for this project.

No real company, customer, employee, or transaction data were used.
