---
id: bss:domain-model/review/new-team-self-management-start
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Starting a new team in self-management

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/new-team-self-management-start` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Is a Product Team's consensus facilitation a requested service of Consensus facilitation & escalation support, with a context-map row in both maps? The decisions of 5 December 2026 call it the Product Team's route, and neither map has the row. | A specification's outcome (whether the request scenario stands for a Product Team) and whether a cross-domain contract and events can be written; no change of owner. |
| `bss-coaching-mediation-1` | In starting a new team, does the team ask for facilitation of its first consensus decisions, or is it facilitated as part of start-up without asking? | Stage 5 of bss:journey/new-team-self-management-start and precondition 1 of the contract (a request, or the team's formation, starts it). |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | pt:subdomain/consensus-decisions-escalation | bss:subdomain/consensus-facilitation-escalation-support | A Product Team's request for consensus facilitation, and the facilitation back. The Business Support map's Product Teams table has no row for this subdomain; the Product Team map has only 'Consensus decisions & escalation / conflict coaching / Two-way'. |
| `bss-coaching-mediation-1` | bss:subdomain/service-catalog-service-levels | bss:subdomain/consensus-facilitation-escalation-support | Routing of a request for consensus facilitation. The row 'coaching and conflict coaching services' goes to Team & individual coaching only. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether any law protects, or requires disclosure of, what is said in a facilitated team discussion (a duty to report, disclosure in a dispute) | US federal and the states where people work (not listed); Canada federal and provincial | Regulator or statute text; the same gap as the confidentiality-wall policy, open question 3 |
| `bss-coaching-mediation-1` | What an AI system may be given of what employees say in a facilitated discussion (recording or transcribing a meeting, consent to it) | US federal and the states where people work (not listed); Canada federal and provincial | Statute or regulator guidance on recording of conversations and workplace privacy |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | ontologies/management/domain-models/domain-map.md and ontologies/business-support/domain-models/domain-map.md (decisions of 5 December 2026) name consensus facilitation as the Product Team's route, while ontologies/business-support/domain-models/context-map.md (Product Teams table) and ontologies/product-team/domain-models/context-map.md have no row for it; the Product Team map carries 'conflict coaching' to Consensus decisions & escalation instead. Changes a specification's outcome only if the steward says a Product Team has no such service; otherwise it is a missing row. |
| `bss-coaching-mediation-1` | The Product Team glossary ('Business Support can coach the team through it and advise it') and mgmt:catalog/contract/common-consensus-decision-making guarantee 3 word the help for a matter other than hiring as coaching and advice, while the graph and the Business Support domain map have a facilitated discussion. No change to stages or owner; park in the Business Support domain map. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | When a facilitation ends, who says so, and whether its outcome may be noted beside the fact that it took place. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether a facilitated team discussion is behind the confidentiality wall in the same way as coaching; the policy covers every Coaching & Advice engagement and names no facilitation. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What AI may be given of what a team says in a facilitated discussion. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The criteria for persistent deadlock and the escalation procedure, and whether the hiring route (facilitation, then escalation) holds for other matters. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What counts as consensus and who must take part. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Business Support facilitating its own disagreement (already parked by the decision of 5 December 2026). | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The other eight journeys that use consensus facilitation (Technical, Business Support and Management Teams; the step before an escalated deadlock) are not covered where they differ. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The glossary's draft definition of Consensus facilitation speaks only of a failed hiring consensus and asks for this agent's confirmation: the graph and the domain map make it help with any collective decision a team asks about. Not edited here. | ontologies/business-support/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
