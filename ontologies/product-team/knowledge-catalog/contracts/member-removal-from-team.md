---
id: pt:catalog/contract/member-removal-from-team
status: accepted
steward: pt:role/membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/member-removal-from-team
graph_nodes: [pt:capability/member-removal-from-team]
sources:
  - pt:catalog/capability/member-removal-from-team
  - pt:catalog/specification/member-removal-from-team
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/contract/consensus-decision-making
  - mgmt:catalog/contract/termination-decision
  - mgmt:catalog/contract/offboarding
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-099)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 7)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (points 2 and 16)
---

# Member removal from team: capability contract

Promises the team that a member leaves it only by the team's own consensus decision; and promises the member concerned and the Management Team that a removal changes membership only and ends nobody's employment. It sits in **Membership & hiring** (Product Team, Management domain). `mgmt:journey/termination` uses it at stage 1; `pt:journey/member-removal` at stages 2 and 5. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a removal is raised | That members have raised that a member should leave the team; never the reasons | The team's members, through the Membership coordinator | yes; *Proposed:* held in the team's own records, Membership & hiring (*Proposed*) | always |
| That resolution was attempted | That a TMLU review or a direct renegotiation was held after the removal was raised, or that the review was skipped with a recorded reason because the member has no TMLU (steward survey, Management 10 and 12). Business Support's coaching stays offered and is never a condition | Responsibilities & TMLUs (TMLU review, TMLU negotiation) | yes | always, before the removal is decided |
| The team's decision | That the team has reached consensus that the member leaves the team, or has not | Consensus decisions & escalation (`pt:capability/consensus-decision-making`) | yes | when the removal is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The removal | That the person is no longer a member of the team, and from when | Membership & hiring (Membership coordinator) | yes |
| That the person is no longer a member | The same fact, for reallocation of the responsibilities the person held | Responsibilities & TMLUs (TMLU steward; `pt:journey/member-removal`, stage 4), same domain | yes |
| The raised removal, recorded | That a removal of the member has been raised, recorded before any review (steward survey, Management 12) | Responsibilities & TMLUs (TMLU review, as the occasion of the review); the team's own records | yes |
| *Proposed.* An employment question following the removal | Open: what, if anything, the team passes to Employment & separation. No context-map row carries it (open questions 1 and 4) | Employment & separation, Management Team (graph relation) | yes |

## Preconditions

1. The person is a member of the Product Team (specification, Background).
2. For recording a removal: the team has reached consensus that the member leaves the team ("The team removes a member by consensus"; made true by `pt:capability/consensus-decision-making`, guarantee 1 of its contract).
3. For deciding a removal: the removal has been raised and recorded first, and a TMLU review or a direct renegotiation has then been held, or the review was skipped with a recorded reason because the member has no TMLU ("A removal is raised and recorded before it is reviewed"; "A removal is not decided before resolution has been tried"; made true by `pt:capability/tmlu-review` or `pt:capability/tmlu-negotiation`; steward survey, Management 10 and 12). Business Support's coaching is not a condition.

## Guarantees

1. A person stops being a member of the team by removal only when the team has reached consensus on it; without consensus the person remains a member, and no vote or tie-breaker removes anyone ("The team removes a member by consensus"; "Without consensus nobody is removed"; `pt:catalog/invariant/consensus-not-voting`).
2. A removal ends no employment: the person remains an employee, the removal is not a termination decision, it is not passed on as a resignation and no offboarding starts on it alone ("A removal ends no employment"; `mgmt:catalog/invariant/only-management-ends-employment`; `mgmt:catalog/contract/termination-decision`, guarantee 2; `mgmt:catalog/contract/offboarding`, guarantee 4).
3. Once a removal is recorded, Responsibilities & TMLUs learns that the person is no longer a member, so that the responsibilities the person held are reallocated ("The removed member's responsibilities are passed on to be reallocated"; `pt:journey/member-removal`, stage 4 and outcome).
4. *Proposed:* No AI agent raises, decides or records a removal, and no AI agent prepares the TMLU comparison for a removal's review (graph mode, a candidate; steward survey, Management 12; scenario "A removal is raised and recorded before it is reviewed" for the comparison).
5. A removal is raised and recorded before it is reviewed, and it is not decided before a TMLU review or a direct renegotiation has been held, or the review skipped with a recorded reason for a member with no TMLU; Business Support's coaching stays offered and is never a condition ("A removal is raised and recorded before it is reviewed"; "A removal is not decided before resolution has been tried"; steward survey, Management 10 and 12).
6. Nothing of the removed member's TMLU passes on with the removal (`pt:catalog/policy/team-keeps-its-own-tmlu-records`). No scenario.

