# Power BI
🌐 **Język:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> [English](./README.md) | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> **Polski**

## 1. Przegląd

Raport Power BI stanowi centralną warstwę analityczną projektu Tarry Company Analytics. Łączy dane z wielu obszarów działalności firmy w interaktywnym środowisku raportowym, umożliwiając kompleksową analizę wyników sprzedaży, realizacji celów przychodowych, operacyjnych KPI oraz aktywności klientów.

Raport został zaprojektowany z myślą o wspieraniu decyzji biznesowych opartych na danych. Zapewnia całościowy obraz wyników firmy, umożliwiając monitorowanie rezultatów, ocenę realizacji celów, identyfikowanie trendów oraz analizę kluczowych wskaźników biznesowych w podziale na zespoły, regiony i okresy.

## 2. Model danych

### 2.1 Architektura modelu

Model danych Power BI opiera się na architekturze Galaxy Schema (Fact Constellation) i składa się z 4 tabel faktów oraz 7 tabel wymiarów.

Tabele faktów reprezentują różne procesy biznesowe, w tym transakcje sprzedażowe, aktywność subskrypcyjną, szanse na odnowienie subskrypcji oraz cele biznesowe. Tabele wymiarów zapewniają perspektywy analityczne umożliwiające badanie tych procesów w różnych obszarach działalności, takich jak czas, klienci, produkty, przedstawiciele handlowi, zespoły, regiony i typy obiektów.

### 2.2 Diagram modelu

Diagram przedstawia relacje między tabelami faktów i wymiarów w modelu danych Power BI.

<img width="1321" height="717" alt="01_powerbi_data_model" src="https://github.com/user-attachments/assets/9aab99b4-8bff-4ad8-8650-799c4d6f11af" />

### 2.3 Relacje

Model danych wykorzystuje relacje między tabelami faktów i wymiarów, aby zapewnić spójne filtrowanie i analizę danych w różnych obszarach działalności.

Większość relacji ma kardynalność jeden-do-wielu (1:*), z jednokierunkowym przepływem filtrowania od tabel wymiarów do tabel faktów. Takie podejście zapewnia kontrolowany przepływ filtrów w całym modelu.

Model zawiera również nieaktywne relacje, które umożliwiają alternatywną analizę danych według dat oraz obsługę określonych scenariuszy biznesowych:

**DueDate – FactRenewalOpportunities:** Nieaktywna relacja z DimCalendar, aktywowana w DAX za pomocą USERELATIONSHIP w celu analizy szans na odnowienie subskrypcji według daty, na którą przypada odnowienie.

**EndDate – FactSubscription:** Nieaktywna relacja z DimCalendar, zachowana w modelu jako alternatywna ścieżka filtrowania dat, umożliwiająca analizę subskrypcji na podstawie dat ich zakończenia.

**DimProducts – DimTeams:** Nieaktywna relacja jeden-do-jednego z dwukierunkowym filtrowaniem, zachowana w celu uniknięcia konkurujących ścieżek filtrowania w modelu.

Dodatkowo FactRenewalOpportunities i FactSubscription są połączone aktywną relacją jeden-do-jednego z dwukierunkowym filtrowaniem, wykorzystującą SubscriptionID.

### 2.4 Zakres danych i okres raportowania

Główny okres raportowania obejmuje lata 2022–2024. Dane z 2021 roku zostały zachowane wyłącznie jako kontekst historyczny, niezbędny do analizy konwersji odnowień subskrypcji w 2022 roku, ponieważ zapewniają dostęp do historii subskrypcji.

W związku z tym rok 2021 został wyłączony ze standardowych analiz wyników biznesowych i nie jest uwzględniany w okresie raportowania prezentowanym na stronach raportu Power BI.

## 3. Miary DAX

### 3.1 Przegląd miar

Raport Power BI zawiera 20 miar DAX wspierających analizę wyników sprzedaży, aktywności klientów, celów biznesowych oraz odnowień subskrypcji.

Miary zostały pogrupowane w następujące obszary analityczne:

