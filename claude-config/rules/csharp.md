---
paths:
  - "**/*.cs"
  - "**/*.razor"
---

# C# Rules

- Write null checks as `== null` / `!= null` instead of `is null` / `is not null` or pattern matching, i.e. `myObject is ObjectType`.
  - Nullable primitives could also use `.HasValue` instead.
- When writing Entity Framework queries, prefer using LINQ syntax over query syntax.
- Prefer `using`, not long namespaces. Respect each repository's conventions for `using` order and any `GlobalUsings.cs`.
- Do not use the `sealed` keyword on classes or methods by default.
  - Keep classes open to ensure compatibility with unit testing/mocking frameworks.
  - Only seal classes when explicitly requested.
- All `const` names should use screaming snake case, i.e. `MY_GLOBAL_VAR`.
- Documentation comments should NOT be single-line. Keep them multi-line:
	```
	/// <summary>
	/// Lorem ipsum...
	/// </summary>
	```
- Very large classes should be organized using `#region`.
- Avoid local functions (nested `Task Foo()` inside a method body). Declare them as their own private methods instead, and pass state in as parameters rather than capturing it.
- Validate request input declaratively with attributes (`[Required]`, `[MaxLength]`, etc.) on request records and parameters. Don't write custom JSON converters or manual checks for it unless necessary.
- Put DTOs, request/response records and enums in separate files or folders, not at the top of the service file.
- For methods that process large collections, prefer a single pass over the inputs, with if/else-if branches that decide each item's outcome. If items need post-processing afterward, collect them into lists. Avoid several parallel Dictionary<key, …> maps and multiple passes.
- Inside a methods and loops, wrap the work in `if (condition) { ... }` rather than guarding with `if (!condition) continue;`.
- Write object initializers with more than one property across multiple lines.
- Prefer `IList<T>` / `List<T>` over `IReadOnlyList<T>` / `IReadOnlyCollection<T>` for return types and parameters, unless the collection really should be read-only (e.g. an external API or library surface).
