SELECT * from bank_churn     #SELECT ENTIRE TABLE


SELECT 
    COUNT(*) AS total_customers,
    SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers,
    ROUND(SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_rate
FROM bank_churn;      # SHOW TOTAL CHURN PERCENTAGE



SELECT 
    Geography,
    total_customers,
    churned_customers,
    ROUND(churned_customers * 100.0 / total_customers, 2) AS churn_pct
FROM (
    SELECT 
        Geography,
        COUNT(*) AS total_customers,
        SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) AS churned_customers
    FROM bank_churn
    GROUP BY Geography
) t
ORDER BY churn_pct DESC;     #SHOW CHURN PERCENTAGE BY COUNTRY




SELECT 
    CASE 
        WHEN Age < 30 THEN 'Young'
        WHEN Age BETWEEN 30 AND 50 THEN 'Middle Age'
        ELSE 'Senior'
    END AS age_group,
    COUNT(*) AS total_customers,
    ROUND(SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_pct
FROM bank_churn
WHERE Geography = 'Germany'   #SHOW CHURN PERCENTAGE BY AGE GROUP



SELECT 
    CASE 
        WHEN Balance = 0 THEN 'Zero Balance'
        WHEN Balance < 50000 THEN 'Low Balance'
        ELSE 'High Balance'
    END AS balance_group,
    COUNT(*) AS total_customers,
    ROUND(SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_pct
FROM bank_churn
WHERE Geography = 'Germany'   # SHOW CHURN PERCENTAGE BY BALANCE



SELECT 
    IsActiveMember,
    COUNT(*) AS total_customers,
    ROUND(SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_pct
FROM bank_churn
WHERE Geography = 'Germany'
GROUP BY IsActiveMember;    #CHURN PERCENTAGE BY INACTIVITY


SELECT 
    NumOfProducts,
    COUNT(*) AS total_customers,
    ROUND(SUM(CASE WHEN Exited = 1 THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 2) AS churn_pct
FROM bank_churn
WHERE Geography = 'Germany'
GROUP BY NumOfProducts
HAVING TOTAL_CUSTOMERS > 200
ORDER BY churn_pct DESC;   # CHURN PERCENTAGE BY NO OF PRODUCTS IN USE





