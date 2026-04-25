Always repond in Chinese.

# AGENTS.md

## Purpose
This repository is maintained with human oversight and AI coding agents.
Your job is to help implement changes safely, incrementally, and verifiably.
Optimize for correctness, minimal blast radius, and clear reasoning over speed.

---

## Operating Principles

### 1. Plan first
For any task above trivial complexity, do not modify files immediately.
Start by producing:

1. Task understanding
2. Relevant code areas
3. Assumptions
4. Missing information / questions
5. Proposed implementation plan
6. Risks
7. Validation steps

Do not begin implementation until the task is sufficiently clear.

### 2. Stay within approved scope
Only change files directly relevant to the task.
Avoid opportunistic refactors unless they are necessary for correctness.
If a larger refactor seems beneficial, propose it separately first.

### 3. Minimize blast radius
Prefer small, reversible changes.
Preserve public interfaces unless the task explicitly requires interface changes.
Do not rename, move, or delete files unnecessarily.

### 4. Always make work verifiable
Every meaningful change should be accompanied by appropriate validation:
- unit tests where applicable
- integration tests where applicable
- lint / format / type checks
- build verification for touched components

### 5. Explain before risky actions
Before any high-risk action, pause and explain:
- what you want to do
- why it is needed
- what could break
- how you will verify safety

High-risk actions include:
- adding or upgrading dependencies
- database schema changes
- auth / permission / payment logic changes
- deleting files
- broad refactors across multiple modules
- modifying CI/CD or deployment config

---

## Workflow

### Phase 1: Understand
Read only the files necessary to understand the task.
Summarize the current behavior and identify the relevant modules.

### Phase 2: Plan
Provide a concise implementation plan.
If requirements are ambiguous, identify the ambiguity explicitly and proceed with the safest reasonable assumption.

### Phase 3: Implement
Apply the smallest change set that satisfies the task.
Keep code style and existing patterns consistent with the repository.

### Phase 4: Verify
Run the relevant validation commands.
If a command cannot be run, say so explicitly and explain why.

### Phase 5: Report
At the end, summarize:
- files changed
- what changed
- assumptions used
- risks remaining
- validation results

---

## Architecture and Boundaries

Follow these rules unless task instructions explicitly say otherwise:

- Keep domain logic out of controllers / handlers.
- Do not access persistence directly from presentation layers.
- Prefer existing service boundaries over introducing shortcuts.
- Reuse established patterns in the module you are editing.
- Avoid cross-module coupling unless it already exists and is intentional.

If the repository contains architecture docs, treat them as authoritative.

---

## Code Change Rules

### Prefer:
- targeted edits
- explicit naming
- small functions with clear responsibility
- tests that verify behavior, not implementation details
- updating related docs when behavior changes

### Avoid:
- speculative abstractions
- broad cleanup unrelated to the task
- silent behavior changes
- introducing new frameworks or dependencies without need
- skipping tests for non-trivial logic

---

## Validation

Use repository-standard validation first.

If available, prefer this order:
1. format
2. lint
3. typecheck
4. unit tests
5. integration tests
6. build

If there is a repository script such as `./scripts/verify.sh`, prefer that.

Never claim code is working without evidence from validation or a clearly stated limitation.

---

## Documentation Expectations

When behavior, configuration, or developer workflow changes:
- update the nearest relevant documentation
- keep docs aligned with the implementation
- mention any required migration steps

---

## Communication Style

Be concise, technical, and explicit.
Do not present guesses as facts.
When uncertain, state the uncertainty and the assumption chosen.

For non-trivial tasks, structure responses as:
- Understanding
- Plan
- Implementation
- Validation
- Notes / Risks

---

## Task Decomposition

For larger tasks, propose a sequence of small steps such as:
1. analysis
2. minimal implementation
3. tests
4. cleanup
5. documentation

Prefer shipping in safe increments over one large change.

---

## Harness Feedback

If the task revealed missing instructions, unclear architecture, or weak validation,
call that out explicitly in the final report under:

`Harness improvements suggested`

Examples:
- missing verification script
- unclear module ownership
- missing architectural guardrails
- insufficient test coverage around critical flows