# Query 04_Regional_Property_Analysis

🌐 **Język:** <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> **Polski** | <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> <a href="./04_Query_README.md">English</a>


## Cel analizy

Celem analizy było porównanie struktury klientów według typów nieruchomości ze strukturą sprzedaży netto w poszczególnych regionach w okresie 2022–2024. Analiza miała na celu zidentyfikowanie typów nieruchomości, których udział w sprzedaży jest wyższy lub niższy od ich udziału w bazie klientów danego regionu, oraz wskazanie grup o największym znaczeniu sprzedażowym.

## Zastosowane podejście

* Agregacja liczby klientów dokonujących zakupów oraz wartości sprzedaży netto według regionów i typów nieruchomości.
* Obliczenie procentowego udziału każdego typu nieruchomości wśród klientów dokonujących zakupów w danym regionie.
* Obliczenie udziału poszczególnych typów nieruchomości w regionalnej sprzedaży netto.
* Porównanie obu udziałów poprzez wskaźnik SalesShareGapPct, wyrażony w punktach procentowych.
* Utworzenie rankingu typów nieruchomości według wartości sprzedaży netto w obrębie każdego regionu.

## Wnioski biznesowe

* **Apartamenty:** W większości analizowanych regionów apartamenty zajmują pierwsze miejsce pod względem wartości sprzedaży netto. Szczególnie widoczna różnica pomiędzy udziałem w bazie klientów a udziałem w sprzedaży występuje w województwie śląskim, gdzie 19,93% klientów odpowiada za 32,31% sprzedaży netto. Różnica wynosi 12,37 p.p. Podobna sytuacja występuje w województwie warmińsko-mazurskim, gdzie apartamenty generują 26,07% sprzedaży przy udziale 19,44% w bazie klientów (różnica 6,62 p.p.).

* **Domki:** Największą dysproporcję na korzyść sprzedaży odnotowano w województwie opolskim. Domki stanowią 24,49% klientów regionu, ale odpowiadają za 43,72% sprzedaży netto. Różnica wynosi aż 19,23 p.p. Warto jednak uwzględnić niewielką liczebność tej grupy – zaledwie 12 klientów. Poza województwem opolskim pozytywny wynik odnotowano również w kategorii domków w regionie Pozostałe, gdzie udział w sprzedaży wyniósł 19,42% przy udziale klientów na poziomie 15,32% (różnica 4,10 p.p.).

* **Hotele:** W województwie pomorskim hotele odpowiadają za 18,68% sprzedaży netto, mimo że stanowią 13,09% bazy klientów regionu. Różnica wynosi 5,60 p.p. Jest to przykład grupy, która pomimo trzeciego miejsca w rankingu wartości sprzedaży ma wyraźnie większy udział w sprzedaży niż w strukturze klientów.

* **Pensjonaty:** W województwie zachodniopomorskim pensjonaty generują 15,58% sprzedaży netto przy udziale 11,87% w bazie klientów. Różnica wynosi 3,71 p.p., co wskazuje na relatywnie wysoki wkład tej grupy w wyniki sprzedażowe regionu.

* **Kwatery i pokoje:** W kilku regionach udział tej kategorii w sprzedaży jest niższy od jej udziału w bazie klientów. Największa ujemna różnica występuje w województwie śląskim i wynosi -4,52 p.p. Podobną sytuację obserwujemy w regionie Pozostałe, gdzie różnica wynosi -3,91 p.p.

* **Różnice regionalne:** Wyniki pokazują, że znaczenie poszczególnych typów nieruchomości nie jest jednakowe w całym kraju. Apartamenty dominują pod względem wartości sprzedaży w większości regionów, ale w województwie opolskim pierwsze miejsce zajmują domki, a w zachodniopomorskim kwatery i pokoje. Jednocześnie ranking wartości sprzedaży nie zawsze pokrywa się z największą dodatnią wartością SalesShareGapPct.

## Insight biznesowy

Porównanie struktury klientów ze strukturą sprzedaży pokazuje, że liczebność danej grupy nie zawsze odzwierciedla jej znaczenie w wynikach regionalnych. Szczególnie wyraźnie widać to w przypadku apartamentów w województwie śląskim i warmińsko-mazurskim, domków w województwie opolskim oraz hoteli w województwie pomorskim. Grupy te generują nieproporcjonalnie wysoki udział w sprzedaży netto w stosunku do swojego udziału wśród klientów dokonujących zakupów.

Z perspektywy biznesowej wyniki mogą pomóc w identyfikacji typów nieruchomości, na których warto skoncentrować działania sprzedażowe w poszczególnych regionach. Wysoki udział w sprzedaży względem liczby klientów może wskazywać na grupy o szczególnym znaczeniu dla regionalnych wyników. Z kolei ujemna różnica udziałów może stanowić punkt wyjścia do dalszej analizy przyczyn niższego wkładu sprzedażowego.

W przypadku niewielkich grup, takich jak domki w województwie opolskim, należy zachować ostrożność w interpretacji wyników ze względu na małą liczbę klientów. Sam wskaźnik SalesShareGapPct nie pozwala również ocenić rentowności ani określić przyczyn różnic w sprzedaży.