## Error behaviour

Codes marked (exists) are in the team's [`errors.md`](errors.md); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A removal is raised or recorded for a person who is not a member of the team | `pt.not-found.removal-person-not-a-team-member` | Nothing is recorded | Check which person and which team are meant |
| A removal is to be recorded and the team has not reached consensus on it | `pt.not-ready.removal-not-decided-by-consensus` | The person remains a member (guarantee 1) | Take the matter to the team's consensus decision (Consensus decision-making) |
| *Proposed.* A removal is looked for and none is recorded | `pt.not-found.removal-not-found` | Nothing changes | Check whether the team has decided |
| The removal is asked to end, or to settle, the person's employment | `pt.not-permitted.removal-does-not-end-employment` | No employment is ended; the person remains an employee (guarantee 2) | The Management Team (Employment & separation) for any employment question |
| The removal is offered to be passed on as a resignation | `pt.not-permitted.team-removal-not-a-resignation` (exists) | Nothing is passed on | Member removal from team for the removal; the Management Team for any employment question |
| A removal is to be decided and no TMLU review or direct renegotiation has been held, nor the review skipped with a recorded reason | `pt.not-ready.tmlu-review-not-held` (exists) | Nothing is decided; the person remains a member (guarantee 5) | Hold the TMLU review or renegotiate directly; for a member with no TMLU, record the reason the review is skipped (steward survey, Management 10 and 12) |
| The member whose removal is decided is to take part in deciding it | `pt.not-permitted.member-with-stake-stands-aside` (exists) | The member stands aside and is heard first; the decision is reached without that member | Seek consensus among the other members (steward survey, Management other 18; open register, pt-099; Conflict of interest handling) |
| *Proposed.* An employment question following the removal is to pass to Employment & separation, or it is asked whether the removal leads to termination or to redeployment | `pt.undecided.removal-referral-not-agreed` | Open; no fact about the person leaves the team on an unrecorded link | Stop and raise the open question (open questions 1 and 4) |
| *Proposed.* Something is to be done with the removed member's TMLU record | `pt.undecided.tmlu-record-on-member-leaving` (new with `pt:catalog/contract/tmlu-record-keeping`) | Open; the record stays in the team | Stop and raise the open question (open question 6) |

The earlier row for `pt.undecided.resolution-before-removal` was removed by the steward survey decision Management 10 (7 December 2026). The rows for `pt.undecided.personal-stake-in-decision` (settled by Management other 18 and open register pt-099) and `pt.undecided.persistent-deadlock-criteria` were removed on 10 December 2026 (second-register confirmation 16): when the team cannot reach consensus on a removal, the person remains a member (`pt.not-ready.removal-not-decided-by-consensus`), and the matter follows the consensus-failure route, consensus facilitation first and then, once facilitation has failed, the Consensus facilitator sends the matter to the Management Team at any member's request, whose decision binds the team (Strategy & Governance 7; E-0 to E-3; K-03).

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2 and guarantee 1.
- `mgmt:catalog/invariant/only-management-ends-employment`: guarantee 2 and the error `pt.not-permitted.removal-does-not-end-employment`.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 6.
- The delegation "remove a member from the team (not the company)" is in the domain map's delegated column; no policy entry states it (open question 7).

