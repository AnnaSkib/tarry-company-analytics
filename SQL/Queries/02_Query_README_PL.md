# Query 02_SalesRep_Target_Consistency

🌐 **Język:** <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> **Polski** | <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> <a href="./02_Query_README.md">English</a>


## Cel analizy
Celem analizy było porównanie wyników handlowców w okresie 2022–2024 pod kątem regularności realizacji targetów oraz efektywności sprzedaży. Analiza miała na celu zidentyfikowanie różnic pomiędzy pracownikami w obrębie poszczególnych zespołów i wskazanie czynników, które mogą wpływać na osiągane wyniki.

## Zastosowane podejście
- Analiza średniego poziomu realizacji targetu przez każdego handlowca.
- Porównanie liczby miesięcy, w których handlowcy osiągnęli lub nie osiągnęli targetu.
- Agregacja całkowitej wartości sprzedaży netto oraz liczby transakcji.
- Obliczenie średniej wartości transakcji i średniego udzielanego rabatu.
- Utworzenie rankingu handlowców w obrębie zespołów oraz rankingu ogólnego.
  
## Wnioski biznesowe
* **Add-on Sales:** Natalia Zamojska osiągnęła najlepszy wynik w zespole, realizując target w 29 z 36 miesięcy. Jej średnia realizacja wyniosła 111,45%, a sprzedaż netto 5 789 342 PLN przy 3 361 transakcjach. Na drugim końcu rankingu znalazła się Monika Kamińska, która osiągnęła target w 12 miesiącach, uzyskując średnią realizację na poziomie 95,82% i sprzedaż netto 4 956 584 PLN przy 2 862 transakcjach. Różnica wynosi 499 transakcji i 832 758 PLN sprzedaży netto. Co istotne, średnia wartość transakcji Moniki (1 731,86 PLN) była nieco wyższa niż Natalii (1 722,51 PLN). Wskazuje to, że przewaga Natalii wynikała przede wszystkim z większego wolumenu sprzedaży, a nie z wyższej wartości pojedynczej transakcji.

* **Customer Retention:** Joanna Lewandowska osiągnęła najlepszy wynik w zespole – target zrealizowała w 31 miesiącach, a jej średnia realizacja wyniosła 107,95%. Wygenerowała 1 120 308 sprzedaży netto przy 970 transakcjach. Najsłabszy wynik osiągnął Wojciech Szymański, który zrealizował target tylko w 4 miesiącach. Jego średnia realizacja wyniosła 86,82%, a sprzedaż netto 917 508 PLN przy 796 transakcjach. Różnica wynosi 174 transakcje i 202 800 PLN sprzedaży netto. Średnia wartość transakcji obu handlowców była niemal identyczna (około 1 155 PLN), co wskazuje, że przewaga Joanny wynikała przede wszystkim z większej liczby transakcji.

* **Subscription Sales:** Agnieszka Zielińska była liderką zespołu, osiągając target w 27 miesiącach i średnią realizację na poziomie 111,87%. Wygenerowała 1 173 312 sprzedaży netto przy 1 017 transakcjach. Najniżej w rankingu znalazł się Mariusz Dąbrowski, który osiągnął target w 13 miesiącach, uzyskując średnią realizację 93,05% i sprzedaż netto 971 724 przy 841 transakcjach. Różnica wynosi 176 transakcji i 201 588 PLN sprzedaży netto. Średnie wartości transakcji obu handlowców są niemal identyczne, co wskazuje, że większy wolumen sprzedaży miał istotny udział w przewadze Agnieszki.

* **Wartość transakcji:** W zespole Add-on Sales średnia wartość transakcji jest wyraźnie zróżnicowana. Tomasz Piotrowski osiągnął najwyższą średnią wartość transakcji (1 755,90 PLN), mimo że nie miał najwyższej liczby transakcji ani największej liczby miesięcy na target. W pozostałych zespołach średnie wartości transakcji są znacznie bardziej zbliżone. Pokazuje to, że wyższa wartość pojedynczej transakcji nie musi oznaczać lepszej realizacji targetu.

* **Rabaty:** Średni poziom udzielanych rabatów nie wykazuje jednoznacznej zależności z realizacją targetów. Przykładowo Natalia, liderka Add-on Sales, miała wyższy średni rabat niż część pozostałych handlowców. Podobnie Wojciech, osiągający najsłabszy wynik w Customer Retention, udzielał rabatów na poziomie zbliżonym do pozostałych członków zespołu. Analiza rabatów wskazuje, że handlowcy stosują ujednoliconą politykę rabatową. Na podstawie tych danych nie można stwierdzić, że wyższe rabaty przekładają się na lepsze lub gorsze wyniki sprzedażowe.

## Insight biznesowy
Porównanie wyników handlowców we wszystkich trzech zespołach pokazuje powtarzającą się zależność: osoby osiągające najlepsze wyniki realizują większą liczbę transakcji niż handlowcy z najsłabszymi rezultatami. Jednocześnie średnia wartość pojedynczej transakcji jest w obrębie każdego zespołu bardzo zbliżona, a w przypadku Add-on Sales nawet nieco wyższa u najsłabszego handlowca.
W analizowanych danych większy wolumen transakcji jest istotnym czynnikiem różnicującym wyniki sprzedażowe i regularność realizacji targetów. Nie zaobserwowano natomiast jednoznacznego związku pomiędzy wysokością średniego rabatu a osiąganymi wynikami.
Z perspektywy zarządczej warto przeanalizować, co pozwala najlepszym handlowcom utrzymywać wyższy wolumen transakcji. Zidentyfikowanie tych czynników mogłoby pomóc w opracowaniu działań zwiększających efektywność pozostałych członków zespołów.
