# Claude config

Personal Claude Code config that plugins can't ship. Copy it into `~/.claude` on a new machine.

| Path | Destination |
| --- | --- |
| `CLAUDE.md` | `~/.claude/CLAUDE.md` |
| `rules/` | `~/.claude/rules/` |
| `scripts/` | `~/.claude/scripts/` |
| `settings.json` | Merge into `~/.claude/settings.json` |
| `ccstatusline-config.json` | Import through ccstatusline |

## Install

1. Install the `ben-skills` plugin with the steps in the [top-level README](../README.md#installation). `settings.json` selects its `ben-skills:Be concise` output style.
2. Copy the files, from this folder in `pwsh`. This overwrites files with the same name:

   ```powershell
   New-Item -ItemType Directory -Force "$HOME\.claude" | Out-Null
   Copy-Item CLAUDE.md, rules, scripts "$HOME\.claude" -Recurse -Force
   ```

3. Merge `settings.json` into `~/.claude/settings.json` by hand. Add permissions per machine.
4. Install [Bun](https://bun.sh), which runs the status line and its hooks.
5. Run `bunx -y ccstatusline`, choose **Import Config**, and select `ccstatusline-config.json`.

## Rules

Each file with `paths` frontmatter loads when Claude works on a matching file. `azure.md`, `context7.md` and `docs.md` load in every session. `context7.md` needs the Context7 MCP server, and `razor.md` needs the `radzen-blazor` MCP server.

## Dotnet hooks

`scripts/` formats and builds changed .NET files when Claude finishes a turn. Both scripts skip while the app is running. Build errors and warnings go back to Claude to fix.

To turn them on, add this to `hooks` in `~/.claude/settings.json`:

```json
"Stop": [
  {
    "hooks": [
      {
        "type": "command",
        "shell": "powershell",
        "command": "& \"$HOME\\.claude\\scripts\\dotnet-format.ps1\"",
        "timeout": 120
      },
      {
        "type": "command",
        "shell": "powershell",
        "command": "& \"$HOME\\.claude\\scripts\\dotnet-build.ps1\"",
        "timeout": 300
      }
    ]
  }
]
```
