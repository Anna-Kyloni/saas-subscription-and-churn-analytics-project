# B2B SaaS Customer Churn Pipeline & Executive Insights

**Author:** Anna Sofia Kyloni  
**Project Date:** January 2026 
**Dataset Credit:** River @ Rivalytics 
**Technologies Used:** SQL (MySQL Workbench), Python (Pandas, Seaborn, Matplotlib), IBM Cognos Analytics, Microsoft Excel  

---

## 📌 Project Overview & Objective
Customer churn is one of the most critical operational metrics for any Subscription-as-a-Service (SaaS) enterprise. This project delivers a comprehensive, end-to-end data pipeline designed to analyze, segment, and visualize customer churn behavior for an enterprise B2B IT/SaaS provider. 

The primary objective was to move beyond high-level aggregate metrics and conduct a bi-level analysis: **Account-Level Churn** (macro trends) and **Subscription-Level Contract Vulnerability** (micro operational financial risk). The final deliverable is an automated **Executive Action Dashboard** designed to equip Customer Success Managers (CSMs) and Sales Leaders with immediate, high-priority target accounts to mitigate financial losses.

---

## 💾 1. Data Source & Initial Acquisition
* **Source:** The baseline raw data was sourced from a curated B2B E-Commerce and Subscription dataset on **Kaggle**.
* **Raw Files:** The project started with two unlinked relational entities in CSV format:
  * `accounts_raw.csv`: Containing customer profiles, signup dates, industry verticals, and geographic locations.
  * `subscriptions_raw.csv`: Containing individual contract lines, recurring revenue tracking (MRR/ARR), contract status, billing frequencies, and log flags (downgrades, auto-renewals).

---

## 🛠️ 2. Step-by-Step Data Pipeline & Workflow

### Phase 1: Data Auditing & Sanity Checks (Excel)
Before loading the data into a database, an initial data audit was performed using Microsoft Excel to assess quality:
* Evaluated column distributions, data types, and structural patterns.
* Checked for missing keys, blank rows, and formatting inconsistencies in dates and monetary values.
* Verified that flags (e.g., `downgrade_flag`, `auto_renew_flag`) were consistently populated as text strings/Booleans.

### Phase 2: Relational Database Schema & Consolidation (SQL)
To establish a single source of truth, the audited data was imported into **MySQL Workbench**:
* **DDL Design:** Created a relational schema enforcing structural data types, primary keys (`account_id`, `subscription_id`), and foreign key constraints to link accounts with their respective multi-contract subscription lines.
* **Master View Integration:** Developed a robust SQL script utilizing `LEFT JOIN` operations to connect the transactional layers without losing unmapped profiles. 
* **Data Warehouse Export:** Generated a consolidated production table, exporting the clean, unified dataset as `saas_churn_master.csv` for advanced analytics.

### Phase 3: Multi-Level Exploratory Data Analysis (Python)
Using an object-oriented Python workflow (`pandas`, `seaborn`, `matplotlib`), the data was ingested to separate customer behaviors into two macro/micro subsets:
1. **Account-Level Sub-setting (Unique Companies):** Aggregated data using `.groupby('account_id')` to isolate unique companies and calculate true industry-wide churn percentages without duplication bias.
2. **Subscription-Level Sub-setting (Granular Contracts):** Maintained the multi-contract rows to map out transaction-specific frequencies, tenure lifespans (`tenure_months`), and exact revenue vulnerabilities.
3. **Visualization Generation:** Programmed and exported high-fidelity statistical plots mapping the exact correlation between lifespan renewal spikes and contract types.

### Phase 4: Business Intelligence Dashboarding (IBM Cognos)
* **Ingestion:** Imported `saas_churn_master.csv` into IBM Cognos Analytics.
* **Calculated Field Engineering:** Since the database segment classifications were not natively available in the flat file, a live evaluation metric (`business_segment_status`) was built directly inside the Cognos Dashboard using a conditional `if-then-else` logical statement to evaluate contract vulnerability live.
* **UI/UX Visual Design:** 
  * Configured a centralized **Summary KPI Card** capturing immediate recurring revenue at risk.
  * Structured an **Action Table** displaying high-risk accounts sorted in descending order of financial value.
  * Embedded a supporting categorical **Horizontal Bar Chart** for immediate executive scanning.

