---
id: bss:domain-model/review/team-process-improvement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Improving the team's own processes

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/team-process-improvement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`, `bss-team-management-1`, `mgmt-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Is taking part in kaizen and gemba walks required of every team, or a service a team may decline? | The outcome of the specification of bss:capability/kaizen-and-gemba-walk-organization (and of each team's Cross-team improvement sharing): whether a team's absence is a failure or nothing. |
| `bss-coaching-mediation-1` | How often are walks held: on a fixed cadence, only when a team offers an improvement, or both? | The trigger and stage 1 of bss:journey/kaizen-gemba-walk and the starting condition (precondition 1) of the capability's specification and contract. |
| `bss-team-management-1` | Must the Business Support Team agree by consensus which of its process changes are shown at a walk, or may the work coordinator offer any carried-out change? | A specification's outcome: whether the scenario 'A carried-out process change is shown' needs a consensus step (and an edge to consensus-decision-making). |
| `bss-team-management-1` | May a process change that touches the team's confidential coaching or conflict-coaching work, or shows an individual member's work, be shown to other teams? | A specification's outcome: what is shown at a walk, and whether the improvement to show may carry personal data. |
| `mgmt-team-management-1` | Who in the Management Team decides which of its improvements are shown at a kaizen and gemba walk (the team by consensus, or the work coordinator), and may improvements to processes touching reserved authority or confidential matters be shown? | The outcome of the specification of mgmt:capability/cross-team-improvement-sharing (a scenario on what may be shown) and possibly a consensus stage before stage 4 of mgmt:journey/mgmt-process-improvement. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | bss:subdomain/team-individual-coaching | bss:subdomain/project-management | Kaizen and gemba walks (plan, invitation, the walk) for the Business Support Team's own participation as a peer team, and the improvements it offers to show; the graph relates them, the journey's stage 4 needs it, no context-map row carries it. |
| `bss-coaching-mediation-1` | bss:subdomain/team-individual-coaching | bss:subdomain/service-catalog-service-levels | Publication of the walks so teams know how to join or ask for one (graph relates_to). The existing row carries 'coaching and conflict coaching services' and does not name the walks. |
| `bss-team-management-1` | bss:subdomain/project-management | bss:subdomain/team-individual-coaching | The Business Support Team's carried-out process changes offered to show at a kaizen and gemba walk |
| `bss-team-management-1` | bss:subdomain/team-individual-coaching | bss:subdomain/project-management | Improvements other teams showed at a walk, brought back by the Business Support Team |
| `mgmt-team-management-1` | mgmt:subdomain/project-management | bss:subdomain/project-management; tech:subdomain/project-management; pt:subdomain/project-management | Sharing and receipt of process improvements directly between the Management Team's Project management and each other team's (graph relates_to edges on mgmt:capability/cross-team-improvement-sharing); the only context-map row runs through Business Support's Team & individual coaching. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether showing an individual member's work to other teams at a walk, or keeping a record of which members took part, raises employee-privacy or workplace-monitoring obligations | US federal and the states where members work (not listed); Canada federal (PIPEDA scope for employees) and provinces | regulator guidance on employee personal information |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-team-management-1` | The Management, Product Team and Technical context maps link each team's own Project management with Business Support for the walks; Business Support's context map links only Team & individual coaching with them and has no row for its own Project management (team member side of the walk). Not a contradiction of substance; would change none of a journey's stages, an owner or a specification's outcome. Park in ontologies/business-support/domain-models/context-map.md open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Form of a kaizen and gemba walk (a visit to where the work happens) for a remote US workforce (gap, bss:journey/kaizen-gemba-walk stage 2). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether AI may send walk invitations or settle logistics with no person present (graph secondary mode ai-autonomous) and what 'within limits' means. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether an improvement shown at a walk, or the record of who took part, may show an individual member's work. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Coaching & Advice hosts walks at which its own team (Business Support) is a peer; like the parked point on Business Support facilitating its own hiring disagreement. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The four domain maps' row 'Who measures and improves the company's own processes' still says 'Who organizes the walks is an open question', though a later row answers it; the stale sentence could be removed. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Cross-domain contract file names collide: the rows to the Product Teams', Technical Team's and Management Team's Project management would all be team-individual-coaching-to-project-management-kaizen-and-gemba-walks under the naming rule. The one written here serves the Management Team only. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Who holds the Improvement walk host role. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | How a walk's usefulness is reviewed (gap, bss:journey/kaizen-gemba-walk stage 5); not in this journey. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The graph's mode reason says AI 'can only prepare and record', while the mode is human-only (secondary ai-assisted); the tool design follows the human-only rule and allows no AI agent. Whether AI may prepare material or record what was brought back is a mode question. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Cadence and form of walks for a remote workforce (bss:journey/kaizen-gemba-walk stage 1 and 2 gaps) belong to Team & individual coaching, not here. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The Business Support domain map's Decisions from review row 'Who measures and improves the company's own processes...' still says 'Who organizes the walks is an open question', although later rows decide it (Team & individual coaching). Stale wording; the same text is in all four domain maps. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | The return of an improvement brought back to Team process improvement (stage 4 to the next cycle's stage 1) is not reported as an edge, since it would read as the reverse of cross-team-improvement-sharing requires team-process-improvement. | ontologies/business-support/domain-models/domain-map.md |
| `bss-team-management-1` | Role question: who holds the Business Support work coordinator role. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether an improvement shown or taken back, or a walk summary, may show an individual member's work. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | mgmt:capability/team-process-improvement has no entry or contract; the hand-over of an improvement taken back to it rests on the graph and the journey only. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | No cross-domain contract exists for the row 'Kaizen and gemba walks for sharing process improvements between teams' (Management Project management with Business Support Team & individual coaching); the walk is organized in Team & individual coaching, so that side owns what is exposed and should write it. Not written here. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-team-management-1` | Cadence and form of a walk for a remote workforce (gaps on bss:journey/kaizen-gemba-walk stages 1 and 2) affect when this capability can run. | ontologies/business-support/domain-models/domain-map.md |
| `mgmt-team-management-1` | Role question: who holds the Management Team work coordinator role and whether it rotates. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
