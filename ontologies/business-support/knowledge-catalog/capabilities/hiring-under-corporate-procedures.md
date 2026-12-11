---
id: bss:catalog/capability/hiring-under-corporate-procedures
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/hiring-under-corporate-procedures]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - "ontologies/management/domain-models/domain-map.md (Decisions from review: hire approval; who makes the offer; how the teams run themselves)"
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/contract/new-hire-intake
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management other 18; open register bss-067)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-104)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-06)
---

# Hiring under corporate procedures

Carrying a selected candidate through hiring within corporate personnel and budget procedures. It is the Business Support Team's own-team side of a hire: the team has chosen the person, and this capability passes that person to the Management Team to be employed and receives the new member back.

## Where it sits

Subdomain **Membership & hiring**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) Team Management is the team's own self-management and mirrors the Management and Finance domains of a Product Team (domain map).

The graph relates the capability to Talent acquisition in the Management Team ("the corporate hiring procedures") and to the team's own Team budget & profit-share allocation ("confirmation of budget for the hire"). That last edge is from before the decision of 5 December 2026 (Management domain map, Decisions from review): there is no budget confirmation, and the hand-over has no budget condition. The edge is to be brought into line in the graph.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Business Support membership coordinator (`bss:role/bss-membership-coordinator`).
- **Contributing:** the graph lists the Business Support budget steward (`bss:role/bss-budget-steward`): "Confirmation of the team budget for the hire". By the decision of 5 December 2026 no role confirms or approves the budget for a hire, so that contribution no longer holds; the graph edge is to be brought into line.
- **From the Management Team, in the journeys:** People and pay framework steward (receipt of the selected hire, hire approval, hand-back) and Employment and separation officer (employment agreement).

The coordinator is accountable for the hire being carried through. The choice of person is the team's, made in Member selection (`bss:capability/member-selection`).

## How it is done

Candidate, from the graph: mode **AI-assisted**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Procedure steps and budget checks can be rule-driven, but a member deals with the candidate and with Management's hiring side."

## Starts when

The Business Support Team has selected a candidate by consensus (`bss:journey/member-hiring`, stage 6) and the hire is to be carried through (stage 7). In `mgmt:journey/new-hire-employment` this is stage 1, "Receipt of the selected hire from the team".

## Ends when

