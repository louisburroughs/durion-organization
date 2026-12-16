---
id: bss:catalog/contract/member-selection
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/member-selection
graph_nodes: [bss:capability/member-selection]
sources:
  - bss:catalog/capability/member-selection
  - bss:catalog/specification/member-selection
  - bss:catalog/contract/hiring-under-corporate-procedures
  - bss:catalog/policy/screening-is-advisory
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/member-selection-and-hiring
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03, K-04)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (W row bss4-014)
  - bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates
  - bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training
---

# Member selection: capability contract

Promises the Business Support Team that the choice of its new member is its own, made by consensus, and promises Hiring under corporate procedures that a selection reaches it only as the team's consensus decision. It sits in **Membership & hiring** (Business Support Team, Team Management) and is used at stage 6 of `bss:journey/member-hiring`. Unlike the Product Team's Member selection and hiring, it stops at the selection: the hand-over for employment is `bss:capability/hiring-under-corporate-procedures`. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The vacancy and its published role | A vacancy opened within corporate hiring procedures, for a published role | Membership & hiring (Vacancy definition); opened within the procedures kept in Talent acquisition, Management Team | no | always |
| Candidates | Who the candidates are and what the team learned of them | Candidates, an external party, through application intake in Candidate screening support (People Enablement, same team), with the applicant record kept from the first application for every open role (steward survey, Team Management 1). Held in Membership & hiring, the team's own records, once taken up | yes | always |
| Screened candidates | The result of preliminary screening; never a background check | Candidate screening support (People Enablement, same team) | yes; held in Candidate screening support, and by the team once handed back | when the team asked for screening |
| Hiring and interviewing training and materials | How to hire and interview | People-practice training & materials (People Enablement, same team) | no | when the team asked for it |
| The team's consensus decision on the candidates | The selected person's identity, or that the matter is undecided | Consensus decisions & escalation | yes; held in Membership & hiring | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The candidates, for the members' deliberation | Who the candidates are and what the team learned of them, with any screening result | Consensus decisions & escalation | yes |
| The team's selection | The selected person's identity, as the team's consensus decision, and the vacancy the person was selected for | Membership & hiring (Hiring under corporate procedures) | yes; held in Membership & hiring |
| No selection | That nobody was selected | Membership & hiring | no |
| Screening request | That the team asks for preliminary screening for its open vacancy (guarantee 8) | Candidate screening support (People Enablement, same team) | no |
| Request for training | That members of the team ask for hiring and interviewing training (guarantee 8) | People-practice training & materials (People Enablement, same team) | no |

## Preconditions

1. A vacancy of the team has been opened within corporate hiring procedures, for a published role (specification, Background; made true by `bss:capability/vacancy-definition` and `mgmt:capability/hiring-procedures`).
2. The team has candidates for the vacancy and has interviewed them (specification, Background and "The team selects its new member"; steward survey, Team Management 3).
3. Preliminary screening is not a precondition: it happens only at the team's request (`bss:catalog/policy/screening-is-advisory`; domain map, Candidate screening support).

## Guarantees

