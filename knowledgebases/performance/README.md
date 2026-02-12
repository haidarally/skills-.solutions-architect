# Performance Knowledge Base

This knowledge base contains performance patterns and anti-patterns.

## Available Categories

| ID | Category | File | Status |
|----|----------|------|--------|
| perf-1 | Caching Issues | perf-1-caching-issues.md | Available |

## Planned Categories (Not Yet Implemented)

| ID | Category | Description |
|----|----------|-------------|
| perf-2 | Blocking Operations | Sync I/O, thread blocking |
| perf-3 | Memory Issues | Leaks, large allocations |
| perf-4 | Connection Pooling | Connection exhaustion |
| perf-5 | Serialization Issues | Inefficient formats |
| perf-6 | Network Latency | Chatty APIs, missing batching |
| perf-7 | Database Bottlenecks | Missing read replicas |
| perf-8 | Load Balancing | Sticky sessions, uneven distribution |
| perf-9 | Resource Contention | Lock contention, thread starvation |
| perf-10 | Startup Performance | Cold start, initialization |

## Usage

Reference available patterns when reviewing performance:

```markdown
**KB Reference**: [perf-1-caching-issues.md] - Missing cache for hot data
```

Note: If a category is not yet available, document the issue without KB reference.
