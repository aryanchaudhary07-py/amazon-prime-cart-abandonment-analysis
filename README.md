Amazon Prime Cart Abandonment & Customer Behaviour Analysis

Project Overview

An end-to-end e-commerce data analytics project focused on understanding customer shopping behaviour, identifying cart abandonment patterns, and measuring potential revenue loss.

The project uses an Amazon-style training dataset to transform raw shopping-session data into actionable business insights using Python, MySQL and Power BI.

Business Objectives

1. Measure overall shopping-session conversion.
2. Calculate cart abandonment rate.
3. Identify abandonment patterns across Prime membership and device types.
4. Quantify revenue at risk.
5. Identify traffic sources associated with the highest abandoned-cart value.
6. Develop actionable business recommendations.

 Technology Stack

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation |
| MySQL | Business analysis and KPI calculations |
| Power BI | Interactive dashboard |
| Excel | Data inspection and validation |

Project Workflow

1. Data Cleaning
- Checked missing values and duplicates.
- Standardized data formats.
- Examined outliers.
- Prepared the dataset for analysis.

2. Exploratory Data Analysis
- Examined customer shopping sessions.
- Analyzed cart values and session behaviour.
- Investigated patterns across device types and traffic sources.

3. SQL Analysis
- Conversion rate.
- Cart abandonment rate.
- Revenue at risk.
- Average abandoned cart value.
- Prime vs Non-Prime comparisons.
- Device and traffic-source analysis.

4. Power BI Dashboard
- KPI cards.
- Customer drop-off analysis.
- Prime vs Non-Prime abandonment.
- Revenue at risk by traffic source.
- Interactive filters and business recommendations.

Key Business Findings

| KPI | Result |
|---|---:|
| Conversion Rate | 33.50% |
| Cart Abandonment Rate | 50.08% |
| Revenue at Risk | $22,743.88 |
| Average Abandoned Cart Value | $71.07 |

Traffic Source Findings

- Direct traffic: approximately $7.84K revenue at risk.
- Organic Search: approximately $4.92K revenue at risk.

 Business Recommendations

1. Prioritize cart-recovery campaigns for Direct traffic.
2. Investigate the shopping experience for Organic Search visitors.
3. Examine non-success shopping stages and test improvements to increase conversion.

Repository Structure

```text
Amazon_Prime_Cart_Analytics/
│
├── 01_Raw_Data
/[prime_cart_sessions.csv](https://github.com/user-attachments/files/35567295/prime_cart_sessions.csv)

├── 02_Cleaned_Data/
[Uploading amazon_prime_cart.csv…]()[cleaned_prime_cart.csv](https://github.com/user-attachments/files/35567327/cleaned_prime_cart.csv)


├── 03_Python/
[Uploading prime_cart_data_wraggling.ipynb…]()

├── 04_SQL/
[cart_sql.sql](https://github.com/user-attachments/files/35567359/cart_sql.sql)

├── 05_PowerBI/

├── 06_Executive_Summary/
[PROJECT_SUMMARY.pdf](https://github.com/user-attachments/files/35567428/PROJECT_SUMMARY.pdf)

└── README.md
```

Dashboard Preview
<img width="716" height="737" alt="Screenshot 2026-11-29 143627" src="https://github.com/user-attachments/assets/3a26a317-f208-48b6-b0a0-eafe19c31b36" />
Conclusion

Project Limitations

- The dataset contains session-level records, not detailed event-level customer journeys.
- The recorded drop-off stage represents the final recorded stage of each session.
- The analysis identifies associations and potential revenue at risk; it does not establish the causes of abandonment.
- The datset contains dates in wrong format and have error in date column.



This project demonstrates an end-to-end data analytics workflow, combining data preparation, exploratory analysis, SQL querying and interactive business intelligence reporting.

**Disclaimer:** This is an independent training case study using an Amazon-style dataset. It is not affiliated with or based on confidential Amazon data.
