# TechKnowledge Hub — Knowledge Base Database System


A technology-focused knowledge management system developed as part of the **Akiba Technologies Software Engineering & Backend Bootcamp**, using **Python, PostgreSQL, SQL, and Psycopg**.


TechKnowledge Hub is designed to organize technical learning resources, software engineering documentation, programming tutorials, database knowledge, embedded systems concepts, and firmware development materials.

The project demonstrates relational database design, SQL operations, data relationships, analytical queries, indexing, query performance analysis, and Python–PostgreSQL integration.

---

## 1. Project Overview

### Purpose

Technical knowledge is often distributed across different documents, tutorials, repositories, and learning platforms. TechKnowledge Hub provides a structured database foundation for organizing and retrieving this information.

The system models a knowledge platform where contributors can publish documents, assign categories, and associate multiple tags with each document.

### Knowledge Domains

The platform supports the following technical areas:

- Programming Fundamentals
- Software Engineering
- Backend Development
- Database Engineering
- Embedded Systems & Firmware
- Electronics & PCB Design
- IoT & Communication
- Simulation & Testing

### Example Knowledge Resources

- Python programming and Object-Oriented Programming
- Data Structures and Algorithms
- Git and GitHub workflows
- REST APIs and HTTP methods
- PostgreSQL and SQL
- Django backend development
- Embedded C programming
- ATmega328P microcontroller architecture
- GPIO and bit manipulation
- UART, I2C, and SPI communication
- Proteus simulation and firmware debugging

---

## 2. Project Objectives

The main objectives are to:

1. Design a relational database using an Entity Relationship Diagram (ERD).
2. Implement PostgreSQL tables with appropriate data types and constraints.
3. Establish primary-key and foreign-key relationships.
4. Populate the database with realistic sample data.
5. Write analytical SQL queries using JOIN, GROUP BY, aggregate functions, and HAVING.
6. Improve query performance through indexing.
7. Analyze query execution plans using EXPLAIN ANALYZE.
8. Connect a Python application to PostgreSQL using Psycopg.
9. Manage database credentials securely using environment variables.
10. Maintain a professional Git-based development workflow.

---

## 3. Technology Stack

| Technology | Purpose |
|---|---|
| Python | Application logic and database integration |
| PostgreSQL | Relational database management |
| SQL | Database definition, manipulation, and querying |
| Psycopg | Python PostgreSQL database adapter |
| python-dotenv | Loading environment variables |
| Git | Version control |
| GitHub | Source code hosting |
| Linux / Ubuntu | Development environment |

---

## 4. Project Structure

```text
akiba-knowledge-base/
│
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
│
├── scripts/
│   └── connect_db.py
│
├── docs/
│   └── erd.png
│
├── .env
├── .env.example
├── .gitignore
├── requirements.txt
└── README.md
```

### Directory Explanation

