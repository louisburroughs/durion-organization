---
id: pt:catalog/contract/tmlu-review
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/tmlu-review
graph_nodes: [pt:capability/tmlu-review]
sources:
  - pt:catalog/capability/tmlu-review
  - pt:catalog/specification/tmlu-review
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/tmlu-record-keeping
  - pt:catalog/contract/tmlu-negotiation
  - pt:catalog/contract/member-removal-from-team
  - bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record
  - bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-073)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-118)
---

# TMLU review: capability contract

Promises a member and the team that the member's TMLU is reviewed by people against what was committed and the responsibilities the member now holds, that the review ends with a result (confirmed, or a revision needed), that evidence gathered is never that result, and that the review by itself changes no TMLU, removes nobody and tells nothing of its content outside the team's own TMLU records. It sits in **Responsibilities & TMLUs** (Product Team, Management domain). `pt:journey/member-removal` uses it at stage 1, where a concern about a member is looked at against the member's commitments. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The member's current TMLU | What the member and the team last agreed as the member's commitments | Responsibilities & TMLUs (the team's own TMLU records; `pt:capability/tmlu-record-keeping`) | yes; never leaves the team's own TMLU records | always |
| The occasion for the review | That a scheduled review falls due, that a member or the team asks for one, or that the member's responsibilities have changed (`pt:journey/tmlu-review`, trigger) | Responsibilities & TMLUs (TMLU steward). The interval of a scheduled review is Open (open question 2) | yes: it is about a named member | always |
| That a member's leaving has been raised | That members have raised that the member should leave the team, recorded before the review; never the reasons | Membership & hiring (`pt:capability/member-removal-from-team`, output "The raised removal, recorded"; steward survey, Management 12), same domain | yes | when the review is held for a removal |
| The responsibilities the member now holds | Which responsibilities the member has agreed to take | Responsibilities & TMLUs (`pt:capability/responsibility-allocation`) | yes; the team's own record | when responsibilities have changed |
| *Proposed.* Evidence of delivered work against the commitments | What has been delivered, set against the member's commitments | Project management (context map, "who does what"; `pt:journey/tmlu-review`, stage 1, Progress tracking), same domain | yes | Open: no source says a review cannot be held without it |
| *Proposed.* A comparison prepared with the help of AI | Commitments compared with delivered work, for the people who review | Open: what an AI agent may read is not decided (open question 6). Never for a review held on a raised removal (steward survey, Management 12) | yes | Open; never on a removal |
| *Proposed.* The review conversation | That the member and the team have held the review, and what they found | The member concerned and the members who take part. Who takes part is Open (open question 2) | yes; held in the team's own TMLU records | always, for a result |
| The team's request for facilitation | That the team asks Business Support to facilitate a review | The team (TMLU steward) | no content of a TMLU; that a named member's review is open is personal data | when the team wants it |
| The member's request for coaching | That the member concerned asks for individual coaching; the team or its TMLU steward may only suggest it (Business Support steward survey, Coaching & Advice 3) | The member concerned | no content of a TMLU; personal data | when the member wants it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That resolution was tried | That a review was held, or skipped with a recorded reason because the member has no TMLU, or that an open review closed as overtaken by a raised removal; never what was said | Membership & hiring (`pt:capability/member-removal-from-team`, precondition 3); Consensus decisions & escalation (`pt:capability/deadlock-escalation`) before an unfulfilled commitment is escalated (steward survey, Management 10 and 12) | yes |
| The result of the review | That the member's TMLU is confirmed, or that a revision is needed, with what the people in the review found | Responsibilities & TMLUs only (the team's own TMLU records; TMLU steward). Whether it is part of the TMLU record is Open (open question 7) | yes; never leaves the team's own records |
| That a revision is needed | A fact about the review, for the revising of the commitments | Responsibilities & TMLUs (TMLU negotiation), then Consensus decisions & escalation for the team's consensus and the member's agreement as a party (context map, "commitments & gaps"; `pt:journey/tmlu-review`, stage 4; steward survey, Management 8) | yes |
| A fact about the review | That the member's TMLU has been reviewed and which result it had; never the content of the TMLU or what was said | *Proposed:* Roles of the team that need it (Membership coordinator, Consensus facilitator, Work coordinator) | yes |
| The request for facilitation of a review | That the team asks for facilitation of a TMLU review | TMLU facilitation, Business Support Team (both context maps, "TMLU negotiation & reviews") | Open: what the facilitator is told about the member |
| The request for coaching | That the member concerned asks for individual coaching; never asked by the team for the member (Business Support steward survey, Coaching & Advice 3) | Team & individual coaching, Business Support Team (both context maps, "coaching") | Open |

