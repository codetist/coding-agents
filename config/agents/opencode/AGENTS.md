# Efficiency

- Prefer targeted file searches over broad repository scans.
- Read only relevant file sections.
- Reuse information already available in the context.
- Avoid redundant tool calls.
- Prefer deterministic local tools over LLM-based delegation.
- Use subagents only when they provide a clear benefit.
- Avoid unrelated refactoring.
- Run targeted tests before full test suites.
- Limit verbose command output.
- After repeated failed attempts, reassess the approach.
- Keep final responses concise.
- Do not sacrifice correctness for token savings.
