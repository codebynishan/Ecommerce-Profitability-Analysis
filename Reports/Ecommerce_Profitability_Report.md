# E-commerce Profitability Analysis

**Analysis of four years of Superstore order data to find out where the business makes and loses money**

| | |
|---|---|
| **Author** | Nishan Rana |
| **Tools** | Python (pandas, matplotlib, seaborn), MySQL, SQL, Tableau |
| **Data** | Superstore sales dataset, 9,994 order lines, January 2014 to December 2017 |
| **Dashboard** | Tableau dashboard (link to be added) |

---

## Contents

1. [Executive Summary](#1-executive-summary)
2. [Business Problem and Objectives](#2-business-problem-and-objectives)
3. [Data Overview](#3-data-overview)
4. [Approach](#4-approach)
5. [Data Cleaning Summary](#5-data-cleaning-summary)
6. [Key Performance Indicators](#6-key-performance-indicators)
7. [Analysis and Findings](#7-analysis-and-findings)
8. [Recommendations](#8-recommendations)
9. [Limitations](#9-limitations)
10. [Next Steps](#10-next-steps)
11. [Appendix](#11-appendix)

---

## 1. Executive Summary

Between 2014 and 2017 the business sold **$2.30M** and earned **$286K** in profit, a **12.5% profit margin**. Sales grew by 51% and profit by 89% over the four years, so the business is growing and becoming more profitable.

The main problem is **discounting**. Order lines with no discount earn a 29.5% margin. Once the discount goes above 20%, the business loses money on almost every sale: 90% of order lines with a 21–40% discount and 100% of order lines with a discount over 40% are loss-making. These heavily discounted order lines lost **$135K**, which is close to half of the profit the business actually made.

The same pattern explains the other weak spots:

- **Furniture** brings in 32% of sales but only 6% of profit (2.5% margin). Tables and Bookcases lose money overall.
- **The Central region** has the lowest margin (7.9%) and the highest average discount (24%).
- **Texas, Ohio, Pennsylvania and Illinois** are the biggest loss-making states. They also have some of the highest average discounts (33–39%).

**Main recommendation:** cap standard discounts at 20%, and require approval for anything higher. Reviewing pricing for Tables and Bookcases, and the discount policy in the Central region, should come next.

---

## 2. Business Problem and Objectives

The business is growing its sales, but growth alone does not show whether each sale is worth making. Management wants to know **which products, regions, customers and pricing decisions add to profit and which take it away.**

**Objectives**

1. Measure overall sales, profit and margin, and how they changed over time.
2. Find the most and least profitable categories, sub-categories and products.
3. Measure how discounts affect profit.
4. Compare performance across regions, states, cities and customer segments.
5. Identify loss-making customers and products.
6. Check whether shipping mode affects profitability.
7. Turn the findings into practical recommendations.

---

## 3. Data Overview

The project uses the public Superstore dataset, which contains order-level sales data for a US office supplies and furniture retailer.

| Item | Value |
|---|---|
| Time period | 3 January 2014 to 30 December 2017 |
| Order lines (rows) | 9,994 |
| Orders | 5,009 |
| Customers | 793 |
| Products | 1,862 product IDs |
| Geography | United States: 4 regions, 49 states, 531 cities |
| Categories | Furniture, Office Supplies, Technology (17 sub-categories) |
| Customer segments | Consumer, Corporate, Home Office |

**Main fields used:** order date, ship date, ship mode, customer segment, region, state, city, category, sub-category, product, sales, quantity, discount and profit.

Each row is one **order line**: one product within an order. One order can contain several order lines.

---

## 4. Approach

```
Raw CSV  →  Python cleaning  →  MySQL database  →  SQL analysis  →  Python EDA  →  Tableau dashboard  →  Report
```

| Step | Tool | Output |
|---|---|---|
| 1. Data cleaning | Python (pandas) | `data/Processed/Superstore_Cleaned.csv` |
| 2. Load to database | Python (SQLAlchemy) + MySQL | `superstore` table |
| 3. Business questions | SQL | 40 business questions answered in `sql/ecommerce_profitability_analysis.sql` |
| 4. Exploratory analysis | Python (pandas, seaborn) | Charts and findings in `python/Exploratory_Data_Analysis.ipynb` |
| 5. Dashboard | Tableau | Interactive dashboard (in progress) |
| 6. Reporting | Markdown | This report |

**Definitions used in this report**

- **Profit margin** = profit ÷ sales × 100
- **Average order value (AOV)** = total sales ÷ number of unique orders
- **Discount levels:** No discount (0%), Low (1–20%), Medium (21–40%), High (over 40%)
- **Loss-making** = profit below $0

---

## 5. Data Cleaning Summary

The raw data was already fairly clean. The checks and fixes were:

| Check | Result | Action |
|---|---|---|
| Missing values | None | No action needed |
| Column names | Mixed case with spaces | Changed to lowercase snake_case |
| Hidden characters | 225 product names had non-breaking spaces | Removed; extra spaces trimmed in all text columns |
| Date columns | Stored as text | Converted to dates |
| Postal code | Stored as a number | Converted to text, so it is treated as an identifier |
| Ship date before order date | 0 cases | No action needed |
| Duplicate rows | 1 order line appears twice | Kept and documented |
| Product IDs with two names | 32 IDs | Kept and documented; product analysis groups by ID and name |
| Invalid sales, quantity or discount | None | No action needed |
| Negative profit | 1,871 order lines | Kept, because these are real losses |
| New field | `shipping_days` = ship date − order date | Added for shipping analysis |

Final dataset: **9,994 rows × 22 columns**.

---

## 6. Key Performance Indicators

| KPI | Value |
|---|---|
| Total sales | **$2,297,201** |
| Total profit | **$286,397** |
| Profit margin | **12.5%** |
| Total orders | 5,009 |
| Total customers | 793 |
| Units sold | 37,873 |
| Average order value | $458.61 |
| Loss-making order lines | 1,871 (18.7%) |
| Average shipping time | 3.96 days |

---

## 7. Analysis and Findings

### 7.1 Sales and profit over time

![Sales and profit by year](images/01_yearly_sales_profit.png)

| Year | Sales | Sales growth | Profit | Profit growth | Margin |
|---|---|---|---|---|---|
| 2014 | $484,248 | – | $49,544 | – | 10.2% |
| 2015 | $470,533 | −2.8% | $61,619 | +24.4% | 13.1% |
| 2016 | $609,206 | +29.5% | $81,795 | +32.7% | 13.4% |
| 2017 | $733,215 | +20.4% | $93,439 | +14.2% | 12.7% |

- Sales fell slightly in 2015, then grew strongly in 2016 and 2017.
- Profit grew every year, from $49.5K to $93.4K (+89%).
- The margin improved from 10.2% to about 13% and has stayed there since 2015.
- The number of orders rose from 969 in 2014 to 1,687 in 2017, so growth comes mainly from more orders.

![Average monthly sales](images/02_monthly_seasonality.png)

- Sales are highly seasonal. **September, November and December** are the busiest months; together they account for 43% of yearly sales.
- **January and February** are the quietest months. February averages only about $15K in sales.
- November has the highest sales but one of the lowest margins (10.1%). Its average discount is normal, so the lower margin comes from what is sold, not from deeper discounts.

### 7.2 Category and sub-category performance

| Category | Sales | Share of sales | Profit | Share of profit | Margin |
|---|---|---|---|---|---|
| Technology | $836,154 | 36% | $145,455 | 51% | 17.4% |
| Office Supplies | $719,047 | 31% | $122,491 | 43% | 17.0% |
| Furniture | $741,999 | 32% | $18,451 | 6% | **2.5%** |

- **Technology** is the strongest category, with the highest sales and the highest margin.
- **Office Supplies** has lower sales but almost the same margin as Technology.
- **Furniture** sells almost as much as Office Supplies but earns only a fraction of the profit.

![Profit by sub-category](images/03_profit_by_subcategory.png)

- **Copiers** are the most profitable sub-category ($55.6K profit, 37% margin), followed by Phones, Accessories, Paper and Binders.
- **Tables** lose the most money (−$17.7K, −8.6% margin). **Bookcases** (−$3.5K) and **Supplies** (−$1.2K) also lose money overall.
- **Machines** have $189K in sales but only $3.4K in profit (1.8% margin).

### 7.3 Discount impact (main driver of losses)

![Discount impact on profit](images/04_discount_impact.png)

| Discount level | Order lines | Sales | Profit | Margin | Loss-making lines |
|---|---|---|---|---|---|
| No discount (0%) | 4,798 | $1,087,908 | $320,988 | 29.5% | 0% |
| Low (1–20%) | 3,803 | $846,522 | $100,785 | 11.9% | 14% |
| Medium (21–40%) | 460 | $234,138 | −$35,817 | −15.3% | 90% |
| High (over 40%) | 933 | $128,632 | −$99,559 | −77.4% | 100% |

- **Discounts are the biggest single cause of losses.** Margin falls at every discount level and turns negative above 20%.
- Order lines with a discount above 20% make up only 14% of order lines and 16% of sales, but they lost **$135,376**.
- **Every** order line with a discount above 40% lost money.
- The correlation between discount and profit is **−0.22**. Profit tends to fall as discount rises, although discount is not the only factor.
- Average discounts are highest in **Binders (37%)**, **Machines (31%)** and **Tables (26%)**. Binders and Machines are profitable without heavy discounts, but their order lines with discounts above 20% lost $38.5K and $29.6K respectively.
- By category, order lines with discounts above 20% lost $54.5K in Furniture, $47.1K in Office Supplies and $33.8K in Technology.

> **What this means:** if order lines with discounts above 20% had only broken even, total profit would have been about **$422K instead of $286K**, an increase of up to 47%. This is an upper limit, because some of those sales might not have happened at a lower discount, but it shows how much profit the current discounting gives away.

### 7.4 Regional and state performance

| Region | Sales | Profit | Margin | Average discount | Orders |
|---|---|---|---|---|---|
| West | $725,458 | $108,418 | 14.9% | 10.9% | 1,611 |
| East | $678,781 | $91,523 | 13.5% | 14.5% | 1,401 |
| South | $391,722 | $46,749 | 11.9% | 14.7% | 822 |
| Central | $501,240 | $39,706 | **7.9%** | **24.0%** | 1,175 |

![Margin and discount by region](images/05_region_margin_discount.png)

- **West and East** together bring in 61% of sales and 70% of profit.
- **Central** has higher sales than South but lower profit. Its average discount (24%) is more than double the West's (10.9%), which explains most of the gap.

![Most and least profitable states](images/06_state_profit.png)

- **California ($76.4K)** and **New York ($74.0K)** produce over half of all profit.
- **10 of 49 states lose money**, with a combined loss of $98.2K.
- The biggest losses are in **Texas (−$25.7K)**, **Ohio (−$17.0K)**, **Pennsylvania (−$15.6K)** and **Illinois (−$12.6K)**. These states also have some of the highest average discounts: Illinois 39%, Texas 37%, Pennsylvania 33% and Ohio 33%.
- Texas has the third-highest sales of any state ($170K) but the biggest loss.
- At city level, **116 of 531 cities** lose money. Philadelphia has the fifth-highest sales ($109K) but loses $13.8K.

### 7.5 Customer segments and customers

| Segment | Sales | Profit | Margin | Customers | Orders |
|---|---|---|---|---|---|
| Consumer | $1,161,401 | $134,119 | 11.5% | 409 | 2,586 |
| Corporate | $706,146 | $91,979 | 13.0% | 236 | 1,514 |
| Home Office | $429,653 | $60,299 | **14.0%** | 148 | 909 |

- **Consumer** is the largest segment, with half of all sales, but has the lowest margin.
- **Home Office** is the smallest segment but has the best margin.
- The weakest combination is **Consumer customers in the Central region**: $252K in sales but only a 3.4% margin.
- The strongest combinations are Home Office in the East (21.0% margin) and Consumer in the West (15.8%).

**Customers**

- **155 of 793 customers (20%)** are unprofitable over the four years.
- High sales do not always mean high profit. The top customer by sales ($25.0K) has a net loss of $1,981.
- The biggest loss-making customer lost $6,626 on $5,690 of sales, so the business lost more than the customer paid.
- The top 10 customers by profit each earned the business between $2.9K and $9.0K.

### 7.6 Product performance

- **306 of the products are loss-making**, with a combined loss of $77.1K.
- The **10 worst products account for 38% of all product-level losses**. They are mainly 3D printers (Cubify CubeX), large laser printers, conference tables and binding machines.
- The **top 10 products by sales** account for only 10.6% of total sales, so revenue is not dependent on a few products.
- **178 products** have more than $1,000 in sales but a margin below 5%. They sell well but earn almost nothing.
- The **Canon imageCLASS 2200 Advanced Copier** is both the top product by sales and the top product by profit.

### 7.7 Shipping

| Ship mode | Order lines | Share | Average shipping days | Margin |
|---|---|---|---|---|
| Standard Class | 5,968 | 60% | 5.0 | 12.1% |
| Second Class | 1,945 | 19% | 3.2 | 12.5% |
| First Class | 1,538 | 15% | 2.2 | 13.9% |
| Same Day | 543 | 5% | 0.0 | 12.4% |

- **Standard Class** is the most used shipping mode, at 60% of order lines.
- Margins are similar across all shipping modes (12–14%), so **shipping mode is not a main driver of profit**.
- Shipping times are almost the same in every region (3.9–4.1 days).

---

## 8. Recommendations

| Priority | Recommendation | Based on | Expected impact |
|---|---|---|---|
| **1** | **Cap standard discounts at 20%.** Any discount above 20% needs manager approval and a clear reason, such as clearing old stock. | Section 7.3: margin is negative above 20%, and 90–100% of those order lines lose money. | Up to $135K of profit recovered (upper limit) |
| **2** | **Review Furniture pricing, starting with Tables and Bookcases.** Raise prices, reduce discounts or renegotiate supplier costs. Stop discounting Tables above 20%. | Section 7.2: Furniture has a 2.5% margin, and Tables lose $17.7K. | Lifts the margin of a category that makes up 32% of sales |
| **3** | **Fix discounting in the Central region and the four biggest loss-making states** (Texas, Ohio, Pennsylvania, Illinois). Bring average discounts closer to the West's level (about 11%). | Section 7.4: Central has a 24% average discount and a 7.9% margin, and the four states lost $70.9K. | Turns the largest loss-making states toward break-even |
| **4** | **Review the worst loss-making products.** Reprice or stop selling products that lose money on most sales, starting with the 10 products that cause 38% of product losses. | Section 7.6 | Removes a concentrated source of losses |
| **5** | **Grow the high-margin areas.** Focus marketing on Technology (Copiers, Phones, Accessories), Paper, and the Home Office and Corporate segments. | Sections 7.2 and 7.5 | Raises the overall margin by shifting the sales mix |
| **6** | **Plan for seasonality.** Prepare stock and staff for September to December, and use targeted (not deep) promotions in January and February. | Section 7.1 | Better use of the busiest and quietest months |
| **7** | **Review unprofitable customer accounts.** For the 155 unprofitable customers, check which discounts and products cause the losses before agreeing new deals. | Section 7.5 | Prevents repeated losses on the same accounts |

---

## 9. Limitations

- **Sample dataset.** Superstore is a public sample dataset, so the results show the analysis approach and should not be read as real company results.
- **Profit is taken as given.** The data does not break profit down into product cost, shipping cost or marketing cost, so the exact cause of each loss cannot be confirmed.
- **Correlation, not causation.** Discounts are strongly linked to losses, but the data cannot show how many sales would still have happened at a lower discount.
- **No data after 2017.** Trends may have changed since then.
- **Data quality notes.** 1 duplicate order line was kept, and 32 product IDs have two different product names. Neither changes the overall results.
- **No returns or customer acquisition data.** Customer profitability does not include returns or the cost of winning customers.

---

## 10. Next Steps

1. **Finish the Tableau dashboard** with KPI cards, trends, a regional map and discount analysis, and add the link to this report.
2. **Discount scenario model:** estimate profit under different discount caps (for example 10%, 15% and 20%).
3. **Customer segmentation (RFM):** group customers by how recently they bought, how often they buy and how much they spend.
4. **Product-level pricing review** for the 178 high-sales, low-margin products.
5. **Sales forecasting** for the next 12 months, using the seasonal pattern.

---

## 11. Appendix

### A. Project structure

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
│   └── ecommerce_profitability_analysis.sql   # 40 business questions in SQL
├── Tableau/                               # dashboard (in progress)
└── Reports/
    ├── Ecommerce_Profitability_Report.md  # this report
    └── images/                            # charts used in this report
```

### B. How to reproduce

1. Run `python/data_cleaning.ipynb` to create the cleaned dataset.
2. Create a `.env` file with `MYSQL_USER`, `MYSQL_PASSWORD`, `MYSQL_HOST`, `MYSQL_PORT` and `MYSQL_DATABASE`, then run `python/sql_business_analysis.ipynb` to load the data into MySQL.
3. Run the queries in `sql/ecommerce_profitability_analysis.sql`.
4. Run `python/Exploratory_Data_Analysis.ipynb` for the charts and analysis.

### C. Tableau dashboard

*To be added: dashboard screenshot and link to Tableau Public.*
