---
id: mgmt:review/open-register-5-evidence-review-bss-financial-advisory
status: draft
owner: bss:subdomain/product-economics-profit-participation
---

# Evidence review: bss-financial-advisory (11 December 2026)

Three flags reviewed. One narrowed, two kept, no conflict with a figure, period, limit or rule The Board set. **No file was changed.** The narrowed flag sits in `journey-map.md`, which is generated from the stage gap text in `ontologies/business-support/knowledge-graph/graph.yaml`; the brief rules out editing both. The narrowed wording below is for whoever may edit the graph, followed by `python3 scripts/generate_capability_maps.py`.

| File | Flag (P-id) | Result | Note cited / reason |
|---|---|---|---|
| `ontologies/business-support/domain-models/journey-map.md` (line 1039, re-identification check before a pattern leaves Business Support) | P-16, third register (bss3-063): is a stripped coaching pattern still personal information? | Narrow (not applied: generated file) | Proposed gap text: "P-16: in Canada (federal), a pattern with names removed is still personal information if there is a serious possibility someone could be identified from it, alone or with other data (bss:rag/research-note-de-identification-standards, finding 1). Still needs evidence for the US (bss5-075; bss4-080)." Reason: `bss:rag/research-note-de-identification-standards`, finding 1 [R]: in Canada (federal) data stays personal if there is a serious possibility of identifying someone, so removing names is not enough. Flag kept for the US: California (finding 3) is carried [C], the FTC test (finding 4) is search summary only [S], and other states are not covered (E-03). Finding 7 (case by case, higher risk in small teams) is read from context, not a source. The note backs the check this row already keeps; it does not contradict P-16. |
| `ontologies/business-support/tools/operations/profit-participation-calculation.yaml` (line 341) | P-28, fifth register (pt5-073): deferred-pay rules for a held profit share or bonus portion | Keep | `EVIDENCE-PASS.md` section 6 lists P-28 among flags no new note supports. The nearest note, `mgmt:rag/research-note-recovering-wages-and-bonuses-already-paid`, covers taking back pay already paid, not holding pay back before it is issued, and does not state state law. No validate_tools run: file not edited. |
| `ontologies/business-support/knowledge-catalog/capabilities/profit-participation-calculation.md` (line 89) | P-28, fifth register (pt5-073): as above | Keep | Same reason as the operation above. |

## Counts

- Clear: 0
- Narrow: 1
- Keep: 2
- Conflict: 0

`python3 scripts/validate_catalog.py`: 0 errors. `generate_capability_maps.py --check`: up to date (a first edit to `journey-map.md` was reverted).
