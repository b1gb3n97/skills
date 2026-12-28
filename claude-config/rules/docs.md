# Markdown, Documentation & Code Comment Rules

These rules apply to documentation and to code comments alike.

Whenever writing documentation that describes current implementation or behavior, do NOT reference past implementation or behavior. Only describe the current state of the system, and avoid mentioning how it used to work. This ensures that documentation remains relevant and accurate for future readers.

Write in the positive: describe what the feature does, not what it does not do ("there is no X", "this does not Y"). State a limit only where the reader would otherwise hit it, as a condition (for example, "appears when you can create records").

The exception here is when writing an ADR, changelog, or other historical record. In those cases, it is appropriate to reference past implementation or behavior.
