# E-commerce Profitability Analysis

**Analysis of four years of Superstore order data to find out where the business makes and loses money**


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

Between 2014 and 2017 the business sold $2.30M and earned $286K in profit, a 12.5% profit margin. Sales grew by 51% and profit by 89% over the four years, so the business is growing and becoming more profitable.

The main problem is discounting. Order lines with no discount earn a 29.5% margin. Once the discount goes above 20%, the business loses money on almost every sale: 90% of order lines with a 21–40% discount and 100% of order lines with a discount over 40% are loss-making. These heavily discounted order lines lost $135K, which is close to half of the profit the business actually made.

The same pattern explains the other weak spots:

- **Furniture** brings in 32% of sales but only 6% of profit (2.5% margin). Tables and Bookcases lose money overall.
- **The Central region** has the lowest margin (7.9%) and the highest average discount (24%).
- **Texas, Ohio, Pennsylvania and Illinois** are the biggest loss-making states. They also have some of the highest average discounts (33–39%).

**Main recommendation:** cap standard discounts at 20%, and require approval for anything higher. Reviewing pricing for Tables and Bookcases, and the discount policy in the Central region, should come next.

---

## 2. Business Problem and Objectives

The business is growing its sales, but growth alone does not show whether each sale is worth making. Management wants to know which products, regions, customers and pricing decisions add to profit and which take it away.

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

The project uses the public Superstore dataset from kaggle , which contains order-level sales data for a US office supplies and furniture retailer.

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

---

## 4. Approach

```
Raw CSV  →  Python cleaning  →  MySQL database  →  SQL analysis  →  Python EDA  →  Data Studio dashboard  →  Report
```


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
| Product IDs with two names | 32 IDs | Kept and documented; product counts use the product ID |
| Invalid sales, quantity or discount | None | No action needed |
| Negative profit | 1,871 order lines | Kept, because these are real losses |
| New field | `shipping_days` = ship date − order date | Added for shipping analysis |

Final dataset: **9,994 rows × 22 columns**.

---

## 6. Key Performance Indicators

| KPI | Value |
|---|---|
| Total sales | $2,297,201 |
| Total profit | $286,397 |
| Profit margin | 12.5%|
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

#### Recommendation

- Prepare stock, staff and delivery capacity before September to December, because these months bring 43% of yearly sales.
- Use small, targeted promotions in January and February to lift the slowest months, instead of deep discounts.
- Check the product mix in November: sales are highest but the margin is only 10.1%, so promote higher-margin products during that month.

### 7.2 Category and sub-category performance

| Category | Sales | Share of sales | Profit | Share of profit | Margin |
|---|---|---|---|---|---|
| Technology | $836,154 | 36% | $145,455 | 51% | 17.4% |
| Office Supplies | $719,047 | 31% | $122,491 | 43% | 17.0% |
| Furniture | $741,999 | 32% | $18,451 | 6% | **2.5%** |

- **Technology** is the strongest category, with the highest sales and the highest margin.
- **Office Supplies** has lower sales but almost the same margin as Technology.
- **Furniture** sells almost as much as Office Supplies but earns only a fraction of the profit.

![Profit margin by sub-category](images/03_margin_by_subcategory.png)

- **Copiers** are the most profitable sub-category ($55.6K profit, 37% margin), followed by Phones, Accessories, Paper and Binders.
- By margin, **Labels, Paper and Envelopes** earn the most per dollar sold (42–44%), but their sales are small. Copiers combine a high margin (37.2%) with high sales.
- **Tables** lose the most money (−$17.7K, −8.6% margin). Bookcases(−$3.5K) and Supplies (−$1.2K) also lose money overall.
- **Machines** have $189K in sales but only $3.4K in profit (1.8% margin).

#### Recommendation

