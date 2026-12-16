---
id: bss:catalog/contract/hiring-under-corporate-procedures
status: accepted
steward: bss:role/bss-membership-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/hiring-under-corporate-procedures
graph_nodes: [bss:capability/hiring-under-corporate-procedures]
sources:
  - bss:catalog/capability/hiring-under-corporate-procedures
  - bss:catalog/specification/hiring-under-corporate-procedures
  - mgmt:catalog/policy/hiring-within-corporate-procedures
  - mgmt:catalog/policy/hire-approval-on-published-conditions
  - mgmt:catalog/policy/published-roles-and-base-pay
  - mgmt:catalog/invariant/only-management-ends-employment
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/contract/new-hire-intake
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 18; open register bss-067)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-104)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-104)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-06)
---

# Hiring under corporate procedures: capability contract

Promises the Business Support Team that the person it selected for itself, and nobody else, is handed over for employment within corporate personnel and budget procedures and, once employed, is placed in the team; and promises Talent acquisition that a Business Support hire reaches intake only on the team's selection by consensus. It sits in **Membership & hiring** (Business Support Team, Team Management). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's selection | The selected person's identity, as the team's consensus decision | Membership & hiring (Member selection); the decision is made in Consensus decisions & escalation. Held in Membership & hiring, the team's own records | yes | always |
| The vacancy and its published role | A vacancy opened within corporate hiring procedures, for a published role | Membership & hiring (Vacancy definition); the role is published in Talent acquisition, Management Team | no | always |
| The hiring procedures | The corporate procedures a team hires within; *Proposed:* content Open | Talent acquisition, Management Team | no | always; *Proposed:* Open while none is published |
| The hire approval, or the decline with the condition it rests on | Hire approval (Management glossary); never the findings of a check | Talent acquisition, Management Team (New-hire intake: `approve-hire`, `decline-hire`), on the row "Talent acquisition \| The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, to Membership & hiring" (open register 2 confirm-apply, Q-104) | yes; held in Talent acquisition | after the hand-over |
| The selected person's withdrawal | Only that the selected person withdrew; no reason and no other personal data | Talent acquisition, Management Team (New-hire intake: `record-withdrawal`, confirmed by The Board, C-06 A), on the same row | yes | when the person withdraws after the hand-over |
| The employee, handed back to the team | That the person is employed by Durion | Talent acquisition, Management Team (New-hire intake) | yes; held in Human Resources | when intake is complete |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The selected hire, handed over for employment | The selected person's identity and the published role the person was selected for. *Proposed:* Open: what else is handed over | Talent acquisition, Management Team (New-hire intake); held in Membership & hiring until hand-over, then in Human Resources | yes |
| The new member, placed in the team | That the person is employed by Durion and placed in the Business Support Team | Membership & hiring (New member onboarding) | yes; held in Membership & hiring |
| The hire ended without a new member | That the hire was declined on a published condition, or that the person withdrew | The team (Membership & hiring) | yes; held in Membership & hiring |

## Preconditions

