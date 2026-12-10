---
id: mgmt:review/open-register-3-round-3/pt-product-ontology
status: draft
owner: Product Team
---

# Round 3: pt-product-ontology

| Id | Response | Wording | Reason |
| --- | --- | --- | --- |
| pt3-033 | Can live with | `pt-product-development`'s (A) as in `ROUND-2.md`: an optional input row in `pt:catalog/contract/architecture-and-framework-selection`, "Links to the Domain Decision Records the choice rests on", from Domain modeling & context mapping, required only when the choice rests on a business rule. No new context-map row, edge or code. | It rests on the existing row Domain modeling & context mapping → Product engineering, "Links between Domain Decision Records and ADRs, both ways" (`ontologies/product-team/domain-models/context-map.md` line 137, Product Ontology 3). It keeps DDRs with us and ADRs with Product engineering, as our domain map says. |
| tech3-036 | Can live with | `tech-knowledge-engineering`'s wording as in `ROUND-2.md`: Technical row Ontology engineering methods → Product Teams (method for correcting a wrong catalog entry, approved versions including revised or withdrawn ones, offered after the team's rule correctness review, optional); mirror row Technical Team → Catalog stewardship & change control; new cross-domain contract; existing contract to Domain modeling & context mapping not widened. Event id as written in round 2: `tech:event/ontology-rule-correction-method/method-version-approved` (ROUND-3.md shortens it; the apply should use one form, the round-2 one). | Catalog stewardship & change control is where rule review and catalog correction sit (domain map; `pt:capability/catalog-error-correction`). The "optional" wording matches the steward survey decision Product Ontology 12 (`ontologies/product-team/domain-models/decisions-steward-survey.md`): the correction method is optional coaching, and the rule correctness review method comes from Ontology quality & validation tooling. `context-map-cartographer` draws both sides. |
