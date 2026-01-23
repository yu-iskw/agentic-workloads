# Best Practices for Implementation

When creating a new Agent Skill, adhere to the following standards from the Agent Skills specification:

## Directory & Naming

- **Structure**: Each skill must be in its own directory: `skills/<skill-name>/`.
- **File**: The main file must be named `SKILL.md`.
- **Naming Convention**:
  - Use **kebab-case** (lowercase letters, numbers, hyphens).
  - Max 64 characters.
  - Must match the directory name.
  - Example: `pdf-processing` (Good), `PDF_Helper` (Bad).

## Frontmatter & Description

Every `SKILL.md` must start with YAML frontmatter. The `description` is the most critical field for discovery.

```yaml
---
name: my-skill-name
description: Brief summary of capabilities. Use when [trigger condition/keywords].
---
```

- **Description Rules**:
  - Include **WHAT** the skill does.
  - Include **WHEN** to use it (trigger terms/phrases).
  - Keep it under 1024 characters.
  - _Example_: "Extracts text from PDF files. Use when the user needs to read, parse, or analyze PDF documents."

## Progressive Disclosure

To keep the context window efficient:

1.  **Keep `SKILL.md` Concise**: Aim for < 500 lines. It identifies the skill and provides high-level instructions.
2.  **Offload Details**: Place heavy documentation, tables, or long references in a `references/` subdirectory (e.g., `references/api-docs.md`).
3.  **Scripts**: Place executable code in a `scripts/` subdirectory.

## CLI & Script Safety

- **Verification**: When using CLI tools, always check `command --help` to verify flags and syntax; do not assume versions.
- **Error Handling**: Scripts should produce clear error messages if they fail, allowing the agent to self-correct.
- **Paths**: Use relative paths from the skill root (e.g., `scripts/analyze.py`).
