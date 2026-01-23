# Implement Tool Wrapper Skill

This skill helps you create a new Agent Skill that wraps an existing CLI tool or API.

## Description

Use this skill when you need to expose a CLI tool (e.g., `kubectl`, `aws`, `git`) to an agent. It provides a template focused on tool authorization, command usage, and error handling.

## Workflow

1. **Identify Tool**: Determine the CLI tool or API to wrap.
2. **Check Help Message**: Run `[tool-name] --help` to confirm flags and subcommands.
3. **Create Directory**: Ensure `skills/<tool-name>-wrapper/` exists.
4. **Create SKILL.md**: Use the template below.

## SKILL.md Template

```markdown
---
name: [tool-name]-wrapper
description: Interface for the [Tool Name] CLI/API
allowed-tools: [bash, [tool-name]]
---

# [Tool Name] Wrapper

This skill wraps the [Tool Name] CLI to provide safe and structured access for agents.

## Supported Commands

The following commands are authorized and recommended:

- `[command 1]`: [Description of what it does]
  - Example: `[tool-name] [command 1] --flag`
- `[command 2]`: [Description]

## Usage Guidelines

- **Do**: Use `--json` output when available for easier parsing.
- **Don't**: specific dangerous flags (e.g., `--force`) without explicit user request.

## Error Handling

- If `[Error X]` occurs, try running `[Recovery Command]`.
- Common exit codes:
  - `1`: General error (check logs).
```
