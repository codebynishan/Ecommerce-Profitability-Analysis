# E-commerce Profitability Analysis

An end-to-end data analysis project on four years of US retail sales (2014–2017): what drives profit, what destroys it, and what the business should change.

**Tools:** Python (pandas, NumPy, Matplotlib, Seaborn) · MySQL · SQL · Google Looker Studio

**[View the interactive dashboard](https://datastudio.google.com/s/oQ_jv9OpxkE)** · **[Read the full report](Reports/Ecommerce_Profitability_Report.md)**

![Executive Overview dashboard](Dashboard/dashboard_page1.png)

---

## Business Problem

Sales are growing, but growth alone does not show whether each sale is worth making. This project answers which products, regions, customers and pricing decisions add to profit and which take it away.

**Objectives**

1. Measure overall sales, profit and margin, and how they changed over time.
2. Find the most and least profitable categories, sub-categories and products.
3. Measure how discounts affect profit.
4. Compare performance across regions, states, cities and customer segments.
5. Identify loss-making customers and products.
6. Check whether shipping mode affects profitability.
7. Turn the findings into practical recommendations.

---

## Dataset

Public **Superstore** dataset from Kaggle: order-level sales for a US office supplies and furniture retailer.

| Item | Value |
|---|---|
| Time period | Jan 2014 – Dec 2017 |
| Order lines | 9,994 |
| Orders | 5,009 |
| Customers | 793 |
| Products | 1,862 |
| Geography | 4 regions, 49 states, 531 cities |
| Categories | Furniture, Office Supplies, Technology (17 sub-categories) |

---

## Approach

```
Raw CSV → Python cleaning → MySQL database → SQL analysis → Python EDA → Looker Studio dashboard → Report
```

| Step | What was done | File |
|---|---|---|
| 1. Data cleaning | Checked types, missing values and duplicates; converted dates; added shipping days | [data_cleaning.ipynb](python/data_cleaning.ipynb) |
| 2. Load to MySQL | Loaded the cleaned data into MySQL with SQLAlchemy (credentials kept in a `.env` file) | [sql_business_analysis.ipynb](python/sql_business_analysis.ipynb) |
| 3. SQL analysis | Answered 42 business questions on sales, profit, discounts, regions, customers, products and shipping | [ecommerce_profitability_analysis.sql](sql/ecommerce_profitability_analysis.sql) |
| 4. EDA | Trends, distributions and relationships explored with Python charts | [Exploratory_Data_Analysis.ipynb](python/Exploratory_Data_Analysis.ipynb) |
| 5. Dashboard | Two-page interactive dashboard with year, region, segment and category filters | [Dashboard](https://datastudio.google.com/s/oQ_jv9OpxkE) |
| 6. Report | Findings, recommendations, limitations and next steps | [Report](Reports/Ecommerce_Profitability_Report.md) |

---

## Key Metrics

| Total Sales | Total Profit | Profit Margin | Orders | Avg Order Value | Avg Discount |
|---|---|---|---|---|---|
| $2.30M | $286.4K | 12.47% | 5,009 | $458.61 | 15.62% |

---

## Key Findings

1. **The business is growing.** Sales grew 51% and profit grew 89% from 2014 to 2017. Sales peak from September to December.
2. **Discounts above 20% destroy profit.** Order lines with no discount earn a 29.5% margin. Above 20%, the business loses money on almost every sale, and those order lines lost **$135K**, close to half of total profit.
3. **Furniture barely makes money.** It brings in 32% of sales but only 6% of profit (2.5% margin). Tables (-$17.7K) and Bookcases (-$3.5K) lose money overall.
4. **Central is the weakest region.** It has the lowest margin (7.9%) and the highest average discount (24%).
5. **Four states cause most of the losses.** Texas, Ohio, Pennsylvania and Illinois lost $70.9K together, with average discounts of 33–39%.
6. **Losses are concentrated in a few products.** 301 of 1,862 products lose money; the 10 worst cause 38% of those product losses.
7. **Technology is the most profitable category.** Copiers, Phones and Accessories lead profit, and Copiers alone earned $55.6K.
8. **Shipping mode does not drive profit.** Margins are similar across ship modes (12–14%), so discounting, not delivery, explains the losses.

![Profit margin by discount level](Reports/images/04_discount_impact.png)

---

## Recommendations

| Priority | Recommendation | Expected impact |
|---|---|---|
| 1 | Cap standard discounts at 20%; anything higher needs approval | Up to $135K of profit recovered |
| 2 | Review Furniture pricing, starting with Tables and Bookcases | Lifts the margin of 32% of sales |
| 3 | Fix discounting in Central and in Texas, Ohio, Pennsylvania and Illinois | Moves the biggest loss-making states toward break-even |
| 4 | Reprice or drop the worst loss-making products | Removes a concentrated source of losses |
| 5 | Grow high-margin areas: Technology, Paper, Corporate and Home Office | Raises the overall margin through sales mix |
| 6 | Plan stock and staff for the September–December peak | Better use of the busiest and quietest months |

---

## Dashboard

Built in Google Looker Studio with filters for order year, region, segment and category.

**[Open the live dashboard](https://datastudio.google.com/s/oQ_jv9OpxkE)**

| Page 1: Executive Overview | Page 2: Product & Profitability Analysis |
|---|---|
| ![Page 1](Dashboard/dashboard_page1.png) | ![Page 2](Dashboard/dashboard_page2.png) |

---

## Project Structure

```
Ecommerce_Profitability_Analysis/
├── data/
│   ├── Raw/Superstore.csv                 # original dataset
│   └── Processed/Superstore_Cleaned.csv   # cleaned dataset
├── python/
│   ├── data_cleaning.ipynb                # cleaning and preprocessing
│   ├── sql_business_analysis.ipynb        # loads cleaned data into MySQL
│   └── Exploratory_Data_Analysis.ipynb    # EDA and charts
├── sql/
│   └── ecommerce_profitability_analysis.sql   # 42 business questions
├── Dashboard/                             # Looker Studio dashboard screenshots
└── Reports/
    ├── Ecommerce_Profitability_Report.md  # full analysis report
    └── images/                            # report charts
```

---

## How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/codebynishan/Ecommerce-Profitability-Analysis.git
   cd Ecommerce-Profitability-Analysis
   ```
2. Install the libraries:
   ```bash
   pip install pandas numpy matplotlib seaborn sqlalchemy mysql-connector-python python-dotenv jupyter
   ```
3. Run [data_cleaning.ipynb](python/data_cleaning.ipynb) to create the cleaned dataset.
4. Create a `.env` file in the project folder with your MySQL details:
   ```
   MYSQL_USER=your_user
   MYSQL_PASSWORD=your_password
   MYSQL_HOST=localhost
   MYSQL_PORT=3306
   MYSQL_DATABASE=your_database
   ```
5. Run [sql_business_analysis.ipynb](python/sql_business_analysis.ipynb) to load the data into MySQL, then run the queries in [ecommerce_profitability_analysis.sql](sql/ecommerce_profitability_analysis.sql).
6. Run [Exploratory_Data_Analysis.ipynb](python/Exploratory_Data_Analysis.ipynb) for the charts.

---

## Skills Demonstrated

- **Data cleaning** with pandas: types, dates, duplicates and derived columns
- **SQL**: aggregations, `GROUP BY`, `CASE` buckets, `HAVING` filters and subqueries to answer 42 business questions
- **Exploratory analysis and visualisation** with Matplotlib and Seaborn
- **Dashboard design** in Looker Studio with KPI cards, charts, a state map and interactive filters
- **Business storytelling**: turning numbers into prioritised, measurable recommendations

