# 📚 Library Management System — DBMS

> Full relational database design for a library | MySQL · SQL · ERD

[![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=flat-square&logo=mysql&logoColor=white)](https://mysql.com)
[![SQL](https://img.shields.io/badge/SQL-Database-blue?style=flat-square)](./database%20project.sql)

---

## 🌟 Overview

A fully normalized **Library Management System** database with complete schema design, ERD diagrams, and sample SQL queries. Manages books, members, staff, loans, publishers, and authors.

---

## 🗂️ Database Entities

| Table | Description |
|-------|-------------|
| `staff` | Library staff (librarians, assistants) |
| `librarian` | Librarian-specific details |
| `assistant_librarian` | Assistant librarian details |
| `members` | Library members (students, faculty) |
| `student` | Student member info |
| `faculty` | Faculty member info |
| `book` | Book catalog |
| `author` | Author registry |
| `publisher` | Publisher information |

---

## 🏗️ Schema Highlights

- ✅ **Normalized to 3NF** — no redundancy, clean relationships
- ✅ **Inheritance via foreign keys** — `librarian` and `assistant_librarian` extend `staff`
- ✅ **Member subtypes** — `student` and `faculty` extend `members`
- ✅ **Full ERD diagrams** — both simple and enhanced versions included

---

## 🚀 Setup

```sql
-- Import the schema
mysql -u root -p < "database project.sql"

-- Or run in MySQL Workbench
SOURCE database\ project.sql;
```

---

## 📁 Files

```
library-dbms/
├── database project.sql              # Full schema with all tables
├── Simple Entity Relationship Diagram.docx
├── Enhanced ERD.docx
└── Project Proposal DBMS.docx
```

---

## 📐 ERD Preview

The database follows a hierarchical membership and staff model:

```
staff ──┬── librarian
        └── assistant_librarian

members ─┬── student
          └── faculty

book ──── author
     └─── publisher
```
