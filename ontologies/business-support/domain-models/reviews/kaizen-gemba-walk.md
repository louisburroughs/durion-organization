---
id: bss:domain-model/review/kaizen-gemba-walk
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Kaizen and gemba walk

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/kaizen-gemba-walk` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `mgmt-team-management-1`, `pt-management-1`, `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `pt-management-1` | Does the Product Team decide by consensus which of its agreed process changes it shows at a kaizen and gemba walk, or may the Work coordinator offer any agreed change? | The outcome of pt:catalog/specification/cross-team-improvement-sharing scenario 1 (whether offering to show needs a team decision) and whether pt:capability/cross-team-improvement-sharing requires pt:capability/consensus-decision-making. |
| `pt-management-1` | What may be shown at a walk when the team's real work touches customer data, personal data or confidential product material, and which Business Support security or privacy policy governs it? | A specification outcome: whether material is withheld, redacted or shown; today no scenario is written and pt.undecided.walk-material-confidentiality stops the operation. |
| `tech-team-management-1` | Must a team show its improvements at a walk, or does it show only what it chooses to offer (journey trigger 'a team offers an improvement to show')? | The outcome of the specification for tech:capability/cross-team-improvement-sharing (no scenario written for it), and whether stage 1 of bss:journey/kaizen-gemba-walk collects from every team. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `pt-management-1` | pt:subdomain/project-management | bss:subdomain/team-individual-coaching | Coaching of the team on how it works together (graph relation of pt:capability/team-process-improvement; pt:journey/team-process-improvement stage 1 uses bss:capability/team-coaching). The only Business Support row on Project management is the kaizen and gemba walks row; coaching rows are on Responsibilities & TMLUs and Consensus decisions & escalation. |

## Evidence still needed

None reported.

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

None reported.

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `mgmt-team-management-1` | What the Management Team's own processes are measured by, how often, and whether a measure may show an individual member's work (and what an AI agent may read). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether an outcome the CEO or the CTO decides on a deadlocked process change (not a hiring decision) is carried out as it stands or returns to the team; same question as own-deadlock-handling open question 3, reused code mgmt.undecided.executive-outcome-carrying-out. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Whether every adopted process change is offered for a walk or the team chooses what to show; whether 'no change needed' is a recorded outcome. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | The company-wide decision 'each team improves its own processes; there is no central quality function' is in no catalog as a policy; which team's catalog should hold it (raised also by the Business Support entry, open question 6). | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | The context-map row 'Kaizen and gemba walks for sharing process improvements between teams' (Business Support Team, two-way, with Project management) is carried by mgmt:capability/cross-team-improvement-sharing, not by this capability, so no cross-domain contract was written here; the bss:role/improvement-walk-host is listed as a cross-team query caller of list-process-changes on that row. | ontologies/management/domain-models/context-map.md |
| `mgmt-team-management-1` | The plan lists mgmt:capability/cross-team-improvement-sharing for this agent, but this run's block held only team-process-improvement; cross-team-improvement-sharing was not written here. | ontologies/management/domain-models/domain-map.md |
| `mgmt-team-management-1` | Role question: who holds the Management Team work coordinator role, and whether it rotates. | ontologies/management/domain-models/domain-map.md (open question 7) |
| `pt-management-1` | Whether a review of how the team works may look at an individual member's work, and what an AI agent may read to surface patterns. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Whether taking part in walks is expected of every team or is the team's choice. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Whether 'no change needed' is a recorded outcome of Team process improvement. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Where process changes and walk lessons are kept and for how long (retention schedule sets no period). | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | Whether 'each team improves its own processes' becomes a catalog rule, and in which team's catalog. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | No cross-domain contract for the context-map row 'Kaizen and gemba walks for sharing process improvements between teams' (Two-way, Project management and Team & individual coaching). Business Support's side organizes the walks and owns what the row mainly exposes, so none was written here; if bss-coaching-mediation-1 writes none either, which side writes it. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Whether Team process improvement is the right place for the first attempt at an interpersonal disagreement (pt:journey/member-disagreement-resolution stage 1 gap). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | How often walks happen and what form a 'walk' takes for a remote US workforce (stage 1 and 2 gaps). | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | Role question: who holds the Work coordinator role, and whether other members take part in walks. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | The two-way context-map row 'Kaizen and gemba walks for sharing process improvements between teams' (Technical Project management with Business Support Team & individual coaching) has no cross-domain contract. The walk's meaning is owned in Team & individual coaching, so none was written from the Technical side; the Technical side's own exposure (improvements shown) could be a second contract. Which side writes it, or whether one contract covers both directions, is not decided; until then no event is designed. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | How often walks happen (journey stage 1 gap) and what a walk is for a remote US workforce (stage 2 gap). | ontologies/business-support/domain-models/domain-map.md |
| `tech-team-management-1` | What may not be shown at a walk: material about individual members, or practice sensitive for a product or another team. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Where the material shown and lessons brought back are kept, and for how long. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Who holds the Work coordinator role at a walk (role question). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Proposed glossary terms 'Lesson from another team's walk' and 'Improvement shown (Technical Team)'; the walk term itself is only in the Business Support glossary. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
