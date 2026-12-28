# Bank Customer Churn Analysis

End-to-end analysis of bank customer churn using **SQL, Python, and Power BI** to identify the factors associated with churn and possible early warning signals.

![Power BI dashboard](bank-churn-analysis/dashboard.png)

## Key Results

| Metric | Value |
|---|---|
| Customers analyzed | 10,000 |
| Churned customers | 2,037 |
| Overall churn rate | 20.37% |
| Factors most associated with churn | Number of products, recent activity, city |
| Top 3 churn reasons | Dormant (auto-closed), better rate elsewhere, poor service |

## Business Problem

Churn reduces revenue and raises acquisition costs, and keeping a customer is usually cheaper than acquiring a new one. This project answers:

1. What is the overall churn rate?
2. Which segments have the highest churn?
3. Which factors are most strongly associated with churn?
4. What are the main reasons customers leave?
5. What should business teams do, and what impact can they expect?

## Dataset

[Kaggle bank customer churn dataset](https://www.kaggle.com/datasets/kartiksaini18/churn-bank-customer), **modified and extended with AI-generated synthetic data**.

- 10,000 customers
- 2 tables: customer profile, and monthly transaction counts with ending balances

## Workflow

### 1. Data processing (SQL)

| Challenge | Solution |
|---|---|
| Duplicate and missing data | `GROUP BY` + `HAVING`, `COUNT`, `WHERE` |
| Inconsistent data formats | `TRIM`, `INITCAP`, `CAST`, `ABS` |
| Joining multiple tables | CTEs and `LEFT JOIN` on Customer ID |
| Monthly transaction counts | `TO_CHAR`, `GROUP BY`, `COUNT`, `SUM` |
| Age segmentation | `CASE WHEN` age groups |
| Identifying the churn month | `RANK()` on ending balance, filtered to zero balance with transactions |

### 2. Exploratory data analysis (Python)

- Exported SQL results to Excel, then loaded them into Google Colab through Google Drive
- Checked churn proportion, distributions, and summary statistics
- Measured association with churn using Cramér's V (categorical) and Pearson correlation (numeric)

| Factor | Score | Method |
|---|---|---|
| Number of products | 0.39 | Cramér's V |
| Activity in last 3 months | -0.35 | Pearson |
| City | 0.17 | Cramér's V |

### 3. Dashboard (Power BI)

DAX measures and an interactive dashboard covering KPIs, churn by number of products and active months, churn reasons, and churn rate by city.

## Insights

**Number of products**

| Products | Customers | Churn rate |
|---|---|---|
| 1 | 5,084 | 27.71% |
| 2 | 4,590 | 7.58% |
| 3 | 266 | 82.71% |
| 4 | 60 | 100.00% |

The 3 and 4 product segments are small.

**Recent activity:** customers active for 0–1 of the last 3 months account for about 70% of churned customers and have a 37% churn rate.

**City:** Hamburg has the highest churn rate (32.44%), compared with Bremen (16.67%) and Berlin (16.15%).

**Transaction trend:** average monthly transactions of churned customers fell from 4.4 (M-6) to 1.8 (M-1), a 59% drop. Customers who did not churn rose from 4.7 to 5.4.

![Transaction trend before churn](bank-churn-analysis/transaction_trend.png)

## Recommendations

| Action | Estimated impact |
|---|---|
| Offer a second product to single-product customers | 102–154 customers retained |
| Re-engage inactive customers with cashback or targeted promotions | 143–214 customers retained |
| Follow up after two consecutive months of declining transactions | To be validated through a pilot |

At an assumed 10–15% success rate, churn could fall from 20.37% to around 17–18% in the best case. Some customers fall into both groups, so the combined impact may be smaller.

## Limitations

- The data is partly synthetic, so the findings may not reflect real customer behavior.
- Correlation does not imply causation.
- Some churn is recorded as "Dormant - Auto Closed", which may inflate the link between inactivity and churn.
- The success rate is an assumption and has not been tested. A/B testing is required.

## Tools

SQL · Python (Google Colab) · Excel · Power BI (DAX)

## Author

**Liu Relio Feliks**  
[Email](mailto:liureliofeliksz26@gmail.com) · [LinkedIn](https://linkedin.com/in/liurelio-feliks) · [GitHub](https://github.com/LiurelioFeliks)
