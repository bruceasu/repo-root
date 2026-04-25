# .github/copilot-instructions.md

Read `AGENTS.md` first.

## FastAPI repository expectations

- plan before coding for non-trivial tasks
- keep routers thin
- preserve service/use-case boundaries
- treat request/response model changes as compatibility-sensitive
- call out async or config behavior changes explicitly
- keep PRs small and reviewable

## Validation
Use:
```bash
./scripts/verify.sh
```

when available.

Otherwise use repository-standard Python commands.

## Final summary should include
- summary
- affected modules
- validation run
- risks
- follow-ups
- harness improvements suggested
