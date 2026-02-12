# Architecture Knowledge Base

This knowledge base contains common architectural patterns and anti-patterns.

## Available Categories

| ID | Category | File | Status |
|----|----------|------|--------|
| arch-4 | SOLID Violations | arch-4-solid-violations.md | Available |

## Planned Categories (Not Yet Implemented)

| ID | Category | Description |
|----|----------|-------------|
| arch-1 | Layering Violations | Presentation calling data directly |
| arch-2 | Coupling Issues | Tight coupling, hidden dependencies |
| arch-3 | Cohesion Problems | God classes, mixed responsibilities |
| arch-5 | Missing Abstractions | Hardcoded dependencies, no interfaces |
| arch-6 | Circular Dependencies | Modules depending on each other |
| arch-7 | Configuration Anti-patterns | Hardcoded config, scattered settings |
| arch-8 | Error Handling Patterns | Swallowed exceptions, inconsistent |
| arch-9 | Scalability Blockers | Stateful services, shared state |
| arch-10 | Maintainability Issues | Magic numbers, poor naming |

## Usage

Reference available patterns when reviewing code architecture:

```markdown
**KB Reference**: [arch-4-solid-violations.md] - SRP violation in UserService
```

Note: If a category is not yet available, document the issue without KB reference.
