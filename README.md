# Stanley Ucheoma — Data Analytics Portfolio

Live site: https://stanleyucheoma4-del.github.io/portfolio/

## Projects

| Project | Tools | Status |
|---|---|---|
| [Loan Default Analysis](loan-default-analysis/) | Python, pandas, matplotlib, seaborn | Complete |
| [RetailConnect Sales & Customer Analytics](retailconnect-sql/) | SQL, SQLite, draw.io | Complete |

## Loan Default Analysis: key findings

- 2,000 borrower records cleaned (duplicates removed, missing values imputed, text standardised).
- 960 of 2,000 borrowers defaulted (48%).
- Default rate is 90.8% for borrowers with no credit history vs 37.5% for those with one.
- Total income and loan amount are almost uncorrelated (r ≈ 0.005).

## RetailConnect SQL: key findings

- £14,380 revenue, £5,369 gross profit (37.3% margin), average order value £553.08.
- Electronics brings 65% of revenue; accessories have the best margin (53.49%).
- 26 of 30 orders completed; cancellation rate 6.67%.

## Folder structure

```
portfolio.html                  portfolio homepage
index.html                      copy of portfolio.html (GitHub Pages opens this first)
assets/covers/                  project cover graphics
loan-default-analysis/
  index.html                    project write-up
  images/                       notebook screenshots
  data/raw/, data/cleaned/      CSV files
  notebooks/loan_analysis.ipynb Jupyter notebook
retailconnect-sql/
  index.html                    SQL project write-up
  database/RetailConnect.db     SQLite database
  ERD/                          draw.io file + PNG
  SQL/                          01–04 SQL scripts
  screenshots/                  query evidence images
```

## Data disclaimer

Datasets are educational and used for coursework only.
