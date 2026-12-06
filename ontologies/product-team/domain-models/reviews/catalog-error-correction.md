---
id: pt:domain-model/review/catalog-error-correction
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Correcting a wrong catalog entry

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/catalog-error-correction` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`, `pt-product-ontology-1`, `tech-knowledge-engineering-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | Whether and how customers given a support answer that rested on a wrong catalog entry are told, and which capability tells them (Ontology-grounded answering, Support request handling as in pt:journey/wrong-answer-correction stage 4, or Customer success & accounts). | Stage 7 of pt:journey/catalog-error-correction (its gap) and the outcome of this capability's specification; possibly a capability added to the stage. |
| `pt-customer-experience-1` | Does the correction notice (what was wrong and since when) cross on the row 'grounded answers', so that the cross-domain contract must expose it? | The outcome of the scenario 'After an approved correction, reusable answers follow the corrected entry' and precondition 3; the grounded-answers cross-domain contract. |
| `pt-product-ontology-1` | Which Technical Team method applies at stage 2 of Correcting a wrong catalog entry: the rule correctness review method (Ontology quality & validation tooling, as the Product Team domain-map decision says) or the ontology rule correction method (Ontology engineering methods, as the journey has it), or both? | The journey's stage 2 capabilities and the method the specification's Background names |
| `pt-product-ontology-1` | How does a rule passed to remodeling enter Remodeling the domain for a change of scope, which starts only from a scope change in Product roadmap & improvement? | The remodeling journey's trigger and stage 1, and whether the 'passed to remodeling' outcome stays in the specification |
| `tech-knowledge-engineering-1` | Does the ontology rule correction method reach Product Teams on the existing 'ontology methods, coaching' row (into Domain modeling & context mapping), or does it need a new row from Ontology engineering methods to Catalog stewardship & change control, where the graph says it is applied? | A capability's owner on the receiving side (which Product Team subdomain takes up the method) and the cross-domain contract that carries it |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/customer-support | pt:subdomain/catalog-stewardship-change-control | A meaning Customer support finds wrong or missing while answering (a suspected catalog error, the trigger of pt:journey/catalog-error-correction) |
| `pt-customer-experience-1` | pt:subdomain/catalog-stewardship-change-control | pt:subdomain/customer-support | The correction notice (what was wrong and since when): the row 'grounded answers' exists, but its cross-domain contract exposes only that the published language has changed |
| `pt-product-ontology-1` | pt:subdomain/customer-support | pt:subdomain/catalog-stewardship-change-control | A suspected catalog error from a support question or incident report (stage 1 of pt:journey/catalog-error-correction) |
| `pt-product-ontology-1` | pt:subdomain/product-engineering | pt:subdomain/catalog-stewardship-change-control | A defect that may lie in the catalog, and the review's outcome back (stage 3 of pt:journey/defect-resolution) |
| `tech-knowledge-engineering-1` | tech:subdomain/ontology-engineering-methods | pt:subdomain/catalog-stewardship-change-control | The approved ontology rule correction method (graph relation 'application of the method to correct the product's own catalog'); the only row from Ontology engineering methods to Product Teams reaches Domain modeling & context mapping ('ontology methods, coaching'), and its cross-domain contract does not list this method |
| `tech-knowledge-engineering-1` | pt:subdomain/catalog-stewardship-change-control | tech:subdomain/ontology-engineering-methods | A case of a rule found wrong that the team chooses to share for method revision (tech:journey/wrong-rule-lesson-feedback stages 1 to 3) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether a customer must be told that a support answer was composed by AI. | US federal and the US states involved (not listed); then Canada, federal and provincial | Statutes and regulator guidance on automated or AI-generated communications with consumers and businesses |
| `pt-customer-experience-1` | Whether a wrong statement to a customer about what the product does creates a duty to correct or disclose it. | US federal (consumer protection) and the US states involved (not listed); then Canada, federal and provincial | Regulator guidance on deceptive or misleading statements; counsel's view on contract terms |
| `pt-product-ontology-1` | Whether any law requires a business to check that the rules its product or AI agent applies are right in practice | US federal and state (states not listed); Canada federal and provincial | Statute or regulator guidance on AI or automated decision systems |
| `pt-product-ontology-1` | Whether customers' questions, incident details or practitioners' accounts may be held as review evidence, and for how long | US federal and state (states not listed); Canada federal (PIPEDA) and provincial | Business Support privacy requirements; regulator guidance |
| `tech-knowledge-engineering-1` | Whether any law requires a business to correct, or disclose to customers, a wrong rule its product or AI agent applied | US federal and states involved (not listed); Canada federal and provinces | Regulator guidance or statute on consumer protection and automated decision disclosure |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `pt-product-ontology-1` | Product Team domain map, Decisions from review, says the method for checking that a rule is right comes from the Technical Team's Ontology quality & validation tooling (tech:capability/rule-correctness-review-method); pt:journey/catalog-error-correction stage 2 pairs the review with tech:capability/ontology-rule-correction-method, in Ontology engineering methods. Reported, not resolved; needs agreement from tech-knowledge-engineering. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | Which role samples AI-composed answers, how often, and what follows a wrong answer found in a sample (mode reason names no role). | ontologies/management/domain-models/domain-map.md (role questions) |
| `pt-customer-experience-1` | Whether reusable answers are kept in Customer support or are help content in Customer onboarding & education. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether answers the product's own AI agent gives customers are on this capability. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | What an answer record holds, whether it names a person, and how long it is kept. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | The edge 'ontology-grounded-answering requires approved-knowledge-publishing' (precondition 2) belongs to pt:journey/support-request-resolution and was not reported. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | What selects a rule for a due review (risk, age, use) | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Where a review outcome, especially a confirmation that changes no meaning, is recorded; Catalog version history records only approved meaning | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the Catalog steward judges a rule alone, or with the Domain modeler or the team | ontologies/management/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the evidence used in a review may hold personal data; flags not reviewed by Data Management & Security | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | The row 'The method for checking that a rule is right' (Ontology quality & validation tooling to Catalog stewardship & change control) has no cross-domain contract; the Technical Team owns what it exposes and would write it | ontologies/technical/domain-models/domain-map.md |
| `pt-product-ontology-1` | The Product engineer in pt:journey/defect-resolution stage 3 has no access designed to read a review outcome; the graph gives the role no edge to this capability | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How a case a team chooses to share reaches the Technical Team, and whether any of its evidence (which may hold personal data) may come with it | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How a team learns that the correction method was revised (no capability covers notice of a method change) | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | How domain agents pick up a corrected rule; needs agreement from tech-ai-agent-engineering (tech:journey/wrong-rule-lesson-feedback stage 4 gap) | ontologies/technical/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Which moment a catalog version is in force from, which the method needs to say 'since when' | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Whether customers given a wrong answer are told, and when a catalog error is product risk for Enterprise risk; the method has no step for either until decided | ontologies/product-team/domain-models/domain-map.md |
| `tech-knowledge-engineering-1` | Who holds the Ontology methodologist role | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