1. The Business Support Team has selected the candidate by consensus (specification, "The team's selected candidate is handed over for employment"; made true by `bss:capability/member-selection` and `bss:capability/consensus-decision-making`).
2. The person was selected for a vacancy opened within corporate hiring procedures, for a published role (specification, Background; made true by `bss:capability/vacancy-definition`, `mgmt:capability/hiring-procedures` and `mgmt:capability/role-and-pay-frameworks`).
3. Removed by the decision of 5 December 2026 (no budget confirmation: this precondition required the Business Support budget steward's confirmation of the team budget for the hire). There is no budget condition on the hand-over: the budget check is the team's own check at stage 2, and nobody confirms or approves the budget for a hire (Management domain map, Decisions from review). The number is kept so that references still hold.

## Guarantees

1. The person the team selected by consensus is handed over to Talent acquisition for employment, with the published role, and the choice of person remains the team's ("The team's selected candidate is handed over for employment").
2. Without the team's selection by consensus, nobody is handed over ("Nobody is handed over without the team's selection"). The outcome of consensus facilitation and escalation is not the team's selection, so nobody is handed over on it alone ("Nobody is handed over on the outcome of an escalation alone"; decision of 5 December 2026, Management domain map, Decisions from review).
3. Carrying the hire through never offers and never employs: the offer and the hire approval sit in Talent acquisition and the employment agreement in the Management Team ("Carrying the hire through does not offer or employ").
4. A person whose hire is declined on a published condition of employment is not placed in the team; this capability takes the decline as given and tests nothing itself ("A hire declined on a published condition does not place the person in the team").
5. A person handed back as an employee of Durion is placed in the Business Support Team and passes to onboarding by the team ("The new employee is placed in the team").
6. Only the team hands its selected hire over, through this capability; Candidate screening support never hands a Business Support Team hire over from the applicant record ("Only the team hands its selected hire over"; steward survey, Team Management 3, 7 December 2026).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A hand-over is asked for and the team has not selected a candidate by consensus | `bss.not-ready.own-member-not-selected` | Nobody is handed over | Take the selection to the team's consensus decision. Where a selection the team cannot reach by consensus then goes is in the Consensus decision-making contract, guarantee 8 (decision of 5 December 2026: Business Support's consensus facilitation first, then escalation to the Management Team). Settled; no longer open: an outcome reached that way cannot be handed over as the team's selection. The Management Team's decision on a hiring decision is input (K-03), and nobody is handed over for employment on it alone: the team must first reach consensus on a candidate itself (guarantee 2; The Board, E-2, 10 December 2026). If the team still cannot reach consensus, nobody is handed over until it agrees, and the team may withdraw the need (K-04) |
| No vacancy has been opened within corporate hiring procedures | `bss.not-ready.own-vacancy-not-opened` | Nobody is handed over | Define the vacancy (`bss:capability/vacancy-definition`) and have it opened within the hiring procedures |
| The role is not in the published role and pay frameworks | `mgmt.not-found.role-not-published` | Nobody is handed over | See the Management Team's role and pay frameworks contract |
| *Proposed.* No hiring procedures are published yet | `mgmt.undecided.hiring-procedures-not-defined` | Open | Stops and raises the open question |
| After the hand-over, a published condition of employment is not met | `mgmt.declined.published-condition-not-met`, passed on from intake | The person is not placed in the team (guarantee 4) | *Proposed:* The team decides what to do with its vacancy; Open |
| After the hand-over, the selected person withdraws or declines the offer | `mgmt.withdrawn.selected-person-withdrew`, passed on from intake | The person is not placed in the team; the team is told only that the person withdrew | *Proposed:* What the team does next (reopen selection or close the vacancy) sits in Membership & hiring and is Open (open question 5) |

`bss.undecided.own-hire-handover-message` is no longer used here: the approval, a decline and a withdrawal come back on their own row, each with an emitting operation (open register 2 confirm-apply, Q-104; The Board, C-06 A, 10 December 2026).

## Rules enforced