**database/**

Contains SQL scripts responsible for database creation, sample data insertion, analytical queries, and index definitions.

**scripts/**

Contains Python scripts that communicate with the PostgreSQL database.

**docs/**

Contains project documentation and the Entity Relationship Diagram.

**.env**

Stores local database credentials and configuration. This file must never be committed to Git.

**.env.example**

Provides an example of the required environment variable names without exposing actual credentials.

**requirements.txt**

Lists the Python dependencies required to run the project.

---

## 5. Database Architecture

The database is organized around five relational tables.

| Table | Responsibility |
|---|---|
| users | Stores contributor information |
| categories | Stores document categories |
| documents | Stores technical knowledge documents |
| tags | Stores reusable document tags |
| document_tags | Connects documents and tags |

### Entity Relationships

- One user can create multiple documents.
- One category can contain multiple documents.
- One document can have multiple tags.
- One tag can be associated with multiple documents.
- The document_tags table implements the many-to-many relationship between documents and tags.

### ERD

The Entity Relationship Diagram is available at:

`docs/erd.png`

![Database Entity Relationship Diagram](docs/erd.png)

### Database Constraints

The schema uses:

- PRIMARY KEY to uniquely identify records.
- FOREIGN KEY to enforce relationships.
- NOT NULL to require essential values.
- UNIQUE to prevent duplicate values.
- CHECK to enforce specified data rules.
- Composite primary key on document_tags to prevent duplicate document-tag relationships.

---

## 6. Database Implementation

The database implementation is divided into four SQL files.

### schema.sql

Defines the five database tables, their columns, data types, constraints, and relationships.

### seed.sql

Populates the database with sample records, including:

- 5 users
- 8 categories
- 18 tags
- 20 documents
- Document-tag relationships

The seed script uses conflict handling to make repeated execution safer.

### queries.sql

Contains five analytical queries demonstrating:

1. Retrieving documents with their authors and categories using INNER JOIN.
2. Counting documents in each category using LEFT JOIN and GROUP BY.
3. Finding the most frequently used tags.
4. Counting documents contributed by each user.
5. Identifying categories containing at least two documents using HAVING.

### indexes.sql

Creates an additional index on `document_tags(tag_id)` to support queries that search document-tag relationships by tag.

The composite primary key on `(document_id, tag_id)` already creates an index beginning with `document_id`. The additional index supports the reverse lookup direction.

---

## 7. Query Performance Analysis

PostgreSQL provides execution-plan analysis through:

```sql
EXPLAIN ANALYZE
SELECT ...;
```

The project uses execution-plan analysis to investigate how PostgreSQL executes queries and how indexes may affect query performance.

The database contains a relatively small sample dataset, so PostgreSQL may choose sequential scans instead of index scans. This is normal: the query planner chooses the execution strategy it estimates to be cheapest.

The index should therefore be evaluated using actual execution plans rather than assuming that every index improves every query.

---

## 8. Python–PostgreSQL Integration

The project uses Psycopg to establish communication between Python and PostgreSQL.

The integration script is:

```text
scripts/connect_db.py
```

### Integration Workflow

1. Load database configuration from `.env`.
2. Establish a PostgreSQL connection using Psycopg.
3. Create a database cursor.
4. Execute an SQL query joining documents, users, and categories.
5. Retrieve records using `fetchall()`.
6. Display the retrieved documents in the terminal.
7. Handle configuration and database errors.
8. Close database resources through context managers.

### Security Practices

- Database credentials are stored outside the Python source code.
- `.env` is excluded from version control.
- SQL values are passed using parameterized queries.
- The application uses a dedicated database user rather than the PostgreSQL administrator account.

---

## 9. Installation and Setup

### Prerequisites

Install or have available:

- Python 3
- PostgreSQL
- Git
- pip

### Step 1: Clone the repository

```bash
git clone https://github.com/musabmohamin/akiba-knowledge-base.git
cd akiba-knowledge-base
```

### Step 2: Create a virtual environment

```bash
python3 -m venv .venv
```

Activate it:

```bash
source .venv/bin/activate
```

### Step 3: Install dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Configure environment variables

Create your local `.env` file:

```bash
cp .env.example .env
```

Edit it:

```bash
nano .env
```

Configure the values for your local PostgreSQL installation:

```env
DB_NAME=akiba_knowledge_base
DB_USER=akiba_user
DB_PASSWORD=your_local_password
DB_HOST=localhost
DB_PORT=5432
```

Replace `your_local_password` with the password configured for your PostgreSQL application user.

Never commit `.env` to GitHub.

### Step 5: Create the PostgreSQL database

If the database has not already been created, create it using your PostgreSQL administrative account.

For example:

```sql
CREATE DATABASE akiba_knowledge_base;
```

Ensure the application role has the necessary database permissions.

### Step 6: Execute the database schema

Connect to the database:

```bash
psql -U akiba_user -d akiba_knowledge_base
```

Execute the schema:

```sql
\i database/schema.sql
```

### Step 7: Insert sample data

```sql
\i database/seed.sql
```

### Step 8: Execute analytical queries

```sql
\i database/queries.sql
```

### Step 9: Create database indexes

```sql
\i database/indexes.sql
```

Exit PostgreSQL:

```sql
\q
```

---

## 10. Running the Python Integration

Ensure the virtual environment is activated:

```bash
source .venv/bin/activate
```

Run:

```bash
python scripts/connect_db.py
```

The application connects to PostgreSQL, retrieves up to ten documents, and displays their IDs, titles, authors, and categories.

### Expected Output

```text
Successfully connected to PostgreSQL!

TECHKNOWLEDGE HUB - DOCUMENTS
---------------------------------------------------------------------------
ID: 1
Title: Debugging Embedded Firmware
Author: David Kim
Category: Simulation & Testing
---------------------------------------------------------------------------
...
Total documents displayed: 10
```

The actual output depends on the records stored in the database.

---

## 11. Security and Development Practices

The project follows these basic development practices:

- Use a Python virtual environment.
- Keep database credentials in `.env`.
- Exclude private configuration from Git.
- Use `.env.example` for configuration documentation.
- Use parameterized SQL queries.
- Use primary keys and foreign keys to preserve data integrity.
- Handle database errors.
- Use context managers to manage database connections and cursors.
- Organize SQL scripts separately from Python application code.
- Maintain meaningful Git commits.

---

## 12. Current Project Scope

This project implements the database foundation and a basic Python integration layer for a future knowledge management API.

### Implemented

- Relational database design
- Entity Relationship Diagram
- PostgreSQL schema
- Database constraints and relationships
- Sample data population
- Analytical SQL queries
- Database indexing
- Query execution-plan analysis
- Python–PostgreSQL integration

### Future Development

The following features are outside the current database assignment scope and may be developed in later phases:

- Django REST API
- User authentication and authorization
- Document creation, updating, and deletion
- Search and filtering
- Pagination
- API documentation
- Automated testing
- Deployment

---

## 13. Learning Outcomes

Through this project, the following concepts are practiced:

- Relational database design
- Database normalization
- SQL data definition and manipulation
- Primary keys and foreign keys
- One-to-many and many-to-many relationships
- SQL JOIN operations
- Aggregate functions
- GROUP BY and HAVING
- Database indexes
- Query execution plans
- Python database connectivity
- Environment configuration
- Secure SQL parameter binding
- Git and GitHub workflows

---

## 14. Author and Learning Context

**Project:** TechKnowledge Hub — Knowledge Base Database System

**Program:** Akiba Technologies Software Engineering & Backend Bootcamp

**Phase:** Week 1 — Schema Design & Raw SQL

**Repository:** [akiba-knowledge-base](https://github.com/musabmohamin/akiba-knowledge-base)

**Development Environment:** Ubuntu Linux

---

*Built as a practical backend engineering learning project, focusing on database design, SQL, and Python–PostgreSQL integration.*


