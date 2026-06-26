# CODEX.md

Follow `AGENTS.md` first.

## Prompt Set
- root entry files
- this local file
- `../../prompts/core/*.md`
- `../../prompts/domains/go-service.md`
- one matching file from `../../prompts/task-modes/`

## Inspect First
- entrypoints affected
- handlers affected
- services affected
- storage or client packages affected
- config affected
- tests near the touched path

## Execution
For non-trivial work, provide:
- Understanding
- Relevant Packages
- Assumptions
- Plan
- Validation
- Risks
