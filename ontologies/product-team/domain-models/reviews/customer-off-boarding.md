---
id: pt:domain-model/review/customer-off-boarding
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Off-boarding a customer

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/customer-off-boarding` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-customer-experience-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

None reported.

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | external party: customers | pt:subdomain/customer-feedback-discovery | Feedback straight from customers (named in the graph description as a source) |
| `pt-customer-experience-1` | pt:subdomain/customer-feedback-discovery | pt:subdomain/customer-support | A support matter, incident or complaint revealed by feedback |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-customer-experience-1` | Whether and how customer feedback that names a customer contact may be kept and used, and for how long | US federal and the states where customers are (not listed); then Canada, federal and provincial | privacy statutes and regulator guidance; Business Support's published privacy requirements |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-customer-experience-1` | Whether a role reviews the body of feedback after it is recorded, and which (mode reason names none). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether consolidated feedback may name a customer or a person, how long it is kept, and what follows when a customer asks that it not be used. | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether the reasons for leaving travel on the row 'renewal & expansion signals' or on a link of their own (inside one domain). | ontologies/product-team/domain-models/domain-map.md |
| `pt-customer-experience-1` | Whether consolidated feedback crosses to Product roadmap & improvement on its own or only through stated needs; the graph relates only Customer need synthesis to that subdomain. | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
