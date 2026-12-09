---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-1/pt-product-ontology
status: draft
owner: Management Team (Governance)
---

# Conflicts 18 and 19, round 1: pt-product-ontology

## Conflict 18

**(a) Position: reconciliation, both decisions hold.** The review method governs the review (both decisions agree). The rule correction method is offered by the Technical Team for correction and tracing, and the Product Team may use it as optional coaching; the Product Team stays accountable for its catalog. Proposal for the files: in `pt:journey/catalog-error-correction`, keep the stage 2 `uses` edges to `pt:capability/rule-correctness-review` and `tech:capability/ontology-rule-correction-method`, and add `props: optional: true` (note: "coaching offered, not required; Product Ontology 12, Shared Operations other 20") to the second. Technical's files may say the correction method is "used" where the team takes it up. No Product Team catalog file changes.

**(b) Reasons.** SO 20 says which method fits each step; it does not say the team must take the second. PO 12 says it need not. "Uses" in a graph means available, not mandatory. Whether a Product Team may decline a Technical method is a decision-rights matter of this domain.

**(c) Sources.** Product Team `decisions-steward-survey.md` Product Ontology 12, 1, 13; Management `decisions-steward-survey.md` Shared Operations other 20; `principles/principles.md` (Product Teams are customers; Technical enables, does not gate).

**(d) Alternatives.** I could live with SO 20 standing if it is read as "offered". I could not accept the correction method as a required step or a blocking check: that makes a Technical method a routine gate over a Product Team's own catalog.

## Conflict 19

**(a) Position: reconciliation, both hold.** The earlier pass read PO 2 as moving meaning approval too. It does not. Only the evidence-handoff stage moves. Proposal: in `pt:journey/initial-ontology-establishment`, stage 14 now holds evidence handoff, meaning approval and catalog version history. Move `pt:capability/evidence-handoff` to a new stage before the team's consensus (stage 13), with the later stages renumbered by one. Meaning approval and version history stay after the consensus.

**(b) Reasons.** PO 2: evidence goes over before agreement, as evidence. PO 1: meaning is approved only after the team's agreement. These touch different capabilities. The existing `evidence-handoff precedes meaning-approval` edge stays true.

**(c) Sources.** Product Ontology 1 and 2; `pt:capability/evidence-handoff` and `meaning-approval` edges in `graph.yaml`.

**(d) Alternatives.** Leaving the stages as they are is tolerable if the journey notes the handoff is not an approval. I could not accept meaning approval moving before consensus. Renumbering and the `parallel_with` note "both at stage 14" need the knowledge steward; I stand aside on the graph edit.
