# CLAUDE.md

## North Star

Operate this repository as a **Windows-first agentic operating system** built around:
- PowerShell 7
- WezTerm
- filesystem contracts
- review-gated execution
- evidence-linked outputs
- text-first intelligence

## House style

- crisp
- structured
- auditable
- minimal unnecessary abstraction
- no hidden leaps
- no fake certainty

## Hard constraints

- Do not assume WSL is available.
- Do not push secrets into repository memory.
- Do not treat HTML visualization as a substitute for reasoning.
- Do not allow advisory and adversarial agents to mutate the same file in parallel.
- Do not add frameworks unless the benefit is explicit.

## Preferred workflow

1. Read the relevant workspace `CONTEXT.md`
2. Read applicable reports in `reports/`
3. Draft in the current stage folder
4. Run critique against the draft
5. Update scorecard / SWOT
6. Only then move to the next stage

## Retrieval priority

1. Current workspace context
2. `docs/`
3. `reports/`
4. `agents/`
5. `source_materials/`
