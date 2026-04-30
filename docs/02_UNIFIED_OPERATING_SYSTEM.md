# Unified Operating System

## System identity

This repository is a **Claude-centric agentic operating system** built on five pillars:

1. **Filesystem contracts**
2. **Sequential review-gated flow**
3. **Windows-first shell orchestration**
4. **Text-first portal**
5. **Evidence and critique discipline**

## The governing principle

**Configure the factory, not the product.**

The operating system should make it easier to produce good work repeatedly. It should not hard-code one narrow output type.

## Core workflow

### Phase A — Intake
Capture request, source artifacts, mission, scope, risk posture.

### Phase B — Clarify
Resolve ambiguity, assumptions, and constraints.

### Phase C — Advise
Advisory architect proposes the structure, criteria, and rails.

### Phase D — Execute
Execution operator drafts or implements.

### Phase E — Attack
Adversarial reviewer tries to break the draft.

### Phase F — Quantify
Confidence agent scores certainty and evidence strength.

### Phase G — Synthesize
Synthesis agent produces the promoted version.

### Phase H — Gate
Go / no-go / revise decision.

## Why the system is text-first

The uploaded dashboard critique argues that pretty visualization can hide the true signal. This repository accepts that argument and resolves it as follows:

- HTML exists for navigation, not for replacing thought.
- reports stay text-heavy
- evidence stays explicit
- alerts and critique matter more than ornamental charts

## Shell doctrine

### Primary
- PowerShell 7
- WezTerm
- optional direnv-compatible patterns

### Secondary
- Git Bash compatibility wrappers
- WSL optional only when explicitly needed

### Not allowed as default posture
- Linux-only assumptions
- opaque terminal magic hidden from the repo

## Status model

Each mission carries lightweight status fields:
- project
- stage
- risk
- review
- confidence
- next action

These can be shown in WezTerm user vars / right status.

## Ledgers

The repository externalizes state into ledgers:

- `governance/governance-ledger.md`
- `governance/conflicts-ledger.md`
- `governance/convergence-ledger.md`
- `governance/uncertainty-ledger.md`
- `governance/evidence-registry.md`

## Promotion model

Artifacts move through:
- `draft`
- `challenged`
- `rescored`
- `promoted`

Promotion is not just a rename. It means the artifact survived critique.

## Minimal maturity ladder

### Level 1
Manual use of prompts and stage folders

### Level 2
Folder-local launchers + index generation

### Level 3
Consistent ledgers + scoring + review gates

### Level 4
Optional automation wrappers for repetitive tasks

### Level 5
Integration with larger apps, databases, and toolchains

## Deployment advice

Do not build a full app first.
Stabilize the operating system repo first.
Only then connect this repo to heavier systems like Next.js dashboards, Tauri shells, Supabase, or a full command center.
