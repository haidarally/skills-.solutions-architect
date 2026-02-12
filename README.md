# AI Agent Instructions for Technical Architecture Review

<p align="center">
<img alt="GitHub last commit" title="GitHub last commit" src="https://img.shields.io/github/last-commit/haidarally/skills-.solutions-architect">
</p>

## Quick Start

```bash
curl -fsSL https://raw.githubusercontent.com/haidarally/skills-.solutions-architect/master/install.sh | bash
```

The installer will prompt you to select your platform and automatically configure everything.

## What is this?

Technical architecture review instructions for AI agents. Turn GitHub Copilot, Claude Code, or any coding agent into a specialized solutions architect and tech lead.

**Focus areas:**
- .NET 6+ patterns and best practices
- API design (REST/GraphQL)
- Database design and query optimization
- Azure cloud architecture
- Performance and scalability
- Software architecture patterns

## Usage

### Copilot CLI (`gh copilot`)

Skills are auto-installed to `.claude/skills/` and referenced by name:

```bash
@architecture-review Review the codebase structure
@dotnet-code-review Review the .NET code changes
@api-design-review Review the API endpoints
```

Skills use the [Agent Skills open standard](https://github.com/agentskills/agentskills).

[Learn more about Copilot CLI](https://docs.github.com/en/copilot/using-github-copilot/using-github-copilot-in-the-command-line)

### GitHub Copilot (VSCode/IDE)

Skills are auto-installed to `.claude/skills/` and referenced by name:

```
@architecture-review
@dotnet-code-review
```

Custom slash commands are auto-installed to `.github/prompts/`:

```
/generate_architecture_report
```

Instructions auto-load from `.github/copilot-instructions.md`.

[Learn more about Copilot Chat](https://docs.github.com/en/copilot/using-github-copilot/asking-github-copilot-questions-in-your-ide)

### Claude Code

Skills are auto-installed to `.claude/skills/` and referenced by name:

```bash
@architecture-review
@dotnet-code-review
```

Or run as custom command:

```bash
/architect
```

[Learn more about Claude Code](https://docs.anthropic.com/en/docs/developer-tools)

## Available Skills

Skills follow the [Agent Skills open standard](https://github.com/agentskills/agentskills) - compatible with both GitHub Copilot and Claude Code.

**Comprehensive Audit:**

- `comprehensive-architecture-audit` - Full architecture audit framework with multi-expert analysis

**Quick Reviews:**

- `architecture-review` - Software architecture patterns and anti-patterns
- `dotnet-code-review` - .NET 6+ code quality and patterns
- `api-design-review` - REST/GraphQL API design review
- `database-design-review` - Schema and query performance review
- `cloud-architecture-review` - Azure cloud architecture review
- `performance-review` - Scalability and performance review

Each skill is a directory with a `SKILL.md` file containing YAML frontmatter and instructions.

## Prompts

Custom slash commands for Copilot (auto-installed to `.github/prompts/`):

- `/generate_architecture_report` - Create comprehensive architecture review docs
- `/consolidate_review_findings` - Merge multiple review runs
- `/triage_architecture_findings` - Validate and filter findings

[Learn more about custom prompts](https://code.visualstudio.com/docs/copilot/customization/prompt-files)

## Knowledge Bases

`knowledgebases/` contains patterns and anti-patterns for:
- Architecture (SOLID, layering, coupling)
- .NET 6+ (async/await, DI, EF Core)
- API design (versioning, error handling)
- Database (indexing, query performance)
- Azure cloud (App Service, Functions, AKS)
- Performance (caching, connection pooling)

Skills automatically reference these during reviews.

## Output

Reviews generate numbered folders in `.solutions-architect/outputs/`:

- `review-report.md` - Architecture findings
- `review-context.md` - Scope and assumptions
- `review-debug.md` - Technical analysis log
