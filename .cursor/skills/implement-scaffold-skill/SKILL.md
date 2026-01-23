# Implement Scaffold Skill

This skill helps you create a new Agent Skill focused on generating code or project structures.

## Description

Use this skill when you need an agent to consistently generate boilerplate code, configuration files, or project skeletons (e.g., "create-react-component", "init-microservice").

## Workflow

1. **Identify Component**: What are we scaffolding?
2. **Create Directory**: Ensure `skills/scaffold-<component>/` exists.
3. **Create SKILL.md**: Use the template below.

## SKILL.md Template

````markdown
---
name: scaffold-[component]
description: Generates boilerplate for [Component Type]
---

# [Component] Scaffolding

This skill generates a standard [Component] structure.

## File Structure

Create the following files:

- `path/to/[name].ts`: Main logic
- `path/to/[name].test.ts`: Unit tests
- `path/to/README.md`: Documentation

## Code Conventions

- Use [Library X] for [Feature].
- Follow [Style Guide] (e.g., functional components, async/await).
- Add JSDoc comments to all public functions.

## Templates

### Main File (`[name].ts`)

```typescript
// [Insert Code Template]
export const [Name] = () => {
  // ...
};
```
````

### Test File (`[name].test.ts`)

```typescript
// [Insert Test Template]
```

```

```