---
### Phase 5: Predictive Modeling & Advanced Analytics (Python)
* Developed a **Logistic Regression** classifier using `scikit-learn` to isolate mathematical churn drivers.
* Executed data encoding via `OneHotEncoder` for categorical factors (`industry`, `country`, `billing_frequency`) and normalized metrics using `StandardScaler`.
* Extracted and plotted model coefficients (`model.coef_[0]`) to rank operational features based on their true statistical impact on churn probability.

---

## 📊 3. Key Insights & Analytical Findings

* **The DevTools Churn Crisis:** The initial Python exploration revealed that the **DevTools** industry sector suffers from a catastrophic **77% account-level churn rate**, making it the highest categorical risk in the company's portfolio.
* **Granular Financial Impact:** Evaluating the pipeline at a subscription-level inside Cognos revealed that **Immediate Monthly Contract Risk** is highly concentrated. Specifically, active monthly subscriptions with active downgrades or disabled auto-renewals account for exactly **$221,605.00** in vulnerable Monthly Recurring Revenue (MRR).
* **Lifecycle Renewal Traps:** The tenure distribution model shows distinct contract cancellations clustering tightly around **20-24 months** and **36-40 months**, proving that clients systematically churn precisely when their multi-year enterprise agreements expire.
* **Machine Learning Predictive Insights (Logistic Regression):** 
  * The trained predictive model achieved a **ROC-AUC score of 0.6503**, providing statistical validation for churn indicators.
  * **Geographic Risk:** Machine learning feature coefficients extracted from the model revealed that geographic location is a massive churn driver, with **US and UK accounts** exhibiting the highest positive coefficients (>1.1) linked to contract cancellations.
  * **DevTools Validation:** The model mathematically validated our earlier EDA, mapping a strong positive coefficient (~0.72) directly to the **DevTools** sector, proving it to be an isolated operational risk independent of account size.

---

## 🚀 4. Strategic Recommendations & Churn Solutions

### 1. Short-Term Defensive Action: Target Top Monthly Risks
* **CSM Intervention Queue:** Establish an automated workflow utilizing the Cognos *Action Table*. Customer Success Teams must proactively contact the highest-value monthly accounts (e.g., *Company_28* generating $27,064 MRR) within 30 days of a `downgrade_flag` triggering.
* **Incentivized Contract Migration:** Offer targeted 15% discount incentives for accounts in the "High Risk" monthly cohort to migrate into predictable **annual contracts**, effectively locking in retention.

### 2. Long-Term Structural Action: Overhaul DevTools Product-Market Fit
* **Usage & Product Audit:** Since 77% of DevTools clients churn, Product Management must audit features specifically used by technical teams to identify bugs, UX friction, or missing developer-centric tools.
* **Tailored Onboarding:** Revamp the customer onboarding sequence for technical accounts, introducing dedicated engineering support during the critical first 3 months (`tenure_months <= 3`) to ensure early adoption.

---

## 🖥️ 5. Executive Action Dashboard Preview

Below is the finalized enterprise-grade Executive Dashboard built in IBM Cognos Analytics, highlighting the core metric card ($221,605.00 MRR at Risk), the DevTools industry alert, and the tactical Action Table:

![Executive Dashboard]
## 📊 Interactive Dashboard

You can explore the fully interactive IBM Cognos dashboard and test the filters live by clicking the link below:

👉 **[Launch Interactive Cognos Dashboard] https://us1.ca.analytics.ibm.com/bi/?perspective=dashboard&pathRef=.public_folders%2FSaaS%2BProject%2FSaaS%2BProject&action=view&mode=dashboard&subView=model0000019ef3e3dc16_00000002&nav_filter=true
**

*Note: For the best user experience, it is recommended to view the dashboard on a desktop screen.*
---
*Developed as part of a professional data analytics portfolio.*