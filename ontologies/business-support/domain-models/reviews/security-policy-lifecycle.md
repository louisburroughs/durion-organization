---
id: bss:domain-model/review/security-policy-lifecycle
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Setting and maintaining a security policy

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/security-policy-lifecycle` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Is approving a technical standard a Management Team consensus decision, or does it sit with the CEO or the CTO; and must the CTO agree before the Standards steward approves? | The capability's owner (graph owned_by Standards steward, CTO contributing) and the outcome of the approval scenario (Management domain map open question 6). |
| `mgmt-shared-operations-1` | Does a security standard written in Security policy & risk bind every team as Business Support's policy as soon as it is published, or only once incorporated into a technical standard Standards approves? | The stages of bss:journey/security-policy-lifecycle (whether stage 4 is needed for a security standard to bind) and the outcome of the security-policy scenario. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | tech:subdomain/technical-standards | Standards' decision on a proposal to retire a standard (especially a refusal); the retirement row is one-way into the Management Team. |
| `mgmt-shared-operations-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/standards | The published security policies Standards needs to check a proposed standard against (Management journey Approving a technical standard, stage 3; bss:journey/security-policy-lifecycle stage 4); no row in either team's context map. |
| `mgmt-shared-operations-1` | mgmt:subdomain/standards | open (the team that asked for a retirement) | The outcome of a retirement any team asked the Technical Team to propose. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | The Technical context map words the standards row 'proposed ⇄ approved standards (Standards)', two-way; the Management context map has 'Technical Team / Standards / Technical standards / Out to the team'. Standards' decision on a proposal travels back only on the Technical map's wording. Already reported in tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards, open question 1; not resolved here. Would change none of a journey's stages, an owner or a specification's outcome; park in ontologies/management/domain-models/domain-map.md. |
| `mgmt-shared-operations-1` | The Business Support journey Setting and maintaining a security policy has security policies incorporated into technical standards for Standards to approve, while bss:catalog/policy/security-policies-published-once-for-every-team says security policies bind every team as they are; whether a security standard needs Standards' approval to bind is not reconciled (same as for_steward item 2). |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | Who is consulted when Standards reviews a proposal, and whether Product Teams comment before approval. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether a returned proposal may be redrafted and sent again. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | When an approved standard starts to bind: on approval or on publication. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | By when Standards decides a proposal. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Whether a working standard the Technical Team proposes from a regulatory requirement is approved here or in Regulatory requirements translation (already raised as obligation-adoption review). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Event ids: the Technical Team emits tech:event/standards-proposal-drafting/standard-proposed and .../retirement-proposed; this side names the proposal as an input fact and emits mgmt:event/technical-standards-approval/proposal-approved and .../proposal-returned on the Technical Team's cross-domain contract. The main session should align the two sides. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The Management Team's role 'standards-steward' is the only approver; no AI agent may approve or return, so the review operation is the only AI-run one. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
