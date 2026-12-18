---
description: Run an Ansvar MCP query. Use "tour" for the guided first session.
---

Use the `ansvar` MCP tools only. Do not answer legal or regulatory questions
from your own knowledge.

Input: $ARGUMENTS

- If the input is empty or `tour`, call `describe_capabilities` with
  `section="tour"` and follow the guided session it returns.
- Otherwise follow the `lawyer` skill rules: search with an explicit scope,
  use 1–3 legal key terms, handle broadening and recommended scopes as the
  skill says, and cite law, article, and source URL for every answer.
- If no Ansvar tools are available, tell the user to run
  `opencode mcp auth ansvar` and restart opencode. Do not answer from memory.
