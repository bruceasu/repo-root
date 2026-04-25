# .github/copilot-instructions.md

Read `AGENTS.md` first.

## Go microservice repository expectations

- plan before coding for non-trivial tasks
- keep handlers thin
- preserve package boundaries
- avoid unnecessary interfaces
- call out exported API, context, or concurrency changes explicitly
- keep PRs small and reviewable

## Validation
Use:
```bash
./scripts/verify.sh
```

when available.

Otherwise use repository-standard Go commands.

## Final summary should include
- summary
- affected packages
- validation run
- risks
- follow-ups
- harness improvements suggested