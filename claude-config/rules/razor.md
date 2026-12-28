---
paths:
  - "**/*.razor"
  - "**/*.razor.css"
---

# Razor Rules

- Top-level directives should go in this order:
  1. `page`
  2. `using`
  3. `attribute`
  4. `implements`
  5. `inherits`
  6. `inject`
- All property attributes should be above the declaration, for example:

 ```csharp
 [Parameter, EditorRequired]
 public int Foo { get; set; }
 ```

## Radzen Blazor Rules

Use the `radzen-blazor` MCP server to lookup component APIs, examples, and documentation.

- Member names, types and defaults: search with `tag: "api"` (one-line entries). Untagged searches return whole demo pages.
- Exact method signatures: grep `~/.nuget/packages/radzen.blazor/<version>/lib/net10.0/Radzen.Blazor.xml` (`member name="M:Radzen.Blazor.<Type>.<Method>`). Reflection on the DLL fails to load.
- Theme CSS classes and variables: grep `~/.nuget/packages/radzen.blazor/<version>/staticwebassets/css/<theme>-base.css` (e.g. `\.rz-w-`, `--rz-danger`). `<RadzenTheme Theme=...>` in `App.razor` names the theme.

### Styling

- **Colors** come from theme variables (`var(--rz-primary)`, `var(--rz-danger-dark)`, `var(--rz-base-500)`, …), chart `Fill`, `Fills` and `Stroke` included, so they follow the light/dark theme.
- **Layout and text** use Radzen utility classes in `class`: `rz-w-100`, `rz-h-100`, `rz-mb-0`, `rz-my-4`, `rz-text-nowrap`, `rz-text-wrap`, `rz-border-left`, ….
- `Style` holds only what no utility covers: fixed `px`/`rem` sizes, computed values, borders wider than 1px. Mix both on one element when needed: `class="rz-w-100" Style="height: 300px"`.
