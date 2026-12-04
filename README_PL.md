# Tarry Company Analytics

🌐 **Język:** <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> **Polski** | <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> <a href="./README.md">English</a>

## Opis projektu

Tarry Company Analytics to kompleksowy projekt Business Intelligence, zaprojektowany i zrealizowany od podstaw w celu odwzorowania środowiska analitycznego fikcyjnej platformy rezerwacyjnej oferującej różne strumienie przychodów.

W przeciwieństwie do projektów portfolio opartych na ogólnodostępnych zbiorach danych, Tarry Company Analytics bazuje na autorskim koncepcie biznesowym i specjalnie zaprojektowanym zbiorze danych syntetycznych. Model biznesowy, architektura bazy danych, wymagania analityczne oraz dane źródłowe zostały stworzone na potrzeby tego projektu.

Projekt odzwierciedla moje doświadczenie zawodowe w analizie biznesowej, operacjach sprzedażowych, zarządzaniu klientami, monitorowaniu wyników oraz raportowaniu KPI. Obszary te wpłynęły na opracowane scenariusze biznesowe, wymagania analityczne i logikę raportowania zastosowaną w całym projekcie.

Projekt obejmuje cały proces Business Intelligence – od definiowania wymagań biznesowych i projektowania relacyjnej bazy danych, przez transformację danych i modelowanie analityczne, po analizy biznesowe i interaktywne raportowanie.

## Kontekst biznesowy i cele analityczne

### Kontekst biznesowy

Tarry Company to fikcyjna platforma działająca na rynku noclegowym, która publikuje i promuje oferty obiektów noclegowych w imieniu ich właścicieli.

### Źródła przychodów

Model biznesowy firmy opiera się na dwóch źródłach przychodów:

- **Subskrypcje roczne** – właściciele obiektów noclegowych uiszczają roczną opłatę za publikowanie swoich obiektów na platformie.
- **Dodatkowe usługi promowania ofert** – w trakcie trwania subskrypcji właściciele mogą dokupić dodatkowe punkty promocyjne, które zwiększają widoczność i pozycję ich obiektów na liście ofert.

### Zespoły sprzedażowe

Działalność sprzedażowa firmy jest zorganizowana w ramach trzech wyspecjalizowanych zespołów, z których każdy odpowiada za odrębny obszar działalności:

- **Subscription Sales** – odpowiada za pozyskiwanie nowych klientów i sprzedaż rocznych subskrypcji.
- **Customer Retention** – odpowiada za przedłużanie subskrypcji i utrzymanie klientów.
- **Add-on Sales** – odpowiada za sprzedaż dodatkowych punktów promocyjnych.

### Cele analityczne

Projekt koncentruje się na dostarczaniu wsparcia analitycznego w zakresie monitorowania wyników sprzedaży i podejmowania decyzji biznesowych dotyczących głównych źródeł przychodów oraz działalności sprzedażowej firmy.

Główne cele analityczne obejmują:

- Monitorowanie wyników przychodowych ze sprzedaży subskrypcji i dodatkowych usług promocyjnych.
- Ocenę realizacji celów sprzedażowych na poziomie firmy, zespołów i poszczególnych handlowców.
- Analizę aktywności klientów, struktury przychodów oraz wyników w podziale na segmenty obiektów i regiony.
- Identyfikację trendów sprzedażowych, wzorców sezonowości i zmian w liczbie transakcji.
- Monitorowanie odnowień subskrypcji, utrzymania klientów i wyników konwersji.
- Porównywanie wyników zespołów sprzedażowych i poszczególnych handlowców w celu identyfikacji różnic oraz obszarów wymagających uwagi.

## Najważniejsze elementy projektu

### 1. Kompleksowe rozwiązanie Business Intelligence

Samodzielnie zaprojektowałam i opracowałam kompleksowe rozwiązanie Business Intelligence obejmujące cały cykl analityczny – od określenia wymagań biznesowych i zaprojektowania bazy danych, przez przygotowanie danych i modelowanie analityczne, aż po raportowanie i formułowanie wniosków biznesowych.

### 2. Autorski model biznesowy i syntetyczny zbiór danych

