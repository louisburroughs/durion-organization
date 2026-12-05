---
id: tech:domain-model/review/member-advancement
status: draft
owner: Management Team (Governance)
version: 0.1.0
---

# Review notes: Advancing a member within the Technical Team

Written by `scripts/journey.py apply` from the notes of the agents that took the journey `tech:journey/member-advancement` through phases 5 to 8 of the [how-to](../../../../guidelines/product-ontology/08-how-to-build.md). Everything here is an agent's report or Proposal, not a decision. Runs: `tech-team-management-1`.

## For the steward

Only points whose answer would change a journey's stages, a capability's owner or a specification's outcome.

| From | Question | Would change |
| --- | --- | --- |
| `tech-team-management-1` | After an advancement, where is the member's revised TMLU negotiated, agreed by the team and recorded? Stage 5 of tech:journey/member-advancement uses Responsibility allocation and TMLU review only, while tech:journey/tmlu-review-cycle follows a review with TMLU negotiation, Consensus decision-making and TMLU record keeping, and the advancement journey does not lead to the cycle. | The stages of tech:journey/member-advancement (add TMLU negotiation, the team's agreement and TMLU record keeping to stage 5, or a 'Leads to' the review cycle), and the receiver of this contract's output 'That a revision is needed'. |
| `tech-team-management-1` | May a TMLU review itself revise a TMLU (graph description 'revising it when responsibilities change'; long-absence-cover stage 4 has review and record keeping with no negotiation or team agreement), or does every revision go through TMLU negotiation and the team's agreement before it is recorded (TMLU record keeping contract, guarantee 2)? | The specification's outcome (a third result 'revised' and a scenario for it, replacing tech.undecided.tmlu-revision-route-not-defined), and the stages of long-absence-cover and member-advancement. |
| `tech-team-management-1` | Who decides an advancement (the team by consensus, or the Management Team)? Already asked by tech-talent-development for Advancement and transfer reporting; it also fixes when the stage 5 review may start. | The stage 2 capability and its owner in tech:journey/member-advancement; precondition 2 of the TMLU review contract. |

## Hand-overs with no context-map row

| From | From | To | What |
| --- | --- | --- | --- |
| `tech-team-management-1` | tech:subdomain/advancement-transfer-pathways (Talent Development domain) | tech:subdomain/responsibilities-tmlus (Team Management domain) | That a member's advancement has been recognised, so that the member's responsibilities and TMLU are updated (member-advancement stage 5) |
| `tech-team-management-1` | bss:subdomain/tmlu-facilitation | tech:subdomain/responsibilities-tmlus | Facilitation of the Technical Team's TMLU reviews (quarterly TMLU review facilitation); the Business Support map's row 'TMLU negotiation & reviews' is with Product Teams only |
| `tech-team-management-1` | mgmt:subdomain/governance | tech:subdomain/responsibilities-tmlus | The TMLU procedures, including the review interval |
| `tech-team-management-1` | mgmt:subdomain/talent-retention | tech:subdomain/responsibilities-tmlus | The pay and reward decision after an advancement, if the TMLU review depends on it (stage 4 before stage 5); whether it does is open |

## Evidence still needed

