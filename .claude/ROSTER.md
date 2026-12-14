# Agent roster

| Agent                  | File                                     | Use                                                                                  | Called from                |
| ---------------------- | ---------------------------------------- | ------------------------------------------------------------------------------------ | -------------------------- |
| `token-audit-reviewer` | `.claude/agents/token-audit-reviewer.md` | Read-only review of a `token_gen` plan; returns `modID` overrides and open questions | `add-token-source` Stage 3 |