| Obszar analityczny | Miary |
|---|---|
| **Analiza sprzedaży** | Gross Sales, Net Sales, Total Discount, Avg Discount % |
| **Analiza klientów** | Active Customers, Avg Revenue per Customer, Avg Transaction Value, Avg Transactions per Customer |
| **Trendy sprzedaży** | Sales MoM %, Sales YoY % |
| **Cele sprzedażowe** | Sales Target, Target Variance, Target Realization % |
| **Wyniki transakcyjne** | Total Transactions, Transactions Target, Transactions Realization |
| **Konwersja i utrzymanie klientów** | Conversion Target %, Conversion Realization %, Conversion Gap (p.p.), Secondary Target Realization % |

Miary te umożliwiają spójne monitorowanie wyników, ocenę realizacji celów, porównania w czasie oraz analizę na poziomie zespołów.

Szczegółowe implementacje DAX, w tym formuły wszystkich 20 miar, znajdują się w osobnym pliku [DAX Measures](./DAX_Measures_PL.md).

### 3.2 Zastosowane techniki DAX

Miary DAX łączą podstawowe funkcje agregujące, funkcje iteracyjne, modyfikowanie kontekstu filtrowania oraz logikę warunkową, aby obsługiwać obliczenia dostosowane do potrzeb biznesowych.

W raporcie wykorzystano następujące techniki:

| Technika | Funkcje | Zastosowanie |
|---|---|---|
| **Agregacje i funkcje iteracyjne** | `SUM`, `AVERAGE`, `COUNTROWS`, `DISTINCTCOUNT`, `SUMX` | Obliczanie wartości sprzedaży, liczby transakcji, liczby klientów i wartości celów. `SUMX` jest wykorzystywana do obliczeń przychodów na poziomie pojedynczych wierszy, z uwzględnieniem ilości, ceny jednostkowej i rabatów. |
| **Modyfikowanie kontekstu filtrowania** | `CALCULATE`, `KEEPFILTERS` | Stosowanie filtrów wynikających z logiki biznesowej przy jednoczesnym zachowaniu istniejących filtrów raportu, m.in. w analizach transakcji i odnowień subskrypcji na poziomie zespołów. |
| **Analiza szeregów czasowych** | `SAMEPERIODLASTYEAR`, `DATEADD` | Porównywanie wyników sprzedaży z poprzednim rokiem i poprzednim miesiącem. |
| **Zarządzanie relacjami** | `USERELATIONSHIP` | Aktywowanie nieaktywnej relacji między tabelą kalendarza a terminami odnowienia subskrypcji w celu analizy konwersji według DueDate. |
| **Zmienne i obliczenia pośrednie** | `VAR`, `RETURN` | Przechowywanie wyników pośrednich i rozdzielanie kolejnych etapów obliczeń, szczególnie w porównaniach czasowych, analizie konwersji odnowień oraz logice realizacji celów. |
| **Logika warunkowa** | `SWITCH`, `TRUE()`, `IF`, `ISBLANK`, `NOT`, `BLANK()` | Implementowanie obliczeń warunkowych, wybór odpowiedniego wskaźnika realizacji dodatkowego celu oraz obsługa brakujących wartości. |
| **Bezpieczne dzielenie** | `DIVIDE` | Obliczanie wskaźników, średnich i wartości procentowych z bezpieczną obsługą mianownika równego zero. |

Ponadto kilka miar wykorzystuje wcześniej zdefiniowane miary, co pozwala ponownie stosować tę samą logikę obliczeniową w różnych wskaźnikach biznesowych. Takie podejście pomaga zachować spójność i ułatwia utrzymanie modelu.

## 4. Strony raportu

Poniższe zrzuty ekranu przedstawiają układ i najważniejsze elementy każdej strony raportu. Bardziej szczegółowy wgląd w funkcje interaktywne, opcje filtrowania i działanie raportu zapewniają nagrania demonstracyjne dostępne w repozytorium.


Ogólną prezentację struktury raportu i nawigacji między jego czterema stronami przedstawia nagranie [Dashboard Navigation demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/Dashboard_navigation.md).

