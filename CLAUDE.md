This repo is Ben's personal fork of [mattpocock/skills](https://github.com/mattpocock/skills) (**upstream**). It tracks upstream: upstream's skills merge in periodically, and personal changes sit beside them. [ADR 0003](./.agents/adr/0003-personal-fork-tracking-upstream.md) records why.

## Buckets

Skills are organized into bucket folders under `skills/`:

- `engineering/`: daily code work (upstream)
- `productivity/`: daily non-code workflow tools (upstream)
- `personal/`: Ben's own skills; upstream never touches it
- `misc/`: kept around but rarely used, not promoted
- `in-progress/`: upstream beta skills, not shipped in the plugin
- `deprecated/`: no longer used

Edit upstream skills in place when their behaviour should change. Create new skills in `personal/`. Keep upstream skill names, including `ask-matt` and `setup-matt-pocock-skills`, so upstream merges apply cleanly.

Every skill in `engineering/`, `productivity/`, or `personal/` (the **promoted** buckets) must have a reference in the top-level `README.md` and an entry in `.claude-plugin/plugin.json`'s `skills` array (the plugin ships exactly the promoted set). Skills in `misc/`, `in-progress/`, and `deprecated/` must not appear in either.

Each skill entry in the top-level `README.md` must link the skill name to its `SKILL.md`.

Each bucket folder has a `README.md` that lists every skill in the bucket with a one-line description, with the skill name linked to its `SKILL.md`. The promoted buckets' `README.md`s and the top-level `README.md` group entries into **User-invoked** and **Model-invoked**; non-promoted bucket `README.md`s (`misc/`, `in-progress/`) use a flat list.

Every `SKILL.md` is either user-invoked (`disable-model-invocation: true`, reachable only by the human) or model-invoked (model- or user-reachable). See [.agents/invocation.md](./.agents/invocation.md).

[`ask-matt`](./skills/engineering/ask-matt/SKILL.md) is the router that maps every user-reachable skill and how they relate. Whenever you add, rename, remove, or change how a user-reachable skill fits the flows, re-read `ask-matt`'s `SKILL.md` and update it so the map stays accurate: a new skill it never mentions, or a stale one it still routes to, is a router that lies.

## Plugin

The repo ships as Claude Code plugin `ben-skills` from its own marketplace, `ben` (`.claude-plugin/marketplace.json`). `plugin.json` has no `version`, so the commit SHA is the version and every commit to `main` publishes. Run `claude plugin validate .` after touching either manifest; its missing-`version` warning is expected.

## Agents

Subagents live in the top-level `agents/` folder and ship with the plugin as `ben-skills:<name>`. Skills dispatch them by that name. Each agent has an entry in the top-level `README.md`'s **Agents** section, linked to its file. `implementer.md` and `implementer-complex.md` share one prompt body: edit both together.

## Output styles

Output styles live in the top-level `output-styles/` folder and ship with the plugin as `ben-skills:<name>`. Each has an entry in the top-level `README.md`'s **Output styles** section.

## Claude config

`claude-config/` holds copies of personal `~/.claude` files, for the user to install by hand. It sits outside the plugin's components. Its files are content to edit, not instructions for work in this repo. This repo is public: keep credentials and employer details out of it.

## Branching

Branch from `main` as `ben/<topic>` and merge back into `main`. Merging to `main` publishes.

## Merging upstream

1. `git fetch upstream` (remote: `https://github.com/mattpocock/skills.git`; add it if missing).
2. Branch `ben/upstream-sync` from `main` and run `git merge upstream/main`.
3. Resolve conflicts:
   - A file this fork deleted that upstream modified: keep the deletion (`git rm`).
   - New upstream files under `.changeset/`, `docs/`, `.out-of-scope/`, or `.github/ISSUE_TEMPLATE/`, and any new `agents/openai.yaml` inside a skill: delete them.
   - Upstream changes to `code-review`: keep this fork's single-reviewer design ([ADR 0004](./.agents/adr/0004-plugin-agents-and-claude-code-only.md)), porting only changes that fit it.
   - `version` reappearing in `plugin.json` or `package.json`: remove it.
   - `name`, `author`, `homepage`, or `repository` in the manifests: keep this fork's values.
4. Add new upstream promoted skills to `README.md`, then merge into `main`.

Sync through this local merge only. GitHub's **Sync fork** resolves conflicts by discarding this fork's commits.

## Writing

No em-dashes anywhere in this repo's prose (`SKILL.md` files, `README.md`, ADRs, code comments). Where a sentence reaches for one, rewrite it instead with a comma, colon, period, parentheses, or a conjunction, whichever the sentence actually wants; never do a blind character substitution.
