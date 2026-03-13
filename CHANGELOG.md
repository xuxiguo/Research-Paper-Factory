# Changelog

All notable changes to the Research Paper Factory agent system are tracked here.

## [2026-03-24]

### Tool Optimization: context7, markitdown, usages cleanup

**New MCP tools assigned:**
- **context7** (up-to-date library docs)  DA-Conductor, DE-Conductor, DA-Builder, DA-Executor, DE-Miner, DE-Refiner, PW-Typesetter, SS-Debugger, SS-Vizmaker (9 agents)
- **microsoft/markitdown** (PDF/DOCXmarkdown)  PW-Editor, Rev-Strategist, Strategist, Presenter, PW-Bibliographer, Rev-Respondent, SS-Analyst (7 agents)

**Removed to save context window:**
- **usages** removed from 22 agents that don't need symbol navigation (kept on: SS-Reviewer, SS-Debugger, 5 conductors, Workflow-Manager)
- **runSubagent** removed from DA-Builder, DA-Executor, DE-Miner, DE-Refiner (subagents shouldn't sub-delegate)
- **githubRepo** removed from DE-Miner (fetch+serpapi already covers web research)

**Rationale:** Balance performance vs context window  give code-writing agents up-to-date package docs via context7, give document-processing agents PDF reading via markitdown, strip unused tools from smaller-model agents to save context budget.


## [2026-03-14]

### Context Engineering Overhaul (inspired by Tw93 six-layer audit)
- **`.github/copilot-instructions.md`**: Created shared project contract — auto-loaded into every Copilot chat. Contains architecture rules, backbone file conventions, path standards, NEVER/ALWAYS list, and Compact Instructions.
- **All 29 agents**: Shortened `description` fields from ~15-25 words to ~7-10 words. Reduces cumulative fixed context overhead when all agent descriptors are loaded.
- **6 conductors + Presenter**: Added `## Compact Instructions` section — governs what context compression must preserve (phase status, architecture decisions, file lists, verification pass/fail).
- **4 conductors**: Added `Budget subagents` principle — expect subagents to finish in ≤15 tool calls to prevent runaway execution.

## [2026-03-13]

### Handoff Protocol
- **Strategist**: now writes `docs/_HANDOFF.md` at end of planning with target conductor, plan reference, key context, and recommended flags
- **All 4 Conductors**: Session Resumption Protocol now checks for `_HANDOFF.md` first; auto-reads plan + context, renames to `_HANDOFF_DONE.md` after pickup
- **User workflow**: Strategist plans → user approves → open new chat → type `@DA-Conductor execute` → conductor picks up handoff automatically (zero token waste)
 Add SS-Critic + activatable --critical-review and --auto-proceed modes

### New Agent
- **SS-Critic** (GPT-5.3-Codex) — Cross-model adversarial reviewer. Provides independent, brutally honest critique from a different model family to catch blind spots. Scores work 1–10, ranks weaknesses by severity, and issues READY/ALMOST/NOT READY verdicts.

### Conductor Updates (DA-Conductor, DE-Conductor, PW-Editor, Rev-Strategist)
- Added **User-Activatable Modes** section to all four conductors
- `--critical-review` flag: invokes SS-Critic at each MANDATORY STOP for adversarial cross-model review
- `--auto-proceed` flag: converts MANDATORY STOPs to conditional auto-approvals when all validations pass (Sentinel APPROVED, self-check CONSISTENT, etc.)
- Combined `--critical-review --auto-proceed`: overnight/unattended mode with quality gates
- Default (no flags): standard interactive behavior — no changes to existing workflow
- Added SS-Critic to each conductor's subagent table

### README
- Added SS-Critic to agent inventory table and file tree

## [2026-03-08] Add SerpAPI MCP for Google Search

### Added
- **MCP**: Added `serpapi` remote MCP server (`{SERPAPI_MCP_URL}`) — provides Google Search, Google Scholar, Google Patents, and 30+ search engines via SerpAPI. Requires paid API key (not included).
- **config/mcp.json.reference**: Updated with serpapi server entry.

### Changed
- **Strategist**: Added `serpapi` tool — literature discovery, research design validation.
- **DA-Conductor**: Added `serpapi` tool — data source search during analysis orchestration.
- **DE-Conductor**: Added `serpapi` tool — data exploration search orchestration.
- **DE-Miner-subagent**: Added `serpapi` tool — primary data mining agent, web search for data sources and documentation.
- **SS-Analyst-subagent**: Added `serpapi` tool — deep research, data validation against public sources.
- **PW-Bibliographer-subagent**: Added `serpapi` tool — literature search, citation verification via Google Scholar.
- **PW-Editor**: Added `serpapi` tool — fact-checking during manuscript editing.
- **Rev-Strategist**: Added `serpapi` tool — finding literature for referee response strategy.
- **Rev-Respondent-subagent**: Added `serpapi` tool — citing new evidence in referee responses.
- **Presenter**: Added `serpapi` tool — finding reference material for presentations.

## [2026-03-03] Script/Output Naming, Cleanup Protocol, Lessons Memory

### Changed
- **DA-Conductor**: Added Script & Output Naming Convention (`C{N}_{step}_{descriptor}.ext`). Added Lessons Capture to Phase 5 backbone sync. Updated delegation template with CONDUCTOR ID and STEP fields.
- **DE-Conductor**: Same naming convention (`DE{N}_{step}_{descriptor}.ext`). Added Lessons Capture. Updated delegation template.
- **DA-Executor**: Added naming convention section — uses conductor prefix for scripts and output tables.
- **DA-Builder**: Added naming convention section — uses conductor prefix for scripts and data files.
- **DE-Miner**: Added naming convention section — uses conductor prefix for extraction scripts and data.
- **DE-Refiner**: Added naming convention section — uses conductor prefix for processing scripts and data.
- **SS-Janitor**: Added Superseded File Detection protocol — detects scripts replaced by conductor-prefixed versions, archives to `5-Archive/Superseded-Scripts/` instead of deleting. Added Post-Conductor Cleanup Protocol.
- **SS-Scribe**: Added `_LESSONS.md` format and update protocol — persistent cross-session memory. Updated backbone list to include `_LESSONS.md`.
- **Strategist**: Session Start Protocol now reads `_LESSONS.md` for cross-session memory from prior conductors.

### Why
- Scripts had no association to their conductor/phase, making the `scripts/` directory hard to navigate
- No systematic cleanup of superseded files after new conductor runs
- No persistent cross-session memory beyond the status tracker — lessons learned were lost between sessions
## [2026-03-03] Backbone Sync + Plan Naming Convention

### Changed
- **DA-Conductor**: Added mandatory Phase 5 (Backbone Sync) — conductor must delegate to SS-Scribe to update _STATUS.md and _INDEX.md before presenting completion report to user. Added Plan Naming Convention (P{NNN}-{descriptor}.md).
- **DE-Conductor**: Added mandatory Phase 4 (Backbone Sync) — same protocol. Updated plan file creation to use P-numbered naming. Added Plan Naming Convention.
- **Strategist**: Added Session Start Protocol — must read _STATUS.md and _INDEX.md on every session to get latest conductor results. Added Plan Naming Convention with sequential P{NNN} numbering for all new plans.
- **SS-Scribe**: Added Backbone Sync Protocol — explicit 3-step procedure (update _STATUS.md, update _INDEX.md, confirm) triggered when conductors delegate with PROTOCOL: backbone-sync.

### Why
- Conductors were completing work without updating backbone docs, causing the Strategist to plan based on stale status
- Plans had inconsistent naming (no ordering), making it hard to identify the newest plan
## [1.1.0] — 2026-02-28

### Workflow-Manager Enhanced
- **Dual-sync auto-push**: Every change now automatically syncs to BOTH the repo and VS Code user-level prompts, then pushes to GitHub — no manual steps
- **Natural language interface**: Describe workflow changes in plain English; the Workflow-Manager interprets and executes
- **Batch updates**: Support for applying changes across multiple agents in one operation
- **GitHub remote**: Connected to `{YOUR_GITHUB_URL}`

## [1.0.0] — 2026-02-28

### Initial Release

**28 agents + 1 helper script** migrated from VS Code user-level configuration to version-controlled repository.

#### Conductors (User-Invokable)
- **Strategist** — Top-level research planner (Opus 4.6)
- **DE-Conductor** — Data extraction orchestrator (Opus 4.6)
- **DA-Conductor** — Data analysis orchestrator (Opus 4.6)
- **PW-Editor** — Paper writing orchestrator (Opus 4.6)
- **Rev-Strategist** — Revision orchestrator (Opus 4.6)
- **Presenter** — Marp slide deck generator (Sonnet 4.6)

#### Data Extraction Subagents
- **DE-Miner** — API/database/web data extraction (Codex 5.3)
- **DE-Refiner** — Data cleaning & transformation (Sonnet 4.6)

#### Data Analysis Subagents
- **DA-Builder** — Sample construction via DuckDB/pandas (Codex 5.3)
- **DA-Executor** — Regressions & publication tables (Sonnet 4.6)

#### Paper Writing Subagents
- **PW-Drafter** — Academic prose drafting (Opus 4.5)
- **PW-Bibliographer** — Citation & bibliography management (Gemini 2.5 Pro)
- **PW-Compiler** — LaTeX compilation & diagnostics (Codex-Mini 5.1)
- **PW-Typesetter** — LaTeX formatting & cross-references (Sonnet 4.6)
- **PW-Submission** — Journal submission preparation (Gemini 3 Flash)

#### Revision Subagents
- **Rev-Respondent** — Point-by-point referee responses (Opus 4.5)
- **Rev-Auditor** — Revision consistency verification (Sonnet 4.6)
- **Rev-Liaison** — Cross-reference lookup (Haiku 4.5)

#### Shared Services
- **SS-Scout** — Rapid data reconnaissance (Haiku 4.5)
- **SS-Analyst** — Deep research & feasibility (Gemini 2.5 Pro)
- **SS-Debugger** — Error diagnosis (Codex 5.3)
- **SS-Imager** — AI image generation (Sonnet 4.6 + gpt-image-1)
- **SS-Janitor** — Repository hygiene (Haiku 4.5)
- **SS-Reviewer** — Code audit & quality (Sonnet 4.6)
- **SS-Scribe** — Documentation maintenance (Gemini 3 Flash)
- **SS-Sentinel** — Data validation (Sonnet 4.6)
- **SS-Vizmaker** — Publication-quality figures (Sonnet 4.6)

#### Helper Scripts
- **ss_imager.py** — OpenAI gpt-image-1 integration script

### Infrastructure
- Added `Workflow-Manager` meta-agent for self-management
- Added `scripts/deploy.ps1`, `scripts/pull.ps1`, `scripts/sync-status.ps1`
- Added GitHub Actions workflow for change tracking and validation
- Added `config/mcp.json.reference` for MCP server documentation
