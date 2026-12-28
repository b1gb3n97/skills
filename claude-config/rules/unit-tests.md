---
paths:
  - "**/*.Test.*/**"
  - "**/*.Tests/**"
  - "**/tests/**"
  - "**/Tests/**"
---

# Unit Test Rules

**Arrange / act / assert.** Store inputs and the result of the call under test in named locals, then assert on the local. One call under test per test. When a test checks the same call against several inputs, collect the outcomes into one named result and assert once.
