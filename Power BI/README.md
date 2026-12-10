# Power BI 
🌐 **Language:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> **English** | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> <a href="./README_PL.md">Polski</a>

## 1. Overview

The Power BI report serves as the central business intelligence layer of the Tarry Company Analytics project. It brings together data from multiple business areas into an interactive reporting environment, enabling a comprehensive analysis of sales performance, revenue targets, operational KPIs, and customer activity.

The report is designed to support data-driven decision-making by providing a consolidated view of business performance, allowing users to monitor results, evaluate target achievement, identify trends, and explore key business metrics across different teams, regions, and time periods.

## 2. Data Model
### 2.1 Model Architecture

The Power BI data model follows a Galaxy Schema (Fact Constellation) architecture, consisting of 4 fact tables and 7 dimension tables.

The fact tables represent different business processes, including sales transactions, subscription activity, renewal opportunities, and business targets. Dimension tables provide analytical perspectives for examining these processes across different business areas, including time, customers, products, sales representatives, teams, regions, and property types.


### 2.2 Model Diagram

The diagram illustrates the relationships between the fact and dimension tables within the Power BI data model.

<img width="1321" height="717" alt="01_powerbi_data_model" src="https://github.com/user-attachments/assets/9aab99b4-8bff-4ad8-8650-799c4d6f11af" />

### 2.3 Relationships

The data model uses relationships between fact and dimension tables to enable consistent filtering and analysis across different business areas.

Most relationships follow a one-to-many (1:*) cardinality, with single-direction cross-filtering from dimension tables to fact tables. This approach provides a controlled filter flow throughout the model.

The model also includes inactive relationships for alternative date-based analysis and specific business scenarios:

**DueDate – FactRenewalOpportunities:** An inactive relationship with DimCalendar, activated in DAX using USERELATIONSHIP to analyze renewal opportunities by their due dates.

**EndDate – FactSubscription:** An inactive relationship with DimCalendar, retained in the model to provide an alternative date path for subscription analysis based on end dates.

**DimProducts – DimTeams:** An inactive one-to-one relationship with bidirectional filtering, retained to avoid competing filter paths in the model.

An active one-to-one bidirectional relationship also connects FactRenewalOpportunities and FactSubscription through SubscriptionID.

### 2.4 Data Scope & Reporting Period
The primary reporting period covers 2022–2024. Data from 2021 is retained solely for historical context, supporting the analysis of subscription renewal conversion in 2022 by providing the necessary subscription history.

Therefore, 2021 is excluded from standard business performance analyses and is not included in the reporting period displayed across the Power BI report pages.

## 3. DAX Measures

### 3.1 Measures Overview

The Power BI report includes 20 DAX measures designed to support analysis across sales performance, customer activity, business targets, and subscription renewals.

The measures are organized into the following analytical areas:

| Analytical Area | Measures |
|---|---|
| **Sales Analysis** | Gross Sales, Net Sales, Total Discount, Avg Discount % |
| **Customer Analysis** | Active Customers, Avg Revenue per Customer, Avg Transaction Value, Avg Transactions per Customer |
| **Sales Trends** | Sales MoM %, Sales YoY % |
| **Sales Targets** | Sales Target, Target Variance, Target Realization % |
| **Transaction Performance** | Total Transactions, Transactions Target, Transactions Realization |
| **Conversion & Retention** | Conversion Target %, Conversion Realization %, Conversion Gap (p.p.), Secondary Target Realization % |

These measures enable consistent performance monitoring, target evaluation, time-based comparisons, and team-level analysis.
For detailed DAX implementations, including the formulas of all 20 measures, please refer to the dedicated [DAX Measures](./DAX_Measures.md) file.

### 3.2 DAX Techniques

The DAX measures combine basic aggregations, iterator functions, filter context modifications, and conditional logic to support business-specific calculations.

The following techniques are used throughout the report:

