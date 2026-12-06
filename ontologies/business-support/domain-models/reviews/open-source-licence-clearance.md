---
id: bss:domain-model/review/open-source-licence-clearance
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Licence clearance of a third-party or open-source component

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/open-source-licence-clearance` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `pt-product-development-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-product-development-1` | May a team ship a third-party or open-source component before licence advice is on record? The journey's trigger says 'use or ship' and stage 1 puts the inventory beside the request; no rule says advice must come first. | The outcome of a Shipped component inventory specification scenario, and possibly the order of stages 1 and 4 of bss:journey/open-source-licence-clearance |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-product-development-1` | pt:subdomain/product-engineering | bss:subdomain/intellectual-property-support | A request for licence advice on a component the team wants to use or ship |
| `pt-product-development-1` | bss:subdomain/intellectual-property-support | pt:subdomain/product-engineering | Licence advice, and the licence clearance record, for a component |
| `pt-product-development-1` | pt:subdomain/product-engineering | bss:subdomain/security-operations-incident-response | The shipped component inventory, to find products affected by a vulnerability |
| `pt-product-development-1` | pt:subdomain/product-engineering | tech:subdomain/reusable-frameworks-components | Which recommended components the product adopted, for the register of recommendations and adoptions |
| `pt-product-development-1` | tech:subdomain/reusable-frameworks-components | pt:subdomain/product-engineering | The inventory tooling (no row names it; 'packaged reusable assets' and 'pipeline tooling, CI checks' are the nearest) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `pt-product-development-1` | Whether any law requires a software provider to disclose, or to keep a list of, the third-party and open-source components its product ships (for instance to customers or under export control) | US federal (states not listed); Canada federal | Statute or regulator guidance (export control; procurement or security disclosure rules) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `pt-product-development-1` | No context-map row links Product engineering with Intellectual property support for licence advice requests or the clearance record. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | No context-map row carries the inventory to Security operations & incident response for vulnerability matching. | ontologies/business-support/domain-models/domain-map.md |
| `pt-product-development-1` | No context-map row carries adoptions from a product's inventory to the Technical Team's register (tech:catalog/policy/one-register-of-recommendations-and-adoptions, 'how an adoption comes to be recorded'). | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | Which Technical Team tooling generates the inventory, and on which row it reaches the team. | ontologies/technical/domain-models/domain-map.md |
| `pt-product-development-1` | What an inventory entry holds beyond component and version (licence or clearance status). | ontologies/product-team/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
