# Views

🌐 **Language:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> **English** | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> <a href="./README_PL.md">Polski</a>

## Purpose and Scope

The views were created as an analytical and reporting layer. Their purpose is to:

- simplify reporting logic
- prepare data for business analysis
- reduce query complexity
- improve readability and reusability of SQL logic
- establish a two-tier modular architecture (with `vw_Sales_Detailed` acting as the base layer for downstream KPI views)

## Views Overview

| # | View | Business Area |
|---|---|---|
| 1 | `vw_Sales_Detailed` | Transactions |
| 2 | `vw_Sales_By_Team_Monthly` | Sales Teams |
| 3 | `vw_Sales_By_Region_Monthly` | Regions |
| 4 | `vw_SalesRep_Performance` | Sales Representatives |
| 5 | `vw_Target_Performance` | Sales Targets |
| 6 | `vw_Customer_Performance` | Customers |
| 7 | `vw_Product_Performance` | Products |
| 8 | `vw_Renewal_Performance` | Retention |
| 9 | `vw_Sales_Discount_Performance` | Discounts |

## View Descriptions

- **vw_Sales_Detailed:** A detailed transactional view enriched with product and sales team information, including calculated sales values.

- **vw_Sales_By_Team_Monthly:** A monthly sales analysis by team, including gross and net sales, transaction count, and each team's percentage contribution to monthly net sales.

- **vw_Sales_By_Region_Monthly:** A monthly sales analysis by region, including gross and net sales, transaction count, unique customers, and each region's percentage contribution to monthly net sales.

- **vw_SalesRep_Performance:** An annual sales performance analysis by sales representative, including team rankings, average transaction value, and a comparison of individual sales against the team average.

- **vw_Target_Performance:** A monthly analysis of sales target achievement by sales representative, including a comparison of actual sales against targets, target variance, and target achievement percentage.

- **vw_Customer_Performance:** A customer value analysis including total net sales, transaction count, first and last purchase dates, and customer segmentation based on generated net sales.

- **vw_Product_Performance:** A monthly sales analysis by product, including gross and net sales, transaction count, and average transaction value.

- **vw_Renewal_Performance:** A monthly analysis of subscription renewal performance by sales representative, including the number of renewal opportunities, successful renewals, and conversion rate.

- **vw_Sales_Discount_Performance:** A monthly analysis of discounts by sales representative and team, including transaction count, percentage of discounted transactions, total discount amount, gross and net sales, average discount rate, and sales representative rankings within each team.

## Usage

The views form the reporting layer of the Tarry Company project and were designed to simplify data analysis and reduce the complexity of reporting logic.

They can be used to monitor:

- sales and revenue
- sales target achievement
- sales representative and team performance
- sales region performance
- subscription renewal effectiveness
- customer value and segmentation
- product sales performance
- sales representatives' discounting practices

The views can be used directly in ad-hoc SQL queries, data reconciliation, or as pre-aggregated data sources for reporting tools.
