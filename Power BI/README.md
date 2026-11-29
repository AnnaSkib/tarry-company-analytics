# Power BI 
🌐 **Language:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> **English** | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> <a href="./README_PL.md">Polski</a>

## 1. Overview

The Power BI report serves as the central business intelligence layer of the Tarry Company Analytics project. It brings together data from multiple business areas into an interactive reporting environment, enabling a comprehensive analysis of sales performance, revenue targets, operational KPIs, and customer activity.

The report is designed to support data-driven decision-making by providing a consolidated view of business performance, allowing users to monitor results, evaluate target achievement, identify trends, and explore key business metrics across different teams, regions, and time periods.

## 2. Data Model
### 2.1 Model Architecture
### 2.1 Model Architecture

The Power BI data model follows a Galaxy Schema (Fact Constellation) architecture, consisting of 4 fact tables and 7 dimension tables.

The fact tables represent different business processes, including sales transactions, subscription activity, renewal opportunities, and business targets. Shared dimension tables provide common analytical perspectives, enabling data analysis across multiple business areas, including time, customers, products, sales representatives, teams, regions, and property types.


### 2.2 Model Diagram

The Power BI data model consists of 11 tables connected through relationships between fact and dimension tables.

<img width="1321" height="717" alt="01_powerbi_data_model" src="https://github.com/user-attachments/assets/9aab99b4-8bff-4ad8-8650-799c4d6f11af" />




## Zaznaczyć że 2021 rok nie podlega wszystkim+ analizom ponieważ był stworzony tylko po to by obliczyć konwersję przedłużeń abonamentów z roku 2022. 
---
### • Źródło danych: Bezpośrednie połączenie z bazą MS SQL Server (import surowych tabel Fact... i Dim..., bez widoków, aby zbudować niezależną warstwę semantyczną).

### Model danych (powerbi_data_model.png): Architektura Galaxy Schema (4 tabele faktów + 7 wymiarów, układ kaskadowy Waterfall).

### Relacje i filtrowanie: Aktywna relacja po dacie rozpoczęcia subskrypcji (StartDate) oraz celowo nieaktywna relacja po dacie zakończenia (EndDate) przygotowana pod funkcję USERELATIONSHIP.

###• Transformacje / Modelowanie:
	• Utworzenie dedykowanej tabeli na miary (_Measures).
	• Dodanie kalkulowanej kolumny MonthName_EN w DimCalendar (z sortowaniem po MonthNumber) w celu standaryzacji języka raportu i uniknięcia problemów z kodowaniem znaków.
	• Lokalny filtr na wykresie trendu wykluczający techniczny rok 2021 (który zostaje w modelu wyłącznie jako baza do obliczeń konwersji odnowień w 2022 r.).
## Pierwsze miary DAX (Strona Sales Overview): Net Sales, Gross Sales, Total Transactions, AVG Transaction Value, AVG Discount 

