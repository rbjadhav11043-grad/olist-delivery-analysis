# Why Do Orders Arrive Late? (Olist E-commerce Delivery Analysis)

An analysis of delivery delays using the Brazilian E-Commerce Public Dataset by Olist (from Kaggle).

## Question
How often are orders delivered late, where, when, and at which stage of delivery?

## Tools
- **Python (pandas):** data exploration and date cleaning
- **PostgreSQL and SQL:** data storage and analysis
- **Power BI:** dashboard

## Key results
| Measure | Result |
|---|---|
| Total orders | 99,441 |
| Delivered orders | 96,478 |
| Average delivery time | 12.1 days |
| Late deliveries | 6.8% |

An order counts as late if it was delivered after its estimated delivery date.

## Findings
1. **Worst month:** March 2018, with 19.0% of delivered orders late (by purchase month).
2. **Highest risk:** Alagoas (AL) had the highest late rate at 21.4%. The top five states by late rate are all in the northeast.
3. **Biggest impact:** Rio de Janeiro (RJ) had a 12.1% late rate on 12,350 delivered orders, about 1,500 late orders. Sao Paulo had more (about 1,800) but a much lower rate (4.5%).
4. **When:** RJ peaked at 34.5% late in March 2018, then fell to 4.8% in April.
5. **Which stage:** In RJ, average transit time was 21.1 days in March 2018, against 9.7 in October 2017. Time to reach the carrier stayed between about 3 and 4 days in those two months.

## Recommendation
Review carrier performance on routes to Rio de Janeiro, and set up an alert when transit times start rising.

## Limitations
- The analysis shows where the delay happened, not why.
- Distance from sellers has not been tested as a cause in the northeast.
- Months with very few orders were left out of the monthly trend.

## Dashboard
![Overview](dashboard_page1.png)

![Rio de Janeiro delivery stages](dashboard_page2.png)

## Files
- `fi1.py`: data exploration in Python
- `analysis.sql`: SQL queries behind the findings
- `prrr.pbix`: Power BI dashboard

## How to run
1. Download the dataset from Kaggle and unzip it.
2. Create a PostgreSQL database called `olist`.
3. Create the `orders` and `customers` tables (see `analysis.sql`) and import the matching CSV files with the header option on.
4. Run the queries in `analysis.sql`.
