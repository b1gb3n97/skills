---
name: squash-worktree
description: Squash merge the current worktree's branch into the branch checked out in the main worktree.
disable-model-invocation: true
---

Run from inside a linked worktree. Target = the branch checked out in the main worktree, not this worktree's `HEAD`.

1. Resolve both sides:
   - Source: `git branch --show-current` here.
   - Main worktree path: first `worktree` entry of `git worktree list --porcelain`.
   - Target: `git -C <main> branch --show-current`.
   - Stop if here is the main worktree, either side is detached, or source equals target.
2. Stop if `git status --porcelain` is non-empty here or in `<main>`. Report the dirty paths.
3. Run `git -C <main> merge --squash <source>`.
   - On conflict, run `git -C <main> merge --abort` (or `git -C <main> reset --merge`), then report the conflicting files.
4. Commit in `<main>` with one message: subject summarizing the net change, body listing the source commit subjects (`git log <target>..<source> --format=%s`).
5. Done when `git -C <main> status --porcelain` is empty and the new commit is on `<target>`. Report source, target, and the commit hash.

Leave the source branch and worktree in place.
