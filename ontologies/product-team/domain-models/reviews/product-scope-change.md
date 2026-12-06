---
id: pt:domain-model/review/product-scope-change
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Changing the product's scope

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/product-scope-change` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-evolution-1`, `pt-product-ontology-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-evolution-1` | Is the Roadmap steward's confirmation enough to start a scope change with the model, or must the team reach consensus first? The mode reason names 'a role holder'; the context map says 'The roadmap and proposals are collective decisions'; the journey takes the team's decision only at stage 5, after modelling. | The outcome of scenario 'A confirmed scope change starts with the model' and precondition 3 of pt:catalog/contract/scope-change-initiation; possibly the stages of pt:journey/product-scope-change (a consensus stage before modelling). |
| `pt-product-ontology-1` | Which capability models a proposed ontology: Scope change modeling (graph description, relation to New product & ontology proposals, Venture proposer as contributor) or Strategic domain modeling (used at stage 3 of pt:journey/new-product-proposal)? | The stages of pt:journey/new-product-proposal and the inputs and precondition 1 of pt:catalog/contract/scope-change-modeling. |
| `pt-product-ontology-1` | Is a reworked model traced by Change impact tracing before the team agrees it (both at stage 2 of pt:journey/product-scope-change), or only after the catalog is updated, as guide 3 orders? | The stages of pt:journey/product-scope-change (whether Change impact tracing belongs at stage 2 or after stage 5). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-evolution-1` | pt:subdomain/domain-modeling-context-mapping | pt:subdomain/product-roadmap-improvement | The domain model, and the Domain modeler's input on whether a change alters the domain boundaries, read for the comparison that flags a scope change (graph mode reason and contributing role). |
| `pt-product-ontology-1` | pt:subdomain/consensus-decisions-escalation | pt:subdomain/domain-modeling-context-mapping | The team's agreement of the reworked model (no row runs from Consensus decisions & escalation to Domain modeling & context mapping). |
| `pt-product-ontology-1` | pt:subdomain/domain-modeling-context-mapping | pt:subdomain/product-roadmap-improvement | The reworked model, for the check against the product mandate at stage 3 of pt:journey/product-scope-change (the 'scope changes' row runs one way only). |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-evolution-1` | Where the existing product scope ends and how it is stated (glossary 'Existing product scope'); a flag has no test to check against. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | No context-map row carries the domain model or the Domain modeler's input to Product roadmap & improvement; needs agreement from pt-product-ontology. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What becomes of a candidate whose scope-change flag is declined (back to Roadmap prioritization as an improvement or not). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a handed-on scope change can be withdrawn, by whom, and what becomes of modelling already started. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | What a scope change must hold before it is handed on, and whether it is pushed or read. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-evolution-1` | Whether a stated need behind a scope change can identify a customer or a person; personal-data flags not reviewed by Data Management & Security. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-evolution-1` | Who holds the candidate role Roadmap steward, and whether it is the 'role holder' of the mode reason. | ontologies/management/domain-models/domain-map.md |
| `pt-product-ontology-1` | No cross-domain contract carries the 'scope changes' row (Product roadmap & improvement to Domain modeling & context mapping); it would be owned by Product roadmap & improvement (pt-product-evolution), and what a confirmed scope change contains is not defined. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | What agreement a reworked model needs, and whether every rework needs the whole team's consensus or only a change of the division (same as strategic-domain-modeling open question 3). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | What becomes of a reworked model when the Management Team declines a reserved change (gap on stage 4 of pt:journey/product-scope-change). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-ontology-1` | Whether the Contract and tool curator and the Product engineer (named at stage 2 of pt:journey/scope-change-remodeling) contribute to this capability; role question. | ontologies/management/domain-models/domain-map.md |
| `pt-product-ontology-1` | The existing error pt.not-ready.domain-model-not-agreed and pt.not-found.domain-model-not-found are now also raised by pt:catalog/contract/scope-change-modeling; their raised_by lists in errors.md need the contract added. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
