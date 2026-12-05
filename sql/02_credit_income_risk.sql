SELECT
    CASE
        WHEN CREDIT_INCOME_RATIO < 1 THEN '1. Below 1x'
        WHEN CREDIT_INCOME_RATIO < 2 THEN '2. 1x-2x'
        WHEN CREDIT_INCOME_RATIO < 3 THEN '3. 2x-3x'
        WHEN CREDIT_INCOME_RATIO < 5 THEN '4. 3x-5x'
        ELSE '5. 5x+'
    END AS credit_income_group,

    COUNT(*) AS total_applications,

    SUM(TARGET) AS repayment_difficulties,

    ROUND(AVG(TARGET) * 100, 2) AS difficulty_rate_pct,

    ROUND(AVG(CREDIT_INCOME_RATIO), 2) AS avg_credit_income_ratio,

    ROUND(AVG(AMT_CREDIT), 2) AS avg_credit_amount

FROM loan_applications
WHERE CREDIT_INCOME_RATIO IS NOT NULL
  AND CREDIT_INCOME_RATIO >= 0

GROUP BY credit_income_group
ORDER BY credit_income_group;