
# Banking Database Administration System

## Project Overview

The Banking Database Administration System is a practical database administration and management project built with Microsoft SQL Server.

The project simulates the database structure of a banking environment and demonstrates fundamental database administration concepts, including relational database design, SQL table creation, data management, data integrity, and transaction management.

It is being developed as a hands-on portfolio project to demonstrate practical SQL Server and Database Administration skills.

## Technologies Used

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL
- Git and GitHub
- dbdiagram.io (Database Design)

## Database Design

The database is named `BankingDB`.

It currently contains six relational tables:

| Table | Description |
|---|---|
| Customers | Stores customer information |
| Branches | Stores bank branch information |
| Employees | Stores employee information |
| Accounts | Stores customer bank accounts |
| Transactions | Stores transaction details |
| TransactionEntries | Stores individual debit and credit entries |

### Database Relationships

- One customer can own multiple accounts.
- One branch can manage multiple accounts.
- One branch can have multiple employees.
- One transaction can contain multiple transaction entries.
- Each transaction entry is associated with a bank account.

## Work Completed

### 1. Database Design and Creation
- Designed the initial relational database structure.
- Created the `BankingDB` database.
- Created six relational tables.
- Defined primary keys and foreign key relationships.

### 2. Data Management
- Inserted sample records into the database.
- Queried and retrieved records from multiple tables.
- Used JOIN operations to examine customer and account relationships.

### 3. Data Integrity
- Implemented primary key and foreign key constraints.
- Applied CHECK constraints to validate selected data.
- Applied UNIQUE constraints to prevent duplicate account and transaction reference numbers.
- Tested foreign key enforcement using an invalid customer reference.

### 4. Transaction Management
- Practised transaction control using:
  - `BEGIN TRANSACTION`
  - `COMMIT TRANSACTION`
  - `ROLLBACK TRANSACTION`
- Used `TRY...CATCH` error handling.
- Tested rollback behaviour when an operation encounters an error.

## Project Structure

```text
Banking-Database-Administration/
│
├── 01_Database_Design/
│
├── 02_SQL_Scripts/
│
└── README.md
```

Additional folders and files will be added as the project develops.

## Planned Development

The following areas are planned for subsequent stages:

- Database backup and recovery
- Database security and user management
- Indexing and query performance optimisation
- Stored procedures and database automation
- Database monitoring and maintenance
- Recovery and administration testing

## Project Status

**Status:** In Progress

This README will be updated as new features, administration procedures, and tests are implemented.

## Author

**Sanya Ajibola Ebenezer**

Data Analyst | Database Administrator
