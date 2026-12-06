---
id: mgmt:domain-model/review/product-ontology-guideline-approval
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Approving a product-ontology guideline

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/product-ontology-guideline-approval` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | How are Product Teams' ontology stewards heard before Standards decides a guideline: not at all, through the Technical Team's proposal, or by a consultation stage of its own? | Journey stages of mgmt:journey/product-ontology-guideline-approval (stage 2) and a specification outcome of product-ontology-guideline-approval |
| `mgmt-shared-operations-1` | How does a guideline decision in Standards reach a Decisions from review table, and which table (Management domain map, Technical domain map, or the guideline itself)? Does Standards record it or does Governance? | Journey stage 3 and the owner of the recording (Standards or Governance) |
| `mgmt-shared-operations-1` | Does a proposed guideline reach Standards directly from Knowledge Engineering, or through Technical standards (Architecture & Standards) as other proposed standards do? | Journey stages 1 and 2 (whether tech:capability/standards-proposal-drafting is used) |
| `mgmt-shared-operations-1` | Do the rules already tagged Established (1 to 10 and 15) count as approved by Standards, and do rules 16 to 24, which come from repository decisions, need a Technical Team proposal and a Standards decision? | Specification outcome (whether the Established tag already binds without a Standards decision) |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | tech:subdomain/ontology-engineering-methods | mgmt:subdomain/standards | A proposed new or changed product-ontology guideline (the only row into Standards for proposals is from Technical standards, and only in the Technical context map) |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | tech:subdomain/ontology-engineering-methods | The guideline decision, with reasons when not approved |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | mgmt:subdomain/governance | The guideline decision, for recording in a Decisions from review table and marking the rule Established (the only internal row is Governance to Standards, 'Approval of standards') |
| `mgmt-shared-operations-1` | pt:subdomain/catalog-stewardship-change-control | mgmt:subdomain/standards | Product Teams' ontology stewards' views on a proposed guideline before approval (journey gap, stage 2) |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | The Technical context map has 'Technical standards / proposed ⇄ approved standards (Standards) / Two-way'; the Management context map has only 'Technical Team / Standards / Technical standards / Out to the team' and no row carrying proposals (or product-ontology guidelines from Knowledge Engineering) into Standards. Already raised in tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards, open question 1. Would change a journey's stages if guidelines must route through Technical standards. |
| `mgmt-shared-operations-1` | mgmt:catalog/contract/organization-ontology-stewardship takes the approval of a guideline as coming from Standards on the row 'Approval of standards', but the Management context map runs that row from Governance to Standards. Within one team; changes no journey stage by itself; park in the Management domain map's open questions. |
| `mgmt-shared-operations-1` | The Technical domain map records 'Tooling for this repository: Not the Technical Team', while this journey uses tech:capability/ontology-consistency-checking in stage 2 on guidelines held in this repository (already reported in tech:catalog/capability/ontology-consistency-checking, open question 8). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Whether the Standards steward decides alone, the Management Team by consensus, or with the CTO's judgement required (role question). | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-shared-operations-1` | Whether ontology consistency checks must pass before Standards decides. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-shared-operations-1` | By when Standards decides a proposed guideline. | ontologies/management/domain-models/domain-map.md (Open questions) |
| `mgmt-shared-operations-1` | How a guideline is retired, and by which row the proposal to retire it arrives. | ontologies/management/domain-models/domain-map.md (Open questions) |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