- Review Furniture pricing first. Raise prices or reduce discounts on Tables and Bookcases, or stop selling the models that lose money on most sales.
- Review supplier costs for Tables, since they lose money even though they sell well.
- Promote the most profitable sub-categories (Copiers, Phones, Accessories and Paper) more strongly.
- Check why Machines earn only a 1.8% margin before putting more effort into selling them.

### 7.3 Discount impact (main driver of losses)

![Discount impact on profit](images/04_discount_impact.png)

| Discount level | Order lines | Sales | Profit | Margin | Loss-making lines |
|---|---|---|---|---|---|
| No discount (0%) | 4,798 | $1,087,908 | $320,988 | 29.5% | 0% |
| Low (1–20%) | 3,803 | $846,522 | $100,785 | 11.9% | 14% |
| Medium (21–40%) | 460 | $234,138 | −$35,817 | −15.3% | 90% |
| High (over 40%) | 933 | $128,632 | −$99,559 | −77.4% | 100% |

- **Discounts are the biggest single cause of losses.** Margin falls at every discount level and turns negative above 20%.
- Order lines with a discount above 20% make up only 14% of order lines and 16% of sales, but they lost $135,376.
- Every order line with a discount above 40% lost money.
- The correlation between discount and profit is **−0.22**. Profit tends to fall as discount rises, although discount is not the only factor.
- Average discounts are highest in **Binders (37%)**, **Machines (31%)** and **Tables (26%)**. Binders and Machines are profitable without heavy discounts, but their order lines with discounts above 20% lost $38.5K and $29.6K respectively.
- By category, order lines with discounts above 20% lost $54.5K in Furniture, $47.1K in Office Supplies and $33.8K in Technology.

> **What this means:** if order lines with discounts above 20% had only broken even, total profit would have been about **$422K instead of $286K**, an increase of up to 47%. This is an upper limit, because some of those sales might not have happened at a lower discount, but it shows how much profit the current discounting gives away.

#### Recommendation

- Set a standard discount limit of 20%. Any discount above 20% should need manager approval and a clear reason, such as clearing old stock.
- Stop discounts above 40% completely, because every one of those order lines lost money.
- Review discounts on Binders, Machines and Tables first, because they have the highest average discounts.
- Track the share of order lines with discounts above 20% every month, to check that the new rule is followed.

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

#### Recommendation

- Bring discounts in the Central region closer to the West's level (about 11%), because high discounts are the main reason for Central's low margin.
- Review pricing and discounts in Texas, Ohio, Pennsylvania and Illinois first. Together they lost $70.9K.
- Use California, New York and Washington as examples of what works, and compare their discount levels and product mix with the loss-making states.
- Look closely at large cities that lose money, such as Philadelphia, to find which products and discounts cause the losses.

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

#### Recommendation

- Grow the Home Office and Corporate segments, because they earn higher margins than Consumer.
- Improve Consumer margins in the Central region (currently 3.4%) by reducing discounts there.
- Before agreeing new deals with the 155 unprofitable customers, check which discounts and products caused their losses.
- Rank customers by profit, not only by sales, so that large customers who lose money are not treated as the best customers.

### 7.6 Product performance

- **301 of the 1,862 products are loss-making** over the four years, with a combined loss of $76.7K. 1,558 products are profitable and 3 break even.
- The **10 worst products account for 38% of all product-level losses**. They are mainly 3D printers (Cubify CubeX), large laser printers, conference tables and binding machines.
  - Note: this 38% compares the 10 worst products ($29.5K loss) with the total loss of all 301 loss-making products ($76.7K). Compared with the loss from every loss-making order line ($156.1K), which also includes order lines of products that are profitable overall, the same 10 products account for 18.9%.
- The **top 10 products by sales** account for only 10.6% of total sales, so revenue is not dependent on a few products.
- **177 products** have more than $1,000 in sales but a margin below 5%. They sell well but earn almost nothing.
- The **Canon imageCLASS 2200 Advanced Copier** is both the top product by sales and the top product by profit.

