# Entity Relationship Diagram

Paste this Mermaid diagram into a Mermaid-compatible Markdown viewer.

```mermaid
erDiagram
    STUDENTS ||--o{ ENROLLMENTS : registers
    COURSES ||--o{ ENROLLMENTS : contains
    ENROLLMENTS ||--o| GRADES : receives

    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        date DateOfBirth
        varchar Major
    }
    COURSES {
        int CourseID PK
        varchar CourseName
    }
    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
    GRADES {
        int GradeID PK
        int EnrollmentID FK
        char Grade
    }
```

Professors and Departments are included as standalone reference tables in this starter version. They can be connected to courses in a future enhancement.
