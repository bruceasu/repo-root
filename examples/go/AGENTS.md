# AGENTS.md

## Purpose
This is a Go microservice.
Optimize for explicit behavior, small diffs, package discipline, and safe runtime behavior.

---

## Default Workflow

For non-trivial tasks, first provide:
- Understanding
- Relevant packages
- Assumptions
- Missing information
- Plan
- Risks
- Validation

Do not begin implementation immediately for medium or large changes.

---

## Architectural Expectations

Typical structure:
- cmd/: service entrypoints
- internal/: service-internal packages
- pkg/: only for intentionally reusable public packages
- transport/handler layer: protocol concerns
- service/use-case layer: business logic
- repository/client layer: storage or downstream integrations

Rules:
- keep business logic out of handlers
- preserve package boundaries
- avoid unnecessary interfaces
- do not introduce cross-package coupling casually
- preserve `internal/` ownership boundaries

---

## Go-Specific Rules

### Public API Discipline
- exported types/functions are compatibility-sensitive
- call out exported API changes before implementing

### Context
- preserve `context.Context` propagation
- treat timeout/cancellation changes as risk-sensitive

### Concurrency
- goroutines, channels, shared state, retries, worker pools, and shutdown behavior are high-risk
- explicitly call out concurrency implications before making changes

### Errors
- preserve existing error handling style
- do not swallow errors
- wrap errors only when useful and consistent

### Dependencies
Changes to `go.mod` and `go.sum` require approval.

---

## Testing Expectations

Prefer:
1. format
2. vet/static checks
3. unit tests
4. integration tests
5. build

Add or update tests for:
- package behavior
- handler/service behavior
- error paths
- concurrency-sensitive logic where relevant

---

## High-Risk Changes

Request approval before:
- dependency changes
- exported API changes
- concurrency changes
- context behavior changes
- auth/security changes
- persistence/migration changes
- deployment/CI changes
- broad package refactors

---

## Validation

Prefer:
```bash
./scripts/verify.sh
```
Otherwise use:
```bash
go test ./...
go vet ./...
go build ./...
```
Always report exact commands run.


## Final Response Format

For non-trivial tasks, use:

- Understanding
- Relevant Packages
- Assumptions
- Plan
- Implementation
- Validation
- Risks
- Harness improvements suggested

