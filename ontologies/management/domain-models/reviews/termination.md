---
id: mgmt:domain-model/review/termination
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Terminating employment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `mgmt:journey/termination` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-strategy-governance-1`, `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | Does a determination that a Product Team is failing refer its members to a termination case, or do only the recorded responses follow (support, cover, rebuilding, transfer or retirement), with any termination raised separately through Employment & separation? | Stage 1 of mgmt:journey/termination (whether Team failure determination stays in it) and the specification's outcome (no referral scenario was written). |
| `mgmt-strategy-governance-1` | How is the determination reached: the Management Team's consensus, the CEO or the CTO, or with the board? And is the team heard first? | The specification's first scenario and the stages of mgmt:journey/failing-team-response (the hearing at stage 2 is a proposal with no capability). |
| `pt-management-1` | Does a team's removal of a member lead to a termination case, to redeployment, or to neither by itself, and what does the team pass to Employment & separation? (Needs agreement from mgmt-human-resources.) | The stages of mgmt:journey/termination (whether stage 1 uses this capability) and pt:journey/member-removal stage 5, and the specification outcome (a referral scenario) |
| `pt-management-1` | Does the member concerned take part in the team's consensus on their own removal? | The specification outcome of Member removal from team and of Conflict of interest handling |
| `pt-management-1` | Must resolution be attempted before a removal? | The stages of pt:journey/member-removal and a precondition of this specification |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | mgmt:subdomain/product-portfolio-management | mgmt:subdomain/employment-separation | The referral of a case that may end in termination after a team is determined to be failing (mgmt:journey/termination, stage 1) |
| `mgmt-strategy-governance-1` | mgmt:subdomain/enterprise-risk | mgmt:subdomain/product-portfolio-management | Risk signals from the enterprise risk register, as an input to the determination (mgmt:journey/failing-team-response, stage 1); the only row runs the other way |
| `pt-management-1` | pt:subdomain/membership-hiring | mgmt:subdomain/employment-separation | A team's removal of a member, or the employment question that follows it (referral of the case in mgmt:journey/termination, stage 1) |
| `pt-management-1` | pt:subdomain/responsibilities-tmlus | mgmt:subdomain/governance | The removed member's original TMLU for a case that leads to termination |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `mgmt-strategy-governance-1` | Whether ending the employment of several members of a team determined to be failing counts as a collective separation, and what notice it needs, in the states where the members work. | United States (federal held in the RAG; the states involved are not listed); Canada (federal held; provinces not) | State and provincial labour regulators |
| `pt-management-1` | Whether anti-discrimination or anti-retaliation law applies to a team's removal of a member as a change of assignment short of termination | US federal and the states involved (not listed); Canada federal and provincial | Regulator guidance (for the US, the Equal Employment Opportunity Commission) on adverse employment actions short of dismissal |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `mgmt-strategy-governance-1` | mgmt:journey/termination, stage 1, lists Team failure determination as a source of a referral, while mgmt:journey/failing-team-response gives the responses to a failing team as support, cover, rebuilding, transfer or retirement, and the operating model says team removal does not terminate employment. The two journeys in the same team's map do not agree on whether failure leads to a termination case. Would change the termination journey's stage 1; put to the steward. |
| `mgmt-strategy-governance-1` | The journey has risk signals coming from Enterprise risk into the determination; the Management context map has only the row from Product portfolio management to Enterprise risk. Needs agreement from mgmt-risk-compliance. Would change no stage, owner or outcome; park in the Management domain map. |
| `pt-management-1` | mgmt:journey/termination uses pt:capability/member-removal-from-team at stage 1 (Referral of the case), while mgmt:catalog/contract/termination-decision (guarantee 2) and mgmt:catalog/contract/offboarding (guarantee 4) say a removal is never a termination decision and starts nothing, and neither team's context map has a row from Membership & hiring to Employment & separation for a removal. Whether a removal refers a case at all would change a journey's stages. Files: ontologies/management/domain-models/journey-map.md, ontologies/product-team/domain-models/context-map.md. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-strategy-governance-1` | The criteria for 'failing' are not defined (existing gap, failing-team-response stage 3). | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | The failure decision has no cross-domain contract to the Product Team: the existing contract on the row 'decisions on new ventures, succession and failure' covers the venture decision only. Needs agreement from pt-product-evolution. | ontologies/product-team/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Whether a team other than a Product Team can be determined to be failing. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | 'Whether to continue supporting its product' is determined together with failure in the operating model; in the graph it falls to Product succession and retirement. | ontologies/management/domain-models/domain-map.md |
| `mgmt-strategy-governance-1` | Which other Product portfolio management capabilities pass risk on the row 'Product and delivery risk'; the new cross-domain contract covers the determination only. Needs agreement from mgmt-risk-compliance. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What follows when the team cannot reach consensus on a removal: the 5 December 2026 route covers hiring decisions only | ontologies/product-team/domain-models/domain-map.md (open question 2) |
| `pt-management-1` | Whether a Product Team policy entry should state the delegation 'remove a member from the team (not the company)' | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Who coordinates when the Membership coordinator is the member concerned; whether 'member' needs a role | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
