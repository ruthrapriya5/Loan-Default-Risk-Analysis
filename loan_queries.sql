CREATE DATABASE loan_project;
use loan_project;
SELECT COUNT(*) AS total_loans FROM loan_cleaned;

# Finding Overall default rate

SELECT COUNT(*) AS total_loans,
       SUM(loan_status) AS defaults,
       ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM loan_cleaned;

# Finding Grade-wise default and interest

SELECT loan_grade,
       COUNT(*) AS loans,
       ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct,
       ROUND(AVG(loan_int_rate), 2) AS avg_interest
FROM loan_cleaned
GROUP BY loan_grade
ORDER BY loan_grade;

# Finding Home ownership-wise default rate

SELECT person_home_ownership,
       COUNT(*) AS loans,
       ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM loan_cleaned
GROUP BY person_home_ownership
ORDER BY default_rate_pct DESC;

# Finding Loan-Purpose wise default rate

SELECT loan_intent,
       COUNT(*) AS loans,
       ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM loan_cleaned
GROUP BY loan_intent
ORDER BY default_rate_pct DESC;

# Finding Previous default-wise

SELECT cb_person_default_on_file,
       COUNT(*) AS loans,
       ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM loan_cleaned
GROUP BY cb_person_default_on_file;

# Finding Loan % of income groups

SELECT CASE
         WHEN loan_percent_income <= 0.10 THEN '0-10%'
         WHEN loan_percent_income <= 0.20 THEN '10-20%'
         WHEN loan_percent_income <= 0.30 THEN '20-30%'
         ELSE '30%+'
       END AS income_group,
       COUNT(*) AS loans,
       ROUND(AVG(loan_status) * 100, 2) AS default_rate_pct
FROM loan_cleaned
GROUP BY income_group
ORDER BY default_rate_pct