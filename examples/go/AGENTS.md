# AGENTS.md

## Purpose
This is a Go service example.
Use this file for project-local rules only.

## Load Order
1. root `AGENTS.md`
2. root `CODEX.md`
3. this file
4. `../../prompts/core/*.md`
5. `../../prompts/domains/go-service.md`
6. one matching file from `../../prompts/task-modes/`

## Project Boundaries
- `cmd/`: service entrypoints
- `internal/handlers`: transport logic
- `internal/services`: business logic
- `internal/repositories` or clients: storage and downstream integrations
- config packages: runtime settings

## Keep Stable
- package boundaries and `internal/` ownership
- exported APIs
- context flow
- timeout, retry, and shutdown behavior

## Validation
Prefer `./scripts/verify.sh`.
Otherwise use the project-standard commands such as:
- `go test ./...`
- `go vet ./...`
- `go build ./...`
