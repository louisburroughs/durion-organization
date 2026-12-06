---
id: bss:domain-model/review/vendor-dependency-preparation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Preparing a team for the loss of a critical vendor

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/vendor-dependency-preparation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | At stage 4 of bss:journey/vendor-dependency-preparation ('Securing of exit and data-return terms'), what does Data loss recovery support do? Its description covers recovery after a non-breach loss inside a product, not preparing data-return terms with a vendor. Should the stage use another capability (none in the graph covers what customer data a vendor holds and who owns it), or should this capability's description be widened? | The journey's stage 4 capabilities, and the specification's outcome for this capability in that journey (no scenario is written for it now). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/data-governance-stewardship | mgmt:subdomain/enterprise-risk | The account of actions taken on a non-breach customer data loss (graph edge 'destination of the Product Team's report'; no row in either map) |
| `bss-data-management-security-1` | bss:subdomain/data-governance-stewardship | bss:subdomain/contract-support | Whatever the Data steward contributes to exit and data-return terms at stage 4 of bss:journey/vendor-dependency-preparation (no row between the two subdomains; what it is is not recorded) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether a loss or corruption of customer data without a security breach creates any duty to notify customers, individuals or an authority | US federal and the states involved (not listed); Canada federal (PIPEDA) and provinces | statute and regulator guidance (www.priv.gc.ca; state regulators) |
| `bss-data-management-security-1` | What a contract with a vendor must or commonly does say about returning or deleting a customer's data at exit | US federal and the states involved; Canada federal | regulator guidance and standards (for example csrc.nist.gov supply-chain guidance; www.priv.gc.ca on outsourcing) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-data-management-security-1` | bss:catalog/capability/vendor-dependency-advice (open question 9) places data-return and exit expectations with the Vendor security liaison 'from the security and privacy policies', while bss:journey/vendor-dependency-preparation stage 4 names the Data steward with Data loss recovery support for the same stage. Within Business Support (bss-procurement-vendors and bss-data-management-security), not between teams; which side contributes what to data-return terms is not recorded. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | A cross-domain contract for the row 'Data governance & stewardship / Help when customer data is lost or corrupted without a security breach / Out to the team' (Product Team map: 'SRE / ... / Into the Product Team') is owned on this side and does not exist; not written because this journey does not use the row. Write it with bss:journey/non-breach-customer-data-loss or pt:journey/customer-data-loss. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What 'who owns it' means for customer data lost inside a product: the business customer, the Product Team, or a business data owner assigned in Data governance & stewardship. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether the help starts only when a team asks, or every non-breach loss reported by a team reaches Data governance & stewardship. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | Whether Data loss recovery support helps draft the notice to affected customers, which sits in the Product Team's Customer support. | ontologies/product-team/domain-models/domain-map.md |
| `bss-data-management-security-1` | The record of the help: what is kept, where and for how long. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The two decisions from review on non-breach data loss are not yet a catalog policy; a policy could be written from them on request. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
