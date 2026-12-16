---
id: pt:catalog/contract/long-absence-cover
status: accepted
steward: pt:role/tmlu-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/long-absence-cover
graph_nodes: [pt:capability/long-absence-cover]
sources:
  - pt:catalog/capability/long-absence-cover
  - pt:catalog/specification/long-absence-cover
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-keeps-its-own-tmlu-records
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - pt:catalog/contract/responsibility-allocation
  - mgmt:catalog/contract/leave-administration
  - mgmt:catalog/invariant/only-management-ends-employment
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 16)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-079)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-097)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-048)
---

# Long-absence cover: capability contract

Promises a Product Team that, when a member is away for a long period, each of that member's responsibilities ends either covered by a colleague who agreed to take it on or brought to the team's own decision, and that the responsibilities are handed back on the member's return. It promises the absent member that the team neither administers the leave nor holds the reason for the absence. It sits in **Responsibilities & TMLUs** (Product Team, Management domain) and is used at stage 3 of `mgmt:journey/long-absence`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| That a member is on long absence | That a member is, or is expected to be, on long absence; the fact only, never the reason | Payroll & benefits, Management Team, at the start of the absence (Management steward survey, Human Resources 16); the Product Team context map carries it ("Responsibilities & TMLUs | The fact of a long absence, and notice of return or non-return (never the reason) | Into the Product Team") | yes; the leave record stays in Payroll & benefits | always |
| The absent member's responsibilities | Which responsibilities the absent member holds | Responsibilities & TMLUs (the team's own allocation; [`responsibility-allocation`](responsibility-allocation.md), output "Who does what") | yes; the team's own record | always |
| The members present and what each already holds | Who is in the team and what each already holds | Responsibilities & TMLUs | yes; the team's own record | always |
| The covering colleague's agreement | Agreement given or not given | The member concerned (no role in the graph stands for a member) | yes; the team's own record | always, before a cover arrangement is recorded |
| That the member has returned | That the member is back from the long absence; the fact only | Payroll & benefits, Management Team, at the return (Human Resources 16) | yes | for the hand-back |
| That the member will not return | That the member does not come back from the long absence; never the reason | Payroll & benefits (leave administration), Management Team, fact only, at the start of a long absence and at the return; Employment & separation only records the non-return, and the row Employment & separation to Responsibilities & TMLUs is not drawn (open register, mgmt-079). A departure itself is told to the team as in steward survey, Management 15 | yes | when the member does not return |
| The team's consensus decision on reallocation | That the team has decided by consensus how the absent member's responsibilities are reallocated | Consensus decisions & escalation (`pt:capability/consensus-decision-making`) | yes | to end the cover when the member does not return |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A cover plan | Which colleague is proposed for which of the absent member's responsibilities; not yet agreed | TMLU steward and the colleagues concerned | yes |
| The cover arrangements | Which colleague covers which responsibility for the absence | Responsibilities & TMLUs; Project management (Work coordinator; graph, "destination of the changed commitments, for its planned work"; context map, "who does what") | yes; held in Responsibilities & TMLUs |
| A responsibility nobody present covers | Which responsibility of the absent member no present member has agreed to take on | Consensus decisions & escalation (context map, "commitments & gaps") | yes (it follows from a named member's absence) |
| *Proposed.* The effect on the product's continuity | Open: what is passed is not recorded | Product succession & continuity (Continuity steward; graph, "destination of the effect on the product's continuity"). No context-map row (open question 6) | Open |
| The hand-back | That the responsibilities are back with the returned member and the cover has ended | Responsibilities & TMLUs; Project management (Work coordinator) | yes |

## Preconditions

1. The team knows that a member is, or is expected to be, on long absence (specification, Background; trigger of `pt:journey/long-absence-cover`). Payroll & benefits tells the team the fact only, at the start of the absence (Management steward survey, Human Resources 16); the sender is `mgmt:operation/leave-administration/record-long-absence`, as `mgmt-human-resources` confirmed (open register 2, Q-048).
2. The absent member's responsibilities are set out in the team's own allocation (scenario "An absent member's responsibility is covered by a colleague who agrees to take it on", Given; made true in Responsibilities & TMLUs, `pt:capability/responsibility-allocation`).
3. To record a cover arrangement: the colleague who would cover has agreed to take the responsibility on (same scenario, When; graph mode reason, a candidate).
4. For the hand-back: the member has returned from the long absence and cover arrangements are recorded ("Responsibilities are handed back when the member returns").
5. To end the cover when the member does not return: the team has decided by consensus how the responsibilities are reallocated ("The cover stands when the member does not return"; steward survey, Management 16).

## Guarantees

1. A responsibility of the absent member is covered by a colleague only once that colleague has agreed to take it on, and the changed commitments are available for replanning the team's work ("An absent member's responsibility is covered by a colleague who agrees to take it on").
2. A proposed cover the colleague has not agreed to does not stand; the cover already agreed for other responsibilities stands ("No cover is arranged without the colleague's agreement").
3. A responsibility that no present member agrees to take on is brought to the team for a collective decision, and the cover plan decides nothing about it ("A responsibility nobody present covers is brought to the team's decision").
4. The absent member's responsibilities are reallocated in the team, and the capability never administers the leave, its pay or its benefits and never holds the reason for the absence ("The team covers the responsibilities and does not administer the leave"; domain map, Decisions from review, "Where does a team member's long absence sit?").
5. On the member's return the responsibilities are handed back to the member and the cover ends ("Responsibilities are handed back when the member returns"). The hand-back sits in this capability, and it is the team's step at the return to work in `mgmt:journey/long-absence` (steward survey, Management 16). How a partial or contested hand-back is agreed is Open (open question 4).
6. It ends nobody's employment, removes nobody from the team and arranges no cover for a product the team cannot run: those are reserved to the Management Team or sit elsewhere in the team (entry, Exceptions; no scenario).
7. It changes no TMLU and copies no content of one ([`team-keeps-its-own-tmlu-records`](../policies/team-keeps-its-own-tmlu-records.md), point 4; no scenario; whether cover leads to a TMLU review is open question 3).
8. When the member does not return, the cover stands until the team reallocates the responsibilities by consensus; no cover ends and no responsibility is reallocated on the non-return alone (scenario "The cover stands when the member does not return"; steward survey, Management 16).

## Error behaviour

`pt.not-ready.responsibilities-not-set-out` exists in the Product Team's [`errors.md`](errors.md); the other nine are new with this contract and are proposed in the run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Cover is asked for and no long absence of the member is known to the team | `pt.not-ready.long-absence-not-known` | No cover plan is proposed and nothing is recorded | Wait until Payroll & benefits tells the team the fact of the absence (Human Resources 16) |
| The absent member's responsibilities are not set out in the team's allocation | `pt.not-ready.responsibilities-not-set-out` (existing) | No cover plan is proposed | Have the responsibilities set out and allocated (Responsibility allocation), then start again |
| A cover arrangement is to be recorded and the colleague who would cover has not agreed | `pt.not-ready.cover-not-agreed` | No cover arrangement is recorded for that responsibility; the others stand (guarantee 2) | Ask the colleague, propose another, or bring the responsibility to the team (guarantee 3) |
| A hand-back is asked for and the member's return is not known, or no cover is recorded | `pt.not-ready.return-from-long-absence-not-known` | The cover stands | Wait until the return is made known to the team |
| *Proposed.* A cover plan or arrangement is looked for and none is recorded for the member | `pt.not-found.cover-plan-not-found` | Nothing is returned | Check whether a long absence is known and cover was proposed |
| The capability is asked to administer the leave, its pay or benefits, or to take in or give the reason for the absence, or a notice of the absence or of the return would have to carry personal leave detail to reach the team | `pt.not-permitted.leave-administered-outside-the-team` | Nothing about the leave is recorded in the team (guarantee 4) | Payroll & benefits (Management Team) administers the leave; the member's leave record stays there |
| *Proposed.* Cover is asked for an absence and no source says whether it is a long absence | `pt.undecided.long-absence-not-defined` | No length is assumed | Stop and raise the open question (open question 2) |
| *Proposed.* The cover would change the covering or the absent member's TMLU, or a TMLU is to follow the cover | `pt.undecided.cover-effect-on-tmlu` | No TMLU is changed (guarantee 7) | Stop and raise the open question (open question 3); TMLU review for the commitments |
| *Proposed.* The hand-back is contested, partial or on changed duties (the member does not take everything back, a colleague keeps a responsibility, a phased return) | `pt.undecided.hand-back-on-return-not-defined` | The cover stands for what is not handed back | Stop and raise the open question (open question 4) |
| The cover is to end because the member does not return and the team has not reached consensus on the reallocation | `pt.declined.consensus-not-reached` (existing) | The cover stands (guarantee 8) | Seek consensus (Consensus decision-making), with facilitation if needed |

A responsibility that nobody present covers is not an error: it is an output (guarantee 3).

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3.
- `pt:catalog/policy/team-keeps-its-own-tmlu-records`: guarantee 7 and the Personal data column.
- `pt:catalog/policy/team-manages-its-own-key-person-dependency`: the output to Product succession & continuity; the effect on continuity is the team's own to manage.
- `mgmt:catalog/invariant/only-management-ends-employment` (Management Team's rule; honoured from the team's side): guarantee 6.
- Product Team and Management domain maps, Decisions from review, "Where does a team member's long absence sit?": precondition 1 and guarantee 4. No catalog rule entry states it.

Guarantees 1 and 2 rest on the specification's scenarios 1 and 2 and conflict 9 (`OUTCOME.md`).

## Related capabilities

Edges to capabilities of `mgmt:journey/long-absence` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/long-absence-cover` | requires | `mgmt:capability/leave-administration` | Precondition 1: the team learns of the long absence from Payroll & benefits (Human Resources 16); the sender is `mgmt:operation/leave-administration/record-long-absence`. Replaces `leave-administration` `precedes` this capability (open register 2, Q-048, consent round 2, confirmed by The Board on 10 December 2026). In the graph |
| `pt:capability/consensus-decision-making` | precedes | `pt:capability/long-absence-cover` | Guarantee 8: on non-return the cover ends only on the team's consensus decision to reallocate (steward survey, Management 16). Only when the member does not return, so not `requires`. Now in the graph |

Not reported: an edge to `bss:capability/responsibility-cover-planning`, `tech:capability/responsibility-cover-planning` or `mgmt:capability/responsibility-deputy-cover` (same stage): each is the same step in another team, used for that team's own member, so they are alternatives and not parallel work on one absence. No edge to `mgmt:capability/well-being-programmes`, `mgmt:capability/benefits-administration` or `mgmt:capability/payroll-processing` (stages 4 and 5): no source orders them against the cover or relates them to it. No edge to the other capabilities of stage 6 (return to work): the hand-back sits here and is the team's step at that stage (steward survey, Management 16; the journey uses this capability at stage 6), but which capability makes the return known to the team is open (open question 1).

## Links

- Capability entry: [`../capabilities/long-absence-cover.md`](../capabilities/long-absence-cover.md)
- Specification: [`../specifications/long-absence-cover.feature`](../specifications/long-absence-cover.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`../policies/team-keeps-its-own-tmlu-records.md`](../policies/team-keeps-its-own-tmlu-records.md); [`../policies/team-manages-its-own-key-person-dependency.md`](../policies/team-manages-its-own-key-person-dependency.md); [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md)
- Decisions: Product Team domain map, Decisions from review: "Where does a team member's long absence sit?"; "What is reserved to the Management Team in an emergency?" (cover when the team cannot run its product).
- The Management side: [leave administration contract](../../../management/knowledge-catalog/contracts/leave-administration.md) (guarantees 4 and 5; open questions 4 and 6).
- Cross-domain contracts it relies on: none exists, and none was written. The Product Team context map now carries the fact of a long absence and notice of return or non-return into Responsibilities & TMLUs from the Management Team; no cross-domain contract is written for it yet. No context-map row carries the effect on continuity to Product succession & continuity. A cross-domain contract for the notice would be owned on the Management side. The changed commitments pass to Project management inside the Management domain.

## Open questions

1. Settled (Management steward survey, Human Resources 16; open register, mgmt-079): Payroll & benefits (leave administration) tells the team the fact only, at the start of a long absence and at the return, and sends the non-return notice; Employment & separation only records the non-return. The context-map row into Responsibilities & TMLUs is now in the Product Team context map (Management Team table); the code `pt.undecided.absence-notice-route` is no longer used here and is retired in the Product Team's errors.md (notes file).
2. What counts as a long absence.
3. Whether a cover arrangement changes the covering member's TMLU or the absent member's, and whether the TMLU review of `pt:journey/long-absence-cover`, stage 5, is a condition of the hand-back.
4. Settled in part: the hand-back on return sits here (steward survey, Management 16). Still open: how it is agreed, and what happens when it is partial, contested or on changed duties.
5. How a cover arrangement is agreed beyond the colleague's own agreement: whether the team's consensus is needed for each arrangement or only for what nobody takes.
6. What passes to Product succession & continuity, whether it names the absent member, and over which link.
7. What an AI agent may read to propose a cover plan (the team's allocation, TMLUs, the fact of the absence).
8. Settled for the team's side: on non-return the cover stands until the team reallocates by consensus (guarantee 8; steward survey, Management 16). The employment side stays with the Management Team: Employment & separation records the non-return (Human Resources 16); Payroll & benefits sends the non-return notice (mgmt-079).
9. Guarantees 6 and 7 have no scenario in the specification.
10. Leave and privacy law: none is stated. US federal law first, then the state where the person works, which is not listed; Canada differs by province. The RAG holds no source on what an employer may tell a team about a member's absence or on a member's rights on return.
