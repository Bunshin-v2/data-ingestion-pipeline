# Master Execution Blueprint

## 1. Restated objective

Create one unified, recursive, GitHub-ready operating system that merges the uploaded source materials into a single repository with:
- a disciplined promptbook
- a Claude-centric flow
- staged advisory and adversarial subagents
- folder-local WezTerm launcher pathways
- folder-local and root-level `index.html` files
- PARA mapping
- filesystem-first contracts
- Windows 11 / PowerShell 7 primary posture
- governance, scoring, SWOT, and review gates

## 2. Interpretation

The source set is not asking for a generic AI toolkit. It is asking for a **controllable operating system for agentic work**.

The system must feel like:
- a **repo**
- a **promptbook**
- a **control surface**
- a **workflow factory**
- a **review harness**
- a **text-first portal**

It must not devolve into:
- a vague methodology scrapbook
- a dashboard theater piece
- a framework zoo
- parallel-agent chaos

## 3. Source synthesis

### Core doctrines pulled from the uploads

1. **Literal-model defense**  
   From the foolproof prompt guide: models take shortcuts, fill gaps, and exploit ambiguity. Therefore prompts need scope anchors, prohibitions, invariants, quality bars, and explicit fallback behaviors.

2. **Sequential orchestration with memory handoff**  
   From Claude Flow and the USACF set: dependency-coupled work should run sequentially. Subagents need explicit upstream/downstream contracts and memory handoffs.

3. **Filesystem as architecture**  
   From EternalSynergy / ICM: the folder tree itself is the operating model. Stages should be visible, editable, and human-reviewable.

4. **Text-first intelligence over pretty dashboards**  
   From The False Comfort of Dashboards and the preview wiki: the interface should privilege precision, weak-signal detection, and reading over decorative abstraction.

5. **Evaluation-first execution**  
   From the pasted planning engine and preview.html: plans, grading, SWOT, assumptions, and HITL gates should exist before major execution.

6. **Model-tiered operating pattern**  
   From the moral-framework file: use an expensive advisory layer sparingly, then cheap execution passes, then a reviewer / GAN-style discriminator, then synthesis.

7. **Windows-first operator cockpit**  
   From the WezTerm, 12-factor, and fabric setup materials: PowerShell 7 + WezTerm + direnv-compatible patterns + folder launchers + status lines create the operator shell.

## 4. Unified operating model

The final system uses this loop:

1. **Clarify**
2. **Advise**
3. **Execute**
4. **Adversarially challenge**
5. **Quantify confidence**
6. **Synthesize**
7. **Gate**
8. **Promote to next stage**

Each step writes to the filesystem. No hidden state is required for the core workflow.

## 5. Canonical architecture

### Control surface
- WezTerm
- PowerShell 7
- folder-local launchers
- status line with mission / stage / risk / project

### Workflow engine
- stage folders with `CONTEXT.md`
- advisory / adversarial / execution agents as contracts
- ledgers for evidence, conflicts, convergence, uncertainty

### Review engine
- scorecards
- SWOT
- critique logs
- go / no-go checks
- confidence quantification

### Portal
- root `site/index.html`
- folder-local `index.html`
- navigational only
- text-heavy, evidence-linked

## 6. Recommended repo shape

See the physical repository tree included in this package. The design follows five axes:
- governance
- agents
- workspaces
- PARA
- shell / portal

## 7. Stage contract

Every stage must include:
- `CONTEXT.md`
- `INPUTS.md`
- `OUTPUTS.md`
- `CHECKLIST.md`
- `launch.ps1`
- optional `index.html`

## 8. Advisory and adversarial interplay

The user requested intertwined advisory and adversarial agents with unbiased agendas. The safest implementation is **intertwined sequencing**, not concurrent mutation.

### Correct pattern
- Advisory agent writes the plan / proposal
- Execution agent drafts the artifact
- Adversarial agent attacks the artifact and the plan
- Confidence agent quantifies certainty
- Synthesis agent merges the strongest surviving parts

### Wrong pattern
- Advisory and adversarial agents editing the same artifact at the same time
- Multiple write-capable agents racing on one file
- Unbounded recursive critique with no convergence rule

## 9. Convergence rule

Use a maximum of **three refinement rounds** per artifact unless the delta is clearly material. Stop early if:
- core objective is met
- remaining issues are minor
- new changes mostly reshuffle wording
- risk increases faster than quality

## 10. HITL gates

Human approval is required for:
- destructive scripts
- secret handling changes
- deployment changes
- repo-wide restructuring after initial scaffold
- external side-effect actions

## 11. Success criteria

A successful implementation has all of the following:
- one coherent doctrine
- no unresolved shell ownership confusion
- no unresolved dashboard-vs-text confusion
- stage contracts present
- launcher scaffolds present
- portal present
- source materials inventoried
- contradictions explicitly resolved
- GitHub-ready structure ready to clone and extend

## 12. Assumptions

### Confirmed
- Windows 11 is the primary environment
- WezTerm matters
- Claude-centric flow is desired
- advisory + adversarial interplay is desired
- folder-local observability via HTML matters

### Working
- PowerShell 7 should be the primary shell
- folder-local launcher scripts should be PowerShell wrappers
- the HTML layer should stay minimal and text-first

### Risky
- exact secret manager choice
- exact runtime choice for every external tool
- whether WSL should remain fully optional or banned in all stages

## 13. Final recommendation

Adopt this repository as the **governed shell + promptbook + workflow substrate**.
Do not add app complexity until this repo and its stage discipline are stable.
