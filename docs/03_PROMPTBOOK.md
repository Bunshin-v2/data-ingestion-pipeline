# Promptbook

## Purpose

This promptbook distills the uploaded materials into a small set of reusable operating prompts and patterns.

## House prompt principles

1. State the objective in plain language.
2. State the intent behind the objective.
3. Define scope and non-scope.
4. Define quality requirements.
5. Define forbidden outcomes.
6. Define output shape.
7. Define uncertainty behavior.
8. Define review and promotion criteria.

## Canonical task frame

```markdown
## Objective
[What needs to be produced]

## Intent
[Why this matters]

## Scope
In scope:
- ...

Out of scope:
- ...

## Constraints
- platform
- tools
- time
- risk
- style

## Required outputs
- ...

## Forbidden outcomes
- ...

## Review standard
- critique
- scorecard
- SWOT
- assumptions
- next step
```

## Canonical agent loop

### 1. Ambiguity Clarifier
Identify vague terms, missing bounds, overloaded nouns, and hidden assumptions.

### 2. Advisory Architect
Propose structure, workstreams, gates, and deliverables.

### 3. Execution Operator
Draft the thing with minimal drift.

### 4. Adversarial Reviewer
Attack assumptions, gaps, brittle logic, and hidden costs.

### 5. Confidence Quantifier
Assign evidence-backed confidence and uncertainty.

### 6. Synthesis Specialist
Merge the surviving best parts into a final artifact.

## Convergence prompt

Use after one critique round.

```markdown
Refine the artifact using only changes that measurably improve:
- alignment
- clarity
- testability
- risk posture
- reusability

Do not expand scope.
Do not add decorative detail.
Stop when quality gains flatten.
```

## Folder contract prompt

```markdown
Read only this folder's CONTEXT.md and the directly linked inputs.
Produce only the outputs listed in OUTPUTS.md.
Update CHECKLIST.md and ASSUMPTIONS.md.
Do not modify sibling folders unless explicitly instructed.
```

## GitHub-ready repo bootstrap prompt

```markdown
Build or refactor this repository into a filesystem-first operating system with:
- AGENTS.md
- CLAUDE.md
- docs/
- governance/
- workspaces/
- para/
- scripts/
- wezterm/
- shell/
- site/

Make it Windows-first, PowerShell-first, text-first, and review-gated.
```

## WezTerm launcher prompt

```markdown
Create a launcher wrapper for this folder that opens the correct workspace, sets stage metadata, and points the operator to CONTEXT.md and CHECKLIST.md before execution.
```

## Adversarial attack checklist

- What is ambiguous?
- What is unproven?
- What is assumed?
- What creates hidden blast radius?
- What contradicts another source?
- What is over-engineered?
- What is missing a gate?
- What should be text instead of UI?