### 4.1 Przegląd sprzedaży

Strona zapewnia całościowy obraz wyników sprzedaży w głównym okresie raportowania (2022–2024). Przedstawia kluczowe wskaźniki sprzedażowe, w tym Net Sales, Gross Sales, liczbę transakcji, dynamikę rok do roku i miesiąc do miesiąca oraz średnią wartość transakcji.

Interaktywne wizualizacje umożliwiają analizę trendów sprzedaży w czasie i porównywanie wyników poszczególnych regionów. Dostępne są filtry według roku, miesiąca i regionu.

Interaktywne funkcje i opcje filtrowania dostępne na tej stronie przedstawia nagranie [Sales Overview Demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/Sales_Overview_Demo.md).

<img width="1660" height="740" alt="Sales_Overview" src="https://github.com/user-attachments/assets/258a4167-ef4a-46a7-b06f-648f50ddf85f" />

### 4.2 Cele przychodowe

Strona koncentruje się na ocenie wyników sprzedaży w odniesieniu do celów przychodowych. Zestawia rzeczywistą wartość Net Sales z założonymi celami, prezentując ogólny poziom ich realizacji i odchylenie od planu, miesięczne wyniki na tle celów oraz rezultaty poszczególnych przedstawicieli handlowych.

Interaktywne wizualizacje umożliwiają ocenę realizacji celów przez przedstawicieli handlowych i zespoły. Dostępne są filtry według roku, miesiąca i przedstawiciela handlowego.

Interaktywne funkcje i opcje filtrowania dostępne na tej stronie przedstawia nagranie [Revenue Targets Demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/Revenue_Targets_Demo.md).

<img width="1630" height="733" alt="Revenue_Targets" src="https://github.com/user-attachments/assets/688972ce-fe9e-4790-97f6-d1a8277b9b8c" />

### 4.3 Cele KPI

Strona koncentruje się na monitorowaniu wyników operacyjnych w odniesieniu do celów dotyczących liczby transakcji i konwersji. Zestawia rzeczywistą liczbę transakcji z założonymi celami oraz ocenia poziom konwersji odnowień subskrypcji w odniesieniu do wyznaczonego celu.

Interaktywne wizualizacje umożliwiają monitorowanie wyników w ujęciu miesięcznym, analizę odchyleń konwersji od celu oraz ocenę stopnia realizacji celów przez zespoły i poszczególnych przedstawicieli handlowych. Dostępne są filtry według zespołu, roku, miesiąca i przedstawiciela handlowego.

Interaktywne funkcje i opcje filtrowania dostępne na tej stronie przedstawia nagranie [KPI Targets Demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/KPI_Targets_Demo.md).

<img width="1617" height="728" alt="KPI_Targets" src="https://github.com/user-attachments/assets/cc6d9913-6d60-488d-93d8-3c1860e66b0b" />

### 4.4 Klienci

Strona przedstawia aktywność klientów, ich udział w generowaniu przychodów oraz segmentację według typów obiektów. Zawiera kluczowe wskaźniki dotyczące klientów, w tym liczbę aktywnych klientów, średni przychód na klienta oraz średnią liczbę transakcji na klienta.

Interaktywne wizualizacje umożliwiają porównywanie przychodów i struktury klientów w poszczególnych typach obiektów, a także identyfikację klientów generujących najwyższe wartości Net Sales. Dostępne są filtry według roku, miesiąca i typu obiektu.

