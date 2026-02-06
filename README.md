# Agentic Workloads

Agentic Workloads is a comprehensive hub for standardized [Agent Skills](https://agentskills.io) and orchestrator Agents. It is designed to empower AI coding assistants—such as **Cursor**, **Claude Code**, and **Gemini CLI**—with high-quality, reusable instructions for common and complex software engineering tasks.

By providing a structured library of skills and agents, this repository ensures consistency, reliability, and security across various development environments and project types.

---

## 🏗️ Architecture

The repository is organized into source artifacts and tool-specific meta-resources to support both local development and global synchronization.

- **`skills/`**: The core library of reusable Agent Skills. Organized by domain (e.g., `software_development/go/`), these follow the [Agent Skills Specification](https://agentskills.io) and are designed to be portable across different AI tools.
- **`agents/`**: Higher-level orchestrator agents. These agents coordinate multiple specialized skills, detecting project context (like language and framework) to delegate tasks to the most appropriate skill.
- **`.cursor/`**: Meta-resources and specialized tools for the Cursor IDE:
  - `.cursor/skills/`: Meta-skills used _within_ this repository to maintain and create new skills (e.g., `implement-agent-skill`).
  - `.cursor/agents/`: Cursor-specific agents, such as the _Agent Skill Consultant_.
  - `.cursor/rules/`: IDE-level rules that enforce project standards, coding conventions, and workflow integrity.

---

## 🚀 Getting Started

### Prerequisites

- **[Trunk](https://trunk.io/)**: Used for universal linting and formatting.
- **AI Coding Assistant**: Cursor, Claude Code, or Gemini CLI.

### Installation & Synchronization

While the skills can be used directly from this repository, you can synchronize them to your global Claude Code configuration for use in any project:

```bash
# Synchronize all skills and agents to ~/.claude/
make sync
```

This command executes `sync_skills.sh` and `sync_agents.sh`, using `rsync` to mirror the artifacts to:

- `~/.claude/skills/agentic-workloads/`
- `~/.claude/agents/agentic-workloads/`

### Installation via skills.sh

You can also install these skills using [skills.sh](https://skills.sh/):

```bash
# Install all skills from this repository
npx skills add yu-iskw/agentic-workloads
```

---

## 🛠️ Key Components

### Featured Skills

| Skill                                                                                              | Description                                                       |
| :------------------------------------------------------------------------------------------------- | :---------------------------------------------------------------- |
| **[Solve Root Problem](skills/general/problem-solving/SKILL.md)**                                  | Systematic evaluation of solution approaches with scoring.        |
| **[Implement Agent Skills](skills/software_development/implement-agent-skills/SKILL.md)**          | A meta-skill to scaffold new skills following best practices.     |
| **[Go Upgrade Workflow](skills/software_development/go/go-upgrade-workflow/SKILL.md)**             | Safe, multi-step dependency upgrades for Go projects.             |
| **[Node Upgrade Workflow](skills/software_development/node/node-upgrade-workflow/SKILL.md)**       | Comprehensive upgrade paths for npm, pnpm, yarn, and bun.         |
| **[Python Upgrade Workflow](skills/software_development/python/python-upgrade-workflow/SKILL.md)** | Secure dependency management for uv, poetry, pipenv, and pip.     |
| **[Security Audit](skills/software_development/security-vulnerability-audit/SKILL.md)**            | Automated vulnerability scanning using `trivy` and `osv-scanner`. |

### Featured Agents

- **[Dependency Manager](agents/software_development/dependency-manager.md)**: An intelligent orchestrator that detects project types and automatically selects the correct upgrade workflow skill.

---

## 👩‍💻 Development

### Standards

All contributions must adhere to the [Agent Skills Specification](https://agentskills.io). This ensures that skills remain modular, testable, and compatible across different AI agents.

### Creating a New Skill

To maintain consistency, always use the built-in meta-skill when creating a new skill in this repository:

1. Open this repository in **Cursor**.
2. Trigger the `implement-agent-skill` meta-skill.
3. Follow the guided workflow to analyze requirements, select a template, and scaffold the new `SKILL.md`.

### Quality Assurance

We use **Trunk** to maintain high standards for all markdown, shell scripts, and configuration files.

```bash
# Run all linters (ShellCheck, Markdownlint, Yamllint, etc.)
make lint

# Automatically format all files
make format
```

---

## ⚖️ License

This project is licensed under the **Apache License 2.0**.
