<div align="center">
  <img src="docs/assets/hero.svg" alt="Skills for Automation" width="100%" />
</div>

<p align="center">
  <a href="#skills" title="Browse included skills"><img src="docs/assets/nav-skills.svg" alt="Skills" height="36" /></a>
  <a href="#how-it-works" title="See how progressive disclosure works"><img src="docs/assets/nav-how.svg" alt="How it works" height="36" /></a>
  <a href="#install" title="Install skills globally or per project"><img src="docs/assets/nav-install.svg" alt="Install" height="36" /></a>
  <a href="#skill-format" title="Inspect the SKILL.md format"><img src="docs/assets/nav-format.svg" alt="Skill format" height="36" /></a>
  <a href="https://prth1234.github.io/skills-for-automation/" title="Open the interactive project page"><img src="docs/assets/nav-site.svg" alt="Project page" height="36" /></a>
</p>

<p align="center">
  <a href="https://github.com/prth1234/skills-for-automation/commits/main" title="Latest commit on main"><img src="https://img.shields.io/github/last-commit/prth1234/skills-for-automation?style=flat-square&color=38bdf8&labelColor=0d1117" alt="Last commit" /></a>
  <a href="https://github.com/prth1234/skills-for-automation/stargazers" title="GitHub stars"><img src="https://img.shields.io/github/stars/prth1234/skills-for-automation?style=flat-square&color=34d399&labelColor=0d1117" alt="Stars" /></a>
</p>

<div align="center">
  <img src="docs/assets/terminal.svg" alt="Cloning and installing skills-for-automation" width="100%" />
</div>

<br/>

## Skills

Click any card to open its `SKILL.md` runbook directly.

<p align="center">
  <a href="readme-and-project-site/SKILL.md" title="Open readme-and-project-site/SKILL.md"><img src="docs/assets/card-readme-site.svg" alt="readme-and-project-site" width="48%" /></a>
  <a href="macos-shortcut-automation/SKILL.md" title="Open macos-shortcut-automation/SKILL.md"><img src="docs/assets/card-macos-shortcut.svg" alt="macos-shortcut-automation" width="48%" /></a>
</p>

<details>
<summary><b>Detailed skill reference</b></summary>

<br/>

- **`readme-and-project-site`** ([SKILL.md](readme-and-project-site/SKILL.md)) — Designs a repository-specific visual brief from real manifests, tokens, and CLI output; generates dual-theme outline-only SVGs; rewrites `README.md` with clickable cards and `<details>` accordions; and builds a zero-dependency `docs/index.html` GitHub Pages site.
- **`macos-shortcut-automation`** ([SKILL.md](macos-shortcut-automation/SKILL.md)) — Optional macOS workflow toolkit for wrapping local scripts in Spotlight-launched Shortcuts and on-demand `launchd` `WatchPaths` triggers via [install_trigger_agent.sh](macos-shortcut-automation/scripts/install_trigger_agent.sh).

</details>

## How it works

<div align="center">
  <img src="docs/assets/flow.svg" alt="Discover, activate, execute, and verify flow" width="100%" />
</div>

Skills use progressive disclosure: your agent only reads the `name` and `description` frontmatter at startup, then loads the full `SKILL.md` runbook and bundled helper scripts on demand when a matching task arrives.

## Install

<div align="center">
  <img src="docs/assets/carousel.svg" alt="Three installation modes: project-scoped, global user, and macOS Spotlight bonus" width="100%" />
</div>

1. **Project-scoped (shared via Git)**: Copy any skill folder into `.agents/skills/`, `.claude/skills/`, or `.cursor/skills/` inside your repository.
2. **Global user (all projects)**: Copy into `~/.claude/skills/`, `~/.codex/skills/`, or `~/.gemini/config/skills/`.
3. **macOS Spotlight cherry on top**: Use `macos-shortcut-automation` to bind any local script to `Cmd + Space` and an on-demand `launchd` trigger.

```zsh
git clone https://github.com/prth1234/skills-for-automation.git
cp -R skills-for-automation/readme-and-project-site ~/.claude/skills/
```

<details>
<summary><b>Client directory quick reference</b></summary>

<br/>

- **Claude Code**: `.claude/skills/<skill>/` or `~/.claude/skills/<skill>/`
- **Codex**: `.agents/skills/<skill>/` or `~/.codex/skills/<skill>/`
- **Cursor**: `.cursor/skills/<skill>/` or `~/.cursor/skills/<skill>/`
- **Gemini CLI / Antigravity**: `.agents/skills/<skill>/` or `~/.gemini/config/skills/<skill>/`

</details>

## Skill format

<details>
<summary><b>Directory structure and SKILL.md frontmatter</b></summary>

<br/>

```text
<skill-name>/
  SKILL.md          # Required: YAML frontmatter (name, description) + runbook
  scripts/          # Optional: executable helpers referenced by SKILL.md
  references/       # Optional: deep-dive docs loaded only when needed
```

Every `SKILL.md` begins with:

```yaml
---
name: my-automation-skill
description: >-
  What this skill does and when the agent should activate it.
---
```

</details>

<br/>

<div align="center">
  <img src="docs/assets/footer.svg" alt="Write once. Load anywhere." width="100%" />
</div>
