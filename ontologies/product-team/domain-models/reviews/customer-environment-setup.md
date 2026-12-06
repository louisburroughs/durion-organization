---
id: pt:domain-model/review/customer-environment-setup
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Preparing a new customer's environment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/customer-environment-setup` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | How does Product engineering reach a new customer's technical people and systems when building its integrations: only through Customer onboarding & education, or through its own external-party row (with an anti-corruption layer)? | The roles on stage 4 of pt:journey/customer-environment-setup (and stage 5 of pt:journey/customer-onboarding), and the inputs and scenarios of pt:catalog/specification/customer-integration-building. |
| `pt-product-development-1` | Does a built integration go through Release deployment in DevOps before it is handed back for the customer's acceptance, and where is it run and supported afterwards? | The journey's stages (a release stage between 4 and 6), and the specification's outcome for the hand-back. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | external party: customers (their technical people and systems) | pt:subdomain/product-engineering | Technical facts about the customer's systems and working with the customer's technical people on an integration (graph mode reason); the context map has customers only with Sales, Customer support and Customer success. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | What law governs customer data (including personal data) that an integration between the product and a customer's systems carries: classification, privacy, cross-border transfer. | US federal and the states involved (not listed); Canada federal and provinces (if customers are there) | Regulator guidance (FTC; state privacy regulators; Office of the Privacy Commissioner of Canada) via Business Support's privacy research |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | The data handling rules (classification, privacy) for customer data an integration carries are not linked; needs agreement from bss-data-management-security. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No cross-domain contract for the row 'Customer onboarding & education / Product engineering / Integration work for a new customer's setup'; by existing practice its From side (pt-customer-experience) owns what is exposed and would write it. What the integration request must hold is not defined. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | An integration that cannot be built, or that the customer does not accept: whether it is redone, dropped or the setup changed (same gap as customer acceptance in pt:journey/customer-onboarding, stage 6). | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Which approved standards bind a customer integration; none is written. | ontologies/management/domain-models/domain-map.md |
| `pt-product-development-1` | Which contract a customer integration is built to (graph mode reason 'to the contract'); and whether the Onboarding specialist's or Delivery engineer's view is a condition of the Product engineer's approval. | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Whether an integration's third-party or open-source components go into the shipped-component record (pt:catalog/policy/team-records-the-components-its-product-ships). | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