| Technique | Functions | Application |
|---|---|---|
| **Aggregations and Iterators** | `SUM`, `AVERAGE`, `COUNTROWS`, `DISTINCTCOUNT`, `SUMX` | Calculating sales values, transaction volumes, customer counts, and target values. `SUMX` is used for row-level revenue calculations, taking quantity, unit price, and discounts into account. |
| **Filter Context Modification** | `CALCULATE`, `KEEPFILTERS` | Applying business-specific filters to calculations while retaining existing report filters, including team-specific transaction and renewal analyses. |
| **Time Intelligence** | `SAMEPERIODLASTYEAR`, `DATEADD` | Comparing sales performance with the previous year and previous month. |
| **Relationship Management** | `USERELATIONSHIP` | Activating an inactive relationship between the calendar table and renewal opportunity due dates to analyze renewal conversion by due date. |
| **Variables and Intermediate Calculations** | `VAR`, `RETURN` | Storing intermediate calculation results and separating calculation steps, particularly in time-based comparisons, renewal conversion, and target realization logic. |
| **Conditional Logic** | `SWITCH`, `TRUE()`, `IF`, `ISBLANK`, `NOT`, `BLANK()` | Implementing conditional calculations, selecting the appropriate secondary target realization metric, and handling missing values. |
| **Safe Division** | `DIVIDE` | Calculating ratios, averages, and percentages while safely handling zero denominators. |

In addition, several measures build on previously defined measures, allowing calculation logic to be reused across different business metrics. This approach helps maintain consistency and makes the model easier to maintain.

## 4. Report Pages

The following screenshots showcase the layout and key components of each report page. For a more detailed look at the interactive features, filtering options, and report behavior, please refer to the demo recordings included in this repository.

For an overview of the report structure and navigation between its four pages, see the [Dashboard Navigation demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/Dashboard_navigation.md).

### 4.1 Sales Overview

Provides a consolidated overview of sales performance across the reporting period (2022–2024). The page presents key sales metrics, including Net Sales, Gross Sales, number of transactions, year-over-year and month-over-month growth, and average transaction value.

Interactive visualizations enable users to explore sales trends over time and compare regional performance, with filtering by year, month, and region.

For a demonstration of the interactive features and filtering options on this page, see the [Sales Overview Demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/Sales_Overview_Demo.md).

<img width="1660" height="740" alt="Sales_Overview" src="https://github.com/user-attachments/assets/258a4167-ef4a-46a7-b06f-648f50ddf85f" />

### 4.2 Revenue Targets

Focuses on evaluating sales performance against revenue targets. The page compares actual Net Sales with planned targets, presenting overall target realization and variance, monthly performance against targets, and individual sales representative results.

Interactive visualizations allow users to assess target achievement across sales representatives and teams, with filtering by year, month, and sales representative.

For a demonstration of the interactive features and filtering options on this page, see the [Revenue Targets Demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/Revenue_Targets_Demo.md).

<img width="1630" height="733" alt="Revenue_Targets" src="https://github.com/user-attachments/assets/688972ce-fe9e-4790-97f6-d1a8277b9b8c" />

### 4.3 KPI Targets

Focuses on monitoring operational performance against transaction and conversion targets. The page compares actual transaction volumes with planned targets and evaluates subscription renewal conversion against its target.

Interactive visualizations enable users to track monthly performance, analyze conversion gaps, and assess target realization across teams and individual sales representatives, with filtering by team, year, month, and sales representative.

For a demonstration of the interactive features and filtering options on this page, see the [KPI Targets Demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/KPI_Targets_Demo.md).

<img width="1617" height="728" alt="KPI_Targets" src="https://github.com/user-attachments/assets/cc6d9913-6d60-488d-93d8-3c1860e66b0b" />

### 4.4 Customers

Provides insights into customer activity, revenue contribution, and customer segmentation across different property types. The page presents key customer metrics, including the number of active customers, average revenue per customer, and average transactions per customer.

Interactive visualizations enable users to compare revenue and customer distribution across property types and identify the top customers by Net Sales, with filtering by year, month, and property type.

For a demonstration of the interactive features and filtering options on this page, see the [Customers Demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/Customers_Demo.md).

<img width="1591" height="728" alt="Customers" src="https://github.com/user-attachments/assets/302f9c1a-5b11-41a7-87e7-279b3ace0f9c" />


## 5. Key Business Findings

### 5.1 Revenue Growth and Customer Activity

Net Sales increased by approximately 80% between 2022 and 2024, rising from PLN 8.66 million to PLN 15.62 million. Over the same period, the number of active customers grew by 62%, from 2,435 to 3,953. Average revenue per customer increased by 11%, while average transactions per customer rose by 7%.

These results indicate that revenue growth was driven not only by an expanding active customer base but also by increased customer activity and higher average revenue per customer.

### 5.2 Customer Value Across Property Segments

Apartments generated the highest total Net Sales (PLN 7.84 million) and had the largest customer base (984 customers). However, Resorts achieved the highest average revenue per customer at PLN 9,249.95 — approximately 16% more than Apartments (PLN 7,969.38), despite having only 231 customers.

