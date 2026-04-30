# Claude-Centric Agentic OS

A GitHub-ready, Windows-first, Claude-centric promptbook + operating system scaffold synthesized from the uploaded source set.

## What this package is

This repository turns the source materials into one opinionated operating model:

- **Filesystem-first orchestration** inspired by Interpreted Context Methodology
- **Sequential, review-gated execution** inspired by Claude Flow and the evaluation harness
- **Advisory + adversarial + execution + synthesis** agent interplay, but staged to avoid chaos
- **PowerShell 7 + WezTerm operator cockpit** as the primary Windows 11 control surface
- **Text-first intelligence portal** rather than dashboard-heavy abstraction
- **PARA + stage folders + folder-local launchers + folder-local index.html**
- **GitHub-ready docs, scripts, prompts, and governance scaffolding**

## What it contains

- `docs/` — master execution blueprint, source synthesis, contradictions, promptbook, operating system manual
- `agents/` — agent contracts for advisory, adversarial, execution, synthesis, ambiguity, confidence
- `workspaces/` — stage-based ICM-style workspaces with `CONTEXT.md` contracts
- `para/` — Projects / Areas / Resources / Archive structure with launcher scripts
- `wezterm/` — WezTerm config and launcher conventions
- `shell/` — PowerShell profile helpers, aliases, guardrails
- `scripts/` — index builders, repo bootstrap, launcher wrappers
- `site/` — text-first local portal + reports index
- `source_materials/` — original uploaded artifacts copied in for traceability
- `reports/` — metadata inventory, overlap analysis, contradictions, reusable patterns

## Primary design decisions

1. **PowerShell 7 is the first-class shell** on Windows 11.
2. **WezTerm is the orchestration surface, not the logic engine.**
3. **The filesystem is the main workflow architecture.**
4. **All major writes are sequential and review-gated.**
5. **Adversarial and advisory agents do not edit the same artifact simultaneously.**
6. **HTML is a text-first portal, not a decorative dashboard.**
7. **Folder-local launcher scripts and folder-local `index.html` files are part of the baseline.**
8. **The repo is Claude-centric, but intentionally portable to Codex, Fabric, Copilot, and similar tools.**

## Recommended execution order

1. Read `docs/01_MASTER_EXECUTION_BLUEPRINT.md`
2. Read `docs/02_UNIFIED_OPERATING_SYSTEM.md`
3. Read `docs/03_PROMPTBOOK.md`
4. Read `reports/02_CONTRADICTIONS_OVERLAPS_PATTERNS.md`
5. Run `scripts/bootstrap-repo.ps1`
6. Run `scripts/build-folder-index.ps1`
7. Open `site/index.html`
8. Wire `wezterm/wezterm.lua` into your local WezTerm config

## Current maturity

This is a **foundation package**, not a finished product. It gives you the operating system, governance, launchers, stage contracts, and portal skeleton so you can begin iterating immediately.

## Non-goals

- flashy dashboards
- over-automated unsafe write flows
- WSL-first assumptions
- framework sprawl without evidence
- hidden memory and opaque orchestration

## License

MIT


## Added handoff pack

- `docs/06_HIGH_FIDELITY_STRATEGIC_HANDOFF.md`
- `docs/07_HITL_ASKUSERQUESTION_PACK.md`
- `governance/zero-assumptions-policy.md`
