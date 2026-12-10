# Ship named subagents in the plugin; support Claude Code only

`implement-spec` and `code-review` described their subagents by role ("an exploration subagent", "the Standards sub-agent") and left the model, effort, and tools to whatever the harness picked. Runs varied with that choice, and every brief had to restate the role's discipline.

## Decision

- **Ship subagent definitions in the plugin's `agents/` folder.** Skills dispatch them by name (`ben-skills:implementer`), so model, effort, tools, and role discipline live in one versioned place. `Explore` moved here from `~/.claude/agents`; the built-in Explore is turned off with `CLAUDE_CODE_DISABLE_EXPLORE_PLAN_AGENTS=1`. `Explore` gained Write, scoped to a notes path the caller names, because `implement-spec` needs exploration notes saved for later implementers.
- **Two implementer tiers.** `implementer` (sonnet, high effort) covers most tickets plus merges, debugging, and review fixes. `implementer-complex` (opus, medium effort) takes tickets that `to-tickets` marks `**Complexity:** complex`. The field lives in the ticket body so it works on every tracker.
- **`code-review` runs one reviewer on one axis: conformance.** It checks documented standards, existing patterns, and the Fowler smell baseline. Upstream's Spec axis was dropped because its findings rarely changed the outcome. This diverges from upstream's two-axis design, so upstream edits to `code-review` are ported by hand.
- **Support Claude Code only.** Codex support (every skill's `agents/openai.yaml`, and the rule that every dispatch asks for a fresh context window because Codex forks by default) was removed. Named Claude Code agents always start with a fresh context, and the plugin is the only install route this fork uses. ADR 0002's Codex sections describe upstream's reasoning and remain as history.
