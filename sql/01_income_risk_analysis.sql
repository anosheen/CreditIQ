SELECT
    CASE
        WHEN AMT_INCOME_TOTAL < 100000 THEN '1. Below 100K'
        WHEN AMT_INCOME_TOTAL < 200000 THEN '2. 100K-200K'
        WHEN AMT_INCOME_TOTAL < 300000 THEN '3. 200K-300K'
        WHEN AMT_INCOME_TOTAL < 500000 THEN '4. 300K-500K'
        ELSE '5. 500K+'
    END AS income_group,

    COUNT(*) AS total_applications,

    SUM(TARGET) AS repayment_difficulties,

    ROUND(AVG(TARGET) * 100, 2) AS difficulty_rate_pct,

    ROUND(AVG(AMT_CREDIT), 2) AS avg_credit_amount

FROM loan_applications
WHERE AMT_INCOME_TOTAL > 0
GROUP BY income_group
ORDER BY income_group;