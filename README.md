# Skills for Automation

Reusable, agent-agnostic skills following the standard `SKILL.md` format (compatible with Claude Code, Codex, Cursor, Gemini CLI, Antigravity, and other Agent Skills-compatible tools).

## Available Skills

- **[`macos-shortcut-automation`](./macos-shortcut-automation/SKILL.md)**: Guide and toolkit for building reliable macOS Spotlight-triggered Shortcuts and `launchd` background automations around any local script or CLI workflow.

## Installation

Copy any skill folder into your agent's skills directory (project-level or global):

- **Project-level**: `.agents/skills/`, `.claude/skills/`, or `.cursor/skills/`
- **Global**: `~/.claude/skills/`, `~/.codex/skills/`, `~/.gemini/config/skills/`, etc.

Example:

```zsh
git clone https://github.com/prth1234/skills-for-automation.git
cp -R skills-for-automation/macos-shortcut-automation ~/.claude/skills/
```
