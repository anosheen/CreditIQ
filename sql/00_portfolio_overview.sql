SELECT
    TARGET,
    COUNT(*) AS total_applications,
    ROUND(
        COUNT(*) * 100.0 /
        (SELECT COUNT(*) FROM loan_applications),
        2
    ) AS percentage
FROM loan_applications
GROUP BY TARGET
ORDER BY TARGET;