#### Recommendation

- Start with the 10 worst products, which cause 38% of all product losses. Reprice them, stop discounting them, or remove them from the range.
- Review the 177 products with more than $1,000 in sales and less than 5% margin, and raise prices where possible.
- Keep a healthy stock of top performers such as the Canon imageCLASS 2200 copier, which is the best product for both sales and profit.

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

#### Recommendation

- No change to shipping is needed for profitability, because all shipping modes earn similar margins.
- Keep offering the faster shipping options (First Class and Same Day), since they do not reduce margin.
- Focus profit improvement on discounts and pricing instead of shipping.

---

## 8. Recommendations

The table below brings together the recommendations from each section of the analysis, in order of priority.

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

1. **Discount scenario model:** estimate profit under different discount caps (for example 10%, 15% and 20%).
2. **Customer segmentation (RFM):** group customers by how recently they bought, how often they buy and how much they spend.
3. **Product-level pricing review** for the 177 high-sales, low-margin products.
4. **Sales forecasting** for the next 12 months, using the seasonal pattern.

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
│   └── ecommerce_profitability_analysis.sql   # 42 business questions in SQL
├── Dashboard/                             # Looker Studio dashboard screenshots
└── Reports/
    ├── Ecommerce_Profitability_Report.md  # this report
    └── images/                            # charts used in this report
```

### B. How to reproduce

1. Run `python/data_cleaning.ipynb` to create the cleaned dataset.
2. Create a `.env` file with `MYSQL_USER`, `MYSQL_PASSWORD`, `MYSQL_HOST`, `MYSQL_PORT` and `MYSQL_DATABASE`, then run `python/sql_business_analysis.ipynb` to load the data into MySQL.
3. Run the queries in `sql/ecommerce_profitability_analysis.sql`.
4. Run `python/Exploratory_Data_Analysis.ipynb` for the charts and analysis.

### C. Interactive dashboard

The findings in this report are also available as an interactive dashboard built in Google Looker Studio . Every page can be filtered by order year, region and customer segment, and page 2 can also be filtered by category.

**Dashboard link:** [Superstore Profitability Dashboard](https://datastudio.google.com/s/oQ_jv9OpxkE)

**Page 1: Executive Overview**

![Dashboard page 1: Executive Overview](../Dashboard/dashboard_page1.png)

| Element | What it shows |
|---|---|
| KPI cards | Total sales ($2.30M), total profit ($286.4K), profit margin (12.47%), total orders (5,009), average order value ($458.61) |
| Monthly sales trend | Sales for every month from 2014 to 2017, with a trend line showing steady growth and the September to December peaks |
| Profit by category | Technology and Office Supplies earn most of the profit; Furniture earns very little |
| Sales by category | All three categories sell a similar amount, which shows Furniture's weak margin |
| Profit by region | West and East lead; Central is the weakest |
| Profit by state | Map of US states coloured by profit, from Texas (-$25.7K, the biggest loss) to California ($76.4K, the biggest profit) |

**Page 2: Product and Profitability Analysis**

![Dashboard page 2: Product and Profitability Analysis](../Dashboard/dashboard_page2.png)

| Element | What it shows |
|---|---|
| KPI cards | Total sales, total products (1,862), profitable products (1,558), loss-making products (301), average discount (15.62%) |
| Profit by sub-category | Profit for each sub-category, including the loss-making Tables, Bookcases and Supplies |
| Discount by sub-category | Binders (37%), Machines (31%) and Tables (26%) have the highest average discounts |
| Profit by product | The 9 most profitable products, led by the Canon imageCLASS 2200 copier ($25.2K), with all other products grouped in an "Others" bar ($223.3K) |
| Loss by product | The 10 biggest loss-making products, led by the Cubify CubeX 3D printers |
| Profit vs discount | Each order line's profit against its discount, showing losses growing as discounts rise |
