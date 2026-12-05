---
id: mgmt:domain-model/review/business-model-revision
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Revising the corporate business model

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/business-model-revision` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Who may change the corporate business model: the Management Team by consensus, the CEO, or only with the board's approval? No decision records it; the journey's stages 2 and 4 both mark it as a gap. | The stages of mgmt:journey/business-model-revision (a board stage or not) and the outcome of the scenario on when a revision is in force. |
| `mgmt-strategy-governance-1` | Does Business model development sit in Strategy, as the candidate graph has it, or with the proposed constitution and reserved authority in Governance? The capability is a proposal and no domain map names the business model. | The capability's subdomain and accountable role. |
| `mgmt-strategy-governance-1` | When a revision needs a profit participation rule changed, does Accounting & financial reporting have to agree before the revision is decided, or is the rule changed afterwards in its own right? | The order of stages 3 and 4 and the edge between business-model-development and profit-participation-rule-setting (parallel_with or requires). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | mgmt:subdomain/accounting-financial-reporting | A need to change a profit participation rule that a business-model revision raises (journey hands_to); and the profit participation rules in force, the other way |
| `mgmt-strategy-governance-1` | pt:subdomain/new-product-ontology-proposals | mgmt:subdomain/strategy | A product's own business model outline within the corporate one (journey hands_from; the existing row for proposals goes to Product portfolio management) |
| `mgmt-strategy-governance-1` | bss:subdomain/product-economics-profit-participation | mgmt:subdomain/strategy | Product P&L as evidence of how the business model works (journey stage 1; candidate) |
| `mgmt-strategy-governance-1` | a Product Team (product results) | mgmt:subdomain/strategy | Product results as evidence of how the business model works (the existing row carries product results to Product portfolio management) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/strategy | every team | The corporate business model in force (the existing row to Product Teams carries 'Strategic themes' only) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether a change of the corporation's business model is reserved by law or by the corporate documents to the board or the shareholders | US (Delaware, for the entity); Canada where it differs | Delaware General Corporation Law; the corporation's certificate, bylaws and investor agreements (none in the RAG) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-strategy-governance-1` | The journey gap says a change to profit participation rules 'needs its agreement' (Accounting & financial reporting), while ontologies/management/domain-models/domain-map.md records only that the rules sit there and that the board approves where the Management Team is paid under them; mgmt:catalog/contract/profit-participation-rule-setting (mgmt-finance-investor-relations) governs the rule change. Not a contradiction, but the order is unrecorded; would change a journey's stages (see for_steward). Needs agreement from mgmt-finance-investor-relations. |
| `mgmt-strategy-governance-1` | The graph relates business-model-development to pt:subdomain/new-product-ontology-proposals, while ontologies/product-team/domain-models/context-map.md sends proposals to Product portfolio management only. Changes no stage or owner now; park in the Management domain map. Needs agreement from pt-product-evolution. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | What the corporate business model holds as a recorded thing, and whether it is one of the operating rules or part of the proposed constitution. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | What 'within the corporate one' requires of a product's own business model, and what happens when a product's model no longer fits a revised corporate model. | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | How evidence on how the model works (product results, product P&L, team feedback) reaches Strategy; today the rows end in Product portfolio management. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
