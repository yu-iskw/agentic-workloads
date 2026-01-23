# Implement Workflow Skill

This skill helps you create a new Agent Skill that defines a Standard Operating Procedure (SOP) or workflow.

## Description

Use this skill when you need to teach an agent a specific multi-step process (e.g., "deploy-to-staging", "onboard-user"). It ensures consistency and verification at each step.

## Workflow

1. **Identify Process**: Define the goal of the workflow.
2. **Check Command Help**: Verify CLI flags and arguments for any tools involved via `--help`.
3. **Create Directory**: Ensure `skills/<process-name>/` exists.
4. **Create SKILL.md**: Use the template below.

## SKILL.md Template

```markdown
---
name: [process-name]
description: Step-by-step workflow for [Process Name]
---

# Workflow: [Process Name]

This skill guides you through the process of [Process Name]. Follow these steps exactly.

## Prerequisites

Before starting, ensure:

- [ ] You are connected to [Environment].
- [ ] Tool [X] is installed.

## Steps

1.  **Initiate**:
    - Run `[Command]` to start.
    - _Verification_: Check that output contains "Started".

2.  **Execute**:
    - Run `[Command]` to perform the main task.
    - _Verification_: Verify file [X] exists.

3.  **Finalize**:
    - Run `[Command]` to cleanup.
    - _Verification_: Ensure exit code is 0.

## Rollback / Failure Handling

If any step fails:

1.  Run `[Rollback Command]`.
2.  Report the error to the user.
```
