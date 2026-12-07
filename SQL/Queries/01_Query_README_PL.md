# Query 01_Net_Sales_Contribution_by_Customer_Segment

🌐 **Język:** <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> **Polski** | <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> <a href="./01_Query_README.md">English</a>


## Cel analizy

Celem analizy było określenie, jaki udział w całkowitej sprzedaży netto firmy generuje każdy segment klientów, a także zidentyfikowanie grup o największym znaczeniu dla wyników sprzedażowych. Dodatkowo analiza miała na celu porównanie wartości sprzedaży przypadającej na pojedynczego klienta w poszczególnych segmentach.

## Zastosowane podejście

- Agregacja wartości sprzedaży netto oraz liczby klientów według segmentów.
- Obliczenie procentowego udziału każdego segmentu w całkowitej sprzedaży netto.
- Porównanie segmentów pod względem generowanej wartości sprzedaży.
- Obliczenie średniej, minimalnej i maksymalnej wartości sprzedaży netto przypadającej na klienta w każdym segmencie.
- Ocena dysproporcji pomiędzy udziałem segmentów w bazie klientów a ich wkładem w sprzedaż firmy.

## Wnioski biznesowe

* **Medium Value:** Segment generuje największą część sprzedaży netto – 37,04%. Jest również drugim pod względem liczebności segmentem, obejmującym 1 848 klientów (39,62% bazy). Średnia wartość sprzedaży netto na klienta wynosi 7 296,68 PLN.

* **Strategic:** To najmniejszy segment pod względem liczby klientów – zaledwie 149 osób (3,19% bazy), a jednocześnie drugi największy pod względem udziału w sprzedaży, generujący 30,38% całkowitej wartości sprzedaży netto. Średnia wartość sprzedaży netto na klienta wynosi 74 234,35 PLN, co jest zdecydowanie najwyższym wynikiem spośród wszystkich segmentów. Wartość ta jest ponad dziesięciokrotnie wyższa niż w segmencie Medium Value.

* **Low Value:** Najliczniejszy segment, obejmujący 2 353 klientów (50,45% bazy), odpowiada jedynie za 17,63% sprzedaży netto. Średnia wartość sprzedaży netto na klienta wynosi 2 726,94 PLN – najmniej spośród wszystkich segmentów. Pokazuje to wyraźną dysproporcję pomiędzy liczebnością tej grupy a jej wkładem w wyniki sprzedażowe.

* **High Value:** Segment obejmuje 314 klientów (6,73% bazy) i generuje 14,95% sprzedaży netto. Średnia wartość sprzedaży netto na klienta wynosi 17 328,21 PLN, czyli ponad dwukrotnie więcej niż w segmencie Medium Value.

* **Zróżnicowanie wartości klientów:** Zakresy wartości sprzedaży netto na klienta w poszczególnych segmentach nie nakładają się na siebie. Najwyższa wartość w segmencie Low Value wynosi 4 798 PLN, podczas gdy najniższa w Medium Value to 4 800 PLN. Podobnie wyraźne granice występują pomiędzy pozostałymi segmentami.

## Insight biznesowy

Wyniki pokazują, że wartość biznesowa klientów jest silnie skoncentrowana w niewielkiej części bazy. Segment Strategic, obejmujący zaledwie 3,19% klientów, generuje aż 30,38% sprzedaży netto. Średnia wartość sprzedaży przypadająca na jednego klienta w tej grupie przekracza 74 tys. PLN, co znacząco wyróżnia ją na tle pozostałych segmentów.

Z drugiej strony połowę bazy klientów stanowi segment Low Value, który odpowiada jedynie za 17,63% sprzedaży netto. Oznacza to, że sama liczebność segmentu nie przekłada się bezpośrednio na jego znaczenie sprzedażowe.

Z perspektywy zarządczej wyniki wskazują na dwa istotne kierunki działań: utrzymanie relacji z klientami Strategic, którzy mają szczególnie duży wpływ na wyniki firmy, oraz poszukiwanie możliwości zwiększania wartości sprzedaży w segmencie Low Value. Warto również monitorować segment High Value jako grupę o istotnym potencjale sprzedażowym.
