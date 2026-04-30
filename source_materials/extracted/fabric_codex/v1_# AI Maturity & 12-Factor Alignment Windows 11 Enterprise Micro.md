# AI Maturity & 12-Factor Alignment: Windows 11 Enterprise Microservices Report

1. Executive Overview: The Convergence of AI Maturity and Cloud-Native Principles

This report defines the architectural mandate for integrating the six levels of AI maturity with the 12-factor app methodology within Windows 11 enterprise environments. As we transition from "vibe-based" prompting to a disciplined engineering lifecycle, we adopt the Architect-Operator Model. In this paradigm, the human architect provides strategic direction and constraint definition, while AI agents—acting as operators—execute implementation, testing, and observability within a strictly governed sandbox.

To ensure high-velocity delivery without the overhead of WSL2-heavy local infrastructure, we utilize a Windows-optimized technology stack:

* Next.js & TypeScript: The primary interface and logic layer.
* Remote Supabase: Managed PostgreSQL, Auth, and Storage to ensure strict Dev/Prod Parity and state separation without local Docker dependencies.
* Native Windows Ollama: Local, private inference for sensitive document analysis and PII-shielded workflows.
* LlamaIndex MCP & Pencil: Standardized tool protocols and design-as-code bridges for UI/UX prototyping.
* Yazi: The primary terminal-based file management console for Windows 11, ensuring high-speed navigation and context awareness.

2. Level 1: Outcome-First Maturity vs. Codebase and Dependencies

Level 1 maturity replaces speculative coding with "Outcome Framing." This provides the foundational discipline for 12-factor Codebase (one codebase, many deploys) and Dependencies (explicitly declare and isolate).

Directive: The SPEC-0.md Mandatory Gate

Implementation without a SPEC-0.md is an architectural failure. This document acts as the contract for the AI agent, explicitly defining the scope to prevent dependency creep and codebase pollution.

Outcome Framing Component	12-Factor Requirement	Repository Implementation
Goal	Defined Codebase Scope	SPEC-0.md entry in /docs/specs
Audience	Access Control (RBAC)	RLS policies defined in SQL migrations
Success Metric	Observability & Testing	Playwright smoke tests mandatory in PR
Constraints	Dependency Isolation	package.json lock and tool allowlists

3. Level 2: Deliberate Planning vs. Config and Build/Release/Run

Level 2 maturity utilizes Claude Code’s Plan Mode as a deterministic stage. This mirrors the 12-factor separation of Build, Release, and Run. The "Build" stage is the collaborative requirement gathering; the "Release" stage is the configuration application; and the "Run" stage is the execution of the accepted plan.

Windows 11 Configuration Hygiene

To adhere to the Config factor (store config in the environment), all sensitive keys for Supabase and Vercel must be handled as follows:

* Environment Variables: Use PowerShell to set machine-level or session-level variables. Never store secrets in CLAUDE.md or repository memory.
* Vercel Integration: Use the Vercel CLI for Windows to manage secrets and preview environments, ensuring a clean separation between the build and release cycles.

4. Level 3: Context Hygiene vs. Processes and Concurrency

In an AI-native environment, Processes must be stateless. AI agents are volatile; failure to maintain "Context Hygiene" leads to Context Rot, where agents hallucinate based on stale session data. Level 3 maturity enforces the stateless process model by treating each agentic session as a disposable worker.

Directive: Prevention of Context Rot

* Aggressive Session Resets: Utilize /clear and /compact commands religiously between tasks.
* Status Line Monitoring: Mandatory use of persistent status lines to monitor context usage, token cost, and active git branches.

The 4-Tier Parallelism Ladder for Concurrency            


To scale out according to the 12-factor Concurrency principle, work is distributed across the process model:

1. Single Session: One agent, one task (Standard).
2. Dual Session: Concurrent agents on frontend/backend modules.
3. Worktree Split: Utilizing Git worktrees on Windows to isolate context across feature branches.
4. Agent Teams: Coordinated workers for modular feature sets, avoiding same-file conflicts.

5. Level 4: Tool Governance vs. Backing Services and Dev/Prod Parity

Level 4 maturity connects Model Context Protocol (MCP) governance to the principles of Backing Services (treating services as attached resources) and Dev/Prod Parity.

Governed MCP Catalog

We categorize tools to maintain the "Least Privilege" model:

* Read-Only Class: Schema inspection and log viewing tools.
* Write-Capable Class: Database migrations and file edits (requires explicit human approval).
* Pencil MCP: Designated as the standard for design-as-code mockup workflows within the IDE.

Eliminating WSL2 Friction

