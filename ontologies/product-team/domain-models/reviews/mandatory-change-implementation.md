---
id: pt:domain-model/review/mandatory-change-implementation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Carrying out a mandatory change in the product

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `pt:journey/mandatory-change-implementation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | May a change whose automated tests fail still be released, and if so who decides? | The outcome of the scenario 'A change whose tests fail is not released' in pt:catalog/specification/automated-testing, and possibly a stage between 4 and 5 of pt:journey/mandatory-change-implementation |

## Hand-overs with no context-map row

None reported.

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | Whether privacy law limits using customer personal data in testing (US federal and the states where customers are, which are not listed; then Canada federal) | US (federal and states, not listed); Canada (federal) | Regulator guidance on use of personal data for testing; Business Support privacy policy |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | Whether tests may use customer or production data, and how Business Support's privacy and security policies apply; needs agreement from bss-data-management-security | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | Whether the Technical Team's tooling for a mandatory change carries tests the team must run, and whether test results show the change done | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | Who approves a drafted test beyond the accountable role | ontologies/management/domain-models/domain-map.md (role questions) |
| `pt-product-development-1` | Whether accessibility checks and the Technical Team's pipeline ontology checks are part of Automated testing or run beside it | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | No cross-domain contract for 'Contracts & MCP tool catalog / Product engineering / contracts, MCP catalog' (Product Ontology domain owns it); automated testing depends on it | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Feature implementation (written in batch b13/6, run pt-product-development-1) defines pt.not-ready.behaviour-not-in-approved-catalog; this run uses its own pt.not-ready.contract-under-test-not-approved for the testing case | ontologies/product-team/domain-models/domain-map.md |
| `pt-product-development-1` | Guarantee 2 rests on the Product Team glossary's draft definition of Release ('built and verified in the pipeline'), not on a catalog rule | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: passed
- `generate_catalog_index --check`: passed
- `validate_tools`: passed
- `generate_tools --check`: passed