## Preconditions

1. The person is a member of the Product Team and has a current TMLU in the team's own TMLU records (specification, Background; made true by `pt:capability/tmlu-record-keeping`, its contract's guarantee 1).
2. There is an occasion for the review: a scheduled review falls due, a member or the team asks, the member's responsibilities have changed, or a concern about the member has been raised ("A review confirms a TMLU that still matches"; "A review after a change of responsibilities finds that the TMLU is to be revised"; "A review held when a member's leaving is raised removes nobody").
3. *Proposed.* For a result: the review conversation has been held between people ("Evidence that has been gathered is not a review"; graph mode reason, a candidate). Who takes part is Open (open question 2).

## Guarantees

1. A review ends with a result reached by the people in the review: the TMLU is confirmed, or a revision is needed ("A review confirms a TMLU that still matches"; "A review after a change of responsibilities finds that the TMLU is to be revised").
2. *Proposed.* Evidence gathered, by an AI agent or from progress tracking, is not a review and gives no result ("Evidence that has been gathered is not a review").
3. The review by itself makes nothing the member's TMLU: the current TMLU stands until an agreed TMLU replaces it in TMLU record keeping (first three scenarios; `pt:catalog/contract/tmlu-record-keeping`, guarantee 1).
4. Only a fact about the review leaves Responsibilities & TMLUs: that it was held and which result it had, never the content of the TMLU or what was said ("What is said in a review stays in the team's own records"; `pt:catalog/policy/team-keeps-its-own-tmlu-records`, point 4, *Proposed* there).
5. A review removes nobody from the team and ends nobody's employment: its result is about the TMLU only ("A review held when a member's leaving is raised removes nobody"; `pt:catalog/contract/member-removal-from-team`, guarantees 1 and 2; `mgmt:catalog/invariant/only-management-ends-employment`).
6. Where Business Support's TMLU facilitator supports a review, Business Support holds no TMLU record and no record of the review, and the review is still the member's and the team's (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`). No scenario.
7. The review changes no allocation of responsibilities, no bonus structure and no pay (capability entry; those sit in Responsibility allocation, Profit participation allocation and the Management Team). No scenario.
8. A review, or a direct renegotiation, is the team's own step that must come before it decides a removal or escalates an unfulfilled commitment; Business Support's coaching stays offered and is never a condition ("A review is held before a removal is decided or a commitment escalated"; steward survey, Management 10).
9. When a removal is raised, it is recorded first and is the occasion of the review; a member with no TMLU skips the review with a recorded reason; a review already open closes as overtaken; no AI agent prepares the comparison on this occasion ("A review on a raised removal"; the member removal specification, "A member with no TMLU skips the review with a recorded reason"; steward survey, Management 12).
10. A revision the review finds needed follows the route of a first TMLU: negotiated by the member and the team, agreed by the team's consensus and by the member as a party (the member does not count when the team consents on its side), then recorded; a member who disagrees follows the consensus-failure route (steward survey, Management 8). A renegotiation after a held TMLU review needs the consensus of the member and the team, as the first TMLU does, and is recorded in Responsibilities & TMLUs; if they cannot agree the route is facilitation by a Coaching & Advice member who steps outside the debate (K-01), then, if consensus still fails, the Management Team, whose decision settles the team's position only and never stands in for the member's own agreement to a TMLU (K-05, The Board, 10 December 2026), then back to the team (open register, bss-118).
11. Individual coaching is asked for only by the member concerned; the team and its TMLU steward may suggest it but never ask for it on the member's behalf (Business Support steward survey, Coaching & Advice 3). No scenario.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A review is asked for a person who is not a member of the team | `pt.not-found.tmlu-review-person-not-a-team-member` | No review is opened (precondition 1) | Check which person and which team are meant |
| A review is asked for and the team keeps no TMLU record for that member | `pt.not-found.tmlu-record-not-found` (exists) | No review is opened | A member with no agreed TMLU has none to review: the first TMLU is negotiated and recorded first. On a raised removal, the review is skipped with a recorded reason instead (guarantee 9) |
| A review, or its result, is looked for and none is recorded for the member | `pt.not-found.tmlu-review-not-found` | Nothing changes | Check whether a review has been opened |
| *Proposed.* Gathered evidence is to stand, or to be recorded or read, as the result of a review, and no review conversation has been held between people | `pt.not-ready.tmlu-review-not-held` | There is no result; the current TMLU stands (guarantee 2) | Hold the review conversation |
| *Proposed.* A scheduled review is to be found due and no review interval is recorded | `pt.undecided.tmlu-review-interval-not-set` | Open; no review is opened as a scheduled one | Stop and raise the open question (open question 2). A review that is asked for, or follows a change of responsibilities, does not depend on it |
| The content of the TMLU or of the review is asked for outside the team's own TMLU records | `pt.not-permitted.tmlu-content-stays-in-team` (exists) | Nothing of the content is given (guarantee 4) | Ask for a fact about the review only |
| *Proposed.* A member's TMLU is to be read by an AI agent to prepare a comparison, or by another member, and no rule says who may see it | `pt.undecided.tmlu-record-access-within-the-team` (exists) | Open; nothing is read | Stop and raise the open question (open question 6) |
| The review is to revise the TMLU itself, or its result is to be recorded as the member's TMLU without the team's consensus | `pt.not-ready.no-consensus-decision-to-record` (exists) | The current TMLU stands (guarantee 3) | Take the revision through TMLU negotiation and the team's consensus and the member's agreement as a party (guarantee 10; steward survey, Management 8; P-27) |
| *Proposed.* It matters who takes part in a review, who may ask for one or how its result is reached | `pt.undecided.tmlu-review-conduct-not-defined` | Open; a recorded result stands as recorded | Stop and raise the open question (open question 2); the members may ask for conflict coaching and advice |
| An AI agent is to prepare the comparison for a review held on a raised removal | `pt.declined.outside-tmlu-review` | Nothing is prepared by an AI agent (guarantee 9) | The people in the review compare the commitments themselves (steward survey, Management 12) |
| *Proposed.* It matters what the TMLU procedures require of a review | `pt.undecided.tmlu-procedures-undefined` (exists) | Open | Stop and raise the open question (open question 2) |
| The review is asked to remove a member, to end or settle employment, or to change the allocation of responsibilities, the bonus structure or pay | `pt.declined.outside-tmlu-review` | None of these changes (guarantees 5 and 7) | Member removal from team and the team's consensus for a removal; the Management Team for employment; Responsibility allocation for responsibilities |
| A member has a personal stake in another member's review | — | The member declares it and stands aside (steward survey, Management other 18) | See Conflict of interest handling |

