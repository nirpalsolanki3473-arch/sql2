# E-Commerce Customer, Sales & Employee Data Analysis | SQL Project

## 📌 Project Overview

This project focuses on analysing an e-commerce database using **MySQL** to explore customer information, order transactions, sales performance, and employee salary structures.

The main objective is to extract meaningful information from relational datasets using SQL queries and demonstrate practical data analysis skills.

The project uses three relational tables: Customers, Orders, and Employees. Different SQL techniques are applied to combine data, analyse business performance, rank transactions, and categorize employee salaries.

## 🎯 Project Objectives

- Analyse customer information and registration dates.
- Connect customer records with their order transactions.
- Identify customers with and without orders.
- Analyse sales amounts and compare orders against average sales.
- Extract useful information from dates.
- Perform text cleaning and string manipulation.
- Apply window functions to rank sales transactions.
- Categorize employees based on salary levels.

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **SQL Editor:** MySQL Workbench
- **Language:** SQL
- **Database:** Relational Database Management System (RDBMS)

## 📂 Database Structure

The project contains three main tables.

### 1. Customers2

Stores customer registration and personal information.

| Column | Description |
|---|---|
| customer_id | Unique customer identifier |
| firstname | Customer first name |
| lastname | Customer last name |
| email | Customer email address |
| registrationdate | Customer registration date |

**Total Records:** 10

### 2. Orders2

Stores customer order and transaction information.

| Column | Description |
|---|---|
| order_id | Unique order identifier |
| customer_id | Customer reference |
| order_date | Date of order |
| total_amount | Total order amount |

**Total Records:** 15

### 3. Employees2

Stores employee information and salary details.

| Column | Description |
|---|---|
| emp_id | Employee identifier |
| emp_name | Employee name |
| manager_id | Employee's manager reference |
| department | Employee department |
| salary | Employee salary |

**Total Records:** 10

## 📊 SQL Concepts Implemented

This project demonstrates the following SQL concepts:

### 1. Basic SQL Operations
- SELECT
- FROM
- WHERE
- UPDATE
- ALTER TABLE
- RENAME COLUMN

### 2. SQL Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL OUTER JOIN alternative using UNION

Used joins to combine customer and order information and identify matching and unmatched records.

### 3. Subqueries
- Subquery with AVG()
- Comparing order amounts against average order value.
- Identifying employees earning above the average salary.

### 4. Aggregate Functions
- SUM()
- AVG()

### 5. Date Functions
- YEAR()
- MONTH()
- DATEDIFF()
- CURDATE()
- DATE_FORMAT()

Used date functions to extract order years and months, calculate the number of days since an order, and change date display formats.

### 6. String Functions
- CONCAT()
- REPLACE()
- UPPER()
- LOWER()
- TRIM()

Used string functions to combine customer names, replace text, change letter cases, and remove unnecessary spaces.

### 7. Window Functions
- SUM() OVER()
- PARTITION BY
- RANK() OVER()
- ORDER BY inside window functions

Used window functions to calculate partition-based totals and rank orders according to their transaction amounts.

### 8. CASE Statements

Applied conditional logic to categorize:

**Order Amount Categories**
- 8,000 or above: 50%
- 3,000 to below 8,000: 20%
- Below 3,000: 5%

**Employee Salary Categories**
- 50,000 or above: High
- 40,000 to below 50,000: Medium
- Below 40,000: Low

## 💡 Business Questions Answered

This project explores the following business questions:

1. How can customer information be combined with order details?
2. Which customers have placed orders?
3. Which customers have not placed any orders?
4. Which orders have an amount greater than the average order value?
5. Which employees earn more than the average salary?
6. How can we extract the year and month from order dates?
7. How many days have passed since each order?
8. How can customer names be combined into a single column?
9. How can text be replaced, converted to uppercase or lowercase, and cleaned?
10. How can orders be ranked based on their total amounts?
11. How can order amounts be categorized using CASE statements?
12. How can employees be classified according to salary levels?

## 📈 Key Project Findings

Based on the provided sample dataset:

| Metric | Result |
|---|---:|
| Total Customers | 10 |
| Total Orders | 15 |
| Total Employees | 10 |
| Total Sales Revenue | 68,000 |
| Average Order Value | 4,533.33 |
| Highest Order Amount | 9,000 |
| Lowest Order Amount | 1,500 |
| Average Employee Salary | 46,200 |
| Highest Employee Salary | 80,000 |
| Lowest Employee Salary | 30,000 |

**Additional observations:**

- Customer ID 5 has the highest total purchase value of 17,000.
- Customer ID 1 and Customer ID 3 have total purchases of 9,000 each.
- The highest-paid employee is Vikas, earning 80,000.
- The lowest-paid employee is Neha, earning 30,000.

*Note: These findings are calculated from the sample data provided in this project.*

## 📁 Project Files

```text
E-Commerce-SQL-Analysis/
│
├── README.md
│
└── ecommerce_analysis.sql
```

- `README.md` – Project overview, database structure, SQL concepts and findings.
- `ecommerce_analysis.sql` – SQL database creation, sample data, and analysis queries.

## 🚀 How to Run This Project

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench.
3. Create a new SQL query tab.
4. Copy the SQL database creation and insertion queries.
5. Execute the queries to create and populate the database.
6. Run the analysis queries individually.
7. Review the results in the MySQL Workbench output grid.

## 📚 Learning Outcomes

Through this project, I gained practical experience in:

- Working with relational databases.
- Combining multiple tables using SQL joins.
- Writing subqueries for analytical comparisons.
- Analysing data using aggregate functions.
- Manipulating dates and text values.
- Applying window functions and ranking techniques.
- Using conditional statements for data categorization.
- Answering business-related questions using SQL.

## 👨‍💻 Author

**Nirpalsinh Solanki**

Aspiring Data Analyst | BSc Chemistry Student

Skills: SQL, MySQL, Data Analysis

GitHub: https://github.com/nirpalsolanki3473-arch

---

⭐ If you find this project useful, feel free to explore the SQL queries and provide feedback.
