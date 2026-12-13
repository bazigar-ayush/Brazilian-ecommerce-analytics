# SQL Analysis Report
## Brazilian E-Commerce Analytics — Olist Dataset

### 1. Introduction

This report presents a SQL-based analysis of the Brazilian E-Commerce Public Dataset by Olist. The project investigates business performance across sales, customers, products, sellers, delivery operations, payment methods and customer reviews.

The analysis was conducted using MySQL and MySQL Workbench.

### 2. Dataset Overview

The dataset contains nine relational tables:

| Table | Purpose |
|---|---|
| customers | Customer information and location |
| orders | Order status and timestamps |
| order_items | Products, prices and freight |
| order_payments | Payment methods and installments |
| order_reviews | Customer feedback |
| products | Product attributes and categories |
| sellers | Seller information and location |
| geolocation | Geographic coordinates |
| product_category_translation | English category names |

### 3. Analysis Scope

A total of 33 business questions were investigated across seven analysis areas:

1. Sales Analysis — Q1–Q8
2. Customer Analysis — Q9–Q12
3. Product Analysis — Q13–Q16
4. Seller Analysis — Q17–Q20
5. Delivery Analysis — Q21–Q24
6. Payment and Review Analysis — Q25–Q28
7. Advanced Business Analysis — Q29–Q33

### 4. Key Results

| Metric | Result |
|---|---:|
| Unique customers | 96,096 |
| Total sellers | 3,095 |
| Total products | 32,951 |
| Delivered orders | 96,478 |
| Delivered sales value | R$15,419,773.75 |
| Product revenue | R$13,221,498.11 |
| Shipping revenue | R$2,198,275.64 |
| Average order value | R$159.83 |
| Average delivery time | 12.54 days |
| On-time delivery rate | 91.89% |
| Repeat customer rate | 3.12% |
| Positive review rate (4–5 stars) | 77.07% |

### 5. Sales Analysis

The analysis identified total delivered sales value of approximately R$15.42 million, consisting of R$13.22 million in product revenue and R$2.20 million in freight revenue.

November 2017 was the highest-sales month, generating approximately R$1.15 million.

The average order value was R$159.83, including freight.

### 6. Customer Analysis

The dataset contains 96,096 unique customers.

Only 2,997 customers were identified as repeat customers, resulting in a repeat customer rate of 3.12%.

São Paulo, Rio de Janeiro and Minas Gerais together represented approximately 66.5% of the customer base.

### 7. Product Analysis

Health & Beauty was the highest-revenue product category, generating approximately R$1.23 million in product revenue.

Bed, Bath & Table had the highest sales volume, with 10,953 items sold.

The five leading categories by product revenue contributed approximately 39.83% of total product revenue.

### 8. Seller Analysis

The dataset contains 3,095 sellers.

São Paulo had the highest seller concentration, with 1,769 sellers. Sellers in the state generated approximately R$8.51 million in delivered product revenue.

The analysis also compared seller revenue, order counts and item volumes.

### 9. Delivery Analysis

The average delivery time was 12.54 days.

- On-time orders: 88,644 (91.89%).
- Late orders: 7,826 (8.11%).

Delivery performance varied significantly across customer states. São Paulo recorded an average delivery time of 8.74 days, whereas Roraima recorded 29.36 days.

### 10. Payment and Review Analysis

Credit cards were the most frequently used payment method.

Approximately 77.07% of customer reviews were either four or five stars.

Average review scores differed considerably between delivery groups:

| Delivery status | Average review score |
|---|---:|
| On Time | 4.29 |
| Late | 2.57 |

This indicates a strong association between delivery performance and customer satisfaction.

### 11. Advanced Analysis

Advanced SQL analysis examined repeat purchasing, payment value per distinct order, product-category revenue contribution and seller average revenue per order.

Health & Beauty, Watches & Gifts and Bed, Bath & Table were the three highest-revenue product categories.

The top five categories contributed approximately 39.83% of product revenue.

### 12. Methodology

- Delivered orders were used for sales calculations.
- Total sales value includes product price and freight.
- Product-category and seller revenue calculations exclude freight.
- Customer retention was measured using unique customer identifiers.
- Delivery status was determined by comparing actual and estimated delivery timestamps.
- Multiple payment records were distinguished from distinct orders.
- Multiple reviews were aggregated at order level where appropriate.
- Data quality issues were documented rather than silently changed.

### 13. Limitations

- The dataset represents a historical period rather than current e-commerce activity.
- Revenue figures are not equivalent to profit because costs and operating expenses are not included.
- Repeat customer rate is low, but the analysis alone cannot explain the reasons.
- Differences in geographic delivery times may be influenced by distance and logistics factors that were not fully investigated.
- Review-score differences indicate association, not proof of causation.

### 14. Conclusion

The SQL analysis demonstrates how relational data can be transformed into business insights using data validation, joins, aggregation, grouping, date functions and advanced SQL techniques.

The findings highlight opportunities to investigate customer retention, product performance, seller contribution and delivery efficiency.

### 15. Next Project Stages

- Excel dashboard development.
- Python exploratory data analysis.
- Power BI interactive reporting.
- Final portfolio presentation and GitHub publication.