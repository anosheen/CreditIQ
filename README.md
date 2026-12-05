
# CreditIQ — Credit Risk Modeling & Portfolio Analysis

An end-to-end credit risk analytics project using Python, SQL, machine learning, and Tableau to investigate repayment difficulties and evaluate predictive models.

## Project Overview

CreditIQ analyzes 307,511 historical loan applications from the Home Credit Default Risk dataset to identify repayment-risk patterns and evaluate models for predicting repayment difficulties.

The project combines exploratory data analysis, data cleaning, feature engineering, SQL portfolio analysis, predictive modeling, and interactive dashboards.

## Tools & Technologies

- **Python:** Pandas, NumPy, Matplotlib, Scikit-learn
- **SQL:** SQLite, DBeaver
- **Machine Learning:** Logistic Regression, Random Forest
- **Model Evaluation:** ROC-AUC, Average Precision, Brier Score, Permutation Importance
- **Visualization:** Tableau Public
- **Environment:** Jupyter Notebook

## Key Findings

- Analyzed **307,511 applications**, with an overall repayment-difficulty rate of **8.07%**.
- Random Forest achieved a **0.7450 ROC-AUC**, compared with **0.7371** for Logistic Regression.
- Random Forest also achieved higher average precision (**0.2245**) and a lower Brier score (**0.1842**).
- The highest predicted-risk decile had a **25.57%** observed repayment-difficulty rate, compared with **1.45%** in the lowest-risk decile.
- External-source variables were the strongest predictors according to permutation importance.

## Project Workflow

1. **Data Exploration:** Investigated repayment outcomes, missing values, financial characteristics, and unusual records.
2. **Data Cleaning:** Handled special employment values and engineered financial risk indicators.
3. **SQL Analysis:** Analyzed repayment difficulties across income, credit-to-income, annuity-to-income, and age groups.
4. **Predictive Modeling:** Trained Logistic Regression and Random Forest classifiers.
5. **Model Evaluation:** Compared ROC-AUC, average precision, calibration, risk deciles, and feature importance.
6. **Business Intelligence:** Developed two Tableau dashboards and documented findings.

## Tableau Dashboards

### Loan Portfolio Risk
Explore repayment outcomes and risk patterns across income groups, credit-to-income ratios, payment burden, and age groups.

[View Loan Portfolio Risk Dashboard](https://public.tableau.com/views/CreditIQCreditRiskPortfolioAnalytics/CreditIQLoanPortfolioRisk)

### Model Performance
Compare Logistic Regression and Random Forest using ROC-AUC, predicted risk deciles, ROC curves, and feature importance.

[View Model Performance Dashboard](https://public.tableau.com/views/CreditIQCreditRiskPortfolioAnalytics/CreditIQModelPerformance)


## Repository Structure

    CreditIQ/
    ├── notebooks/
    │   ├── 01_data_exploration.ipynb
    │   ├── 02_data_cleaning.ipynb
    │   ├── 03_sql_database.ipynb
    │   └── 04_credit_risk_modeling.ipynb
    ├── sql/
    ├── dashboards/
    │   └── CreditIQ.twb
    ├── reports/
    │   ├── business_insights_report.md
    │   └── model_results_summary.txt
    ├── data/
    │   ├── raw/
    │   └── processed/
    └── README.md

## Dataset

**Source:** [Home Credit Default Risk — Kaggle](https://www.kaggle.com/competitions/home-credit-default-risk/data)

The original dataset is not included in this repository. Download `application_train.csv` from Kaggle and place it in `data/raw/` to reproduce the analysis.

## Limitations

The models were evaluated on historical data using a single train/test split. Results require further validation, probability calibration, and fairness assessment before operational use.

This project is intended for exploratory credit risk analytics rather than real-world automated lending decisions.

## Business Report

See [CreditIQ Business Insights Report](reports/business_insights_report.md) for detailed findings and recommendations.
