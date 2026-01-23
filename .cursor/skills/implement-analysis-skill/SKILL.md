# Implement Analysis Skill

This skill helps you create a new Agent Skill for reasoning, debugging, or auditing tasks.

## Description

Use this skill when the task requires analysis, investigation, or "thinking" rather than just execution (e.g., "analyze-logs", "security-audit").

## Workflow

1. **Identify Analysis Task**: What are we analyzing?
2. **Research Tools**: Check help messages (`--help`) of tools like `grep`, `log-cli`, etc., to find relevant analysis flags.
3. **Create Directory**: Ensure `skills/analyze-<subject>/` exists.
4. **Create SKILL.md**: Use the template below.

## SKILL.md Template

```markdown
---
name: analyze-[subject]
description: Guidelines for analyzing and debugging [Subject]
---

# [Subject] Analysis

This skill provides a framework for investigating [Subject].

## Investigation Strategy

1.  **Symptom Matching**:
    - If [Symptom A], check [Log File 1].
    - If [Symptom B], check [Service Status].

2.  **Data Gathering**:
    - Run `grep [Pattern] [File]` to find errors.
    - Use `curl` to test endpoints.

## Evaluation Criteria

- **Critical**: Service is down or data loss risk.
- **Warning**: Performance degradation.
- **Info**: Configuration noise.

## Report Format

Produce a report in the following structure:

### Executive Summary

[Brief overview]

### Findings

- **Issue 1** (Severity: [Level]): [Description]
  - _Evidence_: [Log snippet]
  - _Recommendation_: [Fix]
```
