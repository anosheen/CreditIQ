# CreditIQ — Credit Risk Modeling & Portfolio Analysis

## 1. Executive Summary

CreditIQ is an end-to-end credit risk analytics project examining repayment difficulties using the Home Credit Default Risk dataset. The project combines data exploration, feature engineering, SQL-based portfolio analysis, machine learning, and Tableau dashboards.

The objective was to identify patterns associated with repayment difficulties, evaluate predictive models, and investigate how risk scores could support portfolio monitoring.

The dataset contains **307,511 loan applications**, of which **8.07%** were associated with repayment difficulties.

Two classification models were evaluated: Logistic Regression and Random Forest. **Random Forest achieved the stronger overall performance**, with a ROC-AUC of 0.7450 and average precision of 0.2245.

Risk segmentation also showed that the highest-scoring risk decile had a substantially higher observed repayment-difficulty rate than the lowest-scoring decile.

## 2. Project Objectives

The analysis focused on four questions:

1. How common are repayment difficulties across the application portfolio?
2. How do repayment-difficulty rates vary with income, requested credit, payment burden, and applicant characteristics?
3. Can machine learning models distinguish applications with higher and lower repayment risk?
4. Which variables contribute most to the model's predictive performance?

## 3. Data Preparation and Methodology

The project used the Home Credit Default Risk application dataset.

Data preparation included:

- Investigating missing values, duplicate identifiers, and unusual financial records.
- Identifying and handling the special `DAYS_EMPLOYED` value of 365243.
- Creating interpretable features such as employment duration and credit-to-income ratios.
- Preserving missing values for model-specific preprocessing.
- Creating a SQLite database for SQL portfolio analysis.

For predictive modeling, the data was divided into **80% training and 20% testing**, with stratification to preserve the repayment-outcome distribution.

Numerical features were imputed and standardized, while categorical variables were imputed and one-hot encoded. These preprocessing operations were fitted through model pipelines to limit data leakage.

The models were evaluated using ROC-AUC, average precision, classification metrics, and Brier scores.

## 4. Machine Learning Results

| Evaluation Metric | Logistic Regression | Random Forest |
|---|---:|---:|
| ROC-AUC | 0.7371 | **0.7450** |
| Average Precision | 0.2192 | **0.2245** |
| Brier Score | 0.2069 | **0.1842** |

Random Forest achieved the higher ROC-AUC, indicating slightly stronger separation between applications with and without recorded repayment difficulties.

Its higher average precision also suggests a modest improvement in identifying the minority repayment-difficulty class across precision-recall thresholds.

Random Forest had the lower Brier score, indicating better probability prediction performance under this metric. However, this does not by itself establish that the probabilities are sufficiently calibrated for lending decisions.

**Key finding:** Random Forest was the stronger-performing model in this comparison, although both models showed moderate rather than exceptional predictive discrimination.

## 5. Risk Segmentation

Applications in the test dataset were divided into ten groups based on predicted repayment-difficulty scores.

| Risk Segment | Observed Repayment-Difficulty Rate |
|---|---:|
| Lowest-risk decile | 1.45% |
| Overall test population | 8.07% |
| Highest-risk decile | 25.57% |

The highest-risk decile experienced approximately **17.6 times** the repayment-difficulty rate of the lowest-risk decile.

This suggests that the model can identify groups of applications with substantially different observed outcomes.

Such segmentation could inform portfolio-level monitoring and further risk investigation, subject to additional validation.

## 6. Feature Importance

Permutation importance was used to measure how much model ROC-AUC decreased when individual features were shuffled.

| Feature | Mean Decrease in ROC-AUC |
|---|---:|
| EXT_SOURCE_2 | 0.0604 |
| EXT_SOURCE_3 | 0.0572 |
| EXT_SOURCE_1 | 0.0147 |
| CREDIT_ANNUITY_RATIO | 0.0107 |
| EMPLOYMENT_YEARS | 0.0088 |

The three external-source variables were the strongest predictors under this evaluation.

`CREDIT_ANNUITY_RATIO` and `EMPLOYMENT_YEARS` also contributed predictive information.

These results indicate which variables the selected model relies on most heavily. They do not establish causal relationships, and correlated predictors can affect permutation importance estimates.

## 7. Business Implications

**Risk-based portfolio monitoring:** Predicted risk deciles could help analysts identify groups requiring closer monitoring or additional investigation.

**Model comparison:** Random Forest provided modest improvements over Logistic Regression. Whether the added model complexity is justified would depend on operational requirements, explainability, stability, and validation results.

**Financial indicators:** Credit and payment-related ratios offer interpretable ways to investigate repayment burden, although the available data does not establish applicants' complete debt obligations.

**Model governance:** Predictive performance should be evaluated alongside calibration, fairness, reliability, and the consequences of classification errors.

## 8. Recommendations

1. **Conduct further model validation.** Use repeated cross-validation or another independent validation dataset to examine stability.
2. **Evaluate probability calibration.** Investigate whether predicted risk scores accurately represent observed repayment frequencies before using them as estimated probabilities.
3. **Assess threshold tradeoffs.** Compare false positives and false negatives under different classification thresholds and clearly defined business costs.
4. **Investigate fairness and proxy variables.** Evaluate whether model outcomes differ across relevant applicant groups and examine potentially sensitive predictors.
5. **Validate operational usefulness.** Test whether risk segmentation remains reliable on future applications before considering any production use.

## 9. Limitations

This project uses historical application data and does not establish how the models would perform on future lending portfolios.

Model comparison and feature-importance analysis were conducted using a single held-out test split. Selecting the stronger model based on that same split introduces potential model-selection optimism.

Balanced class weighting may also affect probability calibration.

Some predictor definitions, including the external-source variables, have limited interpretability. Correlated financial indicators may complicate individual feature-importance estimates.

The available dataset does not contain all information necessary to assess lending profitability, comprehensive affordability, or operational decision costs.

**The results support exploratory credit risk analysis, not automated lending approval or rejection.**

## 10. Conclusion

CreditIQ demonstrates an end-to-end approach to credit risk analytics, combining data preparation, SQL analysis, supervised machine learning, model evaluation, and business visualization.

Random Forest achieved the strongest reported predictive performance, while risk-decile analysis revealed substantial differences in observed repayment outcomes between lower- and higher-scoring applications.

The project illustrates how analytical methods can help characterize portfolio risk and support further investigation, while emphasizing the need for responsible validation before operational deployment.