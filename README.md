## Brazilian E-Commerce Analytics
An end-to-end analytics portfolio project using the Brazilian E-Commerce Public Dataset by Olist.
## Project objective
Analyze sales, customers, products, sellers, delivery performance, payment behaviour, and customer reviews using SQL, Excel, and Python.
## 🛠️ Tools & Technologies

- **SQL (MySQL):** Data querying and business analysis
- **Microsoft Excel:** Data cleaning, analysis and dashboard creation
- **Python:** Exploratory Data Analysis (EDA) and visualization
- **Google Colab:** Notebook execution

## 📁 Repository Structure

```text
Brazilian_Ecommerce_Analytics/
│
├── Documentation/
│
├── Datasets/
│   └── Original Olist CSV files (not included)
│
├── Excel/
│   └── Brazilian_Ecommerce_Analytics.xlsx
│
├── Python/
│   ├── 01_data_loading.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_sales_eda.ipynb
│   ├── 04_customer_eda.ipynb
│   ├── 05_product_seller_eda.ipynb
│   ├── 06_delivery_payment_reviews.ipynb
│   ├── 07_visualizations.ipynb
│   └── outputs/
│
└── SQL/
```

## 📊 Key Findings

Add your major business insights and findings here.
Key findings
- Total sales value: R$15,419,773.75 (product price + freight for delivered orders; not profit).
- Product revenue: R$13,221,498.11.
- Shipping revenue: R$2,198,275.64.
- Delivered orders: 96,478 out of 99,441 orders.
- Average order value: R$159.83.
- Unique customers: 96,096.
- Repeat customers: 2,997 (3.12%).
- Top five product categories account for 39.83% of product revenue.
- SQL delivery analysis: 91.89% on-time and 8.11% late among 96,470 orders with valid delivery comparisons.
- Average review score: 4.29 for on-time deliveries and 2.57 for late deliveries in the review-linked analysis population.
## Methodology and definitions
- Sales value = item price + freight value for delivered orders. This is not profit.
- Product revenue uses item price only; shipping revenue uses freight value.
- Repeat customer = customer with more than one distinct order.
- Delivery metrics exclude delivered orders missing required timestamps.
- Review-linked delivery metrics use only orders with review records; their counts differ from all delivered-order metrics.
## Data quality notes
The validation identified missing product attributes and delivery timestamps, plus carrier timestamp anomalies. Anomalies were flagged rather than silently modified. Missing values were not indiscriminately imputed.
## Current validation note
The SQL and Excel analytical baseline is complete. In the Python notebooks, finish the timestamp-based delivery-status reconciliation in 06_delivery_payment_reviews.ipynb, then rerun 07_visualizations.ipynb before presenting Python delivery charts as final. Python delivery metrics should be compared with SQL only after both use the same population and timestamp rules.
## Portfolio highlights
This project demonstrates relational SQL analysis, data-quality checks, KPI development, dashboard design, exploratory data analysis, visualization, and interpretation of business metrics.
## Dataset
This project uses the Brazilian E-Commerce Public Dataset by Olist, available on Kaggle.
**Source:**
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
The dataset contains approximately 100,000 orders from 2016 to 2018 and includes information about customers, orders, products, sellers, payments, reviews and deliveries.
**Note:** Raw CSV files are not included in this repository. Download the dataset from Kaggle and place the extracted files inside the `Datasets` folder before running the SQL and Python analyses.
