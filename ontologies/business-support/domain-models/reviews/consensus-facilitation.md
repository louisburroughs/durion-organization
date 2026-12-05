---
id: bss:domain-model/review/consensus-facilitation
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Facilitating a team's consensus decision

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/consensus-facilitation` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`, `pt-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Is escalation readiness guidance kept? It is a proposal in the graph, its mode rests on a 'published escalation path' that does not exist, and the operating model lists the escalation procedure and the criteria for persistent deadlock as 'To define'. | Whether stage 6 of bss:journey/consensus-facilitation (and the stages of six other journeys that use the capability) exists; every scenario's outcome, since today only the hiring order is decided. |
| `bss-coaching-mediation-1` | Is any resolution step required before an escalation for a matter other than a hiring decision (direct discussion, renegotiation, conflict coaching, consensus facilitation), or is the list information only? | The specification's outcome: whether the guidance names a step as remaining (as now) or as required, and whether scenario 'Guidance is never a condition of an escalation' holds for the steps as well as for the guidance. |
| `bss-coaching-mediation-1` | May a fact that Coaching & Advice holds about an engagement of only some of a team's members (for example that conflict coaching took place) be told to the whole team before an escalation, or does the list of steps cross the wall only to the Management Team on escalation? | The specification's outcome (whether the check uses Business Support's own records or only the team's account) and the conflict coach's contributing part. |
| `pt-management-1` | Does a request to Business Support for consensus facilitation, coaching or advice need the team's agreement (the graph: 'the team's agreed request'), or may any member ask alone ('where the members ask for it')? If agreement is needed, of what kind, when the team is asking because it cannot agree? | The specification's outcome (a scenario for a request by one member, and a precondition of the contract) and the contributing role's part. |
| `pt-management-1` | Does a team's request for consensus facilitation or conflict coaching pass through Business Support's service request intake, or go straight to the providing subdomain? | Stage 1 of bss:journey/consensus-facilitation (whether Service request intake belongs in it) and the edge from this capability. |
| `pt-management-1` | For a matter that is not a hiring decision, must the team ask for consensus facilitation before it escalates? | The specification's outcome (scenario 4 covers hiring decisions only) and the stages of the escalation journeys. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | bss:subdomain/consensus-facilitation-escalation-support | pt:subdomain/consensus-decisions-escalation | The steps that remain before escalation (and the team's request for the check). The Business Support map's Product Teams table has no row for Consensus facilitation & escalation support at all. |
| `bss-coaching-mediation-1` | bss:subdomain/consensus-facilitation-escalation-support | tech:subdomain/consensus-decisions-escalation; bss:subdomain/consensus-decisions-escalation; mgmt:subdomain/consensus-decisions-escalation | The same guidance for the other teams' journeys; the existing rows carry a failed hiring consensus (Technical, Business Support) or coaching through the Management Team's own deadlocks, not a readiness check. |
| `bss-coaching-mediation-1` | bss:subdomain/mediation-conflict-resolution | bss:subdomain/consensus-facilitation-escalation-support | Whether conflict coaching remains an open step (graph: bss:role/mediator contributes). Same domain, but the context map keeps engagement and case notes inside each subdomain and the one row between the two carries 'unresolved collective issues' only. |
| `pt-management-1` | pt:subdomain/consensus-decisions-escalation | bss:subdomain/consensus-facilitation-escalation-support | The team's request for consensus facilitation (the decisions of 5 December 2026 name the route; no context-map row carries it for a Product Team) |
| `pt-management-1` | pt:subdomain/consensus-decisions-escalation | bss:subdomain/service-catalog-service-levels | The team's request for a coaching, facilitation or advice service, if it passes through service request intake (the Product Team map's 'service catalog, service levels' row ends at Purchasing & outside services) |
| `pt-management-1` | pt:subdomain/consensus-decisions-escalation | bss:subdomain/team-individual-coaching | Requests for individual or team coaching made through this capability (Business Support journeys use it at stage 1; the context map carries 'coaching' to Responsibilities & TMLUs only) |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether any law limits what may be recorded of, or disclosed from, a team's internal dispute steps (for example in a later employment dispute) | US federal and the states where people work (not listed); Canada federal and provincial | Regulator or statute; none in the RAG. The policy coaching-content-stays-behind-confidentiality-wall already lists the like point. |
| `pt-management-1` | Whether what a member says when asking for help in a workplace disagreement is protected, or must be acted on by the employer (for example a complaint of harassment or discrimination raised inside a request for coaching) | US federal and the states involved (not listed); Canada federal and by province | Regulator guidance (for example the US Equal Employment Opportunity Commission); provincial human-rights and occupational health and safety regulators |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | The graph's mode_reason for bss:capability/escalation-readiness-guidance speaks of a 'published escalation path'; the operating model (mgmt:rag/organizational-operating-model, 'Consensus, not voting') lists the escalation procedure as 'To define', and no domain map publishes one. Would change a specification's outcome; put to the steward above. |
| `bss-coaching-mediation-1` | The Business Support context map (section 4, Product Teams) has no row for Consensus facilitation & escalation support, while the Business Support and Management domain maps (Decisions from review, 5 December 2026) name consensus facilitation as the Product Team's route and the Product Team context map has only 'Consensus decisions & escalation / conflict coaching / Two-way'. Changes no stage or outcome; park in ontologies/business-support/domain-models/domain-map.md. |
| `pt-management-1` | The decisions of 5 December 2026 (Management domain map) name Business Support's consensus facilitation as the Product Team's route for a failed hiring consensus, but neither ontologies/product-team/domain-models/context-map.md nor ontologies/business-support/domain-models/context-map.md has a row carrying consensus facilitation to a Product Team (only 'conflict coaching'). Would change: no stage, owner or outcome; a missing context-map row in both maps. |
| `pt-management-1` | The journey bss:journey/consensus-facilitation lists Service request intake in stage 1, while the Business Support context map routes only 'coaching and conflict coaching services' through the service catalog, not consensus facilitation. Would change: the journey's stage 1. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | No context-map row links Consensus facilitation & escalation support with a Product Team, though the decisions of 5 December 2026 name it as the Product Team's route; already open question 1 of bss:catalog/capability/consensus-facilitation. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether guidance may reach a team before a person has seen it, and what is kept of a check and for how long. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What the Consensus facilitator does when a deadlocked team wants a person, and how that differs from consensus facilitation; the secondary mode (AI-assisted) cannot be expressed in the tool design. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The Management Team's own deadlock: the next step is the CEO or the CTO, not an escalation to the Management Team, so 'before it escalates to the Management Team' in the graph description does not fit mgmt:journey/mgmt-own-deadlock stage 3. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Business Support guiding its own team's readiness to escalate is the same parked point as facilitating its own disagreement (Decisions from review, 5 December 2026). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The journey stage 6 lists only bss:role/consensus-facilitator; the team's own role that asks (pt:role/consensus-facilitator and its counterparts) is not on the stage. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | What a request may say of the matter and of named members, and what Business Support may record of it. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | Whether requests for individual and team coaching sit in Consensus decisions & escalation or in Responsibilities & TMLUs (the context map carries 'coaching' to the latter). | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Withdrawing or changing a request, and what the team learns when the help has ended. | ontologies/business-support/domain-models/domain-map.md |
| `pt-management-1` | The capability's id keeps 'mediation' though Business Support does not mediate; ids are stable, only the label changed. No action unless the steward wants a note in the graph. | ontologies/product-team/domain-models/domain-map.md |
| `pt-management-1` | Role question: who holds the Consensus facilitator and Team governance liaison roles. | ontologies/management/domain-models/domain-map.md |
| `pt-management-1` | No cross-domain contract exists for the row 'conflict coaching' (both context maps); the service exposed is Business Support's, so it is that team's to write. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
