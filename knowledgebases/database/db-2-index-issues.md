# Index Issues

## Overview

Poor indexing leads to slow queries, table scans, and database bottlenecks.

## Missing Index on Foreign Key

### Bad Pattern

```sql
CREATE TABLE Orders (
    Id INT PRIMARY KEY,
    CustomerId INT REFERENCES Customers(Id),
    OrderDate DATETIME
    -- No index on CustomerId
);

-- This query requires full table scan
SELECT * FROM Orders WHERE CustomerId = 123;
```

### Good Pattern

```sql
CREATE TABLE Orders (
    Id INT PRIMARY KEY,
    CustomerId INT REFERENCES Customers(Id),
    OrderDate DATETIME
);

CREATE INDEX IX_Orders_CustomerId ON Orders(CustomerId);
```

## Missing Composite Index

### Bad Pattern

```sql
-- Query filters on multiple columns
SELECT * FROM Orders
WHERE Status = 'Pending' AND CreatedDate > '2024-01-01';

-- Separate indexes are less efficient
CREATE INDEX IX_Orders_Status ON Orders(Status);
CREATE INDEX IX_Orders_CreatedDate ON Orders(CreatedDate);
```

### Good Pattern

```sql
-- Composite index for common query pattern
CREATE INDEX IX_Orders_Status_CreatedDate
ON Orders(Status, CreatedDate);

-- Or include additional columns to avoid key lookups
CREATE INDEX IX_Orders_Status_CreatedDate_Incl
ON Orders(Status, CreatedDate)
INCLUDE (CustomerId, Total);
```

## Over-indexing

### Bad Pattern

```sql
-- Too many indexes on write-heavy table
CREATE INDEX IX_Orders_1 ON Orders(Status);
CREATE INDEX IX_Orders_2 ON Orders(Status, CustomerId);
CREATE INDEX IX_Orders_3 ON Orders(CustomerId);
CREATE INDEX IX_Orders_4 ON Orders(CustomerId, Status);
CREATE INDEX IX_Orders_5 ON Orders(OrderDate);
CREATE INDEX IX_Orders_6 ON Orders(Status, OrderDate);
-- Every INSERT/UPDATE must maintain all indexes
```

### Good Pattern

```sql
-- Analyze query patterns and create minimal indexes
CREATE INDEX IX_Orders_Status_Date ON Orders(Status, OrderDate);
CREATE INDEX IX_Orders_CustomerId ON Orders(CustomerId);
-- Monitor unused indexes and remove them
```

## Index on Low Cardinality Column

### Bad Pattern

```sql
-- Index on boolean/status with few values is often useless
CREATE INDEX IX_Users_IsActive ON Users(IsActive);

-- SQL Server may ignore this index anyway
SELECT * FROM Users WHERE IsActive = 1;
```

### Good Pattern

```sql
-- Filtered index for specific queries
CREATE INDEX IX_Users_Active
ON Users(LastLoginDate)
WHERE IsActive = 1;

-- Or composite with higher cardinality column
CREATE INDEX IX_Users_Active_Name
ON Users(IsActive, LastName);
```

## Impact

- Full table scans on large tables
- Slow query response times
- Database CPU and I/O pressure
- Write performance degradation from over-indexing
