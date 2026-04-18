# 📊 Customer Demographics & Lifetime Value Analysis

## 🎯 Project Objective
The goal of this project was to build an end-to-end data pipeline to analyze customer demographics and identify "VIP" high-value customers based on lifetime purchase history. 

## 🛠️ Tools Used
* **Database Management:** MySQL (ETL, Relational Database Design)
* **Query Language:** SQL (Joins, Aggregations, Data Type Casting)
* **Data Visualization:** Tableau Public

## 🗄️ The Process
1. **ETL (Extract, Transform, Load):** Imported raw customer demographic and transactional CSV data into a normalized MySQL relational database.
2. **Data Cleaning & Transformation:** Utilized SQL to handle date formatting discrepancies and ensure proper data typing for analysis.
3. **Data Analysis:** Wrote complex queries using `INNER JOIN`s, `GROUP BY`, and `HAVING` clauses to merge tables, calculate total lifetime spend per customer, and filter for top performers.
4. **Visualization:** Exported the aggregated data to Tableau to build an interactive dashboard highlighting geographic distribution and VIP spending ranks.

## 📈 Dashboard Preview
![Dashboard Preview](Tableau_Dashboard_Preview.png)
*(Link to interactive dashboard: (https://public.tableau.com/app/profile/taiwo.adigun/viz/Customer_Analysis_Dashboard_17764182089390/Dashboard1)

## 💡 Key Insights & Data Limitations
* The top-spending customer in the database is **Michael Davis** with a total lifetime spend of **$350.50**, closely followed by **Jamie Salinas** at **$350.00**.
* **Note on Geographic Data:** Because this project utilizes a synthetic practice dataset to protect privacy, the geographic distribution is uniformly flat ($N=1$ for all 200 cities, such as Aaronmouth and Costaberg). The dashboard successfully plots these locations, but real-world demographic clustering is not reflected in this specific dataset.
