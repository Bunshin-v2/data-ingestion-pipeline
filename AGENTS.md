# AGENTS.md

## Purpose

This repository is optimized for a **Claude-centric**, **filesystem-first**, **review-gated** operating model.

## Global rules

1. Prefer **sequential execution** for any write-capable or dependency-coupled task.
2. Use **parallelism only for read-only analysis** that cannot create state conflicts.
3. Use the **advisory -> execution -> adversarial -> synthesis** loop as the default pattern.
4. Treat ambiguous terms as blocked until clarified or explicitly bounded.
5. Preserve a text-first posture. Dashboards and HTML are navigational shells, not the main intelligence layer.
6. PowerShell 7 is the canonical shell. Bash/WSL are secondary compatibility paths only.
7. Every major artifact must have:
   - objective
   - scope
   - assumptions
   - evidence links
   - critique
   - next step
8. Keep memory externalized in files whenever possible.
9. No destructive actions without an explicit human checkpoint.
10. When in doubt, choose the path with the lowest blast radius and highest traceability.

## Default agent order

1. `agents/clarify/ambiguity-clarifier.md`
2. `agents/advisory/advisory-architect.md`
3. `agents/execution/execution-operator.md`
4. `agents/adversarial/adversarial-reviewer.md`
5. `agents/confidence/confidence-quantifier.md`
6. `agents/synthesis/synthesis-specialist.md`

## Output standard

For meaningful work, produce:
- open questions or explicit assumptions
- restated objective
- outline
- plan
- execution / draft
- critique
- scorecard
- SWOT
- optimization path
- final output
