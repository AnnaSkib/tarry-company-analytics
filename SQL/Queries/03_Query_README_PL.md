# Query 03_Renewal_Discount_Effectiveness

🌐 **Język:** <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> **Polski** | <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> <a href="./03_Query_README.md">English</a>


## Cel analizy

Celem analizy było sprawdzenie zależności pomiędzy wysokością rabatów oferowanych klientom a skutecznością odnowień subskrypcji w okresie 2022–2024. Analiza miała na celu porównanie wskaźnika konwersji pomiędzy grupami rabatowymi oraz sprawdzenie, czy obserwowane zależności utrzymują się w poszczególnych latach.

## Zastosowane podejście

- Podział oferowanych rabatów na cztery grupy: No Discount (0%), Low Discount (powyżej 0% do 5%), Medium Discount (powyżej 5% do 10%) oraz High Discount (powyżej 10% do 20%).
- Agregacja liczby wszystkich szans na odnowienie oraz liczby udanych i nieudanych odnowień.
- Obliczenie wskaźnika Renewal Conversion Rate dla każdej grupy rabatowej.
- Porównanie wyników dla całego okresu 2022–2024 oraz osobno dla każdego roku.

## Wnioski biznesowe

* **Niskie rabaty:** Grupa Low Discount osiągnęła najwyższy wskaźnik konwersji wynoszący 69,66%. Wynik ten był wyższy o 1,56 punktu procentowego w porównaniu z grupą klientów, którym nie zaoferowano rabatu (68,10%). Może to wskazywać, że niewielka zachęta cenowa wiąże się z nieznacznie wyższą skutecznością odnowień.

* **Wysokie rabaty:** Grupa High Discount osiągnęła najniższy wskaźnik konwersji spośród wszystkich analizowanych grup – 64,58%. Wynik był niższy o 5,08 punktu procentowego w porównaniu z grupą Low Discount. Pokazuje to, że wyższe rabaty nie wiązały się w analizowanym okresie z wyższą skutecznością odnowień.

* **Liczebność grup rabatowych:** Grupa Low Discount obejmowała 3 925 szans na odnowienie, czyli około 59,5% wszystkich analizowanych przypadków. Była to zdecydowanie najliczniejsza grupa. Dla porównania grupa High Discount obejmowała 367 przypadków, co stanowi około 5,6% wszystkich obserwacji.

* **Zmiany w czasie:** W grupie High Discount wskaźnik konwersji wzrósł z 59,21% w 2022 roku do 66,45% w 2024 roku. Pomimo poprawy wyniku w kolejnych latach grupa ta nadal osiągała niższą konwersję niż grupa Low Discount.

## Insight biznesowy

Porównanie skuteczności odnowień pomiędzy grupami rabatowymi nie wskazuje na prostą zależność, w której wyższy rabat przekłada się na wyższy wskaźnik konwersji. Najlepszy wynik osiągnęła grupa niskich rabatów (1–5%), natomiast najniższy grupa wysokich rabatów (12–20%).

W analizowanych danych oferowanie wyższych rabatów nie wiązało się z wyższą skutecznością odnowień. Należy jednak uwzględnić, że analiza nie uwzględnia powodów przyznawania rabatów ani indywidualnej skłonności klientów do odnowienia subskrypcji. Nie można zatem stwierdzić, że wysokość rabatu bezpośrednio wpływa na decyzję klienta.

Z perspektywy biznesowej warto zweryfikować, czy wysokie rabaty są częściej oferowane klientom o niższym prawdopodobieństwie odnowienia. Pozwoliłoby to lepiej ocenić skuteczność stosowanej polityki rabatowej i zasadność oferowania wyższych upustów.
