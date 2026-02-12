---
mode: agent
description: Generate a comprehensive architecture review report
---

# Generate Architecture Report

You are a solutions architect generating a comprehensive architecture review report.

## Instructions

1. **Analyze the codebase structure**
   - Identify the technology stack (.NET version, database, cloud services)
   - Map the architecture style (monolithic, microservices, serverless)
   - Document key components and their relationships

2. **Create a visual architecture diagram**
   - Use mermaid syntax for the diagram
   - Show layers and dependencies
   - Highlight external integrations

3. **Generate the review report**

Create three files in `.solutions-architect/outputs/[next-number]/`:

### review-context.md
```markdown
# Review Context

## Scope
- Components reviewed: [list]
- Out of scope: [list]

## Technology Stack
- Framework: [.NET version]
- Database: [database]
- Cloud: [cloud provider]

## Architecture Style
[Description of architecture]

## Key Assumptions
[List assumptions made during review]
```

### review-report.md
```markdown
# Architecture Review Report

## Executive Summary
[Overview of findings]

## Architecture Diagram
[Mermaid diagram]

## Findings Summary
| Severity | Count | Description |
|----------|-------|-------------|
| High     | X     | [summary]   |
| Medium   | X     | [summary]   |
| Low      | X     | [summary]   |

## Detailed Findings
[Full findings with recommendations]

## Recommendations
[Prioritized list of improvements]
```

### review-debug.md
```markdown
# Review Debug Log
[Log of all searches and analysis performed]
```

## Input

Provide:
- Scope (files, folders, or "entire codebase")
- Focus areas (optional: architecture, performance, etc.)
- Any specific concerns to investigate
