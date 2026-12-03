# Tarry Company Analytics
🌐 **Language:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> **English** | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> <a href="./README_PL.md">Polski</a>


## Project Overview

Tarry Company Analytics is an independently conceived and developed, end-to-end Business Intelligence project built from scratch to simulate the analytical environment of a fictional accommodation marketplace with multiple revenue streams.

Unlike portfolio projects built around publicly available datasets, this project is based on an original business concept and a custom-designed synthetic dataset. The fictional business model, database architecture, analytical requirements, and underlying data were independently designed and created specifically for this project.

The concept and business processes are inspired by my professional experience in commercial business environments, particularly in sales operations, customer management, performance monitoring, and KPI reporting. This practical perspective shaped the business scenarios, analytical requirements, and reporting logic reflected throughout the project.

The objective was to design and develop a complete analytical ecosystem — from defining business requirements and designing a relational database to data transformation, analytical modeling, business analysis, and interactive reporting.

## Project Highlights

**1. End-to-End BI Development**

Designed and developed an end-to-end Business Intelligence solution covering the analytical lifecycle, from business requirements and database design to reporting and business insights.

**2. Custom Business Model & Synthetic Dataset**

Created a custom accommodation marketplace business model and synthetic dataset representing multiple business processes, including subscription sales, customer retention and additional property positioning services.

**3. Relational Database Design & Data Modeling**

Designed a relational SQL Server database with interconnected fact and dimension tables, primary and foreign key constraints, and relationships supporting multiple business processes and analytical scenarios.

**4. SQL Development & Reporting Layer**

Developed reusable SQL views and analytical queries using T-SQL, multi-table JOINs, Common Table Expressions (CTEs), window functions, aggregations and business-oriented logic.

**5. Excel Analysis**

Used Power Query, Power Pivot and PivotTables for data preparation, analytical modeling and ad hoc business analysis.

**6. Power BI Data Modeling & DAX**

Developed analytical data models and DAX measures to support KPI calculations and multi-dimensional business analysis.

**7. Business Intelligence Reporting & Visualization**

Designed interactive Power BI dashboards and reports to monitor business performance and translate analytical findings into actionable business insights.

## Data Model & Architecture

The analytical data model follows a Galaxy Schema (Fact Constellation) approach, with multiple fact tables connected through shared dimensions to support integrated analysis across sales performance, customer activity, regional results, sales targets, subscriptions and renewal opportunities.

<img width="1891" height="791" alt="Excel_Data_Model" src="https://github.com/user-attachments/assets/4db19fbd-25ff-44c1-a7fc-c6747c3fcf0d" />


### Key Modeling Highlights

* **Fact Tables:** `FactSales`, `FactTargets`, `FactSubscription`, and `FactRenewalOpportunities` capture different business processes and performance metrics at their respective levels of granularity.
  
* **Conformed Dimensions:** Shared dimension tables (DimCalendar, DimCustomer, DimSalesRep, DimProducts, DimTeams, DimRegion, DimPropertyType) enable consistent filtering and analysis across related business processes.
  
* **Inactive Relationships:** An inactive relationship between DimProducts and DimTeams is retained to avoid competing filter paths. Team-level analysis can be performed through the relationship between DimSalesRep and DimTeams.

## Project Structure

- [SQL](./SQL/) – Database design, reporting views and business-oriented analytical queries.
- [Excel](./Excel/) – Power Query, Power Pivot and Excel ad hoc business analysis.
- [Power BI](./Power%20BI/) – Data modeling, DAX and interactive reporting.

---

#### Project & Dataset Disclaimer

All business entities, organizational structures, database schemas and dataset records were independently designed and created specifically for this portfolio project.

The dataset is fully synthetic and was developed to simulate realistic business scenarios related to sales, subscriptions, customer management, target achievement and renewal opportunities.

No real company, customer, employee or transactional data was used.
