# Project Overview: University Management System

## Problem statement
Universities maintain information about students, courses, professors, departments, enrollments and grades. A relational database helps organize these records, enforce valid relationships and retrieve information efficiently.

## Proposed solution
The University Management System uses MySQL to store university data in related tables. SQL scripts demonstrate schema creation, data insertion, constraints, retrieval, joins, aggregation, indexing, access control and advanced database objects.

## Main entities
- Students: student identity, name, date of birth and major.
- Courses: course catalogue.
- Professors: faculty contact information.
- Departments: academic departments.
- Enrollments: links students to courses.
- Grades: grade assigned to an enrollment.
- StudentAudit: records insert activity for demonstration.

## Relationships
- One student can have many enrollments.
- One course can have many enrollments.
- Each enrollment can have a grade record.
- The enrollment table resolves the many-to-many relationship between students and courses.

## Scope
This is a database-focused academic capstone. It does not currently include a web or desktop front end, authentication interface, fee management or timetable module.
