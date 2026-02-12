---
mode: agent
description: Consolidate findings from multiple review runs
---

# Consolidate Review Findings

You are a solutions architect consolidating findings from multiple review runs.

## Instructions

1. **Read all review reports**
   - Check `.solutions-architect/outputs/*/review-report.md`
   - Collect all findings from each report

2. **Deduplicate findings**
   - Identify duplicate or overlapping findings
   - Merge related findings
   - Keep the most detailed description

3. **Prioritize findings**
   - Sort by severity (Critical > High > Medium > Low)
   - Within severity, sort by impact
   - Note which findings appeared in multiple reviews

4. **Generate consolidated report**

Create a new file `.solutions-architect/outputs/consolidated-report.md`:

```markdown
# Consolidated Architecture Review Report

## Summary
- Total unique findings: X
- Reviews consolidated: X
- Date range: [dates]

## Findings by Severity
| Severity | Count | From Reviews |
|----------|-------|--------------|
| Critical | X     | [review IDs] |
| High     | X     | [review IDs] |
| Medium   | X     | [review IDs] |
| Low      | X     | [review IDs] |

## Consolidated Findings

### Critical Findings
[Deduplicated critical findings with sources]

### High Findings
[Deduplicated high findings with sources]

### Medium Findings
[Deduplicated medium findings with sources]

### Low Findings
[Deduplicated low findings with sources]

## Review Sources
| Review | Date | Scope | Finding Count |
|--------|------|-------|---------------|
| 1      | date | scope | X             |
| 2      | date | scope | X             |

## Action Items
[Prioritized list of recommended actions]
```

## Input

Specify which review folders to consolidate, or use "all" to consolidate all reviews.
