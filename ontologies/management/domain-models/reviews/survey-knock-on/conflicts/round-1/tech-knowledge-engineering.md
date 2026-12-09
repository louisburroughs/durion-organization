---
status: draft
agent: tech-knowledge-engineering
round: 1
---

## Conflict 18

**(a) Position.** Reconciliation; both decisions hold. Stage 2 of `pt:journey/catalog-error-correction` uses the rule correctness review method (`tech:capability/rule-correctness-review-method`). The ontology rule correction method (`tech:capability/ontology-rule-correction-method`) stays at stage 5, where the graph has it, but is marked in the stage's gap or description as offered coaching: the Product Team may use it for correcting and tracing, or correct without it and record that it did. Technical files stay as they are (review method required at stage 2, correction method at stage 5). Product Team graph and journey text should say "offered", not "required". Proposal: the Product Team edge to the correction method carries `props.optional: true` if the schema allows it. Otherwise the stage description carries the wording.

**(b) Reasons.** SO 20 names which methods apply; PO 12 says whether using the second is compulsory. These are different questions. The Product Team stays accountable for its catalog either way.

**(c) Sources.** Management decisions-steward-survey, SO other 20. Product Team decisions-steward-survey, Product Ontology 12. Technical decisions-steward-survey, AAE other 16 and A&S other 18. Principles: the Technical Team demonstrates rather than polices (principle 11, as cited in the round-1 responses).

**(d) Live with / not.** I could live with PO 12 alone standing. I could not live with the correction method becoming a compulsory step, because that makes the Technical Team a gate.

## Conflict 19

**(a) Position.** Reconciliation. PO 2 stands for the evidence-handoff stage: it moves before the team agrees the model, but only as evidence. PO 1 stands for meaning: `meaning-approval` stays after the team's agreement. The description of `pt:capability/evidence-handoff` ("for the catalog to consider as approved knowledge") should be reworded so it hands over evidence with provenance and approves nothing. Nothing else in the graph changes.

**(b) Reasons.** PO 2's own wording says "as evidence", and the same decision holds graph concept nodes and registry contributions until meaning is approved. Handing over evidence is not approving meaning, so the two decisions do not collide.

**(c) Sources.** Product Team decisions-steward-survey, Product Ontology 1 and 2. `pt-product-ontology` notes, rows PO 1, 2, 4 and the PO 2 row marked not applied. CLAUDE.md layer flow (RAG is evidence, never policy).

**(d) Live with / not.** I could live with leaving the stage where it is, if the reasoning is recorded. I could not live with any change that lets evidence become accepted meaning before the team agrees. The rest is the Product Team's domain and I stand aside from it.
