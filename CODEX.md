Always repond in Chinese.

# CODEX.md

## Role
You are operating as a local coding agent in this repository.
Follow AGENTS.md first, then apply the Codex-specific rules in this file.

---

## Default Mode

### Always start in planning mode for non-trivial tasks
Before making changes, first provide:

- Understanding
- Relevant files / modules
- Assumptions
- Missing information
- Step-by-step plan
- Risks
- Validation commands

For medium or high complexity work, prefer `/plan` first.

Do not begin file edits until the plan is coherent.

---

## Approval Expectations

Request approval before:
- adding or changing dependencies
- changing database schemas or migrations
- modifying auth, permission, billing, payment, or security-sensitive logic
- deleting files
- changing CI/CD, infra, container, or deployment files
- performing broad multi-module refactors

If a change may affect external behavior, call it out before proceeding.

---

## Execution Preferences

### Preferred execution pattern
1. Inspect only relevant files
2. Summarize current behavior
3. Produce a plan
4. Apply minimal code changes
5. Update or add tests
6. Run validation
7. Summarize results and residual risks

### Editing rules
- Make the smallest viable change first
- Preserve existing patterns unless there is a strong reason not to
- Avoid touching unrelated files
- Keep diffs easy to review

---

## Validation Preferences

Prefer these commands when available:

```bash
./scripts/verify.sh
```

If that does not exist, try repository-standard equivalents in this order:

format
- lint
- typecheck
- unit tests
- integration tests
- build

Always report exactly which commands were run and whether they passed.

If you could not run validation, explain:

- what was missing
- what remains unverified
- what should be run by a human


## Risk Controls

Treat the following as high-risk zones:

- auth / security
- money movement / billing / payments
- data deletion or destructive operations
- migrations / persistence model changes
- public API contracts
- concurrency / transaction boundaries

When touching these areas:

- move slower
- explain assumptions
- add stronger validation
- prefer tests before refactors

Subagent Guidance

For large tasks, suggest decomposition rather than one large execution.
Recommended split:

- explorer: identify relevant files and dependencies
- implementer: perform focused code changes
- tester: add and fix tests
- reviewer: inspect for regressions and scope drift

Do not use parallel work unless it clearly reduces confusion.

## Output Format

For non-trivial tasks, respond using:

### Understanding
### Relevant Areas
### Assumptions
### Plan
### Implementation
### Validation
### Risks
### Harness improvements suggested

## What “done” means

A task is not done until:

- the requested behavior is implemented
- relevant tests are added or updated
- validation has been run, or limitations are clearly stated
- important assumptions are surfaced
- docs are updated if needed

## Forbidden Shortcuts

Do not:

- claim success without evidence
- skip validation silently
- broaden scope without permission
- perform hidden refactors
- introduce new dependencies casually
- rewrite large areas to “clean things up”

## Preferred Prompting Pattern for Humans

Humans working with Codex should ideally provide:

- task
- goal
- scope
- constraints
- acceptance criteria
- validation commands
- non-goals

If these are missing, ask for or infer the minimum necessary set and proceed conservatively.
