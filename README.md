# CRM Sales Performance Review



## Overview

This self-directed portfolio project explores the CRM sales pipeline of a fictional B2B computer hardware company. The dataset features 8,800 sales opportunities, including 6,711 deals closed between March and December 2017. The analysis covers sales trends, conversion rates, team and product performance, customer concentration, sales cycles and the open pipeline. PostgreSQL was used for data validation, cleaning and analysis, with Excel for visualisation.



Key findings and recommendations are presented below, followed by a more detailed analysis, methodology and data notes, project structure, and how to run.



**Data source:** CRM Sales Opportunities — originally published by [Maven Analytics](https://mavenanalytics.io/data-playground/crm-sales-opportunities) and obtained via [Kaggle](https://www.kaggle.com/datasets/innocentmfa/crm-sales-opportunities/data). Source CSVs are included in `data/`.


## Key Findings

* **Team Performance**: Opportunity volume and deal size were key factors in differences in sales value won, with conversion at 62-65% across all teams. Losch (low volume) and Brinkmann (low average) each delivered roughly half the won value of the highest-value team (Marxen).
* **Product Performance**: The GTX Pro, GTX Plus Pro, and MG Advanced contribute 84% of won value from 44% of won deals, with a conversion rate in the 60-65% range across products. The top three performers on sales value stand out on deal size, more than volume.
* **Group Concentration**: The top 5 corporate groups contribute 20% of sales value from 7% of all groups, with the top 10 at 33% for 14% of groups. The top two groups alone make up 10% of sales value. However, no single group contributes more than 5.20% of total value.
* **Time-to-Close**: Across all products, won deals took longer on average to close than lost deals. The biggest discrepancies were the GTK 500 (small sample size) at 68% longer (64 vs 38 days) and the GTX Plus Pro at 44% longer. There was similar average close time across teams.
* **Periodic Trends**: For the three full quarters (excluding Q1), sales value is stable between $2.8 and 3.1m. The monthly data shows a pattern of growth within each quarter, with a sharp contraction from the end of the previous quarter.



## Recommendations

* Brinkmann and Marxen both manage teams in the Central office. It is important to understand whether Brinkmann's lower average deal size is a deliberate strategic decision or simply the result of product mix.
* With just three products contributing 84% of sales value, assess the profitability and role of the products contributing less value before making strategy alterations.
* Monitor performance trends over a longer period to better understand the extent to which fluctuating monthly sales are driven by seasonality, strategy or quarter-end deal timing.



## Analysis

### 1. Monthly and Quarterly Sales Trends

*What was the trend of monthly and quarterly won sales value, deal count and average won deal value over the year?*



Despite sales value peaking in Q2 and subsequently declining slightly over Q3 and Q4, sales performance was relatively consistent over the three full quarters. From the available data, it would be difficult to establish the impact of annual seasonality on results. This would require multiple years of data. 



###### Quarterly Sales Performance

|**Quarter**|**Won Deals**|**Won Value ($)**|**Avg. Deal ($)**|
|-|-|-|-|
|Q1, 2017\*|531|1,134,672|2,136.86|
|Q2, 2017|1,254|3,086,111|2,461.01|
|Q3, 2017|1,257|2,982,255|2,372.52|
|Q4, 2017|1,196|2,802,496|2,343.22|

*\*Q1, 2017 reflects deals for March only.*



Monthly data shows that performance peaks in the final month of each quarter, declining sharply into the beginning of the next quarter. Each quarter sees sales performance improve over the three-month window. This is a consistent pattern across the 10 months of data. The cause is unclear and would require further investigation. Average deal value shows a steady rise from July to October, then declines into the end of the year.



![Monthly Sales Trend](outputs/charts/q1_monthly.png)
<h6 align="center">Figure 1 - Monthly Sales Performance</h6>




### 2. Regional and Team Performance

*Which regional offices and teams contributed most with respect to opportunity volume, win rate and deal size?*



Regional data shows a broadly balanced distribution of won value, with a gap of just 4.78 percentage points between West and East. This is particularly interesting with the variations in deals won and average deal size. Whether it reflects deliberate differences in strategies would be worth investigating.



###### Performance by Regional Office

|**Office**|**Won Deals**|**Won Value ($)**|**Avg. Deal ($)**|**% of Won Value**|
|-|-|-|-|-|
|West|1,438|3,568,647|2,481.67|35.67|
|Central|1,629|3,346,293|2,054.20|33.44|
|East|1,171|3,090,594|2,639.28|30.89|





The teams of Marxen, Sewald, and Neubert are the best-performing by total sales value. The teams of Losch and Brinkmann deliver roughly half the won sales value of Marxen's team. Losch's average deal value is comparable to that of Marxen and Sewald, with the lower total reflecting fewer total deals. On the other hand, the average deal size for Brinkmann's team is significantly lower than that of any other team.



![Performance by Team](outputs/charts/q2_teams.png)
<h6 align="center">Figure 2 - Performance by Team</h6>


### 3. Product Performance

*How did products and product series compare on won sales value, conversion and average deal size?*



Product data shows that three products dominate sales value: GTX Pro, GTX Plus Pro, and MG Advanced. The other four offerings combine for roughly 1.6m in total sales value. The performance of the GTX Pro is particularly impressive, with $900k in sales value over the second-best performer.



![Performance by Product](outputs/charts/q3_product.png)
<h6 align="center">Figure 3 - Performance by Product</h6>


Notably, conversion rate remains relatively consistent across all products, despite differences in total sales value and average won deal value. In terms of series performance, GTX contributed 73% of won sales value, followed by MG at 23% and GTK at 4%.



###### Product Metrics

|**Product**|**Won Deals**|**Avg. Deal ($)**|**Conversion Rate (%)**|**% of Won Value**|
|-|-|-|-|-|
|GTX Pro|729|4,815.61|63.56|35.09|
|GTX Plus Pro|479|5,489.88|64.30|26.28|
|MG Advanced|654|3,388.97|60.33|22.15|
|GTX Plus Basic|653|1,080.05|62.13|7.05|
|GTX Basic|915|545.64|63.72|4.99|
|GTK 500|15|26,707.47|60.00|4.00|
|MG Special|793|55.19|64.84|0.44|





### 4. Customer Performance and Concentration

*Which sectors and customers contributed most, and how concentrated was won sales value across corporate groups?*



Retail, Technology, and Medical are the strongest-performing sectors by total sales value, while Employment, Services, and Telecom are weakest. Conversion rate is consistent across sectors, with average won deal value between $2,250 and $2,650. Therefore, differences in total won value primarily reflect the number of deals won.



![Performance by Market Sector](outputs/charts/q4_sector.png)
<h6 align="center">Figure 4 - Performance by Market Sector</h6>


Of the 70 corporate groups, the top 5 account for 20% of total won value and the top 10 account for 33%. Subsidiaries were grouped with their parent company for this analysis to give a more accurate reflection of concentration risk. Of the top 10, 7 corporate groups contained at least 2 total accounts. The two leading groups by total won value, Acme Corporation and Sonron, have 5 and 4 respectively. The three largest individual accounts by won value (Kan-code, Konex, and Condax) ranked 3rd, 8th, and 10th among corporate clients.



![Corporate Group Concentration](outputs/charts/q4_concentration.png)
<h6 align="center">Figure 5 - Corporate Group Concentration</h6>




### 5. Time to Close

*Where did deals take the longest to close, comparing products and teams separately for wins and losses?*



Won deals took longer on average than lost deals for every product. Time to close for both wins and losses was relatively consistent across products, with the exception of the GTK 500. The small sample size limits confidence in its data; the premium price point could also be a factor worth investigating. Among the other products, the GTX Plus Pro saw the largest discrepancy in win/loss time, at 44%, due to a much lower average days-to-loss time.



###### Time-to-Close by Product

|**Product**|**Deals Closed**|**Avg. Days to Win**|**Avg. Days to Loss**|**Win/Loss Time (%)**|
|-|-|-|-|-|
|GTK 500|25|64.07|38.20|67.71|
|GTX Basic|1,436|54.77|41.37|32.37|
|GTX Plus Basic|1,051|51.76|45.56|13.60|
|MG Special|1,223|51.34|43.05|19.25|
|MG Advanced|1,084|51.78|40.04|29.32|
|GTX Plus Pro|745|51.73|35.90|44.08|
|GTX Pro|1,147|48.33|41.22|17.25|



Team data shows a similar pattern to products: won deals took longer on average than lost deals, with time to close within a narrow range for both wins and losses across teams. The largest discrepancy in win/loss time is 34% for both Brinkmann and Rouche. Brinkmann had the longest average time to win at 54.6 days, while Sewald had the longest average time to loss at 43.1 days.



###### Time-to-Close by Team

|**Team**|**Deals Closed**|**Avg. Days to Win**|**Avg. Days to Loss**|**Win/Loss Time (%)**|
|-|-|-|-|-|
|Dustin Brinkmann|1,186|54.60|40.64|34.35|
|Cara Losch|745|52.41|42.93|22.10|
|Summer Sewald|1,287|51.45|43.09|19.38|
|Melvin Marxen|1,418|50.83|42.88|18.55|
|Celia Rouche|962|52.36|38.95|34.43|
|Rocco Neubert|1,113|49.40|40.02|23.44|





### 6. Open Pipeline

*How was the open pipeline distributed across stages, teams and products, and how old were the opportunities at year-end?*



There were 2,089 open opportunities at the December 31st 2017 cut-off; 1,589 were engaging (76%), and the remainder were prospecting. The distribution of open opportunities shows that roughly 96% of engaging opportunities had been open for more than 60 days, exceeding the average time to close deals for most products. This would warrant investigation into whether these opportunities were still actively being pursued, and if so, whether there were barriers to closing deals.



![Engaging Opportunities Distribution](outputs/charts/q6_distribution.png)
<h6 align="center">Figure 6 - Engaging Opportunities Distribution</h6>


The teams of Sewald and Rouche held the greatest share of engaging opportunities, at a combined 47% for the West office. The central office (Marxen, Brinkmann) represents all prospecting opportunities. For products, the GTX Basic and MG Special account for approximately 41% of engaging opportunities.



###### Open Pipeline by Teams

|**Team**|**Total Open**|**Engaging**|**Prospecting**|**Share of Engaging (%)**|
|-|-|-|-|-|
|Melvin Marxen|511|215|296|13.53|
|Summer Sewald|414|414|0|26.05|
|Dustin Brinkmann|397|193|204|12.15|
|Celia Rouche|334|334|0|21.02|
|Cara Losch|219|219|0|13.78|
|Rocco Neubert|214|214|0|13.47|



## Methodology and Data Notes

#### Data Preparation
- Source CSVs were imported into four PostgreSQL tables, and row counts matched the files (85 accounts, 7 products, 8,800 opportunities, 35 sales agents).
- [Data checks](sql/01_data_checks.sql) found no duplicate keys, no close dates before engagement dates or after the cutoff, and no missing or zero `close_value` on won deals.
- The main issue was a product name mismatch: `GTXPro` in `sales_pipeline` against `GTX Pro` in `products`. Left as is, those deals would have failed to match in product joins.
- The [cleaned view](sql/02_data_cleaning.sql), `cleaned_sales_pipeline`, relabels `GTXPro` as `GTX Pro` in a `cleaned_product` column. Source tables were unchanged, and no records were removed.

#### Assumptions and Limitations 
* **Reporting cutoff**: The reporting window was 1st January 2017 to 31st December 2017. Open opportunity age is measured from the engagement date to this cut-off point.
* **Corporate groups**: Subsidiaries were grouped with their parent company when assessing customer concentration.
* **Missing engagement dates**: Prospecting opportunities had no engagement date and were therefore excluded from deal age calculations.
* **Conversion Rate**: Defined as won ÷ (won + lost), with completed deals dated by close date and won value taken from `close_value` on won deals only.
* **Time coverage**: Closed sales cover March–December 2017, making Q1 incomplete. A single year is insufficient to establish seasonal patterns or trends.
* **Small samples**: GTK 500 had only 25 closed deals, including 15 wins, so its averages should be interpreted cautiously.
* **Business context**: The dataset does not account for costs, strategy, commissions, etc. The lack of historical data also makes interpretation more difficult.

## Project Structure

* `sql/` — Table creation, data checks, cleaning and analysis queries.
* `data/` — Original data CSV files for import.
* `outputs/tables/` — CSV query results.
* `outputs/charts/` — Charts created in Excel.
* `outputs/Charts.xlsx` — Excel visualisation workbook.
* `README.md` — Findings, recommendations and methodology.
* `project_brief.md` — Business scenario.



## How to Run

1. Create a PostgreSQL database.
2. Run [00_create_tables.sql](sql/00_create_tables.sql) to create the four tables.
3. Using pgAdmin, import `accounts.csv`, `products.csv`, `sales_pipeline.csv` and `sales_teams.csv` from `data/` into their matching tables. Enable the header option.
4. Run [01_data_checks.sql](sql/01_data_checks.sql) to validate the imported data.
5. Run [02_data_cleaning.sql](sql/02_data_cleaning.sql) to create the cleaned sales pipeline view.
6. Run the `03_q1` to `03_q6` analysis files in [sql/](sql/) to reproduce the results.



Query results are saved in `outputs/tables/`. Charts were created in Excel from these results and saved in `outputs/charts/`.

