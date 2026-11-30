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

**EndDate – FactSubscription:** An inactive relationship with DimCalendar, allowing subscription analysis based on end dates when explicitly activated.

**DimProducts – DimTeams:** An inactive one-to-one relationship with bidirectional filtering, retained to avoid competing filter paths in the model.

An active one-to-one bidirectional relationship also connects FactRenewalOpportunities and FactSubscription through SubscriptionID.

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

### 3.2 DAX Techniques

The DAX measures combine basic aggregations, iterator functions, filter context modifications, and conditional logic to support business-specific calculations.

The following techniques are used throughout the report:

| Technique | Functions | Application |
|---|---|---|
| **Aggregations and Iterators** | `SUM`, `AVERAGE`, `COUNTROWS`, `DISTINCTCOUNT`, `SUMX` | Calculating sales values, transaction volumes, customer counts, and target values. `SUMX` is used for row-level revenue calculations, taking quantity, unit price, and discounts into account. |
| **Filter Context Modification** | `CALCULATE`, `KEEPFILTERS` | Applying business-specific filters to calculations while retaining existing report filters, including team-specific transaction and renewal analyses. |
| **Time Intelligence** | `SAMEPERIODLASTYEAR`, `DATEADD` | Comparing sales performance with the previous year and previous month. |
| **Relationship Management** | `USERELATIONSHIP` | Activating an inactive relationship between the calendar table and renewal opportunity due dates to analyze renewal conversion by due date. |
| **Variables and Reusable Expressions** | `VAR`, `RETURN` | Storing intermediate calculation results and separating calculation steps, particularly in time-based comparisons, renewal conversion, and target realization logic. |
| **Conditional Logic** | `SWITCH`, `TRUE`, `IF`, `ISBLANK`, `NOT` | Implementing conditional calculations, selecting the appropriate secondary target realization metric, and handling missing values. |
| **Safe Division** | `DIVIDE` | Calculating ratios, averages, and percentages while preventing division-by-zero errors. |

In addition, several measures build on previously defined measures, allowing calculation logic to be reused across different business metrics. This approach helps maintain consistency and makes the model easier to maintain.







## 4. Data Scope & Reporting Period
The primary reporting period covers 2022–2024. Data from 2021 is retained solely for historical context, supporting the analysis of subscription renewal conversion in 2022 by providing the necessary subscription history.

Therefore, 2021 is excluded from standard business performance analyses and is not included in the reporting period displayed across the Power BI report pages.




---
### • Źródło danych: Bezpośrednie połączenie z bazą MS SQL Server (import surowych tabel Fact... i Dim..., bez widoków, aby zbudować niezależną warstwę semantyczną).

### Model danych (powerbi_data_model.png): Architektura Galaxy Schema (4 tabele faktów + 7 wymiarów, układ kaskadowy Waterfall).

### Relacje i filtrowanie: Aktywna relacja po dacie rozpoczęcia subskrypcji (StartDate) oraz celowo nieaktywna relacja po dacie zakończenia (EndDate) przygotowana pod funkcję USERELATIONSHIP.

###• Transformacje / Modelowanie:
	• Utworzenie dedykowanej tabeli na miary (_Measures).
	• Dodanie kalkulowanej kolumny MonthName_EN w DimCalendar (z sortowaniem po MonthNumber) w celu standaryzacji języka raportu i uniknięcia problemów z kodowaniem znaków.
	• Lokalny filtr na wykresie trendu wykluczający techniczny rok 2021 (który zostaje w modelu wyłącznie jako baza do obliczeń konwersji odnowień w 2022 r.).
## Pierwsze miary DAX (Strona Sales Overview): Net Sales, Gross Sales, Total Transactions, AVG Transaction Value, AVG Discount 

