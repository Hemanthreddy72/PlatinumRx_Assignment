# Data Analyst Assignment – README

This repository contains SQL, Spreadsheet, and Python solutions for hotel management, clinic management, and ticket analytics systems. It demonstrates strong data modelling, analysis, and automation capabilities.

---

## 1. Repository Structure

Data_Analyst_Assignment/
│
├── SQL/
│   ├── 01_Hotel_Schema_Setup.sql
│   ├── 02_Hotel_Queries.sql
│   ├── 03_Clinic_Schema_Setup.sql
│   └── 04_Clinic_Queries.sql
│
├── Spreadsheets/
│   └── Ticket_Analysis.xlsx
│
├── Python/
│   ├── 01_Time_Converter.py
│   └── 02_Remove_Duplicates.py
│
└── README.md

---

## 2. SQL Module

### Hotel Management System
Includes schema creation, sample data insertion, and analytical queries:

1. Latest booked room number per user  
2. Booking-wise billing amount for Nov 2021  
3. Bills >1000 raised in Oct 2021  
4. Monthly most and least ordered item of 2021  
5. Second-highest bill of each month in 2021  

Uses:
- Joins  
- Aggregations  
- Date filtering  
- Window functions (RANK/ROW_NUMBER)  

---

### Clinic Management System

Queries deliver:

1. Revenue by each sales channel for a given year  
2. Top 10 highest-value customers  
3. Monthly revenue, expense, profit, and profit status  
4. Most profitable clinic per city  
5. Second least profitable clinic per state  

Techniques:
- CTEs  
- Monthly groupings  
- Profit calculations  
- Ranking functions  

---

## 3. Spreadsheet Module (Excel / Google Sheets)

Workbook: Ticket_Analysis.xlsx  
Contains **ticket** and **feedbacks** sheets.

### Solutions:

1. Populate `ticket_created_at`:
   - Uses XLOOKUP / VLOOKUP / INDEX-MATCH between sheets using `cms_id`.

2. Outlet-wise ticket performance:
   - Same-day closures  
   - Same-hour closures  
   - Helper columns used:
     - Extract day → INT(timestamp)
     - Extract hour → HOUR(timestamp)
   - Final counts via COUNTIFS or PivotTables.

---

## 4. Python Module

### Script 1: Time Conversion
Converts minutes into human-readable form:
- 130 → “2 hrs 10 minutes”
- 110 → “1 hr 50 minutes”

Uses:
- Integer division (//)
- Modulo (%)

### Script 2: Remove Duplicate Characters
Loops through each character to produce a de-duplicated string without using sets.

---

## 5. Skills Demonstrated

- SQL modelling, joins, window functions  
- Spreadsheet lookups, date/time logic, pivot analysis  
- Python scripting fundamentals  
- Modular organization of analytics work  
- Practical data transformation & reporting skills  

---

## 6. How to Use

1. Execute the SQL setup files followed by query files in MySQL/PostgreSQL/SQLite.  
2. Open Ticket_Analysis.xlsx to view formulas and pivot tables.  
3. Run Python scripts using:
