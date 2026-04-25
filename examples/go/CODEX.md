# CODEX.md

Follow `AGENTS.md` first.

## Codex Execution Rules for Go Microservices

### Always use planning mode first for:
- new handlers/endpoints
- service logic changes
- exported API changes
- concurrency changes
- context behavior changes
- dependency changes
- package refactors

Prefer `/plan` before implementation.

### Before editing
Identify:
- affected packages
- exported symbols affected
- handlers/services/repositories affected
- tests affected
- runtime/config implications

### Approval required before:
- dependency changes
- exported API changes
- concurrency changes
- context timeout/cancellation changes
- auth/security changes
- deployment/runtime changes
- broad package refactors

### Validation preference
Prefer:
```bash
./scripts/verify.sh
```

Otherwise:
```bash
go vet ./...
go test ./...
go build ./...
```

## Done means:
- behavior implemented
- tests updated
- API/runtime impacts called out
- validation reported
- docs updated if needed

