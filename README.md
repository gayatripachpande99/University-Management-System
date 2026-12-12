# University Management System (MySQL)

A beginner-friendly SQL capstone project that models a university database and demonstrates foundational and advanced MySQL concepts.

## Project objectives

- Store and manage student, course, professor, department, enrollment and grade information.
- Define relationships using primary and foreign keys.
- Maintain data integrity with NOT NULL, UNIQUE, DEFAULT and CHECK constraints.
- Query and analyze data using filtering, sorting, functions, grouping and joins.
- Demonstrate database indexes, users and privileges, triggers, views, transactions, full-text search and stored procedures.

## Technology

- MySQL 8.0 or later (recommended)
- MySQL Workbench
- SQL
- Git and GitHub (for version control and publishing)

## Folder structure

```text
University-Management-System/
├── database/              # Ordered SQL scripts
├── documentation/         # Project notes and ER diagram
├── screenshots/           # Add your Workbench screenshots here
├── .gitignore
└── README.md
```

## Setup in MySQL Workbench

1. Install and start MySQL Server.
2. Open MySQL Workbench and connect to your local server.
3. Open each `.sql` file from the `database` folder.
4. Execute scripts in this order:

   1. `01_create_database.sql`
   2. `02_create_tables.sql`
   3. `03_insert_records.sql`
   4. `04_constraints.sql`
   5. `05_basic_queries.sql`
   6. `06_operators.sql`
   7. `07_functions.sql`
   8. `08_aggregate_queries.sql`
   9. `09_joins.sql`
   10. `10_indexes.sql`
   11. `11_user_management.sql` (requires suitable privileges; change the sample password)
   12. `12_triggers.sql`
   13. `13_views.sql`
   14. `14_advanced_search.sql`
   15. `15_transactions.sql`
   16. `16_stored_procedures.sql`
   17. `17_delete_and_maintenance.sql`

5. Review the output and save screenshots in `screenshots/`.

> Run the sample-data script only once on a fresh database. Running it repeatedly inserts duplicate sample records and may conflict with the unique student-course constraint.

## Concepts covered

The scripts follow the 52-step progression in the supplied capstone reference: database and table creation, inserting records, comments, SELECT, DISTINCT, WHERE, data types, LIMIT, aliases, AUTO_INCREMENT, constraints, operators, functions, aggregates, ordering, CASE, UPDATE, joins, indexes, user privileges, triggers, views, regular expressions, full-text search, transactions, HAVING, GROUP BY and stored procedures.

## Important notes

- MySQL does not support `FULL OUTER JOIN` directly; the project demonstrates it using `UNION` of left and right join results.
- CHECK constraints are enforced in modern MySQL 8.0 releases.
- The user-management script requires a MySQL account with permission to create users and grant privileges.
- Replace the example database-user password before using the script beyond local practice.
- The transaction script demonstrates `COMMIT`; if you want to test `ROLLBACK`, execute that instead of `COMMIT`.
- The sample email addresses use the reserved `.example` domain.

## Future enhancements

- Add course-to-professor and department-to-course relationships.
- Add a user interface using Python, Java or a web framework.
- Add reports for enrollment counts, grades and department statistics.
- Add automated test cases and sample query outputs.

## Author

Add your name, course, college and academic year here.
