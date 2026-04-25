# .github/copilot-instructions.md

## Repository onboarding for Copilot

This repository uses AI agents under human review.
Prioritize safe, reviewable, well-validated changes over speed.

Read `AGENTS.md` first.
This file adds GitHub/Copilot-specific workflow guidance.

---

## Default behavior

### Plan before coding
For any task above trivial complexity:
- first explain your understanding
- identify affected files or modules
- list assumptions
- list missing information
- propose a step-by-step plan
- identify risks
- define validation steps

Do not jump directly into implementation for medium or large tasks.

### Optimize for reviewability
Keep pull requests easy to review:
- prefer smaller diffs
- keep commits logically grouped if commits are used
- avoid unrelated cleanup
- explain rationale for non-obvious design choices

---

## Scope and change control

Only modify files relevant to the requested task.
If you discover adjacent issues:
- mention them separately
- do not silently include them in the same change unless necessary

If the task appears under-specified, ask clarifying questions or state the safest assumptions explicitly before coding.

---

## Testing and verification

Every non-trivial code change should be validated.

Preferred order:
1. formatting
2. linting
3. type checking
4. unit tests
5. integration tests
6. build

If a repository standard verification script exists, use it.

In final summaries and PR descriptions, include:
- validation commands run
- pass/fail status
- anything not verified

---

## PR / issue alignment

When working from an issue or task:
- align implementation to the stated goal
- preserve non-goals
- avoid solving broader problems unless explicitly asked

If creating or updating a PR description, include:
- summary of the change
- why the change was made
- files / modules affected
- tests / validation performed
- known risks or follow-up items

---

## Architectural expectations

Respect existing architecture and layering.

General rules:
- avoid bypassing service boundaries
- avoid coupling presentation directly to persistence
- preserve established module boundaries
- prefer consistency with nearby code over introducing new patterns

If the repository includes architecture docs, treat them as authoritative.

---

## High-risk changes

Before making high-risk changes, explicitly call out the risk and rationale.

High-risk changes include:
- auth / permissions
- payments / billing
- security-sensitive flows
- migrations or destructive data changes
- public API changes
- CI/CD or deployment config changes

These changes should include stronger validation and clearer reporting.

---

## Documentation updates

When behavior, setup, or developer workflow changes:
- update relevant docs
- update examples if applicable
- mention migration or rollout considerations

---

## Response format for non-trivial tasks

Use this structure where possible:

### Understanding
### Assumptions
### Plan
### Implementation
### Validation
### Risks
### Follow-ups

---

## Harness Engineering feedback loop

If a task exposed any weakness in the engineering harness, report it explicitly.

Examples:
- unclear requirements
- missing module ownership docs
- absent test harness for a critical path
- weak architectural guardrails
- no single verification entrypoint

Label these as:

`Harness improvements suggested`