## Related capabilities

Edges to capabilities of `mgmt:journey/termination` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/member-removal-from-team` | precedes | `mgmt:capability/termination-decision` | `mgmt:journey/termination`: a team's removal of a member is one of the cases that "raises termination" (trigger; stage 1 before stage 4). Mere order: the termination decision does not rest on a removal and never treats one as a decision (its contract, guarantee 2), and whether a removal leads there at all is not decided (stage 1 gap). *Proposed*; no context-map row |

Added by the steward survey decisions Management 10 and 12 (7 December 2026), for `pt:journey/member-removal`, and in the graph: `pt:capability/member-removal-from-team` requires `pt:capability/tmlu-review` (precondition 3), replacing `tmlu-review precedes member-removal-from-team`, and triggers it (the removal's raising).

No edge to `mgmt:capability/corrective-outcome-decisions` or `mgmt:capability/team-failure-determination` (same stage): each is another way a case is referred, and no source links them to a removal. No edge to `mgmt:capability/tmlu-procedure-stewardship` (stage 2): the passing of the original is not covered by any capability.

## Links

- Capability entry: [`../capabilities/member-removal-from-team.md`](../capabilities/member-removal-from-team.md)
- Specification: [`../specifications/member-removal-from-team.feature`](../specifications/member-removal-from-team.feature)
- Rules: [`consensus-not-voting`](../invariants/consensus-not-voting.md); [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md); [`team-keeps-its-own-tmlu-records`](../policies/team-keeps-its-own-tmlu-records.md)
- Decisions: Product Team domain map, "What the team decides, and what is reserved" ("Remove a member from the team (not the company)"; "Terminate employment" reserved). Management domain map, Decisions from review, "Who owns employment termination?".
- Capability contracts it meets: [`consensus-decision-making.md`](consensus-decision-making.md); [`member-departure-handling.md`](member-departure-handling.md); Management Team, [`termination-decision.md`](../../../management/knowledge-catalog/contracts/termination-decision.md) and [`offboarding.md`](../../../management/knowledge-catalog/contracts/offboarding.md).
- Cross-domain contracts it relies on: none exists and none was written: no context-map row carries a removal to the Management Team (open question 1).

## Open questions

1. No context-map row carries a removal, or an employment question that follows one, from Membership & hiring to Employment & separation.
2. Settled; no longer open: a TMLU review or direct renegotiation is a condition before a removal is decided, and the removal is raised and recorded first (precondition 3; steward survey, Management 10 and 12).
3. Whether the member concerned takes part in the consensus (`pt:journey/member-removal`, stage 2, gap). Settled: what the conflict-of-interest rule requires (a member with a personal stake declares it and stands aside; steward survey, Management other 18). Settled (open register, pt-099): the member whose removal is decided declares the stake, stands aside and is heard first.
4. Whether a removal leads to termination or to redeployment (`mgmt:journey/termination`, stage 1, gap), what the team passes on, and how a removed member finds another team.
5. Settled (Management decisions steward survey, Strategy & Governance 7): when the team cannot reach consensus on a removal, consensus facilitation comes first, then the Consensus facilitator sends the matter to the Management Team at any member's request, and its decision binds the team (E-0 to E-3; K-03); the person remains a member meanwhile (guarantee 1).
6. What becomes of the removed member's TMLU record. Settled for the original: Governance receives it only when a termination case starts, from the member's team, and the person covering the governance role stores it (second-register confirmation 2; `pt:catalog/contract/tmlu-record-keeping`).
7. Whether a policy entry should state the delegation.
8. The TMLU guarantee, and the first clause of guarantee 4, have no scenario.
9. Law bearing on a team's removal of a member: none is stated (US federal and the states involved, not listed; Canada by province). The RAG holds no source.
