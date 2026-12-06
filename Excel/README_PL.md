# Excel Analysis – Tarry Company

🌐 **Język:** <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> **Polski** | <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> <a href="./README.md">English</a>

## 1. Cel i zakres

Moduł Excel stanowi część projektu TarryCompany Analytics i koncentruje się na przygotowaniu danych, analizach ad hoc oraz identyfikowaniu trendów i wzorców biznesowych.

Wykorzystano Power Query, Power Pivot i tabele przestawne do pracy z wielotabelowym modelem danych, analizy wyników sprzedażowych oraz formułowania wniosków biznesowych.

## 2. Narzędzia i przygotowanie danych

W procesie przygotowania i analizy danych wykorzystano następujące narzędzia:

- **Power Query** – importowanie danych z 11 tabel źródłowych, kontrola i zmiana typów danych oraz transformacje niezbędne do dalszej analizy.
- **Power Pivot** – budowa wielotabelowego modelu danych i definiowanie relacji między tabelami.
- **Tabele przestawne** – analiza danych pochodzących z modelu danych oraz tworzenie zestawień i wizualizacji.

### Transformacje w Power Query

W Power Query przygotowano dodatkowe zapytania wspierające analizy sprzedaży i realizacji celów:

- **Sales_Monthly** – przygotowanie danych sprzedażowych za lata 2022–2024 oraz agregacja według handlowca, roku i miesiąca. Utworzono trzy wartości zagregowane: `TotalSales`, `TransactionsCount` i `TotalQuantity`.
- **Sales_Target_Analysis** – połączenie danych z `FactTargets` i `Sales_Monthly` za pomocą złączenia zewnętrznego lewostronnego (Left Outer Join), z wykorzystaniem identyfikatora handlowca, roku i miesiąca. Pomyślnie dopasowano wszystkie 540 wierszy tabeli `FactTargets`.

## 3. Model danych

Model danych w Power Pivot obejmuje 11 tabel źródłowych z bazy SQL: 7 tabel wymiarów i 4 tabele faktów.

Relacje między tabelami oparto na kluczach zdefiniowanych w bazie danych. Ich poprawność zweryfikowano na podstawie metadanych bazy danych.

<img width="1891" height="791" alt="Excel_Data_Model" src="https://github.com/user-attachments/assets/4507a475-d647-4dbc-a7ae-41f681dae6e3" />


## 4. Kolumna obliczeniowa

W tabeli `FactSales` utworzono kolumnę obliczeniową `NetSales`, wykorzystując odwołania strukturalne Excela:

```excel
=[@Quantity]*[@UnitPrice]*(1-[@Discount])
```

Kolumna oblicza wartość sprzedaży netto z uwzględnieniem ilości, ceny jednostkowej i rabatu.

## 5. Analizy biznesowe

Na podstawie modelu danych przeprowadzono trzy analizy z wykorzystaniem tabel przestawnych i wykresów.

### Monthly Sales

Analiza miesięcznej wartości sprzedaży netto w latach 2022–2024.

![Monthly Sales Analysis](./Month_Sales_Pivot.png)

**Kluczowe wnioski:**
- Wartość sprzedaży netto rosła rok do roku we wszystkich analizowanych miesiącach.
- Najwyższą miesięczną sprzedaż odnotowano w lipcu 2024 roku – około 1,59 mln PLN.
- W każdym z analizowanych lat widoczny był podobny sezonowy wzorzec zmian sprzedaży.

### Regional Sales

Porównanie wartości sprzedaży netto pomiędzy regionami w latach 2022–2024.

![Regional Sales Analysis](./Regions_Sales_Pivot.png)

**Kluczowe wnioski:**
- Sprzedaż netto wzrosła we wszystkich regionach w latach 2022–2024.
- Najwyższą wartość sprzedaży w 2024 roku odnotowano w kategorii „Pozostałe” – około 3,98 mln PLN.
- Województwo opolskie osiągnęło najniższą wartość sprzedaży w całym analizowanym okresie.

### Sales Rep Performance

Analiza wyników sprzedażowych handlowców z uwzględnieniem przynależności do zespołów oraz porównania wyników w latach 2022–2024.

![Sales Rep Performance](./SalesRep_Sales_Pivot.png)

**Kluczowe wnioski:**
- Najwyższą łączną wartość sprzedaży osiągnęła Natalia Zamojska – około 5,79 mln PLN.
- Zespół Add-on Sales osiągał wyższe wartości sprzedaży niż pozostałe zespoły.
- Większość handlowców osiągnęła wyższą wartość sprzedaży w 2024 roku niż w 2022 roku.

## 6. Zakres etapu w Excelu

Moduł Excel obejmuje przygotowanie danych w Power Query, budowę modelu danych w Power Pivot, obliczenia oraz analizy biznesowe z wykorzystaniem tabel przestawnych i wykresów.

Jego celem było przeprowadzenie analiz ad hoc i eksploracja danych oraz przygotowanie podstaw do dalszego raportowania i wizualizacji w Power BI z wykorzystaniem miar DAX.
