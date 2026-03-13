# Research Paper Factory — Project Contract

## Architecture

- **Conductors orchestrate, subagents implement** — conductors never write code or prose directly
- **Shared Services (SS-*)** are available to all departments
- **Strategist** plans; DE extracts; DA analyzes; PW writes; Rev revises; Presenter presents

## Backbone Files

Every project uses these files in docs/:
- _STATE.md — current phase, checkpoint, modified files (saved at every MANDATORY STOP)
- _STATUS.md — high-level project status
- _INDEX.md — file registry
- _LESSONS.md — what worked, what failed, what to avoid
- _STYLE.md — table/figure formatting conventions (check before generating output)
- _HANDOFF.md — cross-conductor handoff context (read on session start, rename to _HANDOFF_DONE.md after pickup)

## Path Conventions

- Raw data: data/raw/ — **NEVER modify**
- Processed data: data/processed/
- Scripts: scripts/ — named C{N}_{step}_{descriptor}.py
- Plans: docs/plans/P{NNN}-*.md
- Figures: output/ or output/figures/
- Slides: output/slides/

## NEVER

- Modify data/raw/ without explicit user approval
- Modify backbone files (_STATUS.md, _INDEX.md) without checking current content first
- Skip MANDATORY STOP checkpoints — always pause for user approval
- Declare a task "done" without running the output script to verify it works
- Commit to git without user approval

## ALWAYS

- Read _STATE.md at session start to recover context
- Save _STATE.md at every mandatory stop for session recovery
- Check _STYLE.md before generating tables, figures, or prose
- Run scripts after writing them to verify they execute without error
- Report verification status (pass/fail) with evidence, not just assertions

## Compact Instructions

When context is compressed mid-session, preserve in priority order:
1. Architecture decisions and hypothesis expected signs (NEVER summarize away)
2. Current phase and MANDATORY STOP status
3. Modified files list with key changes
4. Verification status — which scripts/tests passed or failed
5. Open TODOs, rollback notes, delegation outcomes
6. Tool outputs can be discarded — keep only pass/fail verdicts
