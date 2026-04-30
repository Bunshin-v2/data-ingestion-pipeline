*   Align your WezTerm-centered shell harness to the Twelve-Factor vision while applying the custom ideas from your attached brief.
    Pasted text

**Success metrics**

*   WezTerm becomes the **operator cockpit**, not an ungoverned script dump.
*   `direnv` provides **project-scoped env isolation** with explicit authorization.
*   Profiles, hooks, aliases, ledgers, and eval packs work as a **repeatable harness**.
*   Every major output is tied to an **evidence source**, stored for reuse, and reviewed before risky execution. [WezTerm+312factor+3direnv+3](https://www.12factor.net/?utm_source=chatgpt.com)

**Constraints / guardrails**

*   Keep secrets out of repo and out of plaintext `.envrc` where practical.
*   Keep WezTerm focused on launch/orchestration/status/workspace control.
*   Route destructive actions through explicit confirmation + post-run review.
*   Treat “Open-CLI” as **ambiguous** until you pin the exact tool/package you want; I could verify Chrome DevTools MCP, but not a single canonical official “Open-CLI toolkit” matching that name. [Chrome for Developers+1](https://developer.chrome.com/blog/chrome-devtools-mcp?utm_source=chatgpt.com)

* * *

Step 1 — Questions I need from you
----------------------------------

Answer these in one reply so I can tighten the harness variables and profile behaviors:

1.  **Primary shell choice:** do you want the first-class shell to be **PowerShell 7**, **WSL bash/zsh**, or **dual-mode**?

2.  **Secrets source:** should secrets come from **manual local files**, **Windows Credential Manager**, **1Password**, **Bitwarden**, **Azure Key Vault**, or a placeholder-only phase first?

3.  **Project model:** are you optimizing for **one master monorepo**, **many repos**, or **repo-per-client/project**?

4.  **WebApp priority:** do you want the DevOps WebApp in **Phase 1** or only after the shell harness is proven?

5.  **Agent runtime style:** should agent wrappers call **ChatGPT manually by prompt blocks**, **Claude Code/manual handoff**, or a **hybrid prompt-pack workflow**?

6.  **Evidence storage:** should evidence be saved primarily as **Markdown in repo**, **HTML exports**, **Notion-ready docs**, or **all three**?


* * *

Step 2 — Core plan
------------------

The best fit is to interpret the Twelve-Factor “contract between app and platform” as a **contract between project workflow and terminal platform**: WezTerm becomes the execution platform, `direnv` handles directory-scoped configuration, shell hooks enforce safe lifecycle behavior, and ledgers/evaluation packs make the harness observable and reviewable. This lines up especially well with Twelve-Factor’s emphasis on config in the environment, parity across environments, disposability, logs as streams, and one-off admin processes. [12factor+2direnv+2](https://www.12factor.net/?utm_source=chatgpt.com)

For your custom brief, the cleanest model is:

*   **WezTerm** for workspaces, launch menu, pane/tab orchestration, statuslines, and sheet-like project contexts.
*   **PowerShell 7 first** on Windows, with optional **WSL/Git Bash compatibility profiles**.
*   **`direnv`** for per-project environment activation and helper libraries.
*   **Pane user vars + status hooks** to show current mission, risk level, stage, project ID, and review state.
*   **Aliases / slash-like commands / scripted wrappers** to drive consistent workflows.
*   **Evaluation gates** before write, deploy, or destructive actions. [WezTerm+5WezTerm+5WezTerm+5](https://wezterm.org/recipes/workspaces.html?utm_source=chatgpt.com)

Your attached brief strongly points toward a **batteries-included guided shell** with agentic personas, fill-in-the-blank templates, learning prompts, phased execution, and evidence-linked outputs. That is feasible, but the highest-yield adjustment is to keep the intelligence in **scripts + prompt packs + ledgers**, while keeping WezTerm as the orchestrator and visualization surface rather than the place where all logic lives.

Pasted text

* * *

Step 3 — Table of contents: macro + micro map
---------------------------------------------

### 0\. North Star

0.1 Purpose of the harness  
0.2 Success metrics  
0.3 Non-goals  
0.4 Risk posture  
0.5 Rollback philosophy

### 1\. Evidence & Governance

1.1 Source registry  
1.2 Evidence linking standard  
1.3 Governance ledger  
1.4 Conflict register  
1.5 Convergence ledger  
1.6 Uncertainty log  
1.7 ADRs / decision records  
1.8 Change approval classes

### 2\. Twelve-Factor Alignment Matrix

2.1 Codebase  
2.2 Dependencies  
2.3 Config  
2.4 Backing services  
2.5 Build / release / run  
2.6 Processes  
2.7 Port binding  
2.8 Concurrency  
2.9 Disposability  
2.10 Dev/prod parity  
2.11 Logs  
2.12 Admin processes

### 3\. WezTerm Platform Layer

3.1 `.wezterm.lua` structure  
3.2 Launch menu  
3.3 Workspaces  
3.4 Pane/tab/window conventions  
3.5 User vars  
3.6 Statusline phases  
3.7 CLI automation  
3.8 Startup events  
3.9 Keymaps  
3.10 Profile registry

### 4\. Shell Runtime Layer

4.1 PowerShell 7 profile  
4.2 WSL profile  
4.3 Git Bash compatibility profile  
4.4 Shell integration strategy  
4.5 Prompt zones / semantic prompt data  
4.6 Safe aliases  
4.7 Slash-command wrappers  
4.8 Pre-flight / post-flight hooks

### 5\. direnv Layer

5.1 `direnv` install / hook activation  
5.2 `.envrc` pattern library  
5.3 `dotenv` usage rules  
5.4 stdlib helpers  
5.5 custom `direnvrc` helpers  
5.6 allowed/denied file model  
5.7 secret placeholders  
5.8 project archetype templates

### 6\. Agentic Persona Layer

6.1 Planner persona  
6.2 Orchestrator persona  
6.3 Reviewer persona  
6.4 Documentation / ingestion persona  
6.5 Release / ops persona  
6.6 AskUserQuestion schema  
6.7 fill-in-the-blank prompts  
6.8 escalation rules

### 7\. Workflow Archetypes

7.1 Time-trigger / deadline  
7.2 GO-button / sync submission  
7.3 Document ingestion + metadata extraction  
7.4 Browser investigation / structured extraction  
7.5 Change-review / release gate

### 8\. Output & Reuse Layer

8.1 Markdown outputs  
8.2 HTML exports  
8.3 prompt packs  
8.4 reusable templates  
8.5 CID-Hashline IDs  
8.6 run logs  
8.7 golden examples  
8.8 negative examples

### 9\. Evaluation & Grading

9.1 completeness checks  
9.2 policy/security checks  
9.3 prompt quality scoring  
9.4 schema validation  
9.5 Playwright checks  
9.6 Pester tests  
9.7 golden dataset comparison  
9.8 release promotion thresholds

### 10\. Minimal DevOps WebApp

10.1 LEARNING tab  
10.2 DASHBOARD tab  
10.3 PLANNER tab  
10.4 WORKFLOW LAUNCHER tab  
10.5 TODO TRACKER tab  
10.6 output library  
10.7 questionnaire vault  
10.8 evidence viewer

### 11\. Rollout Plan

11.1 Phase 0 scaffold  
11.2 Phase 1 shell baseline  
11.3 Phase 2 profile packs  
11.4 Phase 3 eval packs  
11.5 Phase 4 WebApp  
11.6 Phase 5 GitOps / promotion

### 12\. Operations & Maintenance

12.1 update cadence  
12.2 dependency refresh rules  
12.3 secret rotation checklist  
12.4 test refresh rules  
12.5 incident recovery  
12.6 deprecation / archive flow

* * *

Step 4 — Proposed architecture
------------------------------

```
+----------------------------------------------------------------------------------+
|                             WEZTERM OPERATOR COCKPIT                             |
|----------------------------------------------------------------------------------|
| Launch Menu | Workspaces | Statusline | Pane User Vars | CLI | Keymaps | Sheets |
+-----------------------------------+----------------------------------------------+
                                    |
                                    v
+----------------------------------------------------------------------------------+
|                               SHELL RUNTIME LAYER                                |
|----------------------------------------------------------------------------------|
| PowerShell 7 (primary) | WSL bash/zsh (optional) | Git Bash (compatibility)     |
| Aliases | Slash wrappers | Prompt helpers | Pre-flight hooks | Post-flight hooks |
+-----------------------------------+----------------------------------------------+
                                    |
                                    v
+----------------------------------------------------------------------------------+
|                              CONFIG / ENVIRONMENT LAYER                          |
|----------------------------------------------------------------------------------|
| direnv | .envrc templates | stdlib helpers | dotenv rules | placeholder secrets |
| project metadata | environment parity | project archetype packages               |
+-----------------------------------+----------------------------------------------+
                                    |
                                    v
+----------------------------------------------------------------------------------+
|                              AGENTIC WORKFLOW LAYER                              |
|----------------------------------------------------------------------------------|
| Planner | Orchestrator | Reviewer | Ingestion | Release/Ops | AskUserQuestion   |
| prompt packs | guided forms | fill-in-the-blank templates | evidence stitching  |
+-----------------------------------+----------------------------------------------+
                                    |
                                    v
+----------------------------------------------------------------------------------+
|                             EVALUATION / GOVERNANCE LAYER                        |
|----------------------------------------------------------------------------------|
| Pester | Playwright | schema tests | golden datasets | conflict ledger          |
| convergence ledger | uncertainty log | approval gates | rollback checkpoints    |
+-----------------------------------+----------------------------------------------+
                                    |
                                    v
+----------------------------------------------------------------------------------+
|                              OUTPUT / REUSE / APP LAYER                          |
|----------------------------------------------------------------------------------|
| Markdown | HTML | CID logs | TODOs | questionnaires | evidence links | WebApp   |
+----------------------------------------------------------------------------------+
```

This shape is consistent with WezTerm’s documented support for launch menus, workspaces, CLI control, shell integration, and pane-associated user vars, and with `direnv`’s per-directory env loading plus explicit allow model. [direnv+7WezTerm+7WezTerm+7](https://wezterm.org/config/lua/config/launch_menu.html?utm_source=chatgpt.com)

* * *

Step 5 — Five WezTerm profiles to package first
-----------------------------------------------

### Profile 1 — `mission-control`

**Purpose:** project framing, questionnaire capture, roadmap generation  
**Persona:** Planner + AskUserQuestion  
**Entry state:** opens project root, questionnaire, TODO, evidence ledger  
**Primary commands:** `/plan`, `/ask`, `/scope`, `/freeze`, `/grade`  
**Twelve-Factor emphasis:** Codebase, Config, Dev/Prod Parity, Admin Processes

### Profile 2 — `builder-runtime`

**Purpose:** environment prep, dependency install, local service boot  
**Persona:** Builder / Runtime steward  
**Entry state:** validates `.envrc`, checks shell/runtime, exposes service endpoints  
**Primary commands:** `/env-check`, `/deps`, `/boot`, `/smoke`, `/ports`  
**Twelve-Factor emphasis:** Dependencies, Backing Services, Build/Release/Run, Port Binding

### Profile 3 — `review-qa`

**Purpose:** sanity checks, test packs, golden comparisons  
**Persona:** Reviewer / Adversarial QA  
**Entry state:** reads change target, runs Pester / schema / Playwright set  
**Primary commands:** `/preflight`, `/test`, `/compare`, `/risk`, `/approve`  
**Twelve-Factor emphasis:** Disposability, Logs, Admin Processes

### Profile 4 — `docs-ingest`

**Purpose:** ingest docs/web pages into structured metadata and reusable outputs  
**Persona:** Curator / Extraction operator  
**Entry state:** capture URL or local doc, extract metadata, classify evidence  
**Primary commands:** `/ingest`, `/extract`, `/tag`, `/summarize`, `/link`  
**Twelve-Factor emphasis:** Config discipline, admin one-offs, operational traceability

### Profile 5 — `release-ops`

**Purpose:** release prep, environment parity, deployment runbooks  
**Persona:** Ops / Promotion gatekeeper  
**Entry state:** release checklist, secrets placeholder verification, rollback plan  
**Primary commands:** `/release-check`, `/promote`, `/rollback`, `/log`, `/handoff`  
**Twelve-Factor emphasis:** Build/Release/Run, Dev/Prod Parity, Logs, Disposability

* * *

Step 6 — Sequential TO DO list with subtasks, evidence, and grading
-------------------------------------------------------------------

### Phase 0 — Foundation scaffold

**Task 0.1** Create root structure  
Subtasks:

*   create `/governance`, `/profiles`, `/hooks`, `/templates`, `/eval`, `/outputs`, `/evidence`
*   create ledgers: `governance.md`, `conflicts.md`, `convergence.md`, `uncertainty.md`, `evidence-registry.md`
*   assign CID prefix standard

**Task 0.2** Define grading system  
Subtasks:

*   adopt 0–5 scoring for Completeness, Safety, Fidelity, Reusability, Observability
*   define minimum pass threshold: **4.5/5 overall**, no Safety score below **5/5**
*   create `gradecard.md`

**Evidence**

*   uploaded brief
*   Twelve-Factor manifesto
*   WezTerm + direnv docs
    Pasted text
    [12factor+2direnv+2](https://www.12factor.net/?utm_source=chatgpt.com)

**Gate**

*   Do not proceed until structure exists and grading rubric is approved.

* * *

### Phase 1 — Shell baseline

**Task 1.1** Standardize shell entry point  
Subtasks:

*   choose PowerShell 7 as primary unless you override
*   add `direnv hook pwsh` to `$PROFILE`
*   define WSL/Git Bash fallback policy

**Task 1.2** Enable WezTerm shell integration + status model  
Subtasks:

*   add shell integration script
*   define pane user vars: `PROJECT_ID`, `MISSION`, `RISK_CLASS`, `STAGE`, `REVIEW_STATE`
*   map update-status renderer

**Evidence**

*   `direnv` PowerShell hook
*   WezTerm shell integration, user vars, update-status docs [WezTerm+3direnv+3WezTerm+3](https://direnv.net/docs/hook.html?utm_source=chatgpt.com)

**Gate**

*   Pass if env activation, user vars, and statusline all work in one clean demo.

* * *

### Phase 2 — direnv policy + templates

**Task 2.1** Create `.envrc` archetypes  
Subtasks:

*   base project
*   service project
*   docs-ingestion project
*   release project
*   WSL compatibility project

**Task 2.2** Create custom helper library  
Subtasks:

*   shared helper file in `~/.config/direnv/direnvrc`
*   standard helpers for `PATH_add`, `dotenv_if_exists`, project detection, guard messages
*   add “review before allow” policy

**Task 2.3** Secrets placeholder policy  
Subtasks:

*   define placeholder format: `__SET_ME__`
*   block promotion if placeholder remains in release config
*   define secure retrieval interface later

**Evidence**

*   `direnv` hook and stdlib docs [direnv+2direnv+2](https://direnv.net/docs/hook.html?utm_source=chatgpt.com)

**Gate**

*   Pass if `.envrc` files are reusable, authorized explicitly, and no real secrets are committed.

* * *

### Phase 3 — WezTerm profile pack

**Task 3.1** Create 5 launch menu profiles  
Subtasks:

*   `mission-control`
*   `builder-runtime`
*   `review-qa`
*   `docs-ingest`
*   `release-ops`

**Task 3.2** Create workspace conventions  
Subtasks:

*   workspace naming: `client-project-stage`
*   one window per profile family
*   optional startup automation per workspace

**Task 3.3** Add CLI helpers  
Subtasks:

*   pane split helpers
*   workspace switchers
*   spawn commands by profile

**Evidence**

*   WezTerm launch menu, workspaces, CLI docs [WezTerm+2WezTerm+2](https://wezterm.org/config/lua/config/launch_menu.html?utm_source=chatgpt.com)

**Gate**

*   Pass if each profile launches correctly and exposes the right stage/user-var context.

* * *

### Phase 4 — Hook framework

**Task 4.1** Pre-flight hooks  
Subtasks:

*   environment loaded?
*   branch clean?
*   target correct?
*   placeholders resolved?
*   risky action confirmation required?

**Task 4.2** Post-flight hooks  
Subtasks:

*   append run log
*   update convergence/conflict ledgers
*   run review prompt
*   store reusable output

**Task 4.3** Protective hooks  
Subtasks:

*   destructive command interception
*   deploy block on failed grade
*   write-operation quarantine on unknown environment

**Gate**

*   Pass only if destructive actions cannot proceed without explicit confirmation and evidence logging.

* * *

### Phase 5 — Workflow archetypes

**Task 5.1** Time-trigger / deadline workflow  
**Task 5.2** GO-button / manual sync workflow  
**Task 5.3** Document ingestion + metadata extraction workflow  
**Task 5.4** Browser investigation / structured data workflow  
**Task 5.5** Change-review / release promotion workflow

**Evidence**

*   brief intent + Chrome DevTools MCP feasibility for browser-side debugging/investigation
    Pasted text
    [Chrome for Developers+1](https://developer.chrome.com/blog/chrome-devtools-mcp?utm_source=chatgpt.com)

**Gate**

*   Pass if each workflow has inputs, outputs, prompts, evidence link targets, and rollback notes.

* * *

### Phase 6 — Evaluation pack

**Task 6.1** Pester pack  
**Task 6.2** Playwright pack  
**Task 6.3** schema checks  
**Task 6.4** golden dataset examples  
**Task 6.5** negative sample pack

**Grade rubric**

*   Completeness: 0–5
*   Security/guardrail adherence: 0–5
*   Reproducibility: 0–5
*   Output usefulness: 0–5
*   Evidence traceability: 0–5

**Release threshold**

*   overall ≥ 4.5
*   Security = 5
*   Evidence traceability ≥ 4.5

* * *

### Phase 7 — Minimal DevOps WebApp

**Task 7.1** LEARNING tab  
**Task 7.2** DASHBOARD tab  
**Task 7.3** PLANNER tab  
**Task 7.4** WORKFLOW LAUNCHER tab  
**Task 7.5** TODO TRACKER tab

**Guiding rule**

*   The WebApp should **surface** prompt packs, questionnaires, outputs, and evidence; it should not replace the shell harness too early.

* * *

Step 7 — What I recommend changing or adding
--------------------------------------------

### A. Make WezTerm the cockpit, not the brain

That gives you the upside of multiplexing, workspaces, statuslines, and launch control without burying too much business logic in Lua config. This is the single biggest improvement I’d make to your current direction. [WezTerm+2WezTerm+2](https://wezterm.org/recipes/workspaces.html?utm_source=chatgpt.com)

### B. Standardize on PowerShell 7 first

Because you are on Windows-first workflows, start with PowerShell as the default operational shell, then add WSL only where Linux-native tooling genuinely helps. `direnv` supports PowerShell directly, so there is no need to overcomplicate the first phase. [direnv](https://direnv.net/docs/hook.html?utm_source=chatgpt.com)

### C. Use pane user vars as the live project memory spine

Instead of only showing fancy prompts, store phase/state values as pane user vars and let WezTerm status/update hooks render the current state. That is cleaner, more structured, and easier to automate. [WezTerm+3WezTerm+3WezTerm+3](https://wezterm.org/shell-integration.html?utm_source=chatgpt.com)

### D. Keep `direnv` for environment state, not for full secret governance

`direnv` is excellent for per-project env loading and helper workflows, but your real secret governance should later plug into a dedicated store or retrieval step. `direnv allow` is a useful safety checkpoint, not a vault. [direnv+2direnv+2](https://direnv.net/?utm_source=chatgpt.com)

### E. Turn learning/help into explicit prompt packs

Do not overload shell status text with long instructions. Use aliases that emit concise help and link to stored Markdown/HTML prompt packs and runbooks instead.

### F. Add a “no-run” dry mode everywhere

Every profile should support a dry-run state that performs plan generation, validation, and grading without mutating anything.

* * *

Step 8 — Evidence registry you can save and reuse
-------------------------------------------------

I created two reusable files for you:

*   Download the Markdown plan
*   Download the HTML version

Primary evidence sources used in this plan:

*   Twelve-Factor manifesto [12factor](https://www.12factor.net/?utm_source=chatgpt.com)
*   direnv overview, PowerShell hook, stdlib [direnv+2direnv+2](https://direnv.net/?utm_source=chatgpt.com)
*   WezTerm shell integration, launch menu, workspaces, CLI, user vars, status hooks [WezTerm+5WezTerm+5WezTerm+5](https://wezterm.org/shell-integration.html?utm_source=chatgpt.com)
*   Chrome DevTools MCP feasibility for browser-assisted workflows [Chrome for Developers+1](https://developer.chrome.com/blog/chrome-devtools-mcp?utm_source=chatgpt.com)
*   Your attached custom direction brief
    Pasted text

* * *

Callout
-------

The most important architectural decision is this:

**Use Twelve-Factor to discipline the harness, not to turn the shell into an app server.**

That means:

*   config isolated,
*   workflows explicit,
*   logs append-only,
*   admin tasks one-off,
*   environments reproducible,
*   review gates mandatory.

That is where the biggest long-term gain lives. [12factor+2direnv+2](https://www.12factor.net/?utm_source=chatgpt.com)

* * *

Validation
----------

**Current status**

*   Feasibility: **high**
*   Ambiguity remaining: **shell priority, secret source, “Open-CLI” exact meaning, web app timing**
*   Recommended implementation order: **Foundation → Shell baseline → direnv templates → WezTerm profiles → hooks → evals → WebApp**

**One next action**  
Reply with answers to the 6 questions in **Step 1**.

**Success signal**  
I’ll turn this into a **fully pinned implementation pack** with:

*   the exact folder tree,
*   the first-pass `.wezterm.lua` architecture,
*   `.envrc` archetypes,
*   hook scripts,
*   profile definitions,
*   and the first sequential build sheet.

**Type next**
