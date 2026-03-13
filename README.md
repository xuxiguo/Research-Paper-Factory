# Research Paper Factory

A **29-agent orchestration system** for the complete academic research lifecycle — from data extraction through publication and revision — built as [VS Code GitHub Copilot](https://code.visualstudio.com/docs/copilot/overview) custom agents.

> **Built for researchers who use VS Code as their primary research environment.** Every agent is invoked with natural language via Copilot Chat using `@AgentName`.

## What This Does

The Research Paper Factory automates and orchestrates five departments of the research process:

| Department | Conductor | What It Does |
|---|---|---|
| **Strategy** | @Strategist | Designs hypotheses, plans empirical strategy, coordinates departments |
| **Data Extraction** | @DE-Conductor | Extracts data from APIs, databases, web sources |
| **Data Analysis** | @DA-Conductor | Sample construction, regressions, robustness checks |
| **Paper Writing** | @PW-Editor | Outline → draft → tables → polish → submission |
| **Revision** | @Rev-Strategist | Parse referee reports → response strategy → verified changes |

Plus **shared services** (10 specialist subagents) and a **meta-agent** (@Workflow-Manager) that lets you modify the system itself with plain English.

---

## Quick Start (5 minutes)

### Prerequisites
- [VS Code](https://code.visualstudio.com/) with [GitHub Copilot](https://marketplace.visualstudio.com/items?itemName=GitHub.copilot) extension
- GitHub Copilot subscription (Individual, Business, or Enterprise)
- Git installed

### Step 1: Clone the Repository

```powershell
git clone https://github.com/xuxiguo/Research-Paper-Factory.git
cd Research-Paper-Factory
```

### Step 2: Run Setup

```powershell
.\scripts\setup.ps1
```

This script:
1. Detects your local paths automatically
2. Updates the Workflow-Manager agent with your paths
3. Deploys all 29 agents to VS Code (copies to `%APPDATA%\Code\User\prompts`)

### Step 3: Start Using

Open VS Code, press `Ctrl+I` (or `Cmd+I` on Mac) to open Copilot Chat, and type:

```
@Strategist I'm studying the effect of ESG scores on mutual fund performance.
  Design a research plan and hypotheses.
```

That's it. The Strategist will create a structured research plan, hypotheses with expected signs, and hand off to the relevant conductors.

---

## Architecture

```
                       User (via @AgentName in Copilot Chat)
                                    │
    ┌───────────────────────────────┼───────────────────────────┐
    ↓                               ↓                           ↓
CONDUCTORS                    Presenter              Strategist
(5 user-invokable)           (slides)              (top-level)
    ↓                                                     │
    │                                          ┌──────────┼──────────┐
    │                                          ↓          ↓          ↓
SUBAGENTS                           Shared Services (11 agents)
(14 per-department)                 SS-Scout, SS-Analyst, SS-Critic,
                                    SS-Debugger, SS-Reviewer, etc.
```

### Conductor → Subagent Model

Conductors **never write code** — they orchestrate, delegate, and manage quality gates:

1. **Parse the task** and create a phased execution plan
2. **Delegate** each step to the right subagent with full context inlined
3. **Validate** results via SS-Sentinel (data validation) or SS-Reviewer (code audit)
4. **Stop at mandatory gates** for user approval (3–5 per pipeline)
5. **Document everything** via SS-Scribe and the backbone sync protocol

### Model Distribution

Each agent uses the optimal model for its task:

| Model | Role | Agents |
|---|---|---|
| Claude Opus 4.6 | Strategy & orchestration | Strategist, all Conductors |
| Claude Opus 4.5 | Long-form writing | PW-Drafter, Rev-Respondent |
| Claude Sonnet 4.6 | Execution & verification | DA-Executor, SS-Reviewer, SS-Sentinel, SS-Vizmaker, Presenter |
| Claude Haiku 4.5 | Fast read-only tasks | SS-Scout, SS-Janitor, Rev-Liaison |
| GPT-5.3-Codex | Code generation & adversarial review | DA-Builder, DE-Miner, SS-Debugger, SS-Critic |
| GPT-5.1-Codex-Mini | LaTeX compilation | PW-Compiler |
| Gemini 2.5 Pro | Research & literature | SS-Analyst, PW-Bibliographer |
| Gemini 3 Flash | Documentation | SS-Scribe, PW-Submission |

---

## Full Agent Inventory (29 agents)

### User-Invokable Agents (8)

| Agent | Model | Department | Purpose |
|---|---|---|---|
| **Strategist** | Opus 4.6 | Strategy | Research hypothesis design & coordination |
| **DE-Conductor** | Opus 4.6 | Data Extraction | Extraction pipeline orchestration |
| **DA-Conductor** | Opus 4.6 | Data Analysis | Analysis pipeline orchestration |
| **PW-Editor** | Opus 4.6 | Paper Writing | Writing lifecycle orchestration |
| **Rev-Strategist** | Opus 4.6 | Revision | Referee response & revision management |
| **Presenter** | Sonnet 4.6 | Presentation | Marp slide deck generation |
| **Workflow-Manager** | Opus 4.6 | Meta | Agent management with natural language |

### Data Extraction Subagents
| Agent | Model | Purpose |
|---|---|---|
| **DE-Miner** | Codex 5.3 | Data extraction code (APIs, WRDS, web scraping) |
| **DE-Refiner** | Sonnet 4.6 | Data cleaning, merging, variable construction |

### Data Analysis Subagents
| Agent | Model | Purpose |
|---|---|---|
| **DA-Builder** | Codex 5.3 | Sample construction, DuckDB/SQL/pandas processing |
| **DA-Executor** | Sonnet 4.6 | Regressions, table generation, Stata integration |

### Paper Writing Subagents
| Agent | Model | Purpose |
|---|---|---|
| **PW-Drafter** | Opus 4.5 | Academic prose drafting |
| **PW-Bibliographer** | Gemini 2.5 Pro | Citation & bibliography management |
| **PW-Compiler** | Codex-Mini 5.1 | LaTeX compilation & diagnostics |
| **PW-Typesetter** | Sonnet 4.6 | LaTeX formatting & cross-references |
| **PW-Submission** | Gemini 3 Flash | Journal submission preparation |

### Revision Subagents
| Agent | Model | Purpose |
|---|---|---|
| **Rev-Respondent** | Opus 4.5 | Point-by-point referee responses |
| **Rev-Auditor** | Sonnet 4.6 | Revision consistency verification |
| **Rev-Liaison** | Haiku 4.5 | Cross-reference lookup |

### Shared Services (available to all departments)
| Agent | Model | Purpose |
|---|---|---|
| **SS-Scout** | Haiku 4.5 | Rapid file/data reconnaissance |
| **SS-Analyst** | Gemini 2.5 Pro | Deep research & feasibility analysis |
| **SS-Critic** | Codex 5.3 | Cross-model adversarial review (opt-in) |
| **SS-Debugger** | Codex 5.3 | Error diagnosis across environments |
| **SS-Imager** | Sonnet 4.6 | AI image generation (gpt-image-1) |
| **SS-Janitor** | Haiku 4.5 | Repository hygiene & cleanup |
| **SS-Reviewer** | Sonnet 4.6 | Code audit & quality review |
| **SS-Scribe** | Gemini 3 Flash | Documentation & data dictionaries |
| **SS-Sentinel** | Sonnet 4.6 | Data validation (6-tier protocol) |
| **SS-Vizmaker** | Sonnet 4.6 | Publication-quality figures |

---

## Key Features

### 1. Mandatory Approval Gates
Every conductor pipeline has **3–5 mandatory stops** where it presents results and waits for your approval before proceeding. You always have control over key decisions.

### 2. Session Resumption
If a session is interrupted, conductors save state to `docs/_STATE.md`. On next start, they offer: *"Resume from Phase N or restart?"*

### 3. Cross-Session Memory
The `_LESSONS.md` backbone file captures insights from every conductor run. The Strategist reads it at session start to avoid repeating mistakes.

### 4. Document System (3-tier)
```
docs/
  _backbone/           Tier 1 — Source of truth
    _STATUS.md         Current pipeline state
    _INDEX.md          Document registry
    _HYPOTHESES.md     Research hypotheses with expected signs
    _LESSONS.md        Cross-session memory
  plans/               Tier 2 — Execution plans (P001, P002, ...)
  details/             Tier 3 — Detailed reports and logs
```

### 5. Data Integrity
- **SHA256 versioning** of datasets (`_DATA_VERSIONS.md`)
- **6-tier validation** by SS-Sentinel (schema → completeness → descriptives → correlations → tails → research checks)
- **Hypothesis self-check** by DA-Executor (compares estimates vs. expected signs)
- **Version change detection** (warns if data changed since last approval)

### 6. Cross-Model Adversarial Review (opt-in)
The **SS-Critic** agent (GPT-5.3-Codex) provides independent adversarial critique from a different model family. Activate with `--critical-review`:

```
@DA-Conductor run analysis --critical-review
```

SS-Critic scores work 1–10, ranks weaknesses by severity, and issues READY/ALMOST/NOT READY verdicts.

### 7. Unattended Mode (opt-in)
For overnight runs, `--auto-proceed` makes approval gates conditional — they auto-approve when all validations pass:

```
@DA-Conductor run analysis --auto-proceed
```

Combine both for maximum automation with quality control:

```
@DA-Conductor run analysis --critical-review --auto-proceed
```

---

## Usage Examples

### Start a New Research Project
```
@Strategist I want to study whether CEO social media activity affects firm
  stock volatility. Help me design the research.
```

### Extract Data
```
@DE-Conductor Extract daily stock returns from CRSP (2010-2024) and merge
  with CEO Twitter activity data from the plan.
```

### Run Analysis
```
@DA-Conductor Run the regressions specified in the analysis plan.
  I'm on personal computer with Stata available.
```

### Run Analysis with Adversarial Review (overnight)
```
@DA-Conductor Run full analysis --critical-review --auto-proceed
```

### Write the Paper
```
@PW-Editor Write the paper targeting the Journal of Finance.
```

### Handle Referee Reports
```
@Rev-Strategist Here are the referee reports from JF. Parse them and
  design a response strategy.

  [paste referee reports]
```

### Manage Agents
```
@Workflow-Manager Add a new agent for survey data processing that uses Gemini.
@Workflow-Manager Change DA-Executor to use Opus 4.6 instead of Sonnet.
@Workflow-Manager What agents do we have?
```

---

## Configuration

### MCP Servers (Optional)
The system works without any MCP servers, but these enhance functionality:

| MCP Server | Purpose | Required? |
|---|---|---|
| **stata-mcp** | Run Stata regressions from DA-Executor | Optional (Stata must be installed) |
| **serpapi** | Google Search / Google Scholar lookups | Optional (needs API key) |
| **mcp-obsidian** | Connect to Obsidian vault for literature notes | Optional |
| **context7** | Extended context window | Optional |
| **markitdown** | Convert documents to markdown | Optional |

See `config/mcp.json.reference` for configuration templates. Copy relevant entries to your VS Code MCP settings:

**VS Code** → `Ctrl+Shift+P` → `Preferences: Open User Settings (JSON)` → add to `"mcp"` section.

### Customizing for Your Field
The agents are designed for **empirical finance/economics research** but can be adapted:

1. Edit `_HYPOTHESES.md` conventions in DA-Conductor for your field
2. Modify SS-Sentinel's validation tiers for your data types
3. Update PW-Editor's journal targets in `_STYLE.md`
4. Use @Workflow-Manager to batch-update agents with natural language

---

## File Structure

```
Research-Paper-Factory/
├── agents/                          # All agent definitions
│   ├── Strategist.agent.md          # Top-level research strategist
│   ├── DA-Conductor.agent.md        # Data analysis orchestrator
│   ├── DA-Builder-subagent.agent.md
│   ├── DA-Executor-subagent.agent.md
│   ├── DE-Conductor.agent.md        # Data extraction orchestrator
│   ├── DE-Miner-subagent.agent.md
│   ├── DE-Refiner-subagent.agent.md
│   ├── PW-Editor.agent.md           # Paper writing orchestrator
│   ├── PW-Drafter-subagent.agent.md
│   ├── PW-Bibliographer-subagent.agent.md
│   ├── PW-Compiler-subagent.agent.md
│   ├── PW-Typesetter-subagent.agent.md
│   ├── PW-Submission-subagent.agent.md
│   ├── Rev-Strategist.agent.md      # Revision orchestrator
│   ├── Rev-Respondent-subagent.agent.md
│   ├── Rev-Auditor-subagent.agent.md
│   ├── Rev-Liaison-subagent.agent.md
│   ├── Presenter.agent.md           # Marp slide deck generator
│   ├── SS-Scout-subagent.agent.md
│   ├── SS-Analyst-subagent.agent.md
│   ├── SS-Critic-subagent.agent.md
│   ├── SS-Debugger-subagent.agent.md
│   ├── SS-Imager-subagent.agent.md
│   ├── SS-Janitor-subagent.agent.md
│   ├── SS-Reviewer-subagent.agent.md
│   ├── SS-Scribe-subagent.agent.md
│   ├── SS-Sentinel-subagent.agent.md
│   ├── SS-Vizmaker-subagent.agent.md
│   ├── Workflow-Manager.agent.md     # Meta-agent
│   └── ss_imager.py                  # Image generation helper
├── config/
│   └── mcp.json.reference            # MCP server configuration templates
├── scripts/
│   ├── setup.ps1                     # First-time setup
│   ├── deploy.ps1                    # Deploy agents repo → VS Code
│   ├── pull.ps1                      # Pull agents VS Code → repo
│   └── sync-status.ps1              # Check sync status
├── .github/
│   └── workflows/
│       └── track-changes.yml         # Change tracking
├── CHANGELOG.md
└── README.md
```

---

## How It Differs from Flat Agent Systems

| Feature | Research Paper Factory | Typical flat agents |
|---|---|---|
| **Hierarchy** | Conductors → Subagents (never implement directly) | All agents at same level |
| **Approval gates** | 3–5 mandatory stops per pipeline | None or ad hoc |
| **Session recovery** | `_STATE.md` checkpoints, resume on restart | Start from scratch |
| **Cross-session memory** | `_LESSONS.md` carries forward insights | None |
| **Data integrity** | SHA256 versioning, 6-tier validation, self-check | Trust and hope |
| **Cross-model review** | SS-Critic (GPT) reviews Claude's work | Same model reviews itself |
| **Document system** | 3-tier backbone with mandatory sync | Ad hoc files |
| **Model matching** | 8 different models per task type | Same model everywhere |
| **Overnight mode** | `--auto-proceed` with quality gates | Requires human presence |

---

## Updating Agents

The @Workflow-Manager agent lets you modify the system with natural language:

```
@Workflow-Manager Make SS-Scout also search for .arrow and .feather files
@Workflow-Manager Add a budget limit of 20 tool calls to all subagents
@Workflow-Manager The DA-Executor should use Opus 4.6 instead of Sonnet
```

It handles: editing the agent file, deploying to VS Code, updating CHANGELOG, and pushing to your GitHub fork — all automatically.

---

## Contributing

1. Fork this repository
2. Run `scripts/setup.ps1` to configure for your environment
3. Make changes to agent files in `agents/`
4. Test by deploying to VS Code (`scripts/deploy.ps1`)
5. Submit a pull request

---

## License

MIT License — see [LICENSE](LICENSE) for details.