- `mgmt:catalog/policy/hiring-within-corporate-procedures`: precondition 2, guarantee 1, and the procedure errors.
- `mgmt:catalog/policy/hire-approval-on-published-conditions`: guarantees 3 and 4 (the approval and the offer are the Management Team's; a decline rests on a published condition only).
- `mgmt:catalog/policy/published-roles-and-base-pay`: precondition 2.
- `pt:catalog/invariant/consensus-not-voting` (points 1 and 2, as far as the Business Support domain map and the operating model extend them to this team; entry, Rules): precondition 1 and guarantee 2.
- `mgmt:catalog/invariant/only-management-ends-employment`: the employment that follows is not one this capability can end.

## Related capabilities

Edges to capabilities of `mgmt:journey/new-hire-employment` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New-hire intake (`mgmt:capability/new-hire-intake`) | requires | Hiring under corporate procedures | For a Business Support hire, intake's precondition 1 (a team passes on the person it has selected) holds only through this hand-over (`mgmt:journey/new-hire-employment`, stage 1) |
| Hiring under corporate procedures | precedes | New member onboarding (`bss:capability/new-member-onboarding`) | Guarantee 5; `bss:journey/member-hiring` leads to the team's onboarding. Mere order: onboarding is also used for a member who arrives by transfer |

Dependencies on Member selection, Consensus decision-making and Vacancy definition belong to `bss:journey/member-hiring`; they are named in the preconditions, and those capabilities' contracts state the edges from their side. There is no dependency on Operating budget management: the hand-over has no budget condition (decision of 5 December 2026); it depends on the vacancy having been opened, and it is the vacancy that depends on the result of the team's own budget check.

## Links

- Capability entry: [`../capabilities/hiring-under-corporate-procedures.md`](../capabilities/hiring-under-corporate-procedures.md)
- Specification: [`../specifications/hiring-under-corporate-procedures.feature`](../specifications/hiring-under-corporate-procedures.feature)
- Rules: [`hiring-within-corporate-procedures`](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md), [`hire-approval-on-published-conditions`](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md), [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md), [`only-management-ends-employment`](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md), [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Business Support domain map, Decisions from review, "How does Business Support run itself?"; Management domain map, Decisions from review, "Does new-hire intake approve the hire a team has selected?" and "Who makes the offer to the person a team has selected: the team or the Management Team?" (4 December 2026); "Is a budget confirmation a condition of opening a vacancy or of handing a selected hire over?" and "When a hiring decision has gone through consensus facilitation and escalation, does the outcome count as the team's own decision?" (5 December 2026).
- Common version: [`common-hiring-within-corporate-procedures`](../../../management/knowledge-catalog/contracts/common-hiring-within-corporate-procedures.md) (Management catalog), the slot this capability fills.
- Cross-domain contracts it relies on: [`talent-acquisition-to-bss-membership-hiring-hire-outcomes`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-bss-membership-hiring-hire-outcomes.md) (Management catalog), which carries the approval, a decline and the selected person's withdrawal back to Membership & hiring with the same three event ids as the Product Team's contract (third open register, mgmt3-058 (c); bss3-013). None yet for the hand-over or the first-day hand-back (open question 1). [`talent-acquisition-to-membership-hiring-procedures-and-hires`](../../../management/knowledge-catalog/contracts/talent-acquisition-to-membership-hiring-procedures-and-hires.md) covers Product Teams only. The other side's capability contract is [`new-hire-intake`](../../../management/knowledge-catalog/contracts/new-hire-intake.md).

## Open questions

1. Settled in part: the selected hire goes from the team to Talent acquisition (steward survey, Team Management other 18 and open register bss-067 (b); context map, Management Team table, "Membership & hiring | The team's selected hire, handed over by the team only, by the Product Team's route, to Talent acquisition" and "Candidate screening support | The selected person's applicant record, sent by the team after it has selected"), and the employee comes back on the first day ("Membership & hiring | The hire handed over on the first day, from Talent acquisition"). Settled since: the hire approval, a decline and the selected person's withdrawal come back on their own row, "Talent acquisition | The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, to Membership & hiring | Into Business Support", from `approve-hire`, `decline-hire` and `record-withdrawal` (open register 2 confirm-apply, Q-104; The Board, C-06 A), so `bss.undecided.own-hire-handover-message` retires. Settled since: the outcome travels on `mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes`, and `record-hire-outcome` consumes its three events (third open register, mgmt3-058 (c) and bss3-013). Still open: no cross-domain contract carries the hand-over or the first-day hand-back for the Business Support Team's own hire.
2. Settled; no longer open: there is no budget confirmation to carry (decision of 5 December 2026, Management domain map, Decisions from review). The number is kept so that references to the questions below still hold.
3. Settled; no longer open: no budget confirmation is a condition of the hand-over (same decision; precondition 3 was removed). The number is kept so that references to the questions below still hold.
4. Settled; no longer open as an error of this capability: corporate procedures bind at intake only once published as conditions, and a hire that fails one is declined there (`mgmt.declined.published-condition-not-met`, above). The code `bss.undecided.own-hire-outside-corporate-procedures` is withdrawn here, as the Product Team's mirror is (steward survey, Product Team Management 2, carried by `pt-management`). The number is kept so that references still hold.
5. What the team does when a hire is declined at intake, the person withdraws, or the team changes its selection after the hand-over.
6. What the team is told with a decline beyond the condition it rests on is open in the intake contract; guarantee 4 assumes only that the decline and its condition reach the team.
7. When a person counts as placed in the team (hand-back, start date, first day) is not recorded (New-hire intake entry, open question 7).
