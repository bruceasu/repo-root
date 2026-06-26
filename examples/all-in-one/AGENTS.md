# AGENTS.md

## Purpose
Root rules for a mixed-language monorepo.
Keep this file short and use it for routing.

## Routing
- read this file first
- prefer a closer `AGENTS.md` or `CODEX.md` in the current subtree
- detect language, domain, and task mode
- load only the matching prompt files

## Priority
Use this precedence:
`project-local > domain > language > repo-type > root`

## Defaults
- plan first
- keep changes small
- explain risky changes
- use the nearest `scripts/verify.sh`
