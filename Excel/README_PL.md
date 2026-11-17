# Excel Analysis – TarryCompany

## 1. Overview

Etap Excel stanowi część projektu analitycznego TarryCompany i koncentruje się na analizach ad hoc oraz identyfikowaniu zależności i trendów biznesowych.

Wykorzystano funkcjonalności Power Query, Power Pivot i tabel przestawnych do pracy z wielotabelowym modelem danych oraz analizy wyników sprzedażowych.

## 2. Tools & Technologies

- **Power Query** – importowanie, czyszczenie i transformacja danych.
- **Power Pivot** – budowa modelu danych i definiowanie relacji między tabelami.
- **PivotTables** – analiza danych pochodzących z wielu tabel.

Szczegóły procesu przygotowania danych w Power Query opisano w osobnym [README](ścieżka-do-README-Power-Query).

## 3. Data Model

Model danych obejmuje 11 tabel źródłowych połączonych relacjami opartymi na kluczach obcych z bazy SQL.

Poprawność relacji zweryfikowano na podstawie metadanych bazy danych.

![Excel Data Model](Excel_Data_Model.png)

## 4. Calculated Column

W tabeli `FactSales` utworzono kolumnę obliczeniową `NetSales`, wykorzystując odwołania strukturalne Excela:

```excel
=[@Quantity]*[@UnitPrice]*(1-[@Discount])
```

Kolumna oblicza wartość sprzedaży netto z uwzględnieniem ilości, ceny jednostkowej i rabatu.

## 5. Business Analyses

Wykorzystując tabele przestawne i model danych, przeprowadzono następujące analizy:

### Monthly Sales
Analiza miesięcznej dynamiki sprzedaży netto w latach 2022–2024.

### Regional Sales
Porównanie wartości sprzedaży netto pomiędzy regionami w poszczególnych latach.

### Sales Rep Performance
Analiza wyników sprzedażowych handlowców z uwzględnieniem przynależności do zespołów oraz porównania rok do roku.


## 6. Scope of the Excel Stage

Excel stanowi pośredni etap projektu, koncentrujący się na analizach ad hoc i eksploracji danych z wykorzystaniem modelu danych oraz tabel przestawnych. Przygotowane analizy stanowią podstawę do dalszego raportowania i wizualizacji w Power BI, z wykorzystaniem obliczeń DAX i interaktywnych raportów.
