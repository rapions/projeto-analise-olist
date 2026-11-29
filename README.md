English | [Portugues (Brasil)](README.pt-BR.md)

# Brazilian E-commerce Analysis (Olist)

Exploratory analysis of ~100k orders from a Brazilian marketplace, focused on **delivery delays and customer satisfaction**.

## Business problem

Which factors drive delivery delays and customer satisfaction in a marketplace?

## Data

[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (Kaggle): orders from 2016 to 2018, in 9 tables (orders, customers, items, payments, reviews, products, sellers, geolocation and category translation).

The CSV files are not in this repository. To reproduce, download them from Kaggle and place them in `data/raw/`.

## What was done

1. **Data quality:** audit of nulls, duplicates and inconsistencies across 9 tables.
2. **Cleaning and modeling:** a single table with one row per order (joins across 8 tables, with a uniqueness check).
3. **KPIs and exploratory analysis:** revenue, average ticket, delivery time, delays and satisfaction, with 6 charts.
4. **SQL (SQLite):** 3 business queries in `sql/`.

## Data quality: main findings

- Geolocation table with about 261k duplicated rows (several points per ZIP prefix).
- 814 orders with more than one review (reduced to one per order).
- 8 orders marked "delivered" without a delivery date.
- About 610 products without a category (handled as `unknown`).

## Key results

- **Delays:** 6.8% of delivered orders arrive after the promised date, but the problem is uneven: Alagoas has 21.4% delayed orders, versus 4.5% in Sao Paulo. The 5 worst states are all in the Northeast.
- **Satisfaction:** the average rating drops from 4.17 (on time) to 2.72 (1 to 7 days late) and 1.70 (more than 7 days late).
- **Freight:** the freight-to-price ratio is practically the same for late and on-time orders (medians of 0.23 and 0.22), so freight does not explain delays.
- **Sellers:** the 10 sellers with the highest delay rates account for a small share of all delays. The problem is spread out, not concentrated.
- **Revenue:** steady growth in 2017, peaking in November 2017 (Black Friday). Sao Paulo has the highest revenue (about 5.8 million BRL).
- **Retention:** only 3.12% of customers bought more than once.

## Recommendations

1. Review promised delivery dates and carriers in the Northeast, where delays are highest.
2. Prioritize reducing severe delays (more than 7 days), which pull the rating down to 1.70.
3. Notify customers proactively when a delay is unavoidable.
4. Create retention actions (such as a coupon on the second purchase) and measure the effect.
5. Plan inventory and logistics for Black Friday.

## Limitations

- Each order was assigned the category and the seller of its first item.
- A delay may come from the carrier, not the seller.
- In Python, delay = delivered at least 1 full day after the estimated date. In SQL, any delivery after the estimated date counts, so the rates differ (6.8% and 8.0%).

## Charts

![Monthly revenue](images/01_receita_mensal.png)

*Revenue grew through 2017 and peaked in November 2017 (about 1.2 million BRL, Black Friday). In 2018 it stayed between 1.0 and 1.16 million BRL per month.*

![Top categories](images/02_top_categorias.png)

*health_beauty leads (about 1.44 million BRL), followed by watches_gifts and bed_bath_table. No single category dominates.*

![Delays by state](images/03_atraso_por_estado.png)

*Alagoas has 21.4% of orders delayed, against 4.5% in Sao Paulo. The five worst states are all in the Northeast.*

![Rating by delay band](images/04_nota_vs_atraso.png)

*Orders on time or early average 4.17 to 4.31 stars. A short delay drops the average to 2.72, and a delay above 7 days to 1.70.*

![Ratings and freight](images/05_notas_e_frete.png)

*59.2% of reviews are 5 stars and 9.7% are 1 star. The freight-to-price ratio is the same for late and on-time orders.*

![Payment methods](images/06_pagamentos.png)

*Credit card is used in about 76% of orders, followed by boleto with about 20%.*

## Project structure

    projeto-analise-olist/
    |-- README.md            (English)
    |-- README.pt-BR.md      (Portuguese)
    |-- requirements.txt
    |-- notebooks/01_eda_analise.ipynb
    |-- sql/
    |-- images/
    |-- data/                (not versioned)

## How to reproduce

    pip install -r requirements.txt
    jupyter notebook notebooks/01_eda_analise.ipynb

## Tech stack

Python, Pandas, Matplotlib, Seaborn, SQL (SQLite), Jupyter.

## Author

Raphael Rocha Lima | [GitHub](https://github.com/rapions) | [LinkedIn](https://www.linkedin.com/in/rapions)
