[**Power BI portfolio · Employee onboarding and day-one readiness**](Onboarding/README.md)

 IT Employee & Asset Management Database
A relational SQL database project simulating a real enterprise IT environment — built to
demonstrate practical SQL skills including schema design, JOIN queries, aggregations, and
data analysis.
Built by Junior Graham — IT Professional | CS Graduate | CompTIA Tech+
 What This Project Is
Imagine you are the IT administrator for a company with 15 employees across 5
departments. You need to track:
Which employee has which laptop, phone, or printer
Which devices are about to have their warranty expire
How many support tickets each technician has resolved
Which departments generate the most IT requests
This database answers all of those questions using real SQL.
 Database Structure
There are 5 tables that link together:
departments ──< employees ──< asset_assignments >── assets
 │
 └──< ticket_log >── assets
Table What It Stores
departments Company departments (IT, HR, Finance, etc.)
employees Staff records linked to a department
assets IT equipment (laptops, phones, printers, monitors)
asset_assignments Who has which device and when it was assigned
ticket_log IT support tickets linked to employees and assets
 The 10 Analysis Queries
Each query solves a real IT or business problem:
# Query Business Purpose
1 Active employees + department Employee directory
2 Employees + their devices Asset tracking
3 Asset count by type & status Inventory report
4 Expired/expiring warranties Proactive hardware management
5 Tickets by category & priority Issue trend analysis
6 Technician performance stats Workload & SLA monitoring
7 Average resolution time SLA compliance tracking
8 Employees with no assets Flag unequipped staff
9 Open ticket work queue Daily IT team dashboard
10 Tickets per department Support demand by team
 How to Run This Project
Option A — DB Browser for SQLite (Recommended, Beginner Friendly)
This is the easiest way. It gives you a visual interface just like Excel, but for SQL.
Step 1: Download DB Browser for SQLite (free) https://sqlitebrowser.org/dl/
Step 2: Open DB Browser → Click “New Database” → save it as company_it.db
Step 3: Click the “Execute SQL” tab → paste the contents of setup.sql → click Run ( )
Step 4: Open queries.sql → copy any query → paste it into the Execute SQL tab → click
Run
That’s it! You will see results in a table right below.
Option B — Python (No extra software needed)
If you have Python installed, run this in your terminal:
# Clone the repo
git clone https://github.com/YOUR-USERNAME/sql-employee-asset-db.git
cd sql-employee-asset-db
# Run the setup and all queries
python3 run_queries.py
 Files in This Project
 Why I Built This
In my IT roles at Take2 Consulting and Womack Army Medical Center, I worked daily with
systems that tracked users, devices, and support tickets — tools like ServiceNow and Active
Directory. This project rebuilds that logic from scratch in SQL, showing I understand not just
how to use those systems, but how the data underneath them is structured and queried.
 Author
Junior Graham
LinkedIn: linkedin.com/in/junior-graham
sql-employee-asset-db/
│
├── setup.sql ← Creates all tables and loads sample data (run this first)
├── queries.sql ← The 10 analysis queries
├── run_queries.py ← Python script that runs everything automatically
└── README.md ← This file
Email: juniorgraham118@gmail.com
