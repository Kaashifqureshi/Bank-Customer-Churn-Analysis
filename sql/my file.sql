USE bank_churn;

-- Query 1
SELECT country, COUNT(*) AS total_customers
FROM customers
GROUP BY country;

-- Query 2
SELECT COUNT(*) AS churned_customers
FROM customers
WHERE churn = 1;

-- Query 3
SELECT COUNT(*) AS retained_customers
FROM customers
WHERE churn = 0;

-- Query 4
SELECT
ROUND(
SUM(churn) * 100.0 / COUNT(*), 2
) AS churn_rate
FROM customers;

-- Query 5
SELECT
    country,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY country
ORDER BY churn_rate DESC;

-- Query 6
SELECT
    gender,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn) * 100.0 / COUNT(*), 2) AS churn_rate
FROM customers
GROUP BY gender
ORDER BY churn_rate DESC;

-- Query 7
SELECT
    churn,
    ROUND(AVG(age), 2) AS average_age
FROM customers
GROUP BY churn;

-- Query 8
SELECT
    churn,
    ROUND(AVG(balance), 2) AS average_balance
FROM customers
GROUP BY churn;

-- Query 9
SELECT
    churn,
    ROUND(AVG(estimated_salary),2) AS average_salary
FROM customers
GROUP BY churn;

-- Query 10
SELECT
    active_member,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn)*100.0/COUNT(*),2) AS churn_rate
FROM customers
GROUP BY active_member;

-- Query 11
SELECT
    credit_card,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn)*100.0/COUNT(*),2) AS churn_rate
FROM customers
GROUP BY credit_card;

-- Query 12
SELECT
    products_number,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn)*100.0/COUNT(*),2) AS churn_rate
FROM customers
GROUP BY products_number
ORDER BY products_number;
-- Query 13
SELECT
    churn,
    ROUND(AVG(credit_score),2) AS average_credit_score
FROM customers
GROUP BY churn;

-- Query 14
SELECT
    churn,
    ROUND(AVG(tenure),2) AS average_tenure
FROM customers
GROUP BY churn;

-- Query 15
SELECT
    age,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn) * 100.0 / COUNT(*),2) AS churn_rate
FROM customers
GROUP BY age
ORDER BY age;

-- Query 16
SELECT
CASE
    WHEN credit_score < 500 THEN 'Poor'
    WHEN credit_score BETWEEN 500 AND 649 THEN 'Average'
    WHEN credit_score BETWEEN 650 AND 749 THEN 'Good'
    ELSE 'Excellent'
END AS credit_category,

COUNT(*) AS total_customers,
SUM(churn) AS churned_customers,
ROUND(SUM(churn)*100.0/COUNT(*),2) AS churn_rate

FROM customers

GROUP BY credit_category;

-- Query 17
SELECT
    tenure,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn)*100.0/COUNT(*),2) AS churn_rate
FROM customers
GROUP BY tenure
ORDER BY tenure;

-- Query 18
SELECT *
FROM customers
ORDER BY balance DESC
LIMIT 10;

-- Query 19
SELECT *
FROM customers
ORDER BY age DESC
LIMIT 10;

-- Query 20
SELECT *
FROM customers
ORDER BY estimated_salary DESC
LIMIT 10;

-- Average Age by Country Investigation Query 1
SELECT
    country,
    ROUND(AVG(age),2) AS avg_age
FROM customers
GROUP BY country;

-- Average Credit Score by Country Investigation Query 2
SELECT
    country,
    ROUND(AVG(credit_score),2) AS avg_credit_score
FROM customers
GROUP BY country;

-- Average Balance by Country Investigation Query 3
SELECT
    country,
    ROUND(AVG(balance),2) AS avg_balance
FROM customers
GROUP BY country;

-- Active Member Percentage by Country Investigation Query 4
SELECT
    country,
    ROUND(AVG(active_member)*100,2) AS active_member_percentage
FROM customers
GROUP BY country;

-- Customer Distribution by Country and Gender Investigation Query 5
SELECT
    country,
    gender,
    COUNT(*) AS customers
FROM customers
GROUP BY country, gender;

-- Churn by Number of Products Investigation Query 6
SELECT
    products_number,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn) * 100.0 / COUNT(*),2) AS churn_rate
FROM customers
GROUP BY products_number
ORDER BY products_number;

-- Churn by Age Group Investigation Query 7
SELECT
CASE
    WHEN age < 30 THEN 'Under 30'
    WHEN age BETWEEN 30 AND 39 THEN '30-39'
    WHEN age BETWEEN 40 AND 49 THEN '40-49'
    ELSE '50+'
END AS age_group,

COUNT(*) AS total_customers,
SUM(churn) AS churned_customers,
ROUND(SUM(churn) * 100.0 / COUNT(*),2) AS churn_rate

FROM customers

GROUP BY age_group;

-- Churn by Balance Category Investigation Query 8
SELECT
CASE
    WHEN balance = 0 THEN 'Zero Balance'
    WHEN balance < 50000 THEN 'Below 50K'
    WHEN balance < 100000 THEN '50K-100K'
    ELSE 'Above 100K'
END AS balance_group,

COUNT(*) AS total_customers,
SUM(churn) AS churned_customers,
ROUND(SUM(churn) * 100.0 / COUNT(*),2) AS churn_rate

FROM customers

GROUP BY balance_group;

-- Active vs Inactive Members by Country Investigation Query 9
SELECT
    country,
    active_member,
    COUNT(*) AS customers
FROM customers
GROUP BY country, active_member
ORDER BY country;

