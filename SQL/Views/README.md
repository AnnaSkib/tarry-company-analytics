# Views

🌐 **Language:** <img src="https://github.com/user-attachments/assets/20c8de5a-86e4-4f0f-b4a0-1f41aa7fcd9d" width="18"> **English** | <img src="https://github.com/user-attachments/assets/f6734dc1-d69c-47cf-baf9-f92ef23d0369" width="18"> <a href="./README_PL.md">Polski</a>

## Purpose and Scope

The views were created as an analytical and reporting layer. Their purpose is to:

- simplify reporting logic
- prepare data for business analysis
- reduce query complexity
- improve readability and reusability of SQL logic
- establish a modular view-layer architecture, with `vw_Sales_Detailed` serving as the foundational data source for selected analytical and KPI views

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

- **vw_Sales_Detailed:** A detailed transactional view enriched with product and sales team information, including calculated gross sales, discount amount, and net sales.

- **vw_Sales_By_Team_Monthly:** A monthly sales analysis by team, including gross and net sales, transaction count, and each team's percentage contribution to monthly net sales.

- **vw_Sales_By_Region_Monthly:** A monthly sales analysis by region, including gross and net sales, transaction count, unique customers, and each region's percentage contribution to monthly net sales.

- **vw_SalesRep_Performance:** An annual sales performance analysis by sales representative, including rankings within each team, average net transaction value, and a comparison of individual net sales against the team average net sales.

- **vw_Target_Performance:** A monthly analysis of sales target achievement by sales representative, including net sales, transaction count, comparison of actual sales against monthly targets, target variance, and target achievement percentage.

- **vw_Customer_Performance:** A customer value analysis including total net sales, transaction count, first and last purchase dates within the analyzed period, and customer segmentation based on generated net sales.
  
- **vw_Product_Performance:** A monthly sales analysis by product, including gross and net sales, transaction count, and average net sales per transaction.
  
- **vw_Renewal_Performance:** A monthly analysis of subscription renewal performance by sales representative within the Customer Retention team, including the number of renewal opportunities, successful renewals, and conversion rate calculated based on renewal due dates.

- **vw_Sales_Discount_Performance:** A monthly analysis of discounts by sales representative and team, including transaction count, percentage of discounted transactions, total discount amount, gross and net sales, average discount rate, and sales representative rankings within each team based on average discount rate.

## Usage

The views form the reporting layer of the Tarry Company project and were designed to simplify data analysis and reduce the complexity of reporting logic.

They can be used to monitor:

- sales performance
- sales target achievement
- sales representative and team performance
- regional sales performance
- subscription renewal effectiveness
- customer value and segmentation
- product sales performance
- sales representatives' discounting practices

The views can be used directly in ad-hoc SQL queries, data reconciliation, or as pre-aggregated data sources for reporting tools.
