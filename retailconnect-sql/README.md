# RetailConnect — Online Retail Sales & Customer Analytics

**Author:** Stanley Ucheoma · ARU Peterborough

## Project overview
End-to-end SQL analytics project: relational database design, development, validation and business analysis for a fictional UK online retailer.

## Business problem
RetailConnect kept its data in separate spreadsheets, causing duplicated records and no reliable view of sales, customers or profit. A structured relational database was needed to improve data integrity and support decisions.

## Tools used
draw.io · SQLite · DB Browser for SQLite · SQL · GitHub · GitHub Pages

## Project workflow
1. Requirements and entity identification
2. ERD design and normalisation (1NF–3NF)
3. Database creation with keys and constraints
4. Data population (153 fictional records)
5. Data validation and constraint testing
6. 18 business queries + 3 advanced queries (CTEs, window functions)
7. Insights and recommendations

## Entity Relationship Diagram
![RetailConnect ERD](ERD/RetailConnect_ERD.png)

## Database structure
![Database Structure](screenshots/02_Database_Structure.png)

## Dataset overview
| Table | Records |
|---|---:|
| Customer | 20 |
| Category | 5 |
| Product | 20 |
| Orders | 30 |
| OrderItem | 50 |
| Payment | 28 |
| **Total** | **153** |

## Key performance indicators
| KPI | Result |
|---|---:|
| Registered customers | 20 |
| Total orders | 30 |
| Completed orders | 26 (86.67%) |
| Cancellation rate | 6.67% |
| Total revenue | £14,380.00 |
| Average order value | £553.08 |
| Gross profit | £5,369.00 (37.3% margin) |

## SQL analysis (selected)
### Total revenue
![Total revenue](screenshots/13_Total_Revenue.png)
### Best-selling products by quantity
![Best-selling products](screenshots/17_Best_Selling_Products.png)
### Revenue by category
![Revenue by category](screenshots/19_Revenue_By_Category.png)
### Top five spending customers
![Top spending customers](screenshots/20_Top_Spending_Customers.png)
### Revenue by city
![Revenue by city](screenshots/21_Revenue_By_City.png)
### Monthly revenue trends
![Monthly revenue](screenshots/22_Monthly_Revenue_Trend.png)
### Category profitability
![Category profitability](screenshots/28_Category_Profitability.png)

All 33 evidence images are in [`screenshots/`](screenshots/).

## Key insights
- 26 of 30 orders completed (86.67%); 2 cancelled, 2 pending.
- Electronics generates £9,400 (65.37% of revenue) but has the lowest margin (32.34%).
- Accessories (53.49%) and Clothing (52.04%) have the highest margins.
- Keyboards sell the most units (23); laptops earn the most revenue (£5,100).
- London produces £9,405 (65% of revenue).
- The top 5 customers account for £9,680 (67% of revenue); 9 customers are repeat buyers.
- 2 registered customers never ordered; Smart TV, Printer and Laptop Bag have never sold.
- 7 products have under 10 units in stock; Tablet and Desk sell and need restocking.

## Business recommendations
- Bundle high-margin accessories with electronics.
- Introduce a loyalty/VIP programme for repeat and top customers.
- Offer first-purchase incentives to registered non-buyers.
- Restock Tablet and Desk; review pricing and visibility of unsold products.
- Record cancellation reasons.
- Run targeted marketing outside London.
- Monitor revenue monthly with a Power BI dashboard.

## Skills demonstrated
Relational modelling, ERD, primary/foreign keys, normalisation, constraints, joins, aggregation, HAVING, subqueries, date functions, CASE WHEN, COALESCE, CTEs, window functions (SUM OVER, LAG), segmentation, revenue and profit analysis, technical documentation.

## Project resources
- [SQLite database](database/RetailConnect.db)
- [Editable ERD](ERD/RetailConnect_ERD.drawio)
- [Creation script](SQL/01_Create_Tables.sql)
- [Population script](SQL/02_Insert_Records.sql)
- [Validation script](SQL/03_Data_Validation.sql)
- [Analysis queries](SQL/04_Business_Analysis.sql)

## Conclusion
This project shows how a normalised relational database and SQL can turn scattered retail data into reliable KPIs, insights and actions.

## Data disclaimer
All data are fictional and created for educational purposes.
