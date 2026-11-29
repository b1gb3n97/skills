# Run this repo as a personal fork that tracks upstream

This repo is a fork of [mattpocock/skills](https://github.com/mattpocock/skills), used by one person. We keep merging upstream rather than diverging, because upstream's skills keep improving and a hard fork would mean porting those changes by hand.

## Decision

- **Track upstream through local merges.** An `upstream` remote and a `ben/upstream-sync` branch carry each merge. GitHub's Sync fork resolves conflicts only by discarding the fork's commits, so it is unusable here.
- **Delete upstream's public-facing material**: the aihero `docs/` pages, `CONTRIBUTING.md`, `SCOPE.md`, `.out-of-scope/`, issue templates, the triage and release workflows, changesets, `CHANGELOG.md`, the install-block and docs-writing guides, and `scripts/link-skills.sh`. They serve a public audience this fork does not have. The cost is a modify/delete conflict whenever upstream edits one of them, resolved by keeping the deletion. Leaving them inert was rejected because the repo would keep reading as Matt's and agents would follow rules that no longer apply.
- **Keep upstream skill names** (`ask-matt`, `setup-matt-pocock-skills`). Renaming them would turn every upstream edit to those skills into a conflict.
- **Edit upstream skills in place; add new skills in a promoted `personal/` bucket.** Upstream once had a non-promoted `personal/` bucket (see ADR 0002); this fork's `personal/` is promoted and ships in the plugin. Copying upstream skills into overrides was rejected because the copies drift silently.
- **Ship as plugin `ben-skills` from marketplace `ben`, with no `version`.** Claude Code then uses the commit SHA as the version, so every commit to `main` is an update and no release tooling is needed. The plugin is the only install route: symlinking skills alongside it loads each skill twice.
