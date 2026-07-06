# Platform Integrations

This directory contains platform-specific configuration files for using the AI Software Factory (ASF) with different AI coding assistants.

## Principle

The **canonical content** lives in:

- `agents/` — Agent definitions (12 roles)
- `prompts/` — Reusable prompts
- `templates/` — Artifact templates
- `checklists/` — Quality gate checklists
- `contracts/` — Agent handoff protocols

Platform-specific files in this directory reference and adapt the canonical content — they do **not** duplicate it.

## Available Integrations

| Platform           | File                                   | Purpose                   |
| ------------------ | -------------------------------------- | ------------------------- |
| **GitHub Copilot** | `.github/copilot-instructions.md`      | Project-wide instructions |
| **GitHub Copilot** | `.github/agents/*.agent.md`            | Agent role definitions    |
| **GitHub Copilot** | `.github/prompts/*.prompt.md`          | Slash commands            |
| **Claude Code**    | `integrations/claude-code/CLAUDE.md`   | Agent instructions        |
| **Cursor**         | `integrations/cursor/.cursorrules`     | AI rules                  |
| **Windsurf**       | `integrations/windsurf/.windsurfrules` | AI rules                  |

## Adding New Platforms

1. Create a new directory: `integrations/[platform]/`
2. Add the platform-specific config file
3. Reference canonical content in `agents/`, `prompts/`, `templates/`
4. Update this README
