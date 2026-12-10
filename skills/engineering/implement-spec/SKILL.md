---
name: implement-spec
description: "Implement the result of /to-spec and /to-tickets in code."
disable-model-invocation: true
---

You have been provided a spec. This spec should have tickets associated with it, describing how to implement the spec.

The issue tracker should have been provided to you. If not, tell the user to run `/setup-matt-pocock-skills`.

The goal is the entire spec implemented on a single **integration branch**, with every ticket resolved the way the issue tracker closes work.

The tickets are not a list of steps. They are a **task graph** with blocking relationships between them. This means there is always a **frontier** of tickets which are ready to be grabbed.

Delegate all hands-on work, including debugging, to subagents.

Communication to and from subagents should be sparse. Communicate primarily through **context pointers**: to the spec, tickets, research notes, and previous commits. Point at information rather than restating it.

## Subagents

- **Exploration subagent**: `ben-skills:Explore`.
- **Implementer subagent**: picked per ticket by its `**Complexity:**` field. `complex` gets `ben-skills:implementer-complex`; `standard` or a missing field gets `ben-skills:implementer`. Run implementers in the background for maximum concurrency.
- **Merger**, **debugging**, and **review-fix subagents**: `ben-skills:implementer`.

## Steps

1. Read the spec and tickets to understand the task graph.

2. (optional) Use an **exploration subagent** to conduct any exploration required by the tickets: relevant codebase files or external documentation. Name a notes directory outside the repo in its brief; it saves its Markdown notes there, where every later subagent can read them. This lets **implementer subagents** focus on implementation rather than exploration.

3. Create the integration branch. If the issue tracker closes work through PRs, or the user asks for one, open a draft PR after the first merge in step 5 (a branch with no commits ahead of main can't open one), marked as closing the spec and tickets.

4. Use a fresh **implementer subagent** for each ticket, each in its own worktree on its own branch. Each implementer's brief points at its ticket, the spec, and the notes directory, and tells it to:
   - confirm its worktree is based on the integration branch before starting, and reset onto it if not;
   - skip TDD, when the user asked for that (e.g. `no-tdd`);
   - merge the integration branch tip into its own branch before reporting done.

5. Once an **implementer subagent** completes, merge its work to the integration branch with a **merger subagent**. Its brief tells it, once the merge lands, to remove the ticket's worktree (`git worktree remove`) and delete the ticket branch with `git branch -d`, which refuses a branch the integration branch doesn't fully contain.

6. If this changes the **frontier** of available tickets, kick off more **implementer subagents** to work on the new tickets.

7. Once all tickets are complete, call the Skill tool with `code-review` on the integration branch. Fix all issues raised by the code review in a single fresh **review-fix subagent**.

8. If a draft PR exists, rewrite its body (keeping the closing references), comment the code review's report on it and mark it ready for review. Otherwise, resolve each ticket the way the issue tracker closes work, and report the integration branch.

9. Remove every implementer worktree and ticket branch still left (from abandoned or failed tickets) the same way as step 5. Report any branch `git branch -d` refuses: it holds unmerged work.
