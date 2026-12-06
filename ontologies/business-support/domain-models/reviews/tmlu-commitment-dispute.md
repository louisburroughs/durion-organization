---
id: bss:domain-model/review/tmlu-commitment-dispute
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Resolving an unfulfilled TMLU commitment

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `bss:journey/tmlu-commitment-dispute` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `bss-coaching-mediation-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Are direct discussion and renegotiation a condition of conflict coaching over an unfulfilled TMLU commitment (the Conflict coach declines until they have taken place), or only the usual order? | The specification's outcome: a not-ready refusal scenario would be added and precondition 3 would become checkable; the edges from pt:capability/tmlu-review and pt:capability/tmlu-negotiation would become requires. It also needs a way for the Conflict coach to know, which the confidentiality wall currently does not give. |
| `bss-coaching-mediation-1` | Must conflict coaching have been tried (or offered) before a team may escalate an unfulfilled commitment, and may the Management Team send an escalated issue back for it? | The journey's stages (stage 5 would become a condition of stage 7, and bss:journey/escalation-support stage 4 would be settled) and the edge to pt:capability/deadlock-escalation (precedes would become requires on the escalation side). Needs agreement from pt-management and mgmt-strategy-governance. |
| `bss-coaching-mediation-1` | Is TMLU commitment conflict coaching a capability of its own, or one use of conflict coaching (bss:capability/disagreement-mediation)? They share the role, the mode and every rule. | A capability's existence: stages 3 and 5 of this journey, and the five other journeys that use it, would use bss:capability/disagreement-mediation; this entry, specification, contract and tool design would be folded into that capability's. |
| `bss-coaching-mediation-1` | Stage 3 of the journey ('Request for conflict coaching') uses this capability and stage 5 uses it again, with the suitability check between. Is the request a stage of this capability, or only the Product Team's request capability? | The journey's stages: stage 3 would use only pt:capability/facilitation-and-mediation-requests (and the TMLU facilitator's hand-over), and the request operation here would become an input fact. |
| `bss-coaching-mediation-1` | May Business Support tell anybody (the team, TMLU facilitation, the Management Team on escalation) whether the people settled the matter in conflict coaching, as an 'agreed outcome' that crosses the confidentiality wall? | The specification's outcome for the confidentiality scenario and the content of the process history; and whether stage 6 (the team's record) receives anything from stage 5. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | tech:subdomain (the Technical Team's Responsibilities & TMLUs; tech:journey/tmlu-commitment-shortfall, stage 3) | bss:subdomain/mediation-conflict-resolution | A request for conflict coaching over an unfulfilled TMLU commitment of a Technical Team member. The Technical Team's context-map rows carry coaching and consensus facilitation only, not conflict coaching. |
| `bss-coaching-mediation-1` | mgmt:subdomain (the Management Team's own team management; mgmt:journey/mgmt-member-tmlu, stage 5) | bss:subdomain/mediation-conflict-resolution | A request for conflict coaching over an unfulfilled commitment of a Management Team member. The only rows to the Management Team from Coaching & Advice are 'escalation: steps already taken' and 'Coaching through the Management Team's own deadlocks', both at Consensus facilitation & escalation support. |
| `bss-coaching-mediation-1` | bss:subdomain (Business Support's own Responsibilities & TMLUs; bss:journey/unfulfilled-commitment-resolution, stage 3) | bss:subdomain/mediation-conflict-resolution | A request for conflict coaching over an unfulfilled commitment of a Business Support Team member. No section 1 row links Team Management to Conflict coaching & advice. |
| `bss-coaching-mediation-1` | bss:subdomain/mediation-conflict-resolution | bss:subdomain/consensus-facilitation-escalation-support | The fact that conflict coaching took place on a matter, for the process history. Same domain, so no cross-domain contract; but the only row between the two carries 'unresolved collective issues', and the domain shares 'only anonymised patterns'. |
| `bss-coaching-mediation-1` | pt:subdomain/responsibilities-tmlus | bss:subdomain/mediation-conflict-resolution | The graph names Responsibilities & TMLUs as 'team whose TMLU commitment is in dispute', while the context-map row for conflict coaching is with the Product Team's Consensus decisions & escalation. A request from the TMLU steward has no row of its own. |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `bss-coaching-mediation-1` | Whether what is said in workplace conflict coaching is protected from disclosure, and what an employer must act on or report when something said amounts to a complaint | US federal and the states where people work (not listed); Canada federal and provincial | Regulator guidance (for the US, the federal equal employment and labour agencies; state agencies once the states are known); statute or court rules on mediation and coaching confidentiality. Note that conflict coaching is not mediation, so mediation privilege rules may not apply. |
| `bss-coaching-mediation-1` | What an employer must consider when an unfulfilled work commitment is connected with a protected ground, a disability accommodation, protected leave or a wage question, before treating it as a matter for conflict coaching | US federal and the states where people work (not listed); Canada federal and provincial | Federal regulator guidance and the statutes it rests on; provincial human rights and employment standards sources for Canada |
| `bss-coaching-mediation-1` | Whether steps taken before a termination that follows an unfulfilled commitment (direct discussion, renegotiation, coaching) bear on notice or cause | US (at-will employment varies by state; states not listed); Canada (federal and provincial, where the answer is expected to differ materially from the US) | Statute and regulator guidance; belongs to mgmt-human-resources to gather |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `bss-coaching-mediation-1` | Operating model ('When a commitment is not fulfilled': 'Business Support mediation') versus the Business Support domain map, Decisions from review (Business Support does not mediate; conflict coaching and advice). The domain map records the later decision and was followed. Changes nothing; no need to park. |
| `bss-coaching-mediation-1` | bss:journey/unfulfilled-commitment-resolution (journey map) gives as outcome 'decided by the Management Team after escalation', while the 5 December 2026 decision says an escalation's outcome only returns a hiring decision to the team; for a matter that is not a hiring decision nothing is decided (existing code bss.undecided.own-escalation-outcome-for-other-matters). Files: ontologies/business-support/domain-models/journey-map.md and ontologies/management/domain-models/domain-map.md. Would change that journey's outcome wording, not this capability; park in the Management domain map's open questions. |
| `bss-coaching-mediation-1` | The Technical Team's, Management Team's and Business Support Team's journeys use bss:capability/tmlu-commitment-mediation (tech:journey/tmlu-commitment-shortfall, mgmt:journey/mgmt-member-tmlu, bss:journey/unfulfilled-commitment-resolution), while no context-map row in any of the three maps carries conflict coaching to those teams. Graphs versus context maps; would change those journeys' stages (or add rows in both maps). Needs agreement from tech-team-management, mgmt-team-management and bss-team-management. |
| `bss-coaching-mediation-1` | The Product Team graph and context map disagree on the customer side of the link: the context-map row for conflict coaching is with Consensus decisions & escalation, while the Business Support graph relates this capability to pt:subdomain/responsibilities-tmlus and the journey names the TMLU steward. Files: ontologies/product-team/domain-models/context-map.md and ontologies/business-support/knowledge-graph/graph.yaml. Would change who the request operation's callers are, not a stage or an owner; park in the Product Team domain map's open questions. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `bss-coaching-mediation-1` | Who 'the people concerned' are and who must ask; whether one side may be coached without the other. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What the hand-over 'unfulfilled commitments' from TMLU facilitation to Conflict coaching & advice may carry, given that subdomains in Coaching & Advice share only anonymised patterns. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The run and agent names in the plan ('bss-coaching-mediation', 'mediator', 'mediation-suitability-screening') keep the earlier word. The ids are stable by rule; the labels are already 'conflict coaching'. Nothing to change, but generated plans read as if Business Support mediates. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The policy bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record is named for TMLU facilitation but is relied on here for Conflict coaching & advice; the domain map's statement covers all of Business Support. Whether the policy is renamed or a second one written. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | 'Business Support is never a neutral go-between within a team' still has no policy entry of its own; three capability contracts now cite the Decisions from review rows directly. | ontologies/business-support/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | 'Corrective commitments' in the operating model's progression are recorded nowhere else. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | What the TMLU procedures say about an unfulfilled commitment; their content is not in the repository. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | A settlement that changes the commitment: whether the people return to TMLU negotiation (with or without facilitation) before the team records it. | ontologies/product-team/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | Whether a Conflict coach may coach a disagreement inside the Business Support Team itself (journey gap in bss:journey/unfulfilled-commitment-resolution, stage 3); akin to the parked point on Business Support facilitating its own disagreement. | ontologies/management/domain-models/domain-map.md |
| `bss-coaching-mediation-1` | The tool design's realization is not_decided; the sibling capability disagreement-mediation carries a proposed 'manual' from Component sourcing. Second pass to propose. | ontologies/technical/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