The selected person has been handed back by the Management Team as an employee and is placed in the Business Support Team (`bss:journey/member-hiring`, outcome), and passes to [New member onboarding](new-member-onboarding.md); or the hire has ended without a new member (a decline on a published condition, or the person's withdrawal).

Everything between the hand-over and the hand-back (the offer, the checks and hire approval, the employment agreement, eligibility, the employee record, payroll, benefits, devices and accounts) sits outside this capability, in the Management Team and in Identity & access management (`mgmt:journey/new-hire-employment`, stages 2 to 8).

## Exceptions

Settled by a recorded decision:

- **A published condition of employment is not met.** The Management Team declines the hire on that condition, and on no other ground ([hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md)). The person is not placed in the team. What the team then does with its vacancy is open.
- **The offer.** The Management Team makes it, in Talent acquisition, on the team's selection; this capability never makes an offer (Management domain map, Decisions from review, "Who makes the offer to the person a team has selected: the team or the Management Team?", 4 December 2026).

- **Only the team hands its selected hire over.** For the Business Support Team's own hires the hand-over to Talent acquisition is made by the team, through this capability, and never by Candidate screening support from the applicant record, even where the team asked for screening (steward survey, Team Management 3, 7 December 2026).
- **No budget condition on the hand-over.** The budget check is the team's own check at stage 2, before the vacancy is opened, and nobody confirms or approves the budget for a hire; a budget confirmation is a condition of neither the vacancy nor the hand-over (decision of 5 December 2026, Management domain map, Decisions from review).
- **No selection by consensus.** Nobody is handed over. A selection the team cannot reach by consensus goes to Business Support's consensus facilitation first, then by escalation to the Management Team; the outcome only returns the matter to the team, and nobody is handed over for employment on the outcome of an escalation alone (decisions of 5 December 2026; [Consensus decision-making](consensus-decision-making.md), Exceptions).

Not settled; each is an open question:

- The hire does not fit the corporate personnel and budget procedures. The procedures are not defined.
- The selected person withdraws, or the team changes its selection after the hand-over.
- The member comes by transfer from the Technical Team (`tech:journey/transfer-to-business-support`): that journey does not use this capability, and whether a transfer passes through the corporate hiring procedures at all is not recorded.

## Rules it depends on

No new rule is written for this capability. It depends on rules held elsewhere:

- [Hiring within corporate procedures](../../../management/knowledge-catalog/policies/hiring-within-corporate-procedures.md) (Management Team, draft): "Every team selects and hires its own members within corporate personnel and budget procedures."
- [Hire approval on published conditions only](../../../management/knowledge-catalog/policies/hire-approval-on-published-conditions.md) (Management Team, draft): approval at intake of "each hire a team has selected", and the offer.
- [Published roles and base pay](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md) (Management Team, draft).
- [Only the Management Team ends employment](../../../management/knowledge-catalog/invariants/only-management-ends-employment.md) (Management Team, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft). That entry is worded for a Product Team. For the Business Support Team the same rule rests on the domain map ("Making the team's own collective decisions by consensus") and on the operating model ("Teams must reach consensus on collective decisions"). Whether one entry should state it for every team is parked.
- [The team selects its own members](../../../product-team/knowledge-catalog/policies/team-selects-its-own-members.md) (Product Team, draft) is the Product Team's counterpart, linked for comparison only; the Business Support Team's own statement is the domain-map row for Membership & hiring.

## Used by

- `mgmt:journey/new-hire-employment`, "Employing a person a team has selected", stage 1, Receipt of the selected hire from the team.
- `bss:journey/member-hiring`, "Hiring a Business Support Team member", stage 7, Hiring under corporate procedures (not taken through phase 5 yet).

## Specification

[`../specifications/hiring-under-corporate-procedures.feature`](../specifications/hiring-under-corporate-procedures.feature)

## Contract

[`../contracts/hiring-under-corporate-procedures.md`](../contracts/hiring-under-corporate-procedures.md) (draft)

## Personal data

Who the selected person is, and how the hire ended, are the team's own records, held in Membership & hiring. After the hand-over the person's records are held in Human Resources (Management Team). Nothing about a person is stored in this repository.

## Open questions

1. **Settled in part: the rows for the hand-over and the hand-back.** The team hands its selected hire to Talent acquisition (steward survey, Team Management other 18; open register bss-067 (b)), and the Business Support context map now carries the hand-over ("Membership & hiring | The team's selected hire, handed over by the team only ...") and the first-day hand-back ("The hire handed over on the first day, from Talent acquisition"). Settled since: the hire approval, a decline and the selected person's withdrawal come back on their own row from Talent acquisition to Membership & hiring, from `approve-hire`, `decline-hire` and `record-withdrawal` (open register 2 confirm-apply, Q-104; The Board, C-06 A, 10 December 2026); `bss.undecided.own-hire-handover-message` retires. Settled since: the outcome travels on `mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes`, with the same three event ids (third open register, mgmt3-058 (c); bss3-013). Still open: no cross-domain contract carries the hand-over or the first-day hand-back.
2. **Corporate personnel and budget procedures are not defined** (operating model, "To define"; Hiring within corporate procedures, open questions). No scenario covers a hire that does not fit them.
3. Settled; no longer open: no budget confirmation is a condition of the hand-over, because there is none (decision of 5 December 2026, Management domain map, Decisions from review). The team's own budget check is at stage 2 of `bss:journey/member-hiring`, and its result binds the opening of the vacancy, not the hand-over. The number is kept so that references to the questions below still hold.
4. **Independence of the checks on Business Support's own hires.** The Management Team's hire approval applies to "each hire a team has selected". Whether the three check capabilities are used for the other teams' own hires is parked in the Management domain map (open question 8, last item).
5. **Preliminary screening of the team's own candidates.** `bss:journey/member-hiring` (stage 5) has Candidate screening support screen candidates for the Business Support Team itself, on request. Settled: only the team hands its selected hire over (steward survey, Team Management 3). Still open: how the applicant record of the selected person then reaches Human Resources, open for every team (New-hire intake entry, open question 4).
6. **After a decline or a withdrawal.** What the team does with its vacancy and its selection is not recorded (Management domain map, open question 9).
7. **Who tells the selected person and the candidates not selected** what happens next is not recorded.
8. **Role question, parked:** who holds the Business Support membership coordinator role is a role question for the Management domain map's open questions.
