---
id: tech:domain-model/review/member-resignation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Handling a member's resignation

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/member-resignation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-shared-operations-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-shared-operations-1` | In a resignation the holder of a critical account is still available until the departure, and break-glass access is described as used 'when the holder is unavailable'. Does break-glass custody act in a resignation (recover or receive the account), or does the departing member hand the account over directly and the custody only confirms that emergency access is held? | Stage 4 of tech:journey/member-resignation (whether the capability belongs in it, and as what) and the outcome of the specification scenario 'A recovered critical account is handed to an authorised holder'. |
| `mgmt-shared-operations-1` | Who may ask for emergency access and who authorises its use? (Recorded as a gap in the Management journey on emergency access, stage 3.) | The specification's outcome (no scenario can cover a use until it is set) and whether an approval step, and so another role, is added to the capability. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-shared-operations-1` | tech:subdomain/responsibilities-tmlus | mgmt:subdomain/workplace-technology-support | Registration of a critical account a Technical Team member or the team holds alone, for emergency access (the graphs relate the two; no context-map row in either team's map). |
| `mgmt-shared-operations-1` | mgmt:subdomain/workplace-technology-support | bss:subdomain/identity-access-management | The hand-over of a recovered critical account to an authorised holder with Access provisioning, and the registration beside the Privileged access register (Management journey map, emergency access, stages 1 and 4). The one existing row between the two carries the joiner signal and the accounts created only. |
| `mgmt-shared-operations-1` | bss:subdomain/security-policy-risk | mgmt:subdomain/workplace-technology-support | The access policy the emergency access works within (already reported for joiner setup; still no row to the Management Team). |
| `mgmt-shared-operations-1` | mgmt:subdomain/workplace-technology-support | mgmt:subdomain/enterprise-risk | Single-holder dependencies as risk (graph relation 'destination of single-holder dependencies as risk'; crosses from Shared Operations to Risk & Compliance with no row). |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-shared-operations-1` | No contradiction between teams on where emergency access sits (Management and Business Support domain maps agree). The Management graph relates break-glass custody to the Product Team's DevOps for registration but to no Technical Team subdomain, while the Technical graph relates Responsibilities & TMLUs to Workplace technology & support for break-glass access: the two graphs are uneven, not contradictory. Changes nothing in a stage, owner or outcome; park in the Management domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-shared-operations-1` | What makes an account critical, and which Technical Team tool or sandbox accounts count (the Technical Team runs nothing in production). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Who the authorised holder of a recovered account is and who names them; whether taking over a responsibility at stage 3 makes a member the authorised holder. | ontologies/technical/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | Order of closing a leaver's accounts and transferring accounts the leaver held alone: one stage in the Technical journey, stages 2 then 3 in the Management leaver journey. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | What a reset after use consists of, and who is told of a use (the team, Security monitoring, Enterprise risk). | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The custody decision is stated as a policy only in Business Support's catalog; whether the Management catalog holds its own policy entry for it. | ontologies/management/domain-models/domain-map.md |
| `mgmt-shared-operations-1` | The stage-4 gap of the Technical journey (no Technical Team capability names the knowledge handover itself) is not answered by this capability. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