This highlights an important distinction between segment size and customer value: the largest segment in terms of revenue is not necessarily the one generating the highest revenue per customer.

### 5.3 Regional Sales Seasonality

Sales performance revealed distinct seasonal patterns across different regions.

In 2024, monthly Net Sales in Zachodniopomorskie declined by approximately 66% between July and October, while Pomorskie recorded a decline of approximately 74% between June and October. In contrast, regions such as Małopolskie showed a stronger recovery towards the end of the year.

These differences highlight the importance of region-specific sales and marketing strategies, particularly when planning activities outside peak tourist seasons.

### 5.4 Seasonal Patterns in Transaction Volume

Transaction volume followed a consistent seasonal pattern across all three years, increasing towards a July peak before declining significantly in the following months. Between July and October, transaction volume fell by 33.7% in 2022, 37.0% in 2023, and 39.8% in 2024, followed by a recovery towards the end of each year.

This recurring pattern was also reflected in team-level performance. The comparison of actual results against monthly targets highlights the importance of accounting for seasonal fluctuations when evaluating team performance and setting operational expectations.

### 5.5 Consistent Achievement of Revenue Targets

The company maintained close alignment with its annual revenue targets throughout the reporting period, moving from a slight shortfall in 2022 (99.39%) to exceeding the targets in both 2023 (100.21%) and 2024 (100.42%).

The positive target variance also increased from PLN 25,148 in 2023 to PLN 65,031 in 2024, indicating progressively stronger performance against revenue targets.

### 5.6 Differences in Sales Representative Performance
Individual sales representatives achieved markedly different results across the reporting period. Agnieszka Zielińska achieved the highest overall revenue target realization at 112.41%, generating PLN 1.17 million in Net Sales against a target of PLN 1.04 million. She also exceeded her secondary KPI, reaching 112.62% of her transaction target (1,017 transactions against 903).

In contrast, Wojciech Szymański recorded the lowest revenue target realization at 87.63%, with Net Sales of PLN 917.51 thousand against a target of PLN 1.05 million. His conversion rate reached 60.80%, falling 7.7 percentage points below the 68.50% target and resulting in 88.75% target realization.

The comparison highlights differences in individual performance across two dimensions: revenue generation and team-specific operational KPIs.

### 5.7 Revenue Target Achievement Across Teams

Target realization varied across teams, revealing different performance patterns. Add-on Sales improved consistently, increasing from 99.70% in 2022 to 100.45% in 2023 and 100.88% in 2024. In contrast, Subscription Sales remained below target throughout the reporting period, although its performance gradually improved from 98.02% in 2022 to 98.27% in 2023 and 98.47% in 2024.

Customer Retention narrowly missed its target in 2022 (99.83%), exceeded it in 2023 (100.92%), but fell slightly below target again in 2024 (99.70%). These results highlight differences in team-level performance and identify Subscription Sales as the team with the most persistent gap against revenue targets.

### 5.8 Transaction Target Achievement Across Teams
The overall achievement of transaction targets improved steadily over the analyzed period, increasing from 98.88% in 2022 to 99.94% in 2023 and reaching 100.49% in 2024. While the company fell slightly short of its target in the first two years, it exceeded the target in 2024, with 8,004 transactions against a target of 7,965.

Add-on Sales showed the strongest improvement, increasing its target realization from 99.24% in 2022 to 100.97% in 2024. In contrast, Subscription Sales remained below its transaction targets throughout the period, although its performance improved gradually from 98.01% to 98.51%.

### 5.9 Stable Conversion Performance in Customer Retention
Customer Retention maintained relatively stable conversion performance across all three years. The actual conversion rate increased from 68.00% in 2022 to 69.37% in 2023, before settling at 68.62% in 2024, against a consistent target of 68.50%.

The team slightly missed its conversion target in 2022, exceeded it in 2023, and remained marginally above target in 2024. This indicates consistent performance in renewal conversion, with relatively small fluctuations around the target.

### 6. Project Ownership & Report Access

Tarry Company Analytics is an independently conceived and developed project, designed and built from the ground up. All key components — from the business scenario and synthetic dataset to the data architecture, data model, analytical logic, DAX measures, and Power BI report — were independently planned and implemented as part of this project.

The Power BI report file (.pbix) is intentionally not included in the public repository due to intellectual property protection and the need to safeguard the original project assets, including the custom-designed data model and business logic.

To ensure transparency and enable a thorough review of the work, the repository provides report screenshots, technical documentation, SQL implementations, DAX measures, and interactive demo recordings. A live interactive walkthrough of the report is also available upon request during interviews.





