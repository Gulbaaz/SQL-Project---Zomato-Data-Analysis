# 🍽️ SQL Project - Zomato Customer & Sales Data Analysis  

### 🧠 Project Overview  
This project focuses on analyzing **Zomato’s customer purchase and membership data** using SQL.  
The dataset consists of four key tables — `users`, `sales`, `product`, and `goldusers_signup`.  
Through multiple real-world business problems, this project explores customer purchase patterns, loyalty membership behavior, and product popularity.  

---

### 📂 Repository Structure 
SQL-Project---Zomato
│
├── 01_Data/
│ └── zomato_dataset.sql # SQL script to create and populate all tables
│
├── 02_SQL_Queries/
│ └── zomato_queries.sql # All analytical SQL questions with solutions
│
├── 03_Outputs/
│ └── results_summary.txt # Summary of findings and insights
│
└── README.md # Project documentation

---

### 📊 Problem Statements  
1. What is the total amount each customer spent on Zomato?  
2. How many days has each customer visited Zomato?  
3. What was the first product purchased by each customer?  
4. What is the most purchased item on the menu and how many times was it purchased by all customers?  
5. Which item was the most popular for each customer?  
6. Which item was purchased first by the customer after they became a member?  
7. Which item was purchased just before the customer became a member?  
8. What is the total orders and amount spent for each member before they became a member?  
9. Calculate total Zomato points collected by each customer (based on price-to-points ratio for each product).  
10. Rank all the transactions for all customers.  
11. Rank all the transactions for each member whenever they are a Zomato Gold member — non-gold transactions marked as “NA”.  

---

### 🧩 SQL Concepts Used  
- **Joins (INNER, LEFT, RIGHT)**  
- **Aggregate Functions** (`SUM`, `COUNT`, `AVG`)  
- **Window Functions** (`RANK()`, `ROW_NUMBER()`, `DENSE_RANK()`)  
- **CTEs & Subqueries**  
- **CASE Statements**  
- **Date Functions** (`DATEDIFF()`, `YEAR()`, `MONTH()`, etc.)  
- **Conditional Logic for Membership Analysis**  

---

### 📊 Insights Summary  
- Product **p2** emerged as the most purchased and highest revenue-generating item.  
- Customers who signed up for **Zomato Gold** showed a noticeable change in purchase frequency post-membership.  
- Product **p1** and **p3** were mostly purchased by long-term non-gold customers.  
- Loyalty membership correlation suggests early users tend to convert into gold members.  
- Average spending per visit was consistent across users, showing stable purchasing behavior.  
- The dataset demonstrates how SQL can be used for customer segmentation and retention analysis.  

---

### ⚙️ Tools & Technologies  
- **Database:** MySQL  
- **Language:** SQL  
- **IDE:** MySQL Workbench / VS Code  
- **Version Control:** Git & GitHub  

---

### 🚀 How to Run the Project  
1. Clone this repository:  
   ```bash
   git clone https://github.com/Gulbaaz/SQL-Project---Zomato.git
2. Open MySQL Workbench (or any SQL IDE).
3. Run the script from 01_Data/zomato_dataset.sql to create and populate tables.
4. Execute the queries from 02_SQL_Queries/zomato_queries.sql.
5. Review insights in 03_Outputs/results_summary.txt.

---

### 🧑‍💻 Author
**Gulbaaz**  
DTU’22 | Data & Business Analyst | SQL, Power BI, Excel Projects on GitHub  
📫 [GitHub Profile](https://github.com/Gulbaaz)

