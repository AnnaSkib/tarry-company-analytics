# Power BI 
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

