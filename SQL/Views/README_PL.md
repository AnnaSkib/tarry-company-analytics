# Views

🌐 **Język:** <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> **Polski** | <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> <a href="./README.md">English</a>


##  Cel i przeznaczenie

Widoki zostały utworzone jako warstwa analityczno-raportowa. Ich celem jest:

- uproszczenie logiki raportowej
- przygotowanie danych do analizy biznesowej
- ograniczenie złożoności zapytań
- zwiększenie czytelności i możliwości ponownego wykorzystania logiki SQL
- stworzenie modularnej architektury warstwy widoków, w której `vw_Sales_Detailed` pełni rolę bazowego źródła danych dla wybranych widoków analitycznych i KPI



##  Spis widoków

| # | Widok | Obszar biznesowy |
|---|---|---|
| 1 | `vw_Sales_Detailed` | Transakcje |
| 2 | `vw_Sales_By_Team_Monthly` | Zespoły |
| 3 | `vw_Sales_By_Region_Monthly` | Regiony |
| 4 | `vw_SalesRep_Performance` | Handlowcy |
| 5 | `vw_Target_Performance` | Targety |
| 6 | `vw_Customer_Performance` | Klienci |
| 7 | `vw_Product_Performance` | Produkty |
| 8 | `vw_Renewal_Performance` | Retencja |
| 9 | `vw_Sales_Discount_Performance` | Rabaty |


##  Opis widoków

- **vw_Sales_Detailed:** Szczegółowy widok transakcyjny wzbogacony o informacje o produktach i zespołach sprzedażowych, obejmujący obliczone wartości sprzedaży brutto, kwoty rabatów oraz sprzedaży netto.
  
- **vw_Sales_By_Team_Monthly:** Miesięczna analiza sprzedaży według zespołów, obejmująca sprzedaż brutto i netto, liczbę transakcji oraz procentowy udział zespołu w miesięcznej sprzedaży netto.
  
- **vw_Sales_By_Region_Monthly:** Miesięczna analiza sprzedaży według regionów, obejmująca sprzedaż brutto i netto, liczbę transakcji, liczbę unikalnych klientów oraz procentowy udział regionu w miesięcznej sprzedaży netto.

- **vw_SalesRep_Performance:** Analiza rocznych wyników handlowców, obejmująca ranking w obrębie zespołu, średnią wartość transakcji netto oraz porównanie sprzedaży netto poszczególnych handlowców ze średnią sprzedażą netto zespołu.

- **vw_Target_Performance:** Miesięczna analiza realizacji targetów sprzedażowych przez handlowców, obejmująca sprzedaż netto, liczbę transakcji, porównanie rzeczywistej sprzedaży z miesięcznym targetem, odchylenie od targetu oraz procent jego realizacji.

- **vw_Customer_Performance:** Analiza wartości klientów obejmująca łączną sprzedaż netto, liczbę transakcji, daty pierwszego i ostatniego zakupu w analizowanym okresie oraz segmentację klientów według wartości wygenerowanej sprzedaży netto.

- **vw_Product_Performance:** Miesięczna analiza sprzedaży według produktów, obejmująca sprzedaż brutto i netto, liczbę transakcji oraz średnią wartość sprzedaży netto przypadającą na transakcję.

- **vw_Renewal_Performance:**  Miesięczna analiza wyników odnowień subskrypcji w zespole Customer Retention, obejmująca liczbę szans na odnowienie, liczbę skutecznych odnowień oraz procentowy współczynnik konwersji, obliczany na podstawie terminu odnowienia.

- **vw_Sales_Discount_Performance:** Miesięczna analiza rabatów według handlowców i zespołów, obejmująca liczbę transakcji, udział transakcji z rabatem, wartość udzielonych rabatów, sprzedaż brutto i netto, średni poziom rabatu oraz ranking handlowców według średniego poziomu rabatu w obrębie zespołu.

##  Wykorzystanie

Widoki stanowią warstwę raportową projektu Tarry Company i zostały przygotowane w celu uproszczenia analizy danych oraz ograniczenia złożoności logiki raportowej.

Na ich podstawie możliwe jest monitorowanie:

- sprzedaży i przychodów,
- realizacji targetów sprzedażowych,
- efektywności handlowców i zespołów,
- wyników regionów sprzedażowych,
- skuteczności odnowień subskrypcji,
- wartości i segmentacji klientów,
- wyników sprzedażowych produktów,
- polityki rabatowej handlowców.

Widoki mogą być wykorzystywane bezpośrednio w zapytaniach ad-hoc w SQL, do weryfikacji spójności danych (data reconciliation) lub jako wstępnie zagregowane źródła danych dla narzędzi raportowych.
