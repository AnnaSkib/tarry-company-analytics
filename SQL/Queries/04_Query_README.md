# Query 04_Regional_Property_Analysis

🌐 **Language:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> **English** | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> <a href="./04_Query_README_PL.md">Polski</a>


## Analysis Objective

The objective of this analysis was to compare the distribution of customers who made at least one purchase during the 2022–2024 period, by property type, with the net sales distribution across individual regions. The analysis aimed to identify property types whose share of regional net sales was higher or lower than their share of purchasing customers, as well as to identify the groups with the greatest contribution to sales performance.

## Analytical Approach

* Aggregation of purchasing-customer counts and net sales by region and property type.
* Calculation of each property type's percentage share of the regional purchasing-customer base.
* Calculation of each property type's share of regional net sales.
* Comparison of both shares using the SalesShareGapPct metric, expressed in percentage points.
* Ranking of property types by net sales within each region.

## Business Findings

* **Apartments:** Apartments rank first in net sales in most of the analyzed regions. The most significant difference between their share of the customer base and their share of sales occurs in the Śląskie region, where 19.93% of customers account for 32.31% of net sales. The gap amounts to 12.37 percentage points. A similar pattern can be observed in the Warmińsko-Mazurskie region, where apartments generate 26.07% of net sales while representing 19.44% of the customer base (a gap of 6.62 percentage points).

* **Cottages:** The largest positive gap between sales share and customer share occurs in the Opolskie region. Cottages represent 24.49% of the regional customer base but account for 43.72% of net sales. The gap amounts to 19.23 percentage points. However, this group consists of only 12 customers, which should be taken into consideration when interpreting the result. Another positive gap can be observed in the Other region, where cottages account for 19.42% of net sales compared to 15.32% of customers (a gap of 4.10 percentage points).

* **Hotels:** In the Pomorskie region, hotels account for 18.68% of net sales despite representing only 13.09% of the customer base. The difference amounts to 5.60 percentage points. This is an example of a group that, despite ranking third in terms of net sales, generates a disproportionately high share of regional sales compared to its customer share.

* **Guesthouses:** In the Zachodniopomorskie region, guesthouses generate 15.58% of net sales while representing 11.87% of the customer base. The difference amounts to 3.71 percentage points, indicating a relatively high contribution of this group to the region's sales performance.

* **Rooms and Guest Rooms:** In several regions, this category's share of net sales is lower than its share of the customer base. The largest negative gap occurs in the Śląskie region, at -4.52 percentage points. A similar pattern can be observed in the Other region, where the gap amounts to -3.91 percentage points.

* **Regional Differences:** The results show that the importance of individual property types varies across regions. Apartments lead in net sales in most regions, while cottages rank first in the Opolskie region and rooms and guest rooms take the top position in the Zachodniopomorskie region. At the same time, the net sales ranking does not always correspond to the highest positive SalesShareGapPct value.

## Business Insight

Comparing customer distribution with sales distribution shows that the size of a customer group does not necessarily reflect its importance to regional sales performance. This is particularly evident for apartments in the Śląskie and Warmińsko-Mazurskie regions, cottages in the Opolskie region, and hotels in the Pomorskie region. These groups generate a disproportionately high share of net sales relative to their share of the purchasing-customer base.

From a business perspective, the findings can help identify property types that may deserve greater focus in regional sales activities. A high sales share relative to customer share may indicate groups of particular importance to regional performance. Conversely, a negative gap may provide a starting point for further investigation into the reasons behind a lower sales contribution.

Results for smaller groups, such as cottages in the Opolskie region, should be interpreted with caution due to the limited number of customers. The SalesShareGapPct metric alone also does not measure profitability or identify the underlying reasons for differences in sales performance.