1. The candidate the team reaches consensus on is the team's selection; it is recorded and passes to Hiring under corporate procedures ("The team selects its new member").
2. The selection is the team's decision; a screening result never decides it ("A screening result does not decide the selection").
3. Without consensus no candidate is selected and no selection passes on ("Nobody is selected without consensus"). Where the failed consensus then goes is promised by Consensus decision-making, guarantee 8, not here ("A selection the team cannot reach by consensus goes to consensus facilitation first, then to the Management Team"). The outcome of that route is not the team's selection: it only returns the matter to the team as input (K-03), and nothing passes to Hiring under corporate procedures until the team itself reaches consensus on a candidate ("The outcome of an escalation is not the team's selection"; decision of 5 December 2026, Management domain map, Decisions from review).
4. Selection never offers and never employs: the offer of employment and the hire approval are the Management Team's ("Selection by the team does not offer or employ").
5. *Proposed.* No AI agent selects, ranks or rejects a candidate (entry, How it is done: mode human-only, a graph candidate; no scenario).
6. A member who screened the candidates takes part in the interviews and the selection as an ordinary member; the screening that member did does not decide the selection ("The member who screened takes part as an ordinary member"; steward survey, Team Management 3).
7. Only the team hands its selected hire over: the recorded selection passes to Hiring under corporate procedures, and nothing passes from the applicant record in Candidate screening support (steward survey, Team Management 3).
8. The team asks for preliminary screening or for hiring and interviewing training itself, from this capability, as a Product Team does; Business Support approves nothing about the request, and neither screening nor training is a condition of the selection (third open register, bss3-028; Q-112). No scenario yet.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No vacancy of the team has been opened within corporate hiring procedures | `bss.not-ready.own-vacancy-not-opened` | No selection is made | Define the vacancy (`bss:capability/vacancy-definition`) and have it opened within the hiring procedures |
| The team has no candidates for the vacancy | `bss.not-ready.own-no-candidates-for-vacancy` | No selection is made | Source candidates (stage 4 of the journey), then start again |
| The team does not reach consensus on any candidate | `bss.declined.own-consensus-not-reached` | No candidate is selected; nothing passes to Hiring under corporate procedures (guarantee 3) | Decided 5 December 2026 (Management domain map, Decisions from review): the matter goes first to Business Support's consensus facilitation, then, if still unresolved, by escalation to the Management Team. The Management Team's decision on it is input, not the team's selection; the matter goes back to the team, which must then reach consensus on a candidate itself before anything passes to the hand-over (The Board, E-2, 10 December 2026; K-03). See the Consensus decision-making contract, guarantee 8. If the team still cannot reach consensus, nobody is handed over until it agrees, and the team may withdraw the need (K-04). Whether the team may keep looking instead is not recorded (open question 4). The team's own disagreement is helped to consensus by a Coaching & Advice member who steps outside the debate (open question 8) |
| A selection is offered for recording that the team did not reach by consensus (one member's choice, a screening result, a vote, *Proposed:* or an AI agent's output) | `bss.declined.own-selection-not-by-consensus` | Nothing is recorded as the team's selection (guarantees 2, 3 and 5) | Take the candidates to the team's consensus decision |
| *Proposed.* A member has a personal stake in a candidate | `bss.undecided.own-personal-stake-in-decision` | Open: no source says how this changes the selection | Stops and raises the open question |

