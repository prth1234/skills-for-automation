<div align="center">
  <img src="docs/assets/hero.svg" alt="Skills for Automation" width="100%" />
</div>

<p align="center">
  <a href="#skills" title="Browse available skills"><img src="docs/assets/nav-skills.svg" alt="01 Skills" height="34" /></a>
  <a href="#mechanics" title="See how progressive disclosure works"><img src="docs/assets/nav-how.svg" alt="02 Mechanics" height="34" /></a>
  <a href="#install" title="Install into Claude Code, Codex, Cursor, or Antigravity"><img src="docs/assets/nav-install.svg" alt="03 Install" height="34" /></a>
  <a href="#spec" title="Inspect the SKILL.md format"><img src="docs/assets/nav-format.svg" alt="04 Spec" height="34" /></a>
  <a href="https://prth1234.github.io/skills-for-automation/" title="Open the interactive field manual"><img src="docs/assets/nav-site.svg" alt="Live Site" height="34" /></a>
</p>

<p align="center">
  <a href="https://github.com/prth1234/skills-for-automation/commits/main" title="Latest commit on main"><img src="https://img.shields.io/github/last-commit/prth1234/skills-for-automation?style=flat-square&color=a855f7&labelColor=0d1117" alt="Last commit" /></a>
  <a href="https://github.com/prth1234/skills-for-automation/stargazers" title="GitHub stars"><img src="https://img.shields.io/github/stars/prth1234/skills-for-automation?style=flat-square&color=ec4899&labelColor=0d1117" alt="Stars" /></a>
</p>

<div align="center">
  <img src="docs/assets/terminal.svg" alt="Repository tree and quick install commands" width="100%" />
</div>

<br/>

## Skills

Select a blueprint card to open its `SKILL.md` runbook.

<p align="center">
  <a href="readme-and-project-site/SKILL.md" title="Open readme-and-project-site/SKILL.md"><img src="docs/assets/card-readme-site.svg" alt="readme-and-project-site" width="48%" /></a>
  <a href="macos-shortcut-automation/SKILL.md" title="Open macos-shortcut-automation/SKILL.md"><img src="docs/assets/card-macos-shortcut.svg" alt="macos-shortcut-automation" width="48%" /></a>
</p>

<details>
<summary><b>Manifest notes and included scripts</b></summary>

<br/>

- **`readme-and-project-site`** ([SKILL.md](readme-and-project-site/SKILL.md)) — Inspects a repository's real code, manifests, and UI/CLI tokens to write a design brief, generates dual-theme outline SVGs, rewrites `README.md`, and builds a zero-dependency `docs/index.html` site.
- **`macos-shortcut-automation`** ([SKILL.md](macos-shortcut-automation/SKILL.md)) — Optional macOS workflow toolkit that wraps any local script in a Spotlight Shortcut and an on-demand `launchd` `WatchPaths` trigger via [install_trigger_agent.sh](macos-shortcut-automation/scripts/install_trigger_agent.sh).

</details>

## Mechanics

<div align="center">
  <img src="docs/assets/flow.svg" alt="Frontmatter index, match, run scripts, verify output" width="100%" />
</div>

1. **Frontmatter index**: At session start, your agent reads only `name` and `description` from each `SKILL.md`.
2. **On-demand activation**: When a task matches, the agent loads the full `SKILL.md` runbook into context.
3. **Bundled helpers**: Any scripts in `scripts/` execute directly without re-inventing boilerplate.

## Install

<div align="center">
  <img src="docs/assets/carousel.svg" alt="Project-scoped, global user, and macOS Spotlight install modes" width="100%" />
</div>

```zsh
git clone https://github.com/prth1234/skills-for-automation.git
cp -R skills-for-automation/readme-and-project-site ~/.claude/skills/
```

<details>
<summary><b>Target directories by client</b></summary>

<br/>

- **Claude Code**: `.claude/skills/<skill>/` or `~/.claude/skills/<skill>/`
- **Codex**: `.agents/skills/<skill>/` or `~/.codex/skills/<skill>/`
- **Cursor**: `.cursor/skills/<skill>/` or `~/.cursor/skills/<skill>/`
- **Gemini CLI / Antigravity**: `.agents/skills/<skill>/` or `~/.gemini/config/skills/<skill>/`

</details>

## Spec

<details>
<summary><b>Skill folder layout and YAML frontmatter</b></summary>

<br/>

```text
<skill-name>/
  SKILL.md          # Required: YAML frontmatter (name, description) + runbook
  scripts/          # Optional: executable helpers referenced by SKILL.md
  references/       # Optional: deep-dive docs loaded only when needed
```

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
