---
status: draft
agent: tech-knowledge-engineering
---

# Applying conflicts 18 and 19: tech-knowledge-engineering

## Changed

| Conflict | File | What changed |
| --- | --- | --- |
| 18 | `ontologies/technical/knowledge-catalog/capabilities/ontology-rule-correction-method.md` | The method is stated as offered coaching, optional and not a blocking check; a team may correct without it and record that it did. The rule correctness review method is the required one. "Starts when" now says the team is offered the method after its review. The stale statement that the graph still has it at stage 2 is replaced by the decision (marked optional on the Product Team journey; stage and node ids stay open). Source `OUTCOME.md (conflict 18)` added. |
| 18 | `ontologies/technical/knowledge-catalog/capabilities/rule-correctness-review-method.md` | The exceptions line says this review method is the required one and the correction method is offered, optional and not a blocking check. Source `OUTCOME.md (conflict 18)` added. |
| 19 | None | No Technical file states the evidence-handoff stage; `pt:capability/evidence-handoff` is a Product Team file. |

## Graph changes needed

| Conflict | Team graph | Change |
| --- | --- | --- |
| 18 | product-team | On the `uses` edge from the stage of `pt:journey/catalog-error-correction` to `tech:capability/ontology-rule-correction-method`, set `props.optional: true` if the schema allows it, otherwise put "offered, optional" in the stage description. The stage (2 or 5) is not decided and is for the knowledge steward; `tech:capability/rule-correctness-review-method` stays required. |
| 19 | product-team | Reword the description of `pt:capability/evidence-handoff` to "hands over evidence with provenance; approves nothing". No stage change (B is the recorded decision). |

## Error codes needed

None.

## Context-map links implied

None.

## Domain map

None.

## Other domains' files

| Conflict | Agent | File | What it needs |
| --- | --- | --- | --- |
| 18 | `pt-product-ontology` | `ontologies/product-team/knowledge-catalog/capabilities/catalog-error-correction.md` | None required by the decision (no Product Team catalog file changes); optionally a wording check that the correction method is "offered", not "required". |
| 19 | `pt-product-ontology` | `ontologies/product-team/knowledge-catalog/capabilities/evidence-handoff.md` | Reword the description so it hands over evidence with provenance and approves nothing; record in the stage note why the stages stay (B). |

## Open points

| Conflict | Why it could not be carried through |
| --- | --- |
| 18 | The stage and node ids for the optional marking are left open by OUTCOME.md. |
| 19 | Whether the `evidence-handoff` stage also moves before consensus (A) is not decided; B is the recorded decision. |
