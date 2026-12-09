---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/pt-product-ontology
status: draft
owner: Management Team (Governance)
---

# Applying conflicts 18 and 19: pt-product-ontology

## Changed

| Conflict | File | What changed |
|---|---|---|
| 18 | none | The Product Team catalog files do not change (the correction method is optional coaching; the review method is required). |
| 19 | `ontologies/product-team/knowledge-catalog/capabilities/evidence-handoff.md` | Opening sentence reworded: evidence is handed over as evidence and approves nothing; open question 5 now says the stages stay (B) and the stage note records why; OUTCOME.md (conflict 19) added to `sources`. |

## Graph changes needed

| Conflict | Team graph | Change |
|---|---|---|
| 18 | product-team | Mark the `uses` edge from `pt:journey/catalog-error-correction` to `tech:capability/ontology-rule-correction-method` optional (`props.optional: true`, or "offered" in the stage text if the schema does not allow it). Stage and node ids stay open (OUTCOME.md). |
| 19 | product-team | Reword the description of `pt:capability/evidence-handoff` to evidence with provenance, approving nothing (drop "for the catalog to consider as approved knowledge"). |
| 19 | product-team | In `pt:journey/initial-ontology-establishment`, add to the stage note of the evidence-handoff stage (stage 14) why it stays after consensus: the handoff hands over evidence only and approves nothing. No renumbering; the `parallel_with` note "both at stage 14" stays. |

## Error codes needed

None.

## Context-map links implied

None.

## Domain map

None.

## Other domains' files

| Conflict | Agent | File | What it needs |
|---|---|---|---|
| 18 | tech-knowledge-engineering | `ontologies/technical/knowledge-catalog/capabilities/ontology-rule-correction-method.md` | Per round 1, stays as it is; it may say the team may correct without the method and record that it did. |

## Open points

| Conflict | Why it could not be carried through |
|---|---|
| 18 | Stage and node ids for the correction method (stage 2 or stage 5) stay open for the knowledge steward. |
| 19 | The evidence-handoff operations and contract text ("for the catalog to consider") were left; they say nothing that conflicts with B. Evidence whose source is later withdrawn stays open. |
