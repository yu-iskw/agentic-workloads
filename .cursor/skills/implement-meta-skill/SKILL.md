# Implement Meta Skill

This skill helps you create a new Agent Skill that orchestrates other skills.

## Description

Use this skill when you need a high-level manager to coordinate multiple specialized skills (e.g., "release-manager" calling "git-skill" and "deploy-skill").

## Workflow

1. **Identify Goal**: What is the high-level mission?
2. **Verify Dependencies**: Ensure that any commands delegated to sub-skills have been verified via `--help` in those skills.
3. **Create Directory**: Ensure `skills/orchestrate-<mission>/` exists.
4. **Create SKILL.md**: Use the template below.

## SKILL.md Template

```markdown
---
name: orchestrate-[mission]
description: High-level coordination for [Mission]
---

# Mission: [Mission Name]

This skill orchestrates the [Mission] by delegating to specialized skills.

## Dependencies (Sub-Skills)

- `[skill-a]`: For [Task A]
- `[skill-b]`: For [Task B]

## Execution Plan

1.  **Preparation**:
    - Call `[skill-a]` to prepare the environment.
    - _Decision Point_: If preparation fails, abort.

2.  **Execution**:
    - Call `[skill-b]` to perform the main task.
    - Ensure inputs from Step 1 are passed correctly.

3.  **Verification**:
    - Call `[skill-a]` again to verify final state.

## Routing Logic

- If User asks for [X], use `[skill-a]`.
- If User asks for [Y], use `[skill-b]`.
```