A hire declined at intake on a published condition, or a selected person's withdrawal, comes back to Hiring under corporate procedures, not here. Whether the team then selects again from the same candidates is Open.

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures` (point 1, "The team decides"; point 2): guarantee 1 and precondition 1.
- `pt:catalog/invariant/consensus-not-voting` (as extended to this team; entry, Rules): guarantees 1 and 3, and the third and fourth error rows.
- `bss:catalog/policy/screening-is-advisory`: precondition 3 and guarantee 2.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantee 4 (the approval and the offer are the Management Team's).

## Related capabilities

Edges to capabilities of `bss:journey/member-hiring`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Member selection | requires | Consensus decision-making (`bss:capability/consensus-decision-making`) | Guarantee 1: the selection is that capability's stage 6 decision, and none exists without it |
| Member selection | requires | Vacancy definition (`bss:capability/vacancy-definition`) | Precondition 1: the vacancy the candidates are for. Written by another run |
| Member selection | requires | Hiring procedures (`mgmt:capability/hiring-procedures`) | Precondition 1: the vacancy is opened within the procedures kept there |
| Preliminary candidate screening (`bss:capability/preliminary-candidate-screening`) | precedes | Member selection | Stage 5 before stage 6; not required (precondition 3). The screened candidates, handed over with reasons, are an input only when the team asked |
| Hiring and interviewing training (`bss:capability/hiring-and-interviewing-training`) | parallel_with | Member selection | Same stage 6; offered on request, not a condition |
| Hiring under corporate procedures (`bss:capability/hiring-under-corporate-procedures`) | requires | Member selection | Its precondition 1 (the team has selected the candidate by consensus) holds only through this capability's recorded selection |

## Links

- Capability entry: [`../capabilities/member-selection.md`](../capabilities/member-selection.md)
- Specification: [`../specifications/member-selection.feature`](../specifications/member-selection.feature)
- Rules: [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), [`screening-is-advisory`](../policies/screening-is-advisory.md), [`hire-approval-on-published-conditions`](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?" and "Is a background check part of Business Support's preliminary candidate screening?" (4 December 2026); Management domain map, Decisions from review, "Who makes the offer to the person a team has selected: the team or the Management Team?" (4 December 2026); "When a team other than a Product Team cannot reach consensus on a hiring decision ..., where does it go?" (5 December 2026); "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026).
- Common version: [`common-member-selection`](../../../management/knowledge-catalog/contracts/common-member-selection.md) (Management catalog), the slot this capability fills.
- Cross-domain contracts it relies on: for the team's own hiring, [`candidate-screening-support-to-bss-membership-hiring-screened-candidates`](candidate-screening-support-to-bss-membership-hiring-screened-candidates.md) and [`people-practice-training-materials-to-bss-membership-hiring-training`](people-practice-training-materials-to-bss-membership-hiring-training.md) (fourth open register, bss4-014; written by `bss-people-enablement`), carrying `bss:event/member-selection/screening-requested` and `training-requested` out and the screened candidates back. [`candidate-screening-support-to-membership-hiring-screened-candidates`](candidate-screening-support-to-membership-hiring-screened-candidates.md) and [`people-practice-training-materials-to-membership-hiring-training`](people-practice-training-materials-to-membership-hiring-training.md) realize the rows with Product Teams. The next step's contract is [`hiring-under-corporate-procedures`](hiring-under-corporate-procedures.md).

## Open questions

1. No context-map row carries screened candidates, training or candidates' applications into the Business Support Team's own Membership & hiring. Settled in part: the requests go out from this capability on new rows from Membership & hiring to Candidate screening support and to People-practice training & materials (third open register, bss3-028, drawn in its apply). Settled since: both rows have a cross-domain contract and the tool design emits the two request events and consumes the screened candidates (fourth open register, bss4-014). Still open: candidates' applications into Membership & hiring. (Both sides are in the same team, so a link inside Business Support between People Enablement and Team Management is needed; steward survey, Team Management 1 settles that intake runs for every open role.)
2. Settled; no longer open: the member who screened takes part as an ordinary member (guarantee 6; steward survey, Team Management 3).
3. Settled; no longer open: the team interviews (precondition 2; steward survey, Team Management 3).
4. Settled; no longer open: where a failed consensus on a candidate goes. Business Support's consensus facilitation first, then escalation to the Management Team (decision of 5 December 2026, Management domain map, Decisions from review; Consensus decision-making contract, guarantee 8). The number is kept so that references to the questions still hold. Still open here: whether the team may keep looking or give up the vacancy instead, and whether it selects again after a decline or a withdrawal.
5. Which selection criteria are lawful and what AI may do: no rule is in a catalog (US federal first, then the states involved, not listed; Canada differs by province). Guarantee 5 rests on the graph's candidate mode only.
6. Who tells the candidates not selected, what record of the selection the team keeps, and for how long.
7. Whether the team may delegate the selection to one member under agreed delegated authority (Consensus decision-making, contract open question 4).
8. Settled; no longer open: Business Support's own disagreement on a candidate is helped to consensus by a Coaching & Advice member who steps outside the debate (steward survey, Coaching & Advice 6, 7 December 2026).
9. Settled; no longer open: the Management Team's decision on an escalated selection does not stand as the team's selection. It is input; the matter goes back to the team, which must then reach consensus on a candidate itself, and nobody is handed over for employment on it alone (guarantee 3; decision of 5 December 2026; The Board, E-2, 10 December 2026; K-03). Settled since: if the team still cannot reach consensus, nobody is handed over until it agrees, and the team may withdraw the need (K-04); the team does not go to the board of directors itself (E-0).
