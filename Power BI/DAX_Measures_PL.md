# Miary DAX 
🌐 **Język:** <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> **Polski** | <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> <a href="./DAX_Measures.md">English</a>

---

Dokument zawiera implementacje DAX wszystkich 20 miar wykorzystanych w raporcie Power BI projektu Tarry Company Analytics.

## 1. Analiza sprzedaży

### Gross Sales

Oblicza wartość sprzedaży przed uwzględnieniem rabatów.

```
Gross Sales =
SUMX(
    FactSales,
    FactSales[Quantity] * FactSales[UnitPrice]
)
```

### Net Sales

Oblicza wartość sprzedaży po uwzględnieniu rabatów dla poszczególnych transakcji.

```
Net Sales =
SUMX(
    FactSales,
    FactSales[UnitPrice] * FactSales[Quantity] * (1 - FactSales[Discount])
)
```

### Total Discount

Oblicza łączną wartość udzielonych rabatów jako różnicę między sprzedażą brutto a sprzedażą netto.

```
Total Discount =
[Gross Sales] - [Net Sales]
```

### Avg Discount %

Oblicza średni poziom rabatów na podstawie różnicy między sprzedażą brutto a sprzedażą netto.

```
Avg Discount % =
DIVIDE(
    [Gross Sales] - [Net Sales],
    [Gross Sales],
    0
)
```

## 2. Analiza klientów

### Active Customers

Zlicza unikalnych klientów, którzy dokonali transakcji w bieżącym kontekście filtrowania.

```
Active Customers =
DISTINCTCOUNT(FactSales[CustomerID])
```

### Avg Revenue per Customer

Oblicza średnią wartość sprzedaży netto przypadającą na aktywnego klienta.

```
Avg Revenue per Customer =
DIVIDE(
    [Net Sales],
    [Active Customers],
    0
)
```

### Avg Transaction Value

Oblicza średnią wartość sprzedaży netto przypadającą na jedną transakcję.

```
Avg Transaction Value =
DIVIDE(
    [Net Sales],
    [Total Transactions],
    0
)
```

### Avg Transactions per Customer

Oblicza średnią liczbę transakcji przypadającą na jednego aktywnego klienta.

```
Avg Transactions per Customer =
DIVIDE(
    [Total Transactions],
    [Active Customers],
    0
)
```

## 3. Trendy sprzedaży

### Sales YoY %

Oblicza procentową zmianę wartości sprzedaży netto w porównaniu z analogicznym okresem poprzedniego roku.

```
Sales YoY % =
VAR PrevYear =
    CALCULATE(
        [Net Sales],
        SAMEPERIODLASTYEAR(DimCalendar[Date])
    )
RETURN
    DIVIDE([Net Sales] - PrevYear, PrevYear)
```

### Sales MoM %

Oblicza procentową zmianę wartości sprzedaży netto w porównaniu z poprzednim miesiącem.

```
Sales MoM % =
VAR PrevMonth =
    CALCULATE(
        [Net Sales],
        DATEADD(DimCalendar[Date], -1, MONTH)
    )
RETURN
    DIVIDE([Net Sales] - PrevMonth, PrevMonth)
```

## 4. Cele sprzedażowe

### Sales Target

Zwraca łączną wartość celu sprzedażowego w bieżącym kontekście filtrowania.

```
Sales Target =
SUM(FactTargets[TargetAmount])
```

### Target Variance

Oblicza różnicę między wartością sprzedaży netto a wyznaczonym celem sprzedażowym.

```
Target Variance =
[Net Sales] - [Sales Target]
```

### Target Realization %

Oblicza stopień realizacji celu sprzedażowego jako stosunek sprzedaży netto do wartości wyznaczonego celu.

```
Target Realization % =
DIVIDE(
    [Net Sales],
    [Sales Target],
    0
)
```

## 5. Realizacja celów transakcyjnych

### Total Transactions

Zlicza wiersze w tabeli faktów sprzedażowych w bieżącym kontekście filtrowania.

```
Total Transactions =
COUNTROWS(FactSales)
```

### Transactions Target

Zwraca łączną wartość celu transakcyjnego w bieżącym kontekście filtrowania.

```
Transactions Target =
SUM(FactTargets[TargetQuantity])
```

### Transactions Realization

Oblicza liczbę transakcji dla zespołów Subscription Sales i Add-on Sales, zachowując istniejące filtry dotyczące zespołów.

```
Transactions Realization =
CALCULATE(
    [Total Transactions],
    KEEPFILTERS(
        DimTeams[TeamName] IN {"Subscription Sales", "Add-on Sales"}
    )
)
```

## 6. Konwersja i utrzymanie klientów

### Conversion Target %

Zwraca średnią wartość celu konwersji w bieżącym kontekście filtrowania.

```
Conversion Target % =
AVERAGE(FactTargets[TargetConversion])
```

### Conversion Realization %

Oblicza współczynnik konwersji odnowień dla zespołu Customer Retention, wykorzystując daty wymagalności szans na odnowienie subskrypcji do określenia właściwego okresu analizy.

```
Conversion Realization % =
VAR TotalOpps =
    CALCULATE(
        COUNTROWS(FactRenewalOpportunities),
        USERELATIONSHIP(DimCalendar[Date], FactRenewalOpportunities[DueDate]),
        KEEPFILTERS(DimTeams[TeamName] = "Customer Retention")
    )
VAR RenewedOpps =
    CALCULATE(
        COUNTROWS(FactRenewalOpportunities),
        USERELATIONSHIP(DimCalendar[Date], FactRenewalOpportunities[DueDate]),
        KEEPFILTERS(DimTeams[TeamName] = "Customer Retention"),
        FactRenewalOpportunities[Outcome] = "Renewed"
    )
RETURN
    DIVIDE(RenewedOpps, TotalOpps)
```

### Conversion Gap (p.p.)

Oblicza różnicę między rzeczywistym współczynnikiem konwersji a wartością docelową, wyrażoną w punktach procentowych. Zwraca pustą wartość, jeśli brakuje którejkolwiek z tych wartości.

```
Conversion Gap (p.p.) =
VAR Actual = [Conversion Realization %]
VAR Target = [Conversion Target %]
RETURN
    IF(
        ISBLANK(Actual) || ISBLANK(Target),
        BLANK(),
        (Actual - Target) * 100
    )
```

### Secondary Target Realization %

Wybiera odpowiednią miarę realizacji drugiego KPI w zależności od tego, który cel jest dostępny w bieżącym kontekście filtrowania: realizację celu transakcyjnego lub realizację celu konwersji.

```
Secondary Target Realization % =
VAR TxRealization =
    DIVIDE([Transactions Realization], [Transactions Target])
VAR ConvRealization =
    DIVIDE([Conversion Realization %], [Conversion Target %])
RETURN
    SWITCH(
        TRUE(),
        NOT ISBLANK([Transactions Target]), TxRealization,
        NOT ISBLANK([Conversion Target %]), ConvRealization,
        BLANK()
    )
```
