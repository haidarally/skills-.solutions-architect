# Database Design Knowledge Base

This knowledge base contains database design patterns and anti-patterns.

## Available Categories

| ID | Category | File | Status |
|----|----------|------|--------|
| db-2 | Index Issues | db-2-index-issues.md | Available |

## Planned Categories (Not Yet Implemented)

| ID | Category | Description |
|----|----------|-------------|
| db-1 | Normalization Issues | Denormalization problems, redundancy |
| db-3 | Query Performance | N+1, cartesian products |
| db-4 | Transaction Issues | Missing transactions, deadlocks |
| db-5 | Schema Design | Poor naming, missing constraints |
| db-6 | Connection Management | Leaks, pooling issues |
| db-7 | Data Integrity | Missing FKs, orphaned data |
| db-8 | Migration Issues | Destructive changes, missing rollback |
| db-9 | Stored Procedure Issues | Business logic in DB |
| db-10 | Temporal Data Issues | Timezone handling, audit trails |

## Usage

Reference available patterns when reviewing database design:

```markdown
**KB Reference**: [db-2-index-issues.md] - Missing index on foreign key
```

Note: If a category is not yet available, document the issue without KB reference.
