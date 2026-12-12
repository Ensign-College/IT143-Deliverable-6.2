# IT143 – Deliverable 6.2
## Fun with Functions and Fun with Triggers

![SQL Server](https://img.shields.io/badge/Database-Microsoft%20SQL%20Server-red)
![T-SQL](https://img.shields.io/badge/Language-T--SQL-blue)
![Course](https://img.shields.io/badge/Course-IT143-green)
![BYU Pathway](https://img.shields.io/badge/Institution-BYU--Pathway-orange)

---

## Student Information

| Detail | Information |
|---|---|
| Student | Souleymane Biaou |
| Institution | BYU-Pathway Worldwide |
| Course | IT143 |
| Assignment | Deliverable 6.2 |
| Database | EC_IT143_DA |
| Platform | Microsoft SQL Server |
| Repository | Ensign-College / IT143-Deliverable-6.2 |

---

## Project Overview

This repository contains my implementation of IT143 Deliverable 6.2: **Fun with Functions and Fun with Triggers**.

The project demonstrates how SQL Server user-defined functions and triggers can be used to manipulate customer information, simplify SQL queries, and automatically track database modifications.

The scripts are organized according to the assignment's step-by-step development process.

## Repository Contents

### 1. Fun with Functions

Scripts: `EC_IT143_6.2_fwf_s1_sb.sql` through `EC_IT143_6.2_fwf_s8_sb.sql`.

This section covers:

- Identifying a database problem involving customer contact names.
- Developing a solution using SQL.
- Extracting first names with a scalar user-defined function.
- Extracting last names with a scalar user-defined function.
- Comparing function results with equivalent SQL expressions.
- Testing and validating the functions.

**Functions implemented:**
- `dbo.fn_GetFirstName`
- `dbo.fn_GetLastName`

### 2. Fun with Triggers

Scripts: `EC_IT143_6.2_fwt_s1_sb.sql` through `EC_IT143_6.2_fwt_s6_sb.sql`.

This section covers:

- Identifying a database modification tracking requirement.
- Developing the trigger implementation.
- Adding tracking columns to the customers table.
- Creating an AFTER UPDATE trigger for modification dates.
- Creating an AFTER UPDATE trigger for modification users.
- Testing the triggers through database updates.

**Triggers implemented:**
- `dbo.trg_Customers_LastModifiedDate`
- `dbo.trg_Customers_LastModifiedBy`

**Tracking columns:**
- `LastModifiedDate`
- `LastModifiedBy`

### 3. Database Preparation and Verification

Additional scripts:

- `00_START_HERE.txt`
- `00_Verify_and_prepare_table.sql`

These files provide initial instructions and database preparation or verification steps.

---

## Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft SQL Server | Relational database management |
| SQL Server Management Studio | SQL development and execution |
| Transact-SQL (T-SQL) | Database programming |
| GitHub | Source code management |

## Learning Outcomes

Through this project, I practiced:

1. Creating scalar user-defined functions.
2. Extracting and manipulating string values.
3. Writing and testing SQL queries.
4. Comparing ad hoc SQL expressions with function results.
5. Creating SQL Server AFTER UPDATE triggers.
6. Tracking database modification dates and users.
7. Verifying database objects and their behavior.

## Video Demonstration

A video presentation demonstrating the implementation and execution of the functions and triggers will be provided here.

**Video URL: https://youtu.be/VMlHgzHzW0E

## Author

**Souleymane Biaou**

BYU-Pathway Worldwide  
IT143 – Deliverable 6.2

---

*Academic project submitted as part of the IT143 Database Programming course.*