To maintain parity without local infrastructure bloat, we mandate Remote Supabase instances for development. Database changes must be handled via SQL migration files checked into Git, ensuring the "Backing Service" state is reproducible across any Windows 11 machine via the CLI.

6. Level 5: Workflow Skills vs. Disposability and Admin Processes

Level 5 maturity transforms repeated interactions into Workflow Skills (stored as SKILL.md). This aligns with Disposability (fast startup/graceful shutdown) and Admin Processes (running management tasks as one-off processes).

Core Skill Library (Administrative Equivalents)

Skill Invocation	12-Factor Admin Equivalent	Purpose
/specgen	Requirements Scaffolding	Generates SPEC-0.md from intent
/risk-review	Security Audit Process	Analyzes RLS leaks and PII exposure
/release-check	Pre-flight Validation	Validates migrations and env vars
/cid-register	Metadata Sync	Updates the Master CID Registry
/mockup-brief	Prototyping	Generates UI states from data shapes

7. Level 6: Orchestration vs. Port Binding and Logs

Level 6 Orchestration manages the "Platform Command Center." Here, the terminal (utilizing Yazi for file management and Git for Windows' file.exe for metadata) acts as the management console.

Port Binding and AI Services

12-factor apps export services via Port Binding. In our stack, local AI bridges (Ollama) and Node-based orchestration workers are bound to specific local ports, allowing the Next.js app to consume them as standardized backing services.

Logs as Event Streams: The GraphRAG Pinnacle

We treat Logs as continuous event streams. Level 6 maturity utilizes GraphRAG as the pinnacle of this factor, turning logs and entity relationships into a graph-aware knowledge layer. This allows for deep traceability where logs are not just text, but nodes in a searchable knowledge graph.

8. The CID-Hashline Identity System: Traceability and Auditability

The CID (Component Identity) system is the "Source of Truth" for the ecosystem, ensuring 100% auditability from feature origin to release.

Standard Taxonomy: CID-[DOMAIN]-[LAYER]-[ENTITY]-[NNNN]-R[REV]

* Example: CID-PLAT-DOC-SPEC-0001-R1

Master CID Registry

The registry is a version-controlled CSV (ops/cid/CID-HASHLINE-IDENTITIES-MASTER-LIST.csv). Every artifact must be registered with the following columns: cid, domain, layer, entity, name, status, owner, path, depends_on, created_at, updated_at, notes

The CID Sync Hook is a deterministic automation tool that prevents PR merges if production-facing artifacts lack a corresponding registry entry.

9. Implementation Roadmap: 12-Week Mastery Plan

Phase 1: Foundation (Weeks 1–3)

* Deliverables: Windows 11 environment baseline (Yazi, PowerShell, Git for Windows).
* 12-Factor Goal: Establish Codebase and Dependencies.
* Actions: Connect to Remote Supabase; initialize Master CID Registry and SPEC-0 templates.

Phase 2: Core Workflows (Weeks 4–6)

* Deliverables: Internal Pilot with Tendering and Dashboard CRUD.
* 12-Factor Goal: Enforce Dev/Prod Parity and Config hygiene.
* Actions: Implement immutable Audit Records for state changes; deploy first Vercel previews.

Phase 3: Intelligence Layer (Weeks 7–9)

* Deliverables: Local Ollama Bridge and LlamaIndex MCP integration.
* 12-Factor Goal: Formalize Backing Services and Admin Processes.
* Actions: Standardize the 5 Core Skills (/specgen through /mockup-brief).

Phase 4: Advanced Orchestration (Weeks 10–12)

* Deliverables: GraphRAG implementation and Multi-Agent Team delivery.
* 12-Factor Goal: Scale via Concurrency and Logs as Event Streams.
* Actions: Perform "Kill-Switch" simulations to test 12-factor disposability.

10. Strategic Risk Management and Kill-Switch Protocols

SWOT-Derived Constraints

* Threat: "AI Slop"—repetitive, low-quality code caused by poor outcome framing.
* Constraint: No implementation is permitted without an approved SPEC-0.md.

Kill-Switch Conditions

The agentic delivery pipeline must be halted immediately if the following occur:

1. Auth Instability: Any regression in Supabase RLS policies.
2. Uncontrolled Prompt Sprawl: Context rot leading to conflicting architectural decisions.
3. Tenant Bleed: Data crossing tenant boundaries in logs or retrieval.

Human-in-the-Loop Decision Boundaries

Agents are strictly prohibited from autonomous execution in the following high-risk areas:

* Production SQL Migrations: All database schema changes require human verification.
* Security Policy Changes: Modifications to RLS, IAM, or network allowlists.
* Data Retention: Changes to archival or deletion logic.
