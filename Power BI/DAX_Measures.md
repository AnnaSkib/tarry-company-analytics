# DAX Measures

🌐 **Language:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> **English** | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> <a href="./DAX_Measures_PL.md">Polski</a>

---

This document contains the DAX implementations of the 20 measures used
in the Tarry Company Analytics Power BI report.

## 1. Sales Analysis

### Gross Sales

Calculates sales revenue before discounts.

``` dax
Gross Sales =
SUMX(
    FactSales,
    FactSales[Quantity] * FactSales[UnitPrice]
)
```

### Net Sales

Calculates sales revenue after applying discounts to each transaction.

```
Net Sales =
SUMX(
    FactSales,
    FactSales[UnitPrice] * FactSales[Quantity] * (1 - FactSales[Discount])
)
```

### Total Discount

Calculates the total discount amount as the difference between gross and
net sales.

```
Total Discount =
[Gross Sales] - [Net Sales]
```

### Avg Discount %

Calculates the average discount rate based on the difference between
gross and net sales.

```
Avg Discount % =
DIVIDE(
    [Gross Sales] - [Net Sales],
    [Gross Sales],
    0
)
```

## 2. Customer Analysis

### Active Customers

Counts the distinct customers with transactions in the current filter
context.

```
Active Customers =
DISTINCTCOUNT(FactSales[CustomerID])
```

### Avg Revenue per Customer

Calculates net sales per active customer.

```
Avg Revenue per Customer =
DIVIDE(
    [Net Sales],
    [Active Customers],
    0
)
```

### Avg Transaction Value

Calculates the average net sales value per transaction.

```
Avg Transaction Value =
DIVIDE(
    [Net Sales],
    [Total Transactions],
    0
)
```

### Avg Transactions per Customer

Calculates the average number of transactions per active customer.

```
Avg Transactions per Customer =
DIVIDE(
    [Total Transactions],
    [Active Customers],
    0
)
```

## 3. Sales Trends

### Sales YoY %

Calculates the percentage change in net sales compared with the same
period in the previous year.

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

Calculates the percentage change in net sales compared with the previous
month.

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

## 4. Sales Targets

### Sales Target

Returns the total sales target in the current filter context.

```
Sales Target =
SUM(FactTargets[TargetAmount])
```

### Target Variance

Calculates the difference between net sales and the sales target.

```
Target Variance =
[Net Sales] - [Sales Target]
```

### Target Realization %

Calculates net sales as a percentage of the sales target.

```
Target Realization % =
DIVIDE(
    [Net Sales],
    [Sales Target],
    0
)
```

## 5. Transaction Performance

### Total Transactions

Counts the rows in the sales fact table in the current filter context.

```
Total Transactions =
COUNTROWS(FactSales)
```

### Transactions Target

Returns the total transaction target in the current filter context.

```
Transactions Target =
SUM(FactTargets[TargetQuantity])
```

### Transactions Realization

Calculates the number of transactions for the Subscription Sales and
Add-on Sales teams, while preserving the existing team filters.

```
Transactions Realization =
CALCULATE(
    [Total Transactions],
    KEEPFILTERS(
        DimTeams[TeamName] IN {"Subscription Sales", "Add-on Sales"}
    )
)
```

## 6. Conversion & Retention

### Conversion Target %

Returns the average conversion target in the current filter context.

```
Conversion Target % =
AVERAGE(FactTargets[TargetConversion])
```

### Conversion Realization %

Calculates the renewal conversion rate for the Customer Retention team,
using renewal opportunity due dates to determine the relevant reporting
period.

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

Calculates the difference between actual and target conversion rates in
percentage points. Returns blank when either value is missing.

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

Selects the appropriate secondary KPI realization measure based on which
target is available in the current filter context: transaction target
realization or conversion target realization.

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

