# E-Commerce Delivery & Customer Satisfaction Analysis (SQL)

## Objective
Do late deliveries go with lower customer ratings, and where do delays happen?

## Data
[Brazilian E-Commerce Public Dataset by Olist](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce) (2016–2018, licence CC BY-NC-SA 4.0).
Tables used: `orders`, `order_reviews`, `customers`, `order_items`.

## Tools
PostgreSQL, pgAdmin

## Data quality checks
- Checked row counts, duplicates and missing values.
- No duplicate orders, customers or order items.
- 547 orders had more than one review, so scores were averaged per order.
- Delivery analysis uses 96,470 of 99,441 orders (delivered, with a delivery date).

## Findings
| Question | Result |
|---|---|
| How many orders arrived late? | 6,534 (6.77%) |
| Do ratings differ? | Late: 2.27 stars. On time: 4.29 stars |
| Which state has the highest late rate? | AL, 21.41%. RJ combines 12.11% with high volume |
| Which sellers stand out? | `06a2c3af…`: 19.02% late across 389 orders |
| Which month was worst? | March 2018, 18.96% |

## Recommendations
1. Review delivery performance in RJ first, then AL and MA.
2. Follow up on high-volume sellers with high late rates, after checking whether the seller or courier caused the delay.
3. Investigate the peaks in November 2017 and February–March 2018, and plan capacity if demand was a factor.

## Limitations
The results show an association between late delivery and low ratings, not proof of cause.

## Files
- `01_data_quality_checks.sql`
- `02_delivery_analysis.sql`
