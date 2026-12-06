---
id: bss:domain-model/review/non-breach-customer-data-loss
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Recovering from customer data loss without a security breach

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/non-breach-customer-data-loss` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-data-management-security-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-data-management-security-1` | Is customer data inside a product a business data asset given an owner and steward in Business data ownership assignment, or does 'whose it is' at stage 3 mean the business customer or the Product Team (which, per the decision from review, owns the loss)? | The outcome of the specification scenario on giving recorded ownership of lost data, and whether the capability belongs at stage 3 of bss:journey/non-breach-customer-data-loss at all. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | bss:subdomain/data-governance-stewardship | Product Teams (pt:subdomain/sre) and the Management Team | Recorded ownership of business data assets; no context-map row carries it outside Data Management & Security (only the Technical Team row 'data catalog, stewardship' names stewardship). |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-data-management-security-1` | Whether any law sets who must be accountable for customer data a business holds for its business customers, and duties when such data is lost or corrupted without a breach | US federal and the states involved (not listed); Canada (PIPEDA accountability principle) | regulator guidance (FTC; state privacy agencies such as cppa.ca.gov; Office of the Privacy Commissioner of Canada) |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-data-management-security-1` | What an owner and a steward are (team, subdomain or role), whether the asset's steward is the Data steward role, and who agrees an owner's accountability. | ontologies/management/domain-models/domain-map.md (role questions) |
| `bss-data-management-security-1` | Who settles it when nobody accepts accountability for a business data asset. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | What starts an assignment and how ownership is kept current when teams or responsibilities change. | ontologies/business-support/domain-models/domain-map.md |
| `bss-data-management-security-1` | The context-map row 'Data governance & stewardship / Help when customer data is lost or corrupted without a security breach / Out to the team' still has no cross-domain contract; it carries Data loss recovery support's help, not this capability's output, so none was written in this run. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
