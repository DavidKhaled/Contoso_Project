# Intermediate SQL - Contoso Sales Analysis

## Overview
This project analyzes Contoso’s sales and customer data using intermediate SQL techniques. The goal is to uncover insights into customer value, revenue trends, and retention behavior. By leveraging segmentation, cohort analysis, and churn modeling

## Business Operations
1. **Customer Segmentation:** Who are our most valuable customers?
2. **Cohort Analysis:** How do different customer groups generate revenue?
3. **Retention Analysis:** Which customers haven't purchased recently
## Analysis Approach

### 1. Customer Segmentation
- Categorized customers based on total lifetime value (LTV)
- Assigned customers to High, Mid, and Low-value segments
- Calculated key metrics: total revenue

🖥️ Query: [1_customer_segmentation.sql](/1_customer_segmentation.sql)

📈 **Visualization:**

![Customer Segmentation](/Images/1_customer_segmentation.png)

📊 **Key Findings**
- High Value segment (25% of customers) drives approximately 66% of revenue ($135.4M)
- Mid Value Segment (50% of customers) generates approximately 33% of revenue ($66.66M)
- Low Value Segment (25% of customers) accounts for 2% of revenue ($4.3M)

💡 **Business Insights**
- High Value Segment is critical to retain; losing even a few has big revenue risk
    - Invest in loyalty, VIP perks, and dedicated support
- Mid Value Segment shows the biggest growth opportunity; focus on upsell/cross-sell
    - Target with personalized offers to lift spend
- Low Value Segment returns a low ROI; high servicing cost risk
    - Use automation/self-service; identify potential to move up segments

### 2. Cohort Analysis
- Tracked revenue and customer count per cohorts
- Cohorts were grouped by year of first purchase
- Analyzed customer retention at a cohort level

🖥️ Query: [2_cohort_analysis.sql](/2_cohort_analysis.sql)


📈 **Visualization:**

![Cohort Analysis](/Images/2_cohort_analysis.png)

📊 **Key Findings**
- Revenue per customer shows an alarming decreasing trend over time
    - 2022-2024 cohorts are consistently performing worse than earlier cohorts
    - NOTE: Although net revenue is increasing, this is likely due to a larger customer base, which is not reflective of customer value

💡 **Business Insights**
- Value extracted from customers is decreasing over time and needs further investigation.
- In 2023 we saw a drop in number of customers acquired, which is concerning
- With the current situation, the company is facing a potential revenue decline

### 3. Retention Analysis
- Identified customers at risk of churning
- Analyzed last purchase patterns
- Calculated customer-specific metrics

🖥️ Query: [3_retention_analysis.sql](/3_retention_analysis.sql)

📈 **Visualization:** 

![Retention Analysis](/Images/3_retention_analysis.png)

📊 **Key Findings**
- Cohort churn stabilizes at ~90% after 5-6 years, indicating a predictable long-term retention pattern
- Retention rates are consistently low (8-10%) across all cohorts, suggesting retention issues are systemic rather than specific to certain years
- Newer cohorts (2022-2023) show similar churn trajectories signaling that without intervention, future cohorts will follow the same pattern

💡 **Business Insights**
- Strengthen early engagement strategies to target the first 1-2 years with onboarding incentives, loyalty rewards, and personalized offers to improve long-term retention
- Re-engage high value-churned customers by focusing on targeted win-back campaigns rather than broad retention efforts, as reactivating valuable users may yield higher ROI.

## Strategic Recommendations
- **Retention First:** 
    - Invest in customer success programs during the first 1–2 years when churn risk is highest.
    -  Implement onboarding incentives, loyalty rewards, and personalized offers to build stickiness.

- **High-Value Customer Protection:**
    - Develop VIP programs (exclusive perks, dedicated support, early access to products).
    - Monitor churn risk closely in this group, as losing even a small portion could cause major revenue loss.

- **Unlock Mid-Value Growth:**
    - This group represents the biggest opportunity to drive upsell/cross-sell.
    - Use personalized campaigns to nudge them toward higher spending tiers.

- **Churn Management:**
    - Launch targeted win-back campaigns for churned high-value customers (higher ROI than broad campaigns).
    - Automate lower-value customer service to reduce cost-to-serve.

- **Balance Acquisition vs. Retention:**
    - Acquisition has scaled well, but value per customer is declining.
    - Future growth requires shifting focus from sheer acquisition volume to maximizing customer lifetime value (CLV).

## Technical Details
- **Database:** PostgreSQL
- **Analysis Tools:** PostgreSQL, DBeaver
- **Visualization:** Power BI