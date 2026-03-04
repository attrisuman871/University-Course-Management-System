# University Course Management System

A relational database project designed to manage academic information for a university, including students, courses, instructors, departments, classrooms, and enrollments.  
The project demonstrates **conceptual modeling, relational schema design, SQL implementation, and database-driven reporting** using PostgreSQL and Microsoft Access.

---

# Project Overview

This system models a simplified university academic environment where:

- Students enroll in courses
- Courses are taught by instructors
- Courses belong to departments
- Courses are conducted in classrooms
- Enrollment records track which students take which courses

The project includes the complete **database lifecycle**:

1. Conceptual data modeling (ER Diagram)
2. Relational schema design
3. PostgreSQL implementation
4. Sample data population
5. SQL analytical queries
6. Microsoft Access interface for forms and reports

---

# System Architecture

```
Student → Enrollment → Course → Instructor
           ↓
       Department
           ↓
        Classroom
```

The **Enrollment table acts as a bridge** between Students and Courses, implementing a many-to-many relationship.

---

# Database Entities

The system consists of six main entities:

| Entity | Description |
|------|------|
| Student | Stores student information |
| Instructor | Stores instructor details |
| Department | Stores academic departments |
| Course | Stores course information |
| Classroom | Stores classroom locations |
| Enrollment | Tracks student course registrations |

---

# ER Diagram

The conceptual design was created using **ERDPlus**.

<img width="602" height="271" alt="ERD" src="https://github.com/user-attachments/assets/3dd6e3ae-608e-4026-a690-79b6e57607f7" />

---

# Relational Schema

The relational schema was generated from the ER model and implemented in PostgreSQL.

<img width="602" height="269" alt="Relational_Schema" src="https://github.com/user-attachments/assets/10482d2b-54a1-499c-a3bd-1fff00b58281" />

---

# Technologies Used

| Technology | Purpose |
|------|------|
| PostgreSQL | Database implementation |
| SQL | Table creation, data manipulation, queries |
| ERDPlus | Conceptual and relational modeling |
| Microsoft Access | Forms, navigation interface, and reporting |
| ODBC | Connection between Access and PostgreSQL |

---

# Project Structure

```
README.md

sql/
 ├── 01_create_tables.sql
 ├── 02_insert_seed_data.sql
 └── 03_sample_queries.sql

docs/
 ├── SATTRI-Final Project (Contains full description of project step by step)
 ├── MS Access Forms and Reports
 ├── ERD.png
 └── Relational_Schema.png
```

---

# Database Setup

## Step 1 – Create Tables

Run the SQL script:

```
01_create_tables.sql
```

This will create all tables with **primary keys and foreign key constraints**.

---

## Step 2 – Insert Sample Data

Run:

```
02_insert_seed_data.sql
```

This populates the tables with **sample records** for testing queries.

---

## Step 3 – Run Sample Queries

Run:

```
03_sample_queries.sql
```

These queries demonstrate joins, filtering, and reporting capabilities.

---

# Example SQL Queries

## Students enrolled in courses

```sql
SELECT s.student_name, c.course_name
FROM student s
JOIN enrollment e ON s.student_id = e.student_id
JOIN course c ON e.course_id = c.course_id;
```

## Number of students in each course

```sql
SELECT c.course_name, COUNT(e.student_id) AS total_students
FROM course c
LEFT JOIN enrollment e ON c.course_id = e.course_id
GROUP BY c.course_name;
```

---

# Microsoft Access Interface

An Access interface was created to allow users to interact with the PostgreSQL database.

### Navigation Form

<img width="940" height="482" alt="Navigation Form" src="https://github.com/user-attachments/assets/9570ff5e-498b-4143-ac9d-6efd5c9bdbc2" />

### Student Data Entry Form

<img width="940" height="497" alt="Student Form" src="https://github.com/user-attachments/assets/79416d33-3601-44c9-a32f-db9d13f84900" />

### Department Detail Form

<img width="940" height="551" alt="Department Form" src="https://github.com/user-attachments/assets/b01ef5b0-7d19-4ad4-b5d9-295dadf50a03" />

### Enrollment Reports

<img width="940" height="498" alt="Report 1" src="https://github.com/user-attachments/assets/299fb357-11ba-49a6-9a82-29c8dcb8b9ff" />

<img width="940" height="497" alt="Report 2" src="https://github.com/user-attachments/assets/1fc3a610-a2bd-4d48-9994-8259f691554b" />

---

# Author

**Suman Attri**  
MS Data Science  
Saint Peter's University
