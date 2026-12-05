SELECT
    CASE
        WHEN AGE_YEARS < 30 THEN '1. Under 30'
        WHEN AGE_YEARS < 40 THEN '2. 30-39'
        WHEN AGE_YEARS < 50 THEN '3. 40-49'
        WHEN AGE_YEARS < 60 THEN '4. 50-59'
        ELSE '5. 60+'
    END AS age_group,

    COUNT(*) AS total_applications,

    SUM(TARGET) AS repayment_difficulties,

    ROUND(AVG(TARGET) * 100, 2) AS difficulty_rate_pct,

    ROUND(AVG(AMT_INCOME_TOTAL), 2) AS avg_income,

    ROUND(AVG(AMT_CREDIT), 2) AS avg_credit_amount

FROM loan_applications

WHERE AGE_YEARS BETWEEN 18 AND 100

GROUP BY age_group
ORDER BY age_group;