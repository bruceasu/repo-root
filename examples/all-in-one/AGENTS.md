# AGENTS.md

## Purpose
This repository is maintained with human oversight and AI coding agents.
Optimize for correctness, reviewability, explicit assumptions, and safe incremental delivery.

## Universal Rules

### 1. Plan first
For any non-trivial task, first provide:
- understanding
- relevant areas
- assumptions
- missing information
- plan
- risks
- validation steps

Do not edit files immediately for medium or high complexity tasks.

### 2. Respect ownership and boundaries
Only change files within the approved scope.
Do not cross service boundaries, package boundaries, or team boundaries casually.

### 3. Prefer local conventions
If a subdirectory contains its own `AGENTS.md` or `CODEX.md`, treat that local file as more specific and follow it.

### 4. Keep changes reviewable
Prefer small diffs, minimal blast radius, and explicit behavior changes.

### 5. Validate before claiming success
Run the nearest repository-standard verification script if available.
Never claim success without stating what was actually verified.

### 6. Surface harness gaps
If the task reveals unclear ownership, weak checks, or missing documentation, report:
`Harness improvements suggested`