---
name: open-pr
description: Open a PR for the current branch, or refresh the body of its active PR.
argument-hint: "[target-branch] [ticket-id]"
disable-model-invocation: true
---

## Config

| Key | Value |
| --- | --- |
| Git host | `TODO` |
| Host CLI | `TODO` |
| Default target branch | `TODO` |
| Ticket ID pattern | `TODO` (or `none`) |
| Title format | `TODO` |
| Body format | `TODO` (for example, the `pr` skill's template) |

If any value is still `TODO`, stop, name the unset keys, and ask the user to fill them in.

An argument matching the ticket ID pattern is the **ticket**; any other argument is the **target**. Without a target argument, use the default target branch. The **source** is the current branch.

## Steps

1. **Check.** Fetch the source and target from the remote, then look for an active PR between them with the host CLI.
   - Source equals target, or `HEAD` is detached: stop and report.
   - Source is missing from the remote or behind local `HEAD`: ask the user before pushing.
   - List the PR's commits with `git log --cherry-pick --right-only --no-merges --oneline origin/<target>...origin/<source>`. This matches commits by content, so work already merged under another hash drops out. An empty list: stop and report.
   - A commit unrelated to this change: ask the user before continuing.

   Done when the source is on the remote and every listed commit belongs to the change or is approved by the user.
2. **Write the body.** Start from the commit list and `git diff --stat origin/<target>...origin/<source>`, and read single files' diffs where the body needs detail. When an active PR has a description, use it as the draft and update it to match the current diff. If the body format names a skill, call the Skill tool with it. Save the body to a file in the system temp directory.

   Done when every section of the body format is filled.
3. **Save.** Without an active PR, create one with a title in the title format. With one, update its body and keep its title. Pass the body from the file, because some host CLIs cut an inline multi-line body at the first newline. Then read the PR back.

   Done when the saved body matches the file. If the CLI is missing, signed out, or fails, print the title and body for the user to paste, and say why.
4. **Report.** Give the PR link, its title, and the main merge risk. If the title format needs a ticket and none was passed, say so.

Merging, completing the PR, and deleting branches belong to the user.
