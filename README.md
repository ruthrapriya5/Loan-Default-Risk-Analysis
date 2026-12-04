# Loan Default Risk Analysis

## Business Problem
Which borrowers are most likely to default on a loan, and what can a bank do to reduce credit risk?

## Dataset
Credit Risk Dataset (Kaggle): 32,407 loans after cleaning, 12 columns. This is a public practice dataset, not real bank data.

## Tools
Python (Pandas, Matplotlib), SQL

## What I Did
- Cleaned the data: removed duplicates, filled missing values with the median, and removed unrealistic ages and employment lengths
- Answered 6 business questions in Python and again in SQL, and the results matched
- Created charts to show default rates across key borrower groups

## Key Findings
- Overall default rate: 21.87% (7,088 of 32,407 loans)
- Loan grade is the strongest factor: default rises from 9.96% in grade A to 59.05% in grade D and 98.44% in grade G. Grade G has only 64 loans, so read it with caution.
- Loans above 30% of income default 70.43% of the time, compared with 11.76% for loans under 10% of income
- Renters default 31.61% of the time vs 7.49% for home owners
- Borrowers with a previous default defaulted 37.86% vs 18.44% for others
- Debt consolidation (28.68%) and medical (26.77%) loans are the riskiest purposes
- Interest rises from 7.67% (grade A) to 19.53% (grade G), but default rises much faster, so higher interest alone does not cover the risk in low grades

## Recommendations
- Apply stricter approval and lower limits for grade D and below
- Cap the loan amount at about 30% of income
- Add extra verification for renters and previous defaulters
- Monitor debt consolidation and medical loans closely

## Limitations
- Practice dataset, so real-world default rates will differ
- The data shows the grade at loan time only, so changes over time cannot be studied
- Results show association, not proof of cause

## Files
- Credit-risk.ipynb: Python analysis
- loan_queries.sql: SQL queries
- loan_cleaned.csv: Cleaned dataset
- credit_risk_dataset.csv: Original dataset
- default_charts.png: Python charts