-- Churn by Country and Gender Investigation Query 10
SELECT
    country,
    gender,
    SUM(churn) AS churned_customers,
    COUNT(*) AS total_customers,
    ROUND(SUM(churn) * 100.0 / COUNT(*),2) AS churn_rate
FROM customers
GROUP BY country, gender
ORDER BY country, gender;

-- High-Risk Customers Investigation Query 11
SELECT *
FROM customers
WHERE churn = 1
ORDER BY balance DESC
LIMIT 20;

-- Active Customers Who Still Churned Investigation Query 12
SELECT *
FROM customers
WHERE active_member = 1
AND churn = 1;

-- Inactive Customers Who Stayed Investigation Query 13
SELECT *
FROM customers
WHERE active_member = 0
AND churn = 0;

-- Customers With Excellent Credit Score Who Churned Investigation Query 14
SELECT *
FROM customers
WHERE credit_score >= 750
AND churn = 1
ORDER BY credit_score DESC;

-- Customers With Low Credit Score Who Stayed Investigation Query 15
SELECT *
FROM customers
WHERE credit_score < 500
AND churn = 0
ORDER BY credit_score;

-- Customers With Zero Balance Investigation Query 16
SELECT *
FROM customers
WHERE balance = 0;

-- Customers With More Than Two Products Investigation Query 17
SELECT *
FROM customers
WHERE products_number > 2
ORDER BY products_number DESC;

-- High Salary Customers Investigation Query 18
SELECT *
FROM customers
WHERE estimated_salary > 150000
ORDER BY estimated_salary DESC;

-- Customers Older Than 60 Investigation Query 19
SELECT *
FROM customers
WHERE age > 60
ORDER BY age DESC;

-- Long-Term Customers Investigation Query 20
SELECT *
FROM customers
WHERE tenure >= 8
ORDER BY tenure DESC;

-- Churned Customers Older Than 50 Investigation Query 21
SELECT *
FROM customers
WHERE age > 50
AND churn = 1
ORDER BY age DESC;

-- High Balance Customers Who Stayed Investigation Query 22
SELECT *
FROM customers
WHERE balance > 100000
AND churn = 0
ORDER BY balance DESC;

-- Customers Without Credit Card Who Churned Investigation Query 23
SELECT *
FROM customers
WHERE credit_card = 0
AND churn = 1;

-- Female Customers From Germany Investigation Query 24
SELECT *
FROM customers
WHERE country = 'Germany'
AND gender = 'Female';

-- Male Customers From France Investigation Query 25
SELECT *
FROM customers
WHERE country = 'France'
AND gender = 'Male';

-- High Churn Age Groups(HAVING)Investigation Query 26
SELECT
    age,
    COUNT(*) AS total_customers,
    SUM(churn) AS churned_customers,
    ROUND(SUM(churn) * 100.0 / COUNT(*),2) AS churn_rate
FROM customers
GROUP BY age
HAVING COUNT(*) >= 50
ORDER BY churn_rate DESC;

-- Customer Risk Category(CASE)Investigation Query 27
SELECT
    customer_id,
    age,
    balance,
    credit_score,
    churn,

    CASE
        WHEN credit_score < 500 THEN 'High Risk'
        WHEN credit_score BETWEEN 500 AND 650 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_category

FROM customers;

-- Average Balance Above Overall Average(Subquery)Investigation Query 28
SELECT *
FROM customers
WHERE balance >
(
    SELECT AVG(balance)
    FROM customers
);

-- Customers Older Than Average Age(Subquery)Investigation Query 29
SELECT *
FROM customers
WHERE age >
(
    SELECT AVG(age)
    FROM customers
);

-- Customers With Highest Balance In Each Country Investigation Query 30
SELECT *
FROM customers c
WHERE balance =
(
    SELECT MAX(balance)
    FROM customers
    WHERE country = c.country
);

-- Customer Ranking By Balance(Window Function)Investigation Query 31
SELECT
    customer_id,
    country,
    balance,

RANK() OVER
(
ORDER BY balance DESC
) AS balance_rank

FROM customers;

-- Customer Ranking By Balance(Window Function)Investigation Query 31
SELECT
    customer_id,
    country,
    balance,

RANK() OVER
(
ORDER BY balance DESC
) AS balance_rank

FROM customers;

-- Top 5 Highest Balance Customers(Window Function)Investigation Query 32
SELECT *
FROM
(
SELECT
customer_id,
country,
balance,

ROW_NUMBER() OVER
(
ORDER BY balance DESC
) AS row_num

FROM customers
) ranked

WHERE row_num <=5;

-- Country Wise Average Balance(CTE)Investigation Query 33
WITH country_balance AS
(
SELECT
country,
AVG(balance) AS avg_balance
FROM customers
GROUP BY country
)

SELECT *
FROM country_balance
ORDER BY avg_balance DESC;

-- Customers Above Country Average Balance(CTE)Investigation Query 34
WITH country_avg AS
(
SELECT
country,
AVG(balance) avg_balance
FROM customers
GROUP BY country
)

SELECT
c.customer_id,
c.country,
c.balance

FROM customers c
JOIN country_avg ca

ON c.country = ca.country

WHERE c.balance > ca.avg_balance;

-- Final Business Summary Investigation Query 35
SELECT
country,
COUNT(*) AS total_customers,
SUM(churn) AS churned_customers,
ROUND(AVG(age),2) AS avg_age,
ROUND(AVG(balance),2) AS avg_balance,
ROUND(AVG(credit_score),2) AS avg_credit_score,
ROUND(SUM(churn)*100.0/COUNT(*),2) AS churn_rate
FROM customers
GROUP BY country
ORDER BY churn_rate DESC;