---
id: mgmt:domain-model/review/survey-knock-on/conflicts/round-2/pt-product-ontology
status: draft
owner: Management Team (Governance)
---

# Conflicts 18 and 19, round 2: pt-product-ontology

## Conflict 18

- **Answer:** Consent.
- **Alternatives I can live with:** The collated section gives one candidate wording and no letters. I consent to it as written: the correction method is offered coaching, marked optional (`props.optional: true`, or in the stage text if the schema does not allow it), and the review method is required. The stage and node ids stay open. I would not object to the correction method sitting at stage 5, provided it stays optional.
- **Changes in my domain if this stands:** None. The Product Team catalog files do not change. In `graph.yaml`, the `uses` edge from `pt:journey/catalog-error-correction` to `tech:capability/ontology-rule-correction-method` would carry the optional marking, or the stage text would say "offered".

## Conflict 19

- **Answer:** Consent.
- **Alternatives I can live with:** A and B. I prefer A. B is acceptable if the reasoning is recorded, for example in the journey's stage note, that the handoff hands over evidence only and approves nothing. The knowledge-engineering rewording of the `pt:capability/evidence-handoff` description is also acceptable and I welcome it with either alternative. I stand aside on the graph edit and renumbering for the knowledge steward.
- **Changes in my domain if this stands:** With A, `pt:journey/initial-ontology-establishment` gets a new stage before consensus. Later stages are renumbered, and the `parallel_with` note "both at stage 14" is revised. With either A or B, the `evidence-handoff` capability description and entry are reworded.
