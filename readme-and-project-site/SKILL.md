---
name: readme-and-project-site
description: >-
  Redesign a repository's README.md with custom dual-theme outline SVGs and
  build a zero-dependency interactive GitHub Pages site in docs/index.html
  derived from the repository's own design language and real code. Use when
  the user asks to upgrade, redesign, or document a repository with an
  interactive README and project page.
---

# Interactive README and Project Site

Redesign a repository's `README.md` and build a self-contained `docs/index.html` project page with a visual identity derived from the repository itself.

## Hard Rules

- Never use emojis anywhere (`README.md`, SVGs, HTML, commit messages).
- Plain, concrete wording in sentence case. No marketing filler.
- Only add or edit `README.md` and files under `docs/`. Never touch application code, tests, CI, lockfiles, or configs.
- Use relative paths only for repo assets.
- Content must be accurate to the repo's real code; never invent features, commands, outputs, or numbers.
- No markdown tables in `README.md` (present structured info as clickable SVG cards or lists; long reference tables may live inside `<details>`).

## 1. Derive the Design Brief

Inspect the repo deeply (`README.md`, manifests, configs, source, tests, CI, existing UI/CSS/CLI output) and write a design brief before editing:

1. **Sources**: Check web/app UI tokens -> mobile/desktop themes -> brand signals -> CLI output -> domain aesthetic.
2. **Brief**: 4-6 hex values (dark + light), typography stack, shape language (outline-only, border radius, stroke weight), density, motion character, and voice.
3. **Plan**: List every `docs/assets/*.svg` graphic, every `docs/index.html` interaction, and the exact real repo data backing each one.
4. **Stop for approval** before creating the branch and generating files.

## 2. SVG Blending & Technical Rules

- **No background rects, outer frames, or top accent bars**: `fill="none"`, thin stroke (`1px`-`1.5px`), transparent insides so graphics sit directly on GitHub's page.
- **Dual theme**: Use CSS classes inside each SVG with `@media (prefers-color-scheme: light)` (including gradient `<stop>` classes).
- **Sizing & layout**: `viewBox` width `900` (or smaller for single cards), body `12.5`-`13px`, card titles `16`-`19px`, display titles `36`-`60px`. Keep text at least `20px` inside box edges and put status pills on their own row.
- **No `<foreignObject>`**, external fonts, external images, or scripts inside SVGs. Unique filter/gradient IDs per file. Every SVG must parse as valid XML.
- **Reduced motion**: Disable CSS/SMIL animations under `@media (prefers-reduced-motion: reduce)`.

## 3. GitHub README Interactivity

- **Clickable cards**: Render each module/feature/command as its own small SVG wrapped in `<a href="..." title="...">` inside a centered `<p align="center">` with fixed percentage widths (never HTML layout tables).
- **Navigation bar**: Centered row of clickable pill SVGs under the hero jumping to README anchors and the live `docs/` site.
- **Expandable sections**: `<details><summary>` for step-by-step flows, config/env references, project tree, and test commands.
- **Animated demos**: Auto-cycling scenario carousel SVG (with plain-text list fallback) and animated CLI typing SVG using real commands/outputs.
- **Live badges**: `shields.io` badges only for things the repo actually has, linked to their source.

## 4. Self-Contained Project Page (`docs/index.html`)

- Single file with inline CSS and JS, zero external dependencies, matching the exact same design brief.
- Include interactions that fit the repo: looping CLI simulator (Replay/Skip), step-through architecture diagram (Prev/Next/Play/Pause + arrow keys), deep-linked tabs (`#tab=...`) with Copy buttons, live search/filter over real modules/commands, hover/focus card details, and a system-aware Light/Dark theme toggle.
- Verify locally (`python3 -m http.server`) on desktop and mobile widths with zero console errors.

## 5. Validate & Commit

1. Work on branch `docs/readme-and-site`.
2. Validate: all SVGs parse as XML; zero emojis; no background/frame rects; no top accent bars; no markdown tables; all links/images resolve; all claims match real code.
3. Commit locally (`docs: interactive README and project page`) without pushing.
4. Summarize the design brief, assumptions, interactive features, and GitHub Pages steps (`Settings` -> `Pages` -> deploy from branch -> `/docs`).
