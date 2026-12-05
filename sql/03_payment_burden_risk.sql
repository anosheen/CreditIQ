SELECT
    CASE
        WHEN ANNUITY_INCOME_RATIO < 0.10 THEN '1. Below 10%'
        WHEN ANNUITY_INCOME_RATIO < 0.20 THEN '2. 10%-20%'
        WHEN ANNUITY_INCOME_RATIO < 0.30 THEN '3. 20%-30%'
        WHEN ANNUITY_INCOME_RATIO < 0.40 THEN '4. 30%-40%'
        ELSE '5. 40%+'
    END AS payment_burden_group,

    COUNT(*) AS total_applications,

    SUM(TARGET) AS repayment_difficulties,

    ROUND(AVG(TARGET) * 100, 2) AS difficulty_rate_pct,

    ROUND(AVG(ANNUITY_INCOME_RATIO) * 100, 2) AS avg_payment_burden_pct,

    ROUND(AVG(AMT_CREDIT), 2) AS avg_credit_amount

FROM loan_applications
WHERE ANNUITY_INCOME_RATIO IS NOT NULL
  AND ANNUITY_INCOME_RATIO >= 0

GROUP BY payment_burden_group
ORDER BY payment_burden_group;