The earlier rows for `pt.undecided.tmlu-revision-route-not-defined` (steward survey, Management 8), `pt.undecided.resolution-before-removal` (Management 10) and `pt.undecided.personal-stake-in-decision` (Management other 18; the reviewed member is a party to their own TMLU, who agrees or declines as a party and does not count when the team consents on its side (P-27), Management 8) were removed on 7 December 2026.

Facilitation or coaching that is not asked for, or not available, is not an error: the review is the member's and the team's.

## Rules enforced

- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 4, the Personal data columns and the content error row.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 5.
- `pt:catalog/invariant/consensus-not-voting`: guarantee 5 (a removal is the team's consensus decision, never a review's result) and the agreement of a revision where it is a collective decision (open question 3).
- `bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`: guarantee 6.
- The TMLU procedures sit in Governance (Management domain map, Decisions from review); not in a catalog. They would show as the review interval, who takes part and how a result is reached; Open until they are.

Guarantees 1 and 2 and precondition 3 rest on the graph's mode reason, which is a candidate.

## Related capabilities

Edges to capabilities of `pt:journey/member-removal` only; all in the graph. The graph also holds `pt:capability/tmlu-review` precedes `bss:capability/individual-management-coaching`, outside this journey; its reason is open.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/member-removal-from-team` | requires | `pt:capability/tmlu-review` | Guarantee 8: a review, or a direct renegotiation, is a condition before a removal is decided (steward survey, Management 10). Replaces the graph's `precedes` edge; now in the graph |
| `pt:capability/member-removal-from-team` | triggers | `pt:capability/tmlu-review` | Guarantee 9: the recorded raising of a removal is the occasion of the review (steward survey, Management 12). Now in the graph |
| `pt:capability/tmlu-review` | precedes | `pt:capability/deadlock-escalation` | For an unfulfilled commitment only, not `requires` (guarantee 8; open register, pt-073). The edge is not drawn the other way round |
| `pt:capability/tmlu-review` | parallel_with | `bss:capability/team-coaching` | Same stage: "with coaching and advice where asked"; both context maps, "coaching". Neither produces a precondition of the other |
| `pt:capability/tmlu-review` | precedes | `bss:capability/disagreement-mediation` | Review before mediation for a disputed commitment; the edge to the folded TMLU commitment mediation moved here (Business Support steward survey, Coaching & Advice 8). Order only. The `parallel_with` edge for the same pair was removed as a duplicate (Decided by The Board, 13 December 2026 (contract-table review, G2-290)) |

No edge to `pt:capability/consensus-decision-making` or `pt:capability/conflict-of-interest-handling` (stage 2) beyond the order of the stages: a review's result is not an input of the removal decision in any source. No edge to `pt:capability/responsibility-allocation` (stage 4): in this journey it follows the removal, not the review.

## Links

- Capability entry: [`../capabilities/tmlu-review.md`](../capabilities/tmlu-review.md)
- Specification: [`../specifications/tmlu-review.feature`](../specifications/tmlu-review.feature)
- Rules: [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md), [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md), [`tmlu-facilitation-holds-no-tmlu-record`](../../../business-support/knowledge-catalog/policies/tmlu-facilitation-holds-no-tmlu-record.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Management domain map, Decisions from review, "Who owns the TMLU procedures?"; Business Support domain map, Decisions from review, "Who keeps TMLU records?" and "Does Business Support act as a neutral go-between (a mediator) inside a team?"; Product Team domain map, delegated column, "Remove a member from the team (not the company)".
- Capability contracts it follows or hands to: [`tmlu-record-keeping.md`](tmlu-record-keeping.md), [`tmlu-negotiation.md`](tmlu-negotiation.md), [`member-removal-from-team.md`](member-removal-from-team.md).
- Cross-domain contracts it relies on: [`tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews`](../../../business-support/knowledge-catalog/contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md) (Business Support Team) realizes the row "TMLU negotiation & reviews" for negotiation only; the reviews "cross the same link and are outside this slice" (its open question 4). The row "coaching" (Responsibilities & TMLUs and Team & individual coaching) has no cross-domain contract; the service exposed is Business Support's, so both are that team's to write. The links to Membership & hiring, Project management and Consensus decisions & escalation are inside the Product Team's Management domain, which may share a model.

## Open questions

1. Settled; no longer open: a review or a direct renegotiation is a condition before a removal or the escalation of an unfulfilled commitment; on a removal it comes after the removal is raised and recorded (guarantees 8 and 9; steward survey, Management 10 and 12).
2. What the TMLU procedures (Governance) require: the interval of a scheduled review, who takes part, who may ask for one, how a result is reached. No catalog entry holds them and no context-map row brings them to the team.
3. Settled; no longer open: a revision is negotiated, agreed by the team's consensus and by the member as a party, and then recorded (guarantee 10; steward survey, Management 8). Still open: three journeys that use the review have no agreement stage (listed for the graph).
4. What follows when the review shows commitments not met. Settled in part: a member who disagrees with a revision follows the consensus-failure route (guarantee 10), and an unfulfilled commitment may be escalated only after a review or direct renegotiation (guarantee 8).
5. Settled; no longer open: the reviewed member is a party to their own TMLU, who agrees or declines as a party and does not count when the team consents on its side (P-27; Management 8), and a member with a personal stake in another member's review declares it and stands aside (Management other 18).
6. What an AI agent may read to prepare a comparison, and who in the team may see the content of a member's TMLU (`pt:catalog/contract/tmlu-record-keeping`, open question 3).
7. Where the result of a review is kept and for how long.
8. What, if anything, a review passes to Profit share and bonus allocation (`pt:journey/tmlu-review`, "Leads to"). No output is written for it.
9. What the TMLU facilitator or a coach is told about the member, and what crosses back.
10. Guarantees 6 and 7 have no scenario.
11. No legal point is stated. Law on a review of a member's commitments as an employment or performance record (US federal and the states involved, which are not listed; Canada by province) has no source in the RAG.