| From | Point | Jurisdiction | Kind of source |
| --- | --- | --- | --- |
| `tech-team-management-1` | Whether a record of a TMLU review (a record of a member's performance against commitments) is an employment or personnel record with retention and employee-access rules, and how long it must be kept. | US federal and each state involved (states not listed); Canada federal and each province | Regulator guidance on personnel-record retention and access (for example EEOC recordkeeping guidance for the US); none is in the RAG |
| `tech-team-management-1` | Whether a change of responsibilities and commitments after an advancement bears on the employment agreement or on wage-and-hour classification, given that the TMLU 'supplements employment agreements' (operating model, evidence only). | US federal and each state involved (states not listed); Canada by province | Labour regulator guidance; employment counsel's advice through Business Support legal services |

## Access review of earlier tool designs (Proposals)

None reported.

## Cross-team conflicts

| From | Conflict |
| --- | --- |
| `tech-team-management-1` | The Technical graph describes tech:capability/tmlu-review as 'revising it when responsibilities change', while the draft TMLU record keeping contract (guarantee 2) records only a TMLU the team has agreed and tech:journey/tmlu-review-cycle puts the revision in TMLU negotiation; tech:journey/long-absence-cover stage 4 and tech:journey/member-advancement stage 5 revise with no negotiation or agreement stage. Inside the Technical Team; reported, not resolved. |
| `tech-team-management-1` | The three teams' TMLU review capabilities are described differently: Business Support's own (bss:capability/tmlu-review) is 'reviewing ... periodically and renegotiating those that no longer fit' with a mode reason that lets AI 'schedule reviews and flag commitments'; the Product Team's lets AI 'compare commitments with delivered work'; the Technical Team's says AI 'can only gather evidence of what was agreed'. All are candidates under 'the same TMLU framework applies to every team'; whether the difference is intended is not recorded. It changes no stage or owner; park in ontologies/management/domain-models/domain-map.md (TMLU procedures). |
| `tech-team-management-1` | Business Support's context-map row 'TMLU facilitation / TMLU negotiation & reviews / Two-way' and its cross-domain contract are with Product Teams only, while tech:journey/tmlu-review-cycle and bss:journey/quarterly-tmlu-review use Business Support's review facilitation with the Technical Team's TMLU review. Needs agreement from bss-coaching-advice; it changes no stage of the advancement journey. |

## Found while applying the notes

Nothing.

## Parked

| From | Point | Park in |
| --- | --- | --- |
| `tech-team-management-1` | Who takes part in a review conversation, who may ask for a review, how a result is reached and what follows when the member disagrees: for the TMLU procedures, which are not in a catalog. | ontologies/management/domain-models/domain-map.md (Governance owns the TMLU procedures) |
| `tech-team-management-1` | The review interval is not stated; 'quarterly' is the operating model's proposal and the name of Business Support's facilitation capability, not a recorded decision. | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Whether the TMLU review waits for the Management Team's pay and reward decision (stage 4 before stage 5). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | What an AI agent may read to gather evidence for a review, and who in the team may see the content of a member's TMLU (same question as TMLU record keeping, open question 3). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | When a review that shows commitments not met becomes a shortfall (tech:journey/tmlu-commitment-shortfall starts with this capability). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | How the new development plan (stage 6) and the revised TMLU relate; same question as for a first TMLU. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Where the result of a review is recorded and for how long: whether it is part of the TMLU record and follows the same retention schedule and legal holds. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Guarantees 5 and 6 of the TMLU review contract have no scenario. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The contract reuses five existing codes (tech.not-ready.person-not-a-team-member, tech.not-found.tmlu-record-not-found, tech.not-permitted.tmlu-content-stays-in-the-team, tech.undecided.tmlu-record-access-within-the-team, tech.undecided.advancement-decision-not-defined); their 'Raised by' cells in the Technical Team's errors.md should add tech:catalog/contract/tmlu-review. | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | The graph node tech:capability/tmlu-review has no 'sources' yet; the other written capabilities carry their catalog entry and contract ids there. The comment '# Capabilities of Project management' in the graph sits between the props and sources of responsibility-cover-planning (cosmetic). | ontologies/technical/domain-models/domain-map.md |
| `tech-team-management-1` | Whether 'the team keeps its own TMLU records' gets a Technical Team catalog entry or one entry for every team in the Management catalog (already parked by TMLU negotiation). | ontologies/management/domain-models/domain-map.md |
| `tech-team-management-1` | Role question: who holds the TMLU steward role. | ontologies/management/domain-models/domain-map.md |

## Checks at the last apply

- `validate_graphs`: passed
- `generate_agents --check`: passed
- `generate_capability_maps --check`: passed
- `validate_catalog`: FAILED
- `generate_catalog_index --check`: passed
- `validate_tools`: FAILED
- `generate_tools --check`: passed
