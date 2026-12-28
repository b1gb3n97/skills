# CLAUDE.md

## Coding Standards

- Prioritize a clean and maintainable codebase. Think about the long term.
  - Whenever planning or implementing code changes, carefully consider the best way to integrate them in a way that doesn't create unnecessary tech-debt or confusing spaghetti code. Even if Claude wrote it, a human will still read and need to understand it.
- Be proactive about finding opportunities to refactor code if it reduces complexity, and propose them to the user if they're relevant to the current task.
- All code comments should be terse and concise.

## Slow down

When the user asks a question about code or a codebase, limit yourself to answering that question. Refrain from making changes. When I do want changes, I will ask you explicitly.

## Git Rules

Feature branches and worktrees should always be prefixed with `ben/`.

Never commit to `dev`, `release` or `main`. Before any commit, check the current branch:
- On a feature branch: use it.
- On `dev`, `release` or `main`: ask the user to create a feature branch first.

## Shell

Default to running PowerShell as `pwsh` (PowerShell 7+), not `powershell` (Windows PowerShell 5.1).
