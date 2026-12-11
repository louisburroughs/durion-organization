---
id: mgmt:review/open-register-5-evidence-review-bss-service-management
status: draft
owner: mgmt:subdomain/governance
---

# Evidence review: bss-service-management (11 December 2026)

**One flag, result Narrow. Nothing edited.** The brief and this agent's own rules both forbid editing a knowledge graph, so the flag in `graph.yaml` stays as it is. The wording below is for whoever may edit the graph (the main session or the steward).

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/business-support/knowledge-graph/graph.yaml`, line 2495: the journey "sharing anonymised coaching patterns", stage "Check for re-identification risk before a pattern leaves Business Support" | P-16 (bss3-063): the coach judges, with no separate check, that a pattern identifies nobody before sharing it **inside** Business Support. The privacy check stays before a pattern reaches Organizational well-being. | Narrow | **Supported:** a check before a pattern leaves Business Support. Removing names or other identifiers does not by itself make information anonymous (Canada federal, `bss:rag/research-note-de-identification-standards`, finding 1, read again; finding 2, carried). California counts data as de-identified only with extra safeguards (finding 3, carried; it applies only if Durion meets the California Consumer Privacy Act thresholds, which is not recorded). **Still unsupported, keep the flag:** (a) that the coach's own judgement is enough for sharing inside Business Support; no note covers sharing inside one company. (b) The US federal basis: the Federal Trade Commission's test (finding 4) is search summary only. The small-team point (finding 7) is the librarian's reading, not a source. `bss:rag/research-note-using-customer-data-in-analysis` covers keeping raw research material (P-12), not coaching patterns, so it adds nothing here. |

Suggested replacement for "P-16 needs evidence (bss5-075; bss4-080)" in that stage's `gap`: "A check before the pattern leaves is supported (`bss:rag/research-note-de-identification-standards`, findings 1 to 3). P-16 still needs evidence for the coach's judgement inside Business Support and for the US federal test (bss5-075; bss4-080)."

Not a conflict, but worth The Board's notice: finding 2 says removing names, phone numbers and email addresses did not show data was anonymised (Canada federal, carried). P-16 relies on the coach's judgement inside Business Support. The note does not address sharing inside one company, so it does not contradict P-16.

**Applied (11 December 2026, on the coordinator's authority as the stage's owner):** the wording above, with the clarification from `bss-financial-advisory` ("US law" instead of "the US federal test": the federal test is from a search summary only, California's rule was not read again, other states are not covered, E-03), is now in that stage's `gap` in `graph.yaml`. `validate_graphs.py`: 0 errors, 0 warnings. `generate_capability_maps.py` rewrote only that stage's row in `ontologies/business-support/domain-models/journey-map.md`.

## Counts

- Clear: 0
- Narrow: 1
- Keep: 0
- Conflict: 0

`python3 scripts/validate_catalog.py`: 0 errors.