Interaktywne funkcje i opcje filtrowania dostępne na tej stronie przedstawia nagranie [Customers Demo](https://github.com/AnnaSkib/tarry-company-analytics-private/blob/main/Power%20BI/Customers_Demo.md).

<img width="1591" height="728" alt="Customers" src="https://github.com/user-attachments/assets/302f9c1a-5b11-41a7-87e7-279b3ace0f9c" />

## 5. Kluczowe wnioski biznesowe

### 5.1 Wzrost przychodów i aktywność klientów

Wartość Net Sales wzrosła o około 80% w latach 2022–2024, z 8,66 mln PLN do 15,62 mln PLN. W tym samym okresie liczba aktywnych klientów zwiększyła się o 62% — z 2 435 do 3 953. Średni przychód na klienta wzrósł o 11%, a średnia liczba transakcji na klienta zwiększyła się o 7%.

Wyniki te wskazują, że wzrost przychodów wynikał nie tylko z powiększenia bazy aktywnych klientów, lecz także ze wzrostu ich aktywności i wyższego średniego przychodu przypadającego na klienta.

### 5.2 Wartość klientów w poszczególnych segmentach obiektów

Segment Apartments wygenerował najwyższą łączną wartość Net Sales (7,84 mln PLN) i obejmował największą bazę klientów (984 osoby). Jednak najwyższy średni przychód na klienta osiągnął segment Resorts — 9 249,95 PLN, czyli o około 16% więcej niż w segmencie Apartments (7 969,38 PLN), mimo że liczył zaledwie 231 klientów.

Pokazuje to istotną różnicę między wielkością segmentu a wartością generowaną przez pojedynczego klienta: segment osiągający najwyższe przychody łączne nie musi być jednocześnie segmentem o najwyższym średnim przychodzie na klienta.

### 5.3 Sezonowość sprzedaży w poszczególnych regionach

Wyniki sprzedaży wykazały wyraźne różnice w sezonowości między regionami.

W 2024 roku miesięczna wartość Net Sales w województwie zachodniopomorskim spadła o około 66% między lipcem a październikiem, podczas gdy w województwie pomorskim odnotowano spadek o około 74% między czerwcem a październikiem. Z kolei regiony takie jak małopolskie wykazały silniejsze odbicie pod koniec roku.

Różnice te wskazują na znaczenie dostosowywania strategii sprzedażowych i marketingowych do specyfiki poszczególnych regionów, szczególnie przy planowaniu działań poza szczytem sezonu turystycznego.

### 5.4 Sezonowość liczby transakcji

Liczba transakcji wykazywała powtarzalny wzorzec sezonowy we wszystkich trzech analizowanych latach. Wzrastała, osiągając szczyt w lipcu, po czym w kolejnych miesiącach wyraźnie spadała. Między lipcem a październikiem liczba transakcji zmniejszyła się o 33,7% w 2022 roku, 37,0% w 2023 roku i 39,8% w 2024 roku, a następnie odbijała pod koniec każdego roku.

Ten powtarzający się wzorzec był widoczny również w wynikach poszczególnych zespołów. Porównanie rzeczywistych rezultatów z miesięcznymi celami podkreśla, jak ważne jest uwzględnianie wahań sezonowych przy ocenie wyników zespołów i ustalaniu oczekiwań operacyjnych.

### 5.5 Stabilna realizacja celów przychodowych

W całym analizowanym okresie firma utrzymywała wyniki bliskie rocznym celom przychodowym. W 2022 roku odnotowała niewielkie niedowykonanie planu (99,39%), natomiast w 2023 i 2024 roku przekroczyła założone cele, osiągając odpowiednio 100,21% i 100,42% realizacji.

Dodatnie odchylenie od celu wzrosło z 25 148 PLN w 2023 roku do 65 031 PLN w 2024 roku, co wskazuje na stopniową poprawę wyników względem założeń przychodowych.

### 5.6 Różnice w wynikach przedstawicieli handlowych

Poszczególni przedstawiciele handlowi osiągali wyraźnie zróżnicowane wyniki w analizowanym okresie. Agnieszka Zielińska uzyskała najwyższy łączny poziom realizacji celu przychodowego — 112,41%, generując 1,17 mln PLN Net Sales przy celu wynoszącym 1,04 mln PLN. Przekroczyła również swój dodatkowy KPI, osiągając 112,62% realizacji celu transakcyjnego (1 017 transakcji wobec założonych 903).

Z kolei Wojciech Szymański odnotował najniższy poziom realizacji celu przychodowego — 87,63%. Wygenerował 917,51 tys. PLN Net Sales przy celu wynoszącym 1,05 mln PLN. Jego współczynnik konwersji wyniósł 60,80%, czyli o 7,7 punktu procentowego mniej niż cel na poziomie 68,50%. Przełożyło się to na realizację celu konwersji wynoszącą 88,75%.

Porównanie pokazuje różnice w indywidualnych wynikach w dwóch wymiarach: generowaniu przychodów oraz realizacji operacyjnych KPI właściwych dla danego zespołu.

### 5.7 Realizacja celów przychodowych przez zespoły

Poziom realizacji celów przychodowych różnił się między zespołami, ujawniając odmienne wzorce wyników. Add-on Sales konsekwentnie poprawiał rezultaty — z 99,70% w 2022 roku do 100,45% w 2023 roku i 100,88% w 2024 roku. Z kolei Subscription Sales przez cały analizowany okres pozostawał poniżej celu, choć jego wyniki stopniowo się poprawiały: z 98,02% w 2022 roku do 98,27% w 2023 roku i 98,47% w 2024 roku.

Customer Retention nieznacznie nie osiągnął celu w 2022 roku (99,83%), przekroczył go w 2023 roku (100,92%), a następnie ponownie znalazł się nieco poniżej celu w 2024 roku (99,70%). Wyniki te pokazują różnice w realizacji celów między zespołami i wskazują Subscription Sales jako zespół, który najczęściej i najtrwalej pozostawał poniżej założeń przychodowych.

### 5.8 Realizacja celów transakcyjnych przez zespoły

Ogólny poziom realizacji celów transakcyjnych systematycznie poprawiał się w analizowanym okresie: z 98,88% w 2022 roku do 99,94% w 2023 roku, osiągając 100,49% w 2024 roku. W pierwszych dwóch latach firma nieznacznie nie osiągnęła założonego celu, natomiast w 2024 roku go przekroczyła, realizując 8 004 transakcje wobec planowanych 7 965.

Add-on Sales odnotował największą poprawę, zwiększając poziom realizacji celu z 99,24% w 2022 roku do 100,97% w 2024 roku. Natomiast Subscription Sales pozostawał poniżej celów transakcyjnych przez cały analizowany okres, choć jego wyniki stopniowo się poprawiały — z 98,01% do 98,51%.

### 5.9 Stabilny poziom konwersji w Customer Retention

Customer Retention utrzymywał względnie stabilny poziom konwersji we wszystkich trzech analizowanych latach. Rzeczywisty współczynnik konwersji wzrósł z 68,00% w 2022 roku do 69,37% w 2023 roku, a następnie ustabilizował się na poziomie 68,62% w 2024 roku, przy niezmiennym celu wynoszącym 68,50%.

W 2022 roku zespół nieznacznie nie osiągnął celu konwersji, w 2023 roku go przekroczył, a w 2024 roku utrzymał wynik nieznacznie powyżej założonego poziomu. Wskazuje to na stabilną skuteczność odnowień subskrypcji i niewielkie wahania wyników wokół wyznaczonego celu.

### 6. Autorski charakter projektu i dostęp do raportu

Tarry Company Analytics to projekt opracowany i zrealizowany samodzielnie od podstaw. Wszystkie kluczowe elementy - od koncepcji biznesowej i syntetycznego zbioru danych, przez architekturę danych, model danych, logikę analityczną i miary DAX, aż po raport Power BI - zostały przeze mnie samodzielnie zaplanowane i wykonane.

Plik raportu Power BI (`.pbix`) nie jest udostępniony w publicznym repozytorium. Jest to świadoma decyzja związana z ochroną własności intelektualnej oraz autorskich elementów projektu, w tym zaprojektowanego modelu danych i logiki biznesowej.

Aby umożliwić szczegółową ocenę projektu i zastosowanych rozwiązań, repozytorium zawiera zrzuty ekranu raportu, dokumentację techniczną, implementacje SQL i miar DAX oraz nagrania prezentujące interaktywne działanie raportu. Podczas rozmowy rekrutacyjnej dostępna jest również prezentacja interaktywnego raportu na żywo.

