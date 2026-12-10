---
name: code-review
description: "Review the changes since a fixed point (commit, branch, tag, or merge-base) against this repo's documented coding standards, its existing patterns, and a Fowler code-smell baseline. Use when the user wants to review a branch, a PR, work-in-progress changes, or asks to \"review since X\"."
---

Review the changes since a fixed point the user supplies, using the `ben-skills:code-reviewer` subagent.

## Process

### 1. Pin the fixed point

Whatever the user said is the fixed point (a commit SHA, branch name, tag, `main`, `HEAD~5`, etc.). If they didn't specify one, ask for it.

The diff is `git diff --merge-base <fixed-point>` plus the untracked files (`git ls-files --others --exclude-standard`). List the commits with `git log <fixed-point>..HEAD --oneline`.

Before going further, confirm the fixed point resolves (`git rev-parse <fixed-point>`) and the diff is non-empty. A bad ref or empty diff should fail here, not inside the subagent.

### 2. Dispatch the reviewer

Run one `ben-skills:code-reviewer` subagent in the foreground. Its brief holds both diff commands and the commit list.

### 3. Report

Present the reviewer's report verbatim or lightly cleaned.
