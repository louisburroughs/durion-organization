---
id: mgmt:catalog/contract/profit-participation-rule-setting
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/profit-participation-rule-setting
graph_nodes: [mgmt:capability/profit-participation-rule-setting]
sources:
  - mgmt:catalog/capability/profit-participation-rule-setting
  - mgmt:catalog/specification/profit-participation-rule-setting
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/policy/profit-sharing-follows-team-membership
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (Confirmation 16)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-077)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-42, R-23)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C-04, P-12, P-37)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-03, P-04)
  - mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
---

# Profit participation rule-setting: capability contract

Promises Business Support, and whoever needs to know which profits a member shares in, that the profit participation rules in force are set by people in one place, carry the board's approval where the Management Team is paid under them, and are made known as they stand. It promises no calculation, and no answer where no rule exists.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* A need for a rule or a change to one | What is to be decided and why | Open: a team, Business Support or the Management Team may raise it; no capability receives it (entry, open question 7) | no | when a rule is set or changed |
| The books and actuals | Closed per-team and consolidated results, as the basis for modelling a rule's effect | Accounting & financial reporting (same subdomain) | no | when the effect of a rule is modelled |
| The board's approval | That the board, as a group, has approved a rule the Management Team is paid under | Governance (board reporting). *Proposed:* Open: no context-map row names this approval (open question 3) | no | when the rule is one the Management Team is paid under |
| The kind of move | That an employee moves from a team that shares in corporate profits into a Product Team, or the reverse; never who | *Proposed:* Open: Human Resources; no context-map row carries it (open question 2) | no | in `mgmt:journey/employee-transfer-between-teams`, stage 3 |
| Calculated allocations | Each team's share as Business Support has calculated it under the rules, reviewed by a Business Support role | Product economics & profit participation (Business Support Team) | no | before the figures are issued, to be confirmed against the books (Financial Advisory 9) |
| A dispute on the rules | A team's disagreement with a rule, after Product economics & profit participation has heard it (Financial Advisory 9) | Product economics & profit participation (Business Support Team) | no | when a dispute turns on the rules |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The profit participation rules in force | The rules, with the period from which each applies. Open: what the rules contain (entry, open question 4) | Product economics & profit participation (Business Support Team) | no |
| The rule that applies to a kind of move | Which profits a member shares in after the move, and for the year of the move the published time-split rule (Human Resources 14); or that no rule covers the case | Payroll & benefits, for the eligibility set-up, which requires the published rule (Human Resources 14). *Proposed:* no context-map row carries it yet (open question 2) | no |
| The confirmation of calculated figures | That the calculated figures agree with the books, before issue (Financial Advisory 9) | Product economics & profit participation (Business Support Team) | no |
| *Proposed.* A proposed rule with its modelled effect | A proposal, not a rule | Financial controller | no |

No fact about a person is an input or an output: the capability is asked about a kind of case, and the employee's own eligibility is set and held in Payroll & benefits.

## Preconditions

1. To make rules known: at least one profit participation rule is in force (specification, "The rules in force are made known to Business Support, which applies them").
2. *Proposed.* To put a rule in force: a person holding the accountable role has set it (specification, "A modelled effect is not a rule"; entry, How it is done, a candidate mode).
3. To put in force a rule the Management Team is paid under: the board has approved it (`mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`, point 3; specification, second scenario).
4. To answer for a move: two teams have agreed the move (trigger of `mgmt:journey/employee-transfer-between-teams`).

## Guarantees

1. The rules in force are made known to Business Support's Product economics & profit participation, which applies them ("The rules in force are made known to Business Support, which applies them").
2. No team's share is calculated here; calculation is Business Support's (same scenario; policy, point 2).
3. A rule the Management Team is paid under is never among the rules in force without the board's approval ("A rule the Management Team is paid under is in force only with the board's approval").
4. The rules in force give a member of a Product Team a share in that product's profits only, and none in corporate profits ("A member of a Product Team shares in that product's profits only").
5. No rule in force changes base pay, which stays the published rate for the role (same scenario).
6. For a period that begins after an employee has become a member of a Product Team, the rule made known is the product's profits only ("After a move into a Product Team the employee's profit sharing is the product's").
7. *Proposed.* A proposed rule or a modelled effect is never made known as a rule ("A modelled effect is not a rule").
8. Where no rule covers a case, none is supplied in its place: the case is returned as undecided (entry, Ends when; Error behaviour below).
9. In the year of a move, the rule made known splits profit share by the time spent in each team, product-to-product moves included, once Accounting & financial reporting has published it ("In the year of a move profit share is split by the time spent in each team"; Human Resources 14).
10. Figures that feed pay are confirmed against the books before they are issued, and a dispute on the rules is taken here after Product economics & profit participation has heard it ("Calculated figures are confirmed against the books before they are issued"; Financial Advisory 9).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The rule for the year of a move is asked for before Accounting & financial reporting has published the time-split rule | `mgmt.not-ready.profit-participation-rules-not-in-force` (replaces the retired `mgmt.undecided.profit-share-apportionment-in-year-of-move`: Human Resources 14 decides the split by time; open register 2, Confirmation 16) | No apportionment is supplied; guarantees 4 and 6 still hold for later periods | Waits until the time-split rule is published |
| Calculated figures are to be issued before they are confirmed against the books | `mgmt.not-ready.calculated-allocation-not-confirmed` | The figures are not issued (guarantee 10) | Business Support holds them until Accounting & financial reporting confirms them |
| The rules in force are asked for and none is in force | `mgmt.not-ready.profit-participation-rules-not-in-force` | Nothing is made known as a rule | *Proposed:* Waits for rules to be set; Open (entry, open question 4) |
| A rule the Management Team is paid under is to be put in force without the board's approval | `mgmt.not-ready.profit-rule-not-approved-by-board` | The rule is not in force (guarantee 3) | Takes the rule to the board |
| *Proposed.* A rule for the Product, Business Support or Technical Team shares is to be put in force and nothing says who approves it | `mgmt.undecided.profit-rule-approval-not-defined` | Open | Stops and raises the open question (entry, open question 2) |
| A proposed rule would give Product Team members a share in corporate profits, or would change base pay | `mgmt.not-permitted.profit-rule-outside-recorded-decisions` | The rule is not put in force (guarantees 4 and 5) | Changes the proposal, or takes the decision itself back for review |
| *Proposed.* A rule turns on what profit is distributable, or on losses, reserves or a product that is not yet profitable | `mgmt.undecided.profit-definitions-not-set` | No definition is supplied in its place | Stops and raises the open question (Product Team domain map, open question 4) |
| *Proposed.* The Management Team's own share of corporate profits has to be set, and how it is set (its method or size) is needed | `mgmt.undecided.management-profit-share-not-set` | Open; tabled. Who agrees it is decided: the Management Team sets the rules it is paid under and the board approves them (guarantee 3; Management domain map, Decisions from review) | Stops and raises the open question (Management domain map, open question 5) |