Stworzyłam autorski model biznesowy fikcyjnej platformy noclegowej oraz zaprojektowany na potrzeby projektu syntetyczny zbiór danych odzwierciedlający różne procesy biznesowe, w tym sprzedaż rocznych subskrypcji, utrzymanie klientów oraz dodatkowe usługi promowania ofert.

### 3. Projektowanie relacyjnej bazy danych i modelowanie danych

Zaprojektowałam relacyjną bazę danych w SQL Server, składającą się z 11 powiązanych tabel, w tym 4 tabel faktów i 7 tabel wymiarów, z kluczami głównymi i obcymi oraz relacjami wspierającymi różne procesy biznesowe.

### 4. Programowanie w SQL i analizy biznesowe

Opracowałam 9 wielokrotnego użytku widoków SQL oraz 4 zapytania analityczne wspierające analizę utrzymania klientów, monitorowanie wyników sprzedaży i raportowanie przychodów. Wykorzystałam T-SQL, wyrażenia CTE, funkcje okna oraz złączenia wielu tabel.

### 5. Przygotowanie danych i analizy biznesowe w Excelu

Przeprowadziłam analizy ad hoc w celu identyfikacji trendów sprzedażowych, porównania wyników regionalnych oraz oceny efektywności poszczególnych handlowców.

### 6. Modelowanie danych i DAX w Power BI

Zaprojektowałam model danych na potrzeby analiz oraz opracowałam 20 miar DAX wspierających obliczanie wskaźników KPI, monitorowanie wyników sprzedaży, analizę realizacji celów oraz wielowymiarową analizę biznesową.

### 7. Interaktywne raportowanie i wnioski biznesowe

Zaprojektowałam interaktywny raport Power BI składający się z czterech stron, dostarczający wniosków dotyczących wyników sprzedaży, wzrostu przychodów, realizacji celów KPI, utrzymania klientów oraz trendów biznesowych.

## Architektura rozwiązania i przepływ pracy BI

Projekt Tarry Company Analytics realizuje kompleksowy proces Business Intelligence, łącząc przygotowanie danych, budowę relacyjnej bazy danych, analitykę oraz raportowanie biznesowe.

Rozwiązanie opiera się na SQL Server jako centralnym źródle danych, natomiast Excel i Power BI pełnią odrębne funkcje analityczne.

### Przegląd architektury

Proces realizacji projektu obejmuje następujące etapy:

1. **Przygotowanie danych syntetycznych** – autorski zbiór danych syntetycznych został przygotowany w Excelu i wykorzystany jako podstawa do utworzenia relacyjnej bazy danych SQL Server.
2. **Budowa bazy danych i analityka SQL** – dane zostały uporządkowane w relacyjnej bazie składającej się z tabel faktów i wymiarów. Utworzono widoki SQL i zapytania analityczne wspierające raportowanie oraz analizy biznesowe.
3. **Analiza w Excelu** – dane z SQL Server zostały wykorzystane w odrębnym module analitycznym w Excelu, obejmującym transformacje Power Query, modelowanie danych w Power Pivot oraz analizy z wykorzystaniem tabel przestawnych.
4. **Raportowanie w Power BI** – dane zostały zaimportowane bezpośrednio z SQL Server do Power BI, gdzie opracowano model analityczny, miary DAX, interaktywne raporty i wnioski biznesowe.

### Przepływ pracy od początku do końca

```mermaid
flowchart TD
    A["Przygotowanie danych syntetycznych - Excel"] --> B["SQL Server - Relacyjna baza danych"]
    B --> C["Widoki SQL i zapytania analityczne"]
    B --> D["Analiza w Excelu - Power Query, Power Pivot, tabele przestawne"]
    B --> E["Power BI - modelowanie danych i DAX"]
    E --> F["Interaktywne raportowanie i wnioski biznesowe"]
```

### Komponenty analityczne

Rozwiązanie łączy trzy uzupełniające się środowiska analityczne:

- **SQL Server** – relacyjne przechowywanie danych, struktura bazy danych, wielokrotnego użytku widoki SQL oraz zapytania analityczne ukierunkowane na potrzeby biznesowe.
- **Excel** – przygotowanie danych, transformacje Power Query, modelowanie w Power Pivot oraz doraźne analizy biznesowe.
- **Power BI** – modelowanie danych analitycznych, obliczenia DAX, interaktywne raportowanie i monitorowanie wyników biznesowych.
