# Supported Platforms

The Agent Skills are designed to be compatible across various AI coding assistant environments.

## Platform Detection Logic

| Platform    | Detection Signal       | Target Skill Path      |
| ----------- | ---------------------- | ---------------------- |
| Cursor      | Presence of `.cursor/` | `.cursor/skills/`      |
| Claude Code | Usage of `~/.claude/`  | `~/.claude/skills/`    |
| Gemini CLI  | Environment variables  | Project-root `skills/` |
| Codex       | Presence of `.codex/`  | `.codex/skills/`       |

## Path Conventions

Always use relative paths from the skill root for all internal references.
