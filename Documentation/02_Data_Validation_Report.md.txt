# Data Validation Report
## Brazilian E-Commerce Analytics — Olist Dataset

### 1. Objective

Before conducting business analysis, the dataset was checked for missing values, duplicate identifiers, invalid relationships, inconsistent timestamps and unusual numerical values.

The objective was to understand data quality issues and avoid misleading business conclusions.

### 2. Missing Value Analysis

The products table contained the following missing values:

| Column | Missing records |
|---|---:|
| product_category_name | 610 |
| product_weight_g | 2 |
| product_length_cm | 2 |
| product_height_cm | 2 |
| product_width_cm | 2 |

No other missing-value issues were reported in the checks performed.

**Observation:** Missing product categories may affect category-level analysis. Missing physical dimensions and weight may affect logistics-related analysis.

### 3. Duplicate Record Checks

Primary-key checks were performed on:

- customers.customer_id
- orders.order_id
- products.product_id
- sellers.seller_id

No duplicate primary keys were found.

Repeated order identifiers in order_items and order_payments were treated as valid because an order can contain multiple products or payment records.

### 4. Referential Integrity

Foreign-key checks were conducted for:

- Orders linked to customers.
- Order items linked to products.
- Order items linked to sellers.
- Payments linked to orders.

No unmatched records were identified in these checks.

### 5. Order Status Distribution

| Order status | Count |
|---|---:|
| Delivered | 96,478 |
| Shipped | 1,107 |
| Canceled | 625 |
| Unavailable | 609 |
| Invoiced | 314 |
| Processing | 301 |
| Created | 5 |
| Approved | 2 |
| **Total** | **99,441** |

Delivered orders represented approximately 97.02% of all orders.

### 6. Payment Method Distribution

| Payment method | Payment records |
|---|---:|
| Credit card | 76,795 |
| Boleto | 19,784 |
| Voucher | 5,775 |
| Debit card | 1,529 |
| Not defined | 3 |
| **Total** | **103,886** |

Payment records exceed order count because an order may have multiple payment records.

### 7. Timestamp Validation

A check identified 1,359 records where the carrier delivery timestamp was earlier than the order approval timestamp.

Breakdown:

- Delivered orders: 1,350
- Shipped orders: 9

This represents approximately 1.37% of all orders.

The underlying reason was not established. These records were documented as potential timestamp inconsistencies rather than modified.

### 8. Payment Installment Validation

Two credit-card payment records had zero installments.

| Order ID | Payment sequential | Payment value |
|---|---:|---:|
| 744bade1fcf9ff3f31d860ace076d422 | 2 | R$58.69 |
| 1a57108394169c0b47d8f876acc9ba2d | 2 | R$129.94 |

These records were retained and flagged for review.

### 9. Numeric and Date Checks

Additional checks were performed on relevant numeric and date fields. The notable exceptions identified are documented above.

### 10. Conclusion

The validation process confirmed that the core identifiers and selected table relationships were consistent in the checks performed.

Some missing product attributes, timestamp inconsistencies and unusual installment values were identified. These issues were documented to maintain transparency and avoid silently changing the original dataset.

**Overall:** The dataset was considered suitable for the planned exploratory business analysis, with the limitations described in this report.