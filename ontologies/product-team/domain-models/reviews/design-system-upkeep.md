---
id: pt:domain-model/review/design-system-upkeep
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Keeping the product's design system and accessibility current

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/design-system-upkeep` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`, `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-customer-experience-1` | When an alignment finds that an update to the product's design system or interface differs from the agreed customer experience design, which side changes, who decides, and does rollout (stage 5) wait? | The outcome of the scenario 'An interface change is aligned with the agreed customer experience' and whether stage 4 of pt:journey/design-system-upkeep can hold stage 5. |
| `pt-customer-experience-1` | What happens when an interface change is to be aligned and the team has no agreed customer experience design: is stage 4 skipped, or must pt:journey/customer-experience-design run first? | The stages of pt:journey/design-system-upkeep (stage 4) and a specification outcome. |
| `pt-product-development-1` | Must anyone besides the Product designer (the Product engineer named in stage 2, or the team by consensus) approve a change to the product's design system, given that it 'alters the whole product's look'? | The outcome of the specification's approval scenario and the approver on the approve operation of pt:capability/product-design-system-upkeep |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | pt:subdomain/product-design-ux | pt:subdomain/customer-success-accounts | The update to the product's design system or interface, to be aligned with the customer experience (pt:journey/design-system-upkeep stage 4; pt:journey/customer-experience-design stage 3). |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | pt:subdomain/product-design-ux | The alignment: whether the interface change fits the agreed customer experience design, with the differences found. |
| `pt-customer-experience-1` | pt:subdomain/customer-success-accounts | pt:subdomain/consensus-decisions-escalation | The drafted customer experience design and improvement plan, put to the team for consensus, and the decision back (pt:journey/customer-experience-design stage 4). |
| `pt-product-development-1` | pt:subdomain/product-design-ux | pt:subdomain/customer-success-accounts | The product's updated design system, for stage 4 'Alignment with the customer experience' of pt:journey/design-system-upkeep (crosses from Product Development to Customer Experience) |
| `pt-product-development-1` | pt:subdomain/product-design-ux | tech:subdomain/design-systems-ux-practices | Design patterns proven in the product, for tech:journey/design-system-release-and-adoption stage 1; the row 'design methods & systems' runs one way, into the Product Team |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | Which accessibility requirements bind the product and its design system (customer-facing digital interfaces) | US federal and the states of the product's customers (not listed); Canada federal and provinces if the product sells there | Statute, regulation and regulator guidance; Business Support Legal advice |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | What a customer experience design and an improvement plan contain, and how often the team revisits them. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the subdomain description of Customer success & accounts should name designing the customer experience, which the graph places there. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Context-map rows for Product design & UX to and from Customer success & accounts, and for Customer success & accounts to Consensus decisions & escalation. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Undoing a change to the product's design system that is already current, and telling Product engineering | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | The Technical Team's cross-domain contract tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems still lists 'A design system' as open; its owner should complete it from tech:catalog/contract/design-system-maintenance | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | Who holds the Product designer role | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