## Rules enforced

- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: guarantees 1 to 3, precondition 3 and the board-approval error.
- `mgmt:catalog/policy/profit-sharing-follows-team-membership`: guarantees 4 to 6 and the not-permitted error.

## Related capabilities

Edges to other capabilities of `mgmt:journey/employee-transfer-between-teams` only. The sources show order between stages and nothing stronger.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Pay and reward decisions (`mgmt:capability/pay-and-reward-decisions`) | precedes | Profit participation rule-setting | The role and pay are updated (stage 2) before the change of profit-share eligibility (stage 3); journey map order only |
| Profit participation rule-setting | precedes | Payroll processing (`mgmt:capability/payroll-processing`) | The change of profit-share eligibility (stage 3) comes before the update of the record and payroll (stage 4); journey map order only |

The eligibility set-up requires the published time-split rule (Human Resources 14); which Payroll & benefits capability does the set-up (HR/payroll system configuration, `mgmt:capability/hr-payroll-system-configuration`, shares stage 3) is for `mgmt-human-resources` to name, and the `requires` edge follows in the graph. Outside this journey, Business Support's Profit participation calculation applies the rules made known here; that edge belongs to the journeys that use it.

## Links

- Capability entry: [`../capabilities/profit-participation-rule-setting.md`](../capabilities/profit-participation-rule-setting.md)
- Specification: [`../specifications/profit-participation-rule-setting.feature`](../specifications/profit-participation-rule-setting.feature)
- Rules: [`../policies/profit-participation-rules-set-by-management-applied-by-business-support.md`](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md), [`../policies/profit-sharing-follows-team-membership.md`](../policies/profit-sharing-follows-team-membership.md); see also [`../policies/published-roles-and-base-pay.md`](../policies/published-roles-and-base-pay.md)
- Decisions: Management domain map, Decisions from review: "Who owns the profit participation rules?"; "How can team members earn more than base pay?"; "Is the Management Team included in corporate profit sharing?"; "Do Product Team members share in corporate profits?"; "What may the Management Team's profit share be used for?"; "The Management Team sets the profit rules it is paid under. Is there a check?"
- Cross-domain contracts it relies on: [`accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`](accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md)

## Open questions

1. The year of a move: *settled in principle* (Human Resources 14): profit share is split by time in each team, product-to-product moves included, under a rule Accounting & financial reporting publishes. The rule's wording (how time is measured, partial periods) is not yet published; until it is, a request for it returns `mgmt.not-ready.profit-participation-rules-not-in-force` (the undecided code is retired, open register 2, Confirmation 16).
2. How the kind of move reaches this capability, and how the rule reaches Payroll & benefits: no context-map row links Accounting & financial reporting and Payroll & benefits on profit participation, so no cross-domain contract could be written. The eligibility set-up requires the published rule (Human Resources 14).
3. The board's approval of the rules the Management Team is paid under is decided, but no context-map row names it: the board's rows are "Oversight, approvals, board reporting" with Governance and the corporation's larger capital items with Team budget & profit-share allocation.
4. Guarantee 7 and precondition 2 rest on the capability's candidate mode (AI-assisted), not on a recorded decision.
5. Whether a rule decision is made for each move, or the rule in force is only made known (entry, open question 5). This contract is written for the second reading.
6. Guarantee 6 covers a move into a Product Team. The reverse move (into a team that shares in corporate profits) is not written as a guarantee: the decisions say the Management Team is included in corporate profit sharing and that the Business Support and Technical Teams allocate an agreed percentage of total profits, but none says what an individual member of those teams shares in.
