# Contradictions, Overlaps, and Reusable Patterns

## Executive read

The source set is more complementary than contradictory, but there are several tensions that must be normalized into one operating model.

## Contradictions / tensions

### 1. Sequential-first vs multi-agent richness
- Claude Flow and several materials strongly prefer sequential execution.
- USACF introduces many specialized agents and can tempt parallel sprawl.

**Resolution**  
Use many agents, but schedule them in staged sequence for write-capable work. Allow parallelism only for read-only analysis.

### 2. Filesystem simplicity vs framework accumulation
- ICM argues for folders and markdown as the architecture.
- Other materials mention larger orchestration ecosystems and advanced toolchains.

**Resolution**  
The filesystem is the source of truth. External frameworks are adapters, not the core architecture.

### 3. Text-first intelligence vs index.html / dashboard desires
- The dashboard critique warns that visualization can conceal signal.
- The user still wants index.html views across folders.

**Resolution**  
Use HTML as a navigational and documentation layer, not as a decision-making substitute. Keep the site text-heavy and evidence-linked.

### 4. PowerShell-first Windows posture vs mixed shell references
- Several materials mention Bash, WSL, direnv, Linux-like flows.
- The broader user context is Windows-first and avoids WSL-by-default.

**Resolution**  
Make PowerShell 7 canonical. Support Git Bash and WSL only as compatibility layers.

### 5. Expensive advisor vs cheap executor vs unbiased reviewer
- The moral-framework file wants a high-end advisory model guiding cheaper executors.
- The foolproof prompt guide warns that loose delegation creates hidden failure.

**Resolution**  
Use advisory output as a written contract. Executors may only operate within that contract. Reviewer and confidence layers challenge both.

### 6. High-structure evaluation vs agility
- The planning engine imposes many phases and reports.
- Too much ceremony can freeze progress.

**Resolution**  
Use the full sequence for meaningful artifacts, but keep the write-up lightweight. One concise section per gate is enough.

## Major overlaps

### Overlap cluster A — Explicitness
- foolproof prompting
- ambiguity clarifier
- evaluation harness
- ICM context contracts

**Unified rule**  
Nothing important stays implied.

### Overlap cluster B — Review before promotion
- adversarial reviewer
- confidence quantifier
- scorecard / SWOT engine
- shell evaluation gates

**Unified rule**  
Artifacts are promoted only after challenge.

### Overlap cluster C — Memory and handoff
- Claude Flow memory handoffs
- filesystem stage folders
- ledgers and evidence registries
- source copies and portal indexes

**Unified rule**  
State should be written down where the next actor can see it.

### Overlap cluster D — Operator cockpit
- WezTerm
- PowerShell
- launchers
- status lines
- ledgers
- stage folders

**Unified rule**  
The terminal is the control surface; the repo is the machine.

## Reusable patterns

1. `CONTEXT.md` as a stage contract
2. `launch.ps1` in every active folder
3. `index.html` as a local text-first map
4. `CHECKLIST.md` and `ASSUMPTIONS.md` per stage
5. `advisory -> execution -> adversarial -> synthesis`
6. scorecard + SWOT as promotion gates
7. evidence registry + uncertainty ledger
8. PowerShell-first shell wrappers
9. WezTerm launch menu + status vars
10. source-of-truth filesystem architecture

## What got discarded

- any dashboard-heavy default posture
- unbounded recursive critique
- concurrent write-capable agent swarms as the baseline
- shell ambiguity as a permanent design state
- dependence on one external framework for the repo’s core logic
