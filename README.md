# Skills for Automation

A collection of reusable, agent-agnostic skills following the standard `SKILL.md` format. Compatible with Claude Code, Codex, Cursor, Gemini CLI, Antigravity, and any other Agent Skills-compatible client.

## Included Skills

- **[`readme-and-project-site`](./readme-and-project-site/SKILL.md)** — Redesign any repository's `README.md` with dual-theme outline SVGs and build a zero-dependency interactive GitHub Pages site (`docs/index.html`) derived from the repo's real code and design language.
- **[`macos-shortcut-automation`](./macos-shortcut-automation/SKILL.md)** — Bonus macOS toolkit for turning any local script or CLI workflow into a Spotlight-triggered Shortcut or `launchd` background automation (including `WatchPaths` triggers to bypass Spotlight sandbox restrictions).

## Installation

Copy any skill folder into your agent's project-level or global skills directory:

- **Project-level**: `.agents/skills/`, `.claude/skills/`, or `.cursor/skills/`
- **Global**: `~/.claude/skills/`, `~/.codex/skills/`, `~/.gemini/config/skills/`, etc.

```zsh
git clone https://github.com/prth1234/skills-for-automation.git
cp -R skills-for-automation/readme-and-project-site ~/.claude/skills/
```
