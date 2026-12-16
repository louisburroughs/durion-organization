---
id: bss:catalog/contract/profit-participation-calculation
status: accepted
steward: bss:role/profit-participation-calculator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/profit-participation-calculation
graph_nodes: [bss:capability/profit-participation-calculation]
sources:
  - bss:catalog/capability/profit-participation-calculation
  - bss:catalog/specification/profit-participation-calculation
  - bss:catalog/contract/product-p-l-reporting
  - bss:catalog/contract/cost-allocation
  - bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-027)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-081)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-018)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-020)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-021)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-004)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-005)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-006)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-054)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-089)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-091)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-01, P-20, P-37, P-49)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-044, bss4-047, C-04, P-12, P-37)
  - bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation
---

# Profit participation calculation: capability contract

Promises a team that its profit participation is calculated under the profit participation rules in force, reviewed by a Business Support role and confirmed against the books by Accounting & financial reporting before it is issued to the team, and promises the Management Team that Business Support applies the rules without deciding, changing or adding to them, and returns the calculated allocations. It never allocates a team's share, pays anything or records anything in the books. Written for `bss:journey/new-product-economics`, stage 5, which leaves that journey by the decision of 7 December 2026 (steward survey, Financial Advisory 10); the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The profit participation rules in force | The rules, with the period from which each applies (Management cross-domain contract for the rules, Exposed). What the rules contain is set in part: the profit definition (C-04), the reserve rule (P-37) and the base for the non-Product teams' shares (P-12); *Proposed:* no percentage or reserve figure is set | Accounting & financial reporting (Management Team) | no | always |
| Product-level P&L view | The product's results for the team, with costs assigned by the cost allocation method (glossary, "Product-level P&L view") | Product economics & profit participation (Business Support; Product P&L reporting, same subdomain) | no (subject to the Product P&L reporting contract, open question 5) | always, for a team with a product |
| Allocated costs | The costs assigned to products by the cost allocation method (Cost allocation contract, Outputs: "checked for the profit participation calculation") | Product economics & profit participation (Cost allocation, same subdomain) | no | *Proposed:* Open: whether they are checked apart from the view is not recorded |
| The effect of service credits and refunds on the amount | Not a separate input: a credit or refund is booked as a cost in the period the books record it, so it is already in the product-level P&L view for that period; a closed period is never reopened (third open register, P-20) | The books, through the product-level P&L view | no | not a separate input |
| The period the calculation covers | The closed period of the product-level P&L view (Financial Advisory 1); *Proposed:* how often the calculation is made is Open (entry, open question 5) | Product economics & profit participation (the view) | no | always |
| Confirmation of the calculated allocation | That Accounting & financial reporting has confirmed the calculated figures against the books (Financial Advisory 9), on the event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed`, which carries the confirmed outcome only (open register 2, bss2-020) | Accounting & financial reporting (Management Team) | no | always, before issue to the team |
| Decline of the calculated allocation, with its reason | That Accounting & financial reporting has not confirmed the calculated allocation, with a reason in words: which team's figure or which total does not agree with the books (which test failed and the difference found), on the event `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined` (open register 2, mgmt2-005, mgmt2-006) | Accounting & financial reporting (Management Team) | no | when the confirmation is declined; it starts the recalculation |
| A team's dispute of an issued figure | That a team disputes its figure (Financial Advisory 9); every figure of an explained P&L is covered, not only one that feeds pay (second confirmation cycle, Q-095) | Team budget & P&L (Product Team), on the row "Dispute of a figure in an explained P&L, from Team budget & P&L" (Q-095) | no | when a team disputes |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The team's profit participation | The team's share as calculated under the rules in force (context-map row "team P&L explained, profit participation"). The issued profit participation itself, not only the explanation, lands there (open register 2, bss2-021). *Proposed:* The profit participation statement that would carry it is not defined (entry, open question 4) | Team budget & P&L (Product Team), where Profit participation allocation reads it (Financial Advisory 3; open register bss-095; open register 2, bss2-021). Pricing & subscriptions no longer reads it there: pricing advice has its own row (second confirmation cycle, Q-089). The same message goes to the Technical Team's Team budget & profit-share allocation for its share, one per team per period (Q-054), and to the Management Team's Team budget & profit-share allocation for its own share (fourth open register, bss4-047), and to Business Support's own Team budget & profit-share allocation for its share (fifth open register, bss5-052) | no: per team. *Proposed:* Open whether it can ever name a member (entry, open question 7) |
| Calculated allocation | The same share, returned (glossary, "Calculated allocation"; context-map rows "profit rules ⇄ allocations" and "Profit participation rules out; calculated allocations back") | Accounting & financial reporting (Management Team) | no (same open point) |
| A case returned as undecided | That a case arose which no rule in force covers, or which turns on a definition that is not set | Accounting & financial reporting (Management Team) | no |
| A dispute about the rules, passed on | A team's dispute that turns on the rules, after Product economics & profit participation has taken it up (Financial Advisory 9) | Accounting & financial reporting (Management Team) | no |
| *Proposed.* Record of the calculation | Open (entry, open question 10) | Open | Open |

## Preconditions

1. At least one profit participation rule is in force and has been received from Accounting & financial reporting. Made true by Profit participation rule-setting (`mgmt:capability/profit-participation-rule-setting`; its cross-domain contract, Exposed), which is not a stage of this journey.
2. A product-level P&L view has been built for the team's product. Made true by Product P&L reporting (`bss:capability/product-p-l-reporting`, guarantee 1); specification, Background.
3. The costs in that view are assigned by the cost allocation method, the same for every product, and that method is in force as an accounting policy set in Accounting & financial reporting, not the stated interim method (Finance & Investor Relations 10; second confirmation cycle, Q-091). Made true by Cost allocation (`bss:capability/cost-allocation`, guarantee 1) once the method is in force.
4. The product has profit (Financial Advisory 10). No figure is calculated for a proposed or pre-profit product.
5. Before issue to the team: Accounting & financial reporting has confirmed the calculated allocation against the books (Financial Advisory 9). Made true by `mgmt:capability/calculated-allocation-confirmation` in Accounting & financial reporting (mode ai-led-human-approved, secondary deterministic, provider in-house: a person in Accounting & financial reporting confirms before the figures issue; open register bss-027, mgmt-077). The order is propose, review, confirmation, issue: the tool design has `approve-profit-participation` (returns the calculated allocation) and `issue-profit-participation` (runs only after the confirmation is consumed; open register bss-081). The confirmation tests three things only: each team's results the calculation used equal that team's closed results in the books; the sum of the teams' shares equals the participation total the rules give on the closed consolidated results; and the rules version applied is the one in force for the period. It does not re-judge how the rules were applied to a team (open register 2, mgmt2-004; the Management Team's contract for `calculated-allocation-confirmation` governs). This capability `requires` `mgmt:capability/calculated-allocation-confirmation`, used at stage 4 of `bss:journey/profit-participation-calculation` (open register 2, bss2-018).

## Guarantees

1. The team's profit participation is calculated by applying the profit participation rules in force to the product-level P&L view. Scenario: "A team's profit participation is calculated under the rules in force".
2. The calculated allocation is returned to Accounting & financial reporting first, and the team is issued its profit participation only once Accounting & financial reporting has confirmed it against the books. Scenarios: "A team's profit participation is calculated under the rules in force"; "A figure that feeds pay is reviewed and confirmed before issue"; "A figure Accounting & financial reporting does not confirm is not issued" (Financial Advisory 9).
3. No rule is decided, changed or supplied by Business Support: a case no rule in force covers is not calculated and is returned as undecided. Scenario: "A case no rule covers is returned, not decided".
4. Nothing is calculated or issued when no rule is in force. Scenario: "Nothing is calculated when no rule is in force".
5. The calculation allocates nothing for the team, makes no payment and records nothing in the books: how a team uses its share is the team's own decision. Scenario: "The calculation allocates nothing and pays nothing".
6. Nothing is issued to a team or returned as a calculated allocation until the accountable Business Support role has reviewed and approved the calculated result. Scenario: "A figure that feeds pay is reviewed and confirmed before issue" (Financial Advisory 9; the graph's mode).
7. A team that disputes an issued figure has it taken up first in Product economics & profit participation; a dispute about the rules goes on to Accounting & financial reporting, and Business Support supplies no rule. Scenario: "A disputed figure goes first to Financial Advisory, then to Accounting on the rules" (Financial Advisory 9).
8. No profit participation figure is calculated or issued for a product with no profit. Scenario: "No figure is given for a product with no profit" (Financial Advisory 10).
9. Issuing a team's profit participation is approved by a holder of the Profit participation calculator role who is a different person from the one who calculated it. Scenario: "Issue is approved by someone other than the calculator" (third open register, R-01).
10. A service credit or refund counts only through the P&L of the period the books record it in; no closed period is reopened and no calculated or issued figure for a closed period is recalculated for it. Scenario: "A credit or refund counts in the period the books record it" (third open register, P-20).

## Error behaviour

Codes are defined in [`errors.md`](errors.md) or in the Management Team's [`errors.md`](../../../management/knowledge-catalog/contracts/errors.md). Scenarios cover rows 1, 2, 4, 5, 9 and 10; rows 7 and 8 rest on recorded decisions (Q-091; Financial Advisory 1); the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No profit participation rule is in force (precondition 1) | `mgmt.not-ready.profit-participation-rules-not-in-force` (existing, Management) | Nothing is calculated or issued (guarantee 4) | Waits for the rules from Accounting & financial reporting |
| *Proposed.* A case arises that no rule in force covers | `bss.undecided.profit-rule-does-not-cover-case` | Nothing is calculated for that case; Business Support supplies no rule (guarantee 3); the case is returned | Open: waits on the Management Team; where a returned case is taken up is not recorded |
| *Proposed.* A rule turns on a definition that is not set (until the rules carry The Board's definition of profit, C-04, and the reserve rule, P-37, and the reserve percentage is set at the first operating budget) | `mgmt.undecided.profit-definitions-not-set` (existing, Management) | Nothing is calculated on that rule | Waits for Accounting & financial reporting to write C-04 and P-37 into the rules and for the board of directors to set the reserve percentage |
| The person asked to approve the issue is the one who calculated the figure | `bss.not-permitted.issue-approved-by-calculator` (new, third open register, R-01) | Nothing is issued | Another holder of the Profit participation calculator role approves |
| The product still runs on a funding envelope, before any profit (precondition 4) | `bss.not-ready.product-has-no-profit` (survey knock-on notes; replaces `bss.undecided.profit-participation-of-product-on-funding-envelope`, Financial Advisory 10) | No figure is calculated or issued (guarantee 8); the envelope is untouched | Waits until the product has profit |
| *Proposed.* No product-level P&L view has been built for the product (precondition 2) | `bss.not-found.no-p-l-view-built` (existing) | Nothing is calculated | Asks for the view to be built, or waits for the books |
| No cost allocation method is in force as an accounting policy (precondition 3), including when the view was built on the stated interim method labelled provisional | `bss.not-ready.cost-allocation-method-not-in-force` (second confirmation cycle, Q-091, 10 December 2026; replaces `bss.undecided.cost-allocation-method-not-defined`) | Nothing is calculated: a participation that feeds people's pay is never calculated on the interim method (Financial Advisory 2 lets only the P&L view and cost driver analysis use it) | Waits until Accounting & financial reporting has the method in force as an accounting policy (Finance & Investor Relations 10); figures that feed pay are then confirmed against the books before use (`mgmt:capability/calculated-allocation-confirmation`) |
| The calculation is asked for a period that is not closed | `bss.not-ready.period-not-closed` (survey knock-on notes; replaces `bss.undecided.p-l-view-from-open-period` here, Financial Advisory 1) | Nothing is calculated | Waits for the period to be closed |
| Accounting & financial reporting has not yet confirmed the calculated allocation (precondition 5) | `bss.not-ready.allocation-not-confirmed-by-accounting` (survey knock-on notes; replaces `bss.undecided.management-confirmation-of-calculated-allocations`, Financial Advisory 9) | Nothing is issued to the team | Waits for the confirmation |
| Accounting & financial reporting does not confirm the calculated allocation against the books | `bss.declined.allocation-not-confirmed-by-accounting` (survey knock-on notes; Financial Advisory 9) | Nothing is issued to the team; the decline's reason (which team's figure or which total does not agree with the books) is kept with the calculation (open register 2, mgmt2-005) | The calculation is made again, starting from the decline event and its reason (open register 2, mgmt2-006) |
| *Proposed.* The accountable role does not accept the calculated result | `bss.declined.profit-participation-result-not-accepted` | Nothing is issued or returned (guarantee 6) | The calculation is made again |
| *Proposed.* A team's profit participation is asked for and none has been approved yet | `bss.not-ready.profit-participation-result-not-approved` | No unapproved figure is shown as the team's profit participation | Waits for the approval |
| *Proposed.* A team's profit participation is asked for and none has been calculated | `bss.not-found.no-profit-participation-calculated` | Nothing is returned as the team's profit participation | Waits for the calculation |

## Rules enforced

- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: precondition 1 and guarantees 1 to 4. Honoured from this side; the rule is the Management Team's.
- `mgmt:catalog/policy/profit-sharing-follows-team-membership`: guarantee 1.
- Business Support domain map, Decisions from review, "Who handles finance transactions?" and scope decision "Payroll and benefits" (decisions, not rule entries): guarantee 5.
- `pt:catalog/policy/bonus-structure-within-corporate-rules`: guarantee 5 (what a team does with its share is the team's).
- Business Support decisions, Financial Advisory 9, and third open register, R-01 (decisions, not rule entries): guarantees 6 and 9.

## Related capabilities

Edges within `bss:journey/new-product-economics` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/profit-participation-calculation` | requires | `bss:capability/product-p-l-reporting` | Precondition 2 holds only because that capability built the product-level P&L view (its guarantee 1); stage 4 before stage 5 |
| `bss:capability/profit-participation-calculation` | requires | `bss:capability/cost-allocation` | Precondition 3 holds only because that capability assigned the costs by the one method (its guarantee 1); stage 4 before stage 5 |
| `bss:capability/profit-participation-calculation` | precedes | `bss:capability/product-results-explanation` | In the graph; *Proposed:* the issued figure is explained in the team's P&L |
| `bss:capability/profit-participation-calculation` | requires | `mgmt:capability/calculated-allocation-confirmation` | Precondition 5 holds only because that capability confirmed the calculated allocation against the books; used at stage 4 of `bss:journey/profit-participation-calculation`. It replaces the reverse `relates_to` in the Management graph, so there is no `requires` cycle (open register 2, bss2-018, Board answer 2). From `bss:journey/profit-participation-calculation`, not this contract's first journey |

No edge is reported to `mgmt:capability/funding-envelope-accounting` or `mgmt:capability/team-and-consolidated-bookkeeping` (stage 3): they come earlier, but only through the product-level P&L view, and the envelope is not a recorded input (Open question 1). `mgmt:capability/profit-participation-rule-setting` makes precondition 1 true and is not in this journey; that edge belongs to the journeys both are used in.

## Links

- Capability entry: [`../capabilities/profit-participation-calculation.md`](../capabilities/profit-participation-calculation.md)
- Specification: [`../specifications/profit-participation-calculation.feature`](../specifications/profit-participation-calculation.feature)
- Rules: [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md); [`bonus-structure-within-corporate-rules`](../../../product-team/knowledge-catalog/policies/bonus-structure-within-corporate-rules.md)
- Decisions: Management domain map, Decisions from review, "Who owns the profit participation rules?" (Accounting & financial reporting; Business Support applies them); Business Support domain map, Decisions from review, "Who handles finance transactions?"
- Cross-domain contracts it relies on: [`accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules`](../../../management/knowledge-catalog/contracts/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md) (Management Team; the rules in, the calculated allocations back); [`product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md`](product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md) (written in this run; the profit participation out to a Product Team); [`product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md`](product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md) (the profit participation out to the Technical Team; second confirmation cycle, Q-054); [`product-economics-profit-participation-to-team-budget-profit-participation.md`](product-economics-profit-participation-to-team-budget-profit-participation.md) (the Management Team's own share; fourth open register, bss4-047). The product-level P&L view and the allocated costs pass inside the same subdomain, so no cross-domain contract.

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. *Decided 7 December 2026 (Financial Advisory 10):* no figure until the product has profit; stage 5 leaves `bss:journey/new-product-economics` (guarantee 8).
2. *Decided 7 December 2026 (Financial Advisory 9):* Accounting & financial reporting confirms the figures against the books before issue (guarantee 2; precondition 5). *Decided 9 December 2026 (open register bss-027):* the step is `mgmt:capability/calculated-allocation-confirmation`, ai-led-human-approved (secondary deterministic), in-house; its entry, specification and contract are written by `mgmt-finance-investor-relations`. *Decided 10 December 2026 (open register 2):* this capability `requires` it (bss2-018); the confirmed event carries the confirmed outcome only and a decline has its own event with a reason (bss2-020, mgmt2-005, mgmt2-006); what the confirmation tests is set in mgmt2-004 (precondition 5).
3. *Proposed.* When and how often the calculation is made, and what counts as having profit (entry, open questions 5 and 6). It rests only on a closed period (Financial Advisory 1).

Parked:

4. The profit participation rules and most definitions they turn on are not recorded (entry, open question 2). *Decided 11 December 2026 (fourth open register, C-04):* of the two definitions recorded under P-49, profit for profit sharing is Financial Advisory's: the product P&L's operating profit less a reserve share, with losses carried forward. *Decided 11 December 2026 (fourth open register, P-37):* the reserve is a percentage of a product's positive period profit, taken before the team's participation share, set by the board of directors each year with the operating budget (first value at the first operating budget); funding for a product not yet profitable comes from its P-01 envelope, counts as a loss carried forward, and is repaid from later profit before any participation is paid. No reserve percentage is set. *Decided 10 December 2026 (third open register, P-37):* at a wind-down, items received within 90 days after the product ends go to the closing accounts and the participation is finalised after that window.
5. *Proposed.* The profit participation statement is not defined (entry, open question 4).
6. *Proposed.* Whether a calculated allocation can name a member; if so both outputs are personal data and this contract's column changes (entry, open question 7). Needs agreement from `mgmt-finance-investor-relations` and `bss-data-management-security`.
7. Teams without a product, and the destinations with no context-map row: Business Support's own Team budget & profit-share allocation and the Management Team's (entry, open question 8). *Decided 10 December 2026 (second confirmation cycle, Q-054):* the Technical Team receives the same event, `profit-participation-issued`, for its share, one per team per period, under its own cross-domain contract ([`product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md`](product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md)). *Decided 11 December 2026 (fourth open register, bss4-044 A):* one `events` entry per contract, same event id. *Decided 11 December 2026 (bss4-047; P-12):* the Management Team's own share is calculated here, approved by a different person (R-01), confirmed by Accounting & financial reporting and issued to its Team budget & profit-share allocation under [`product-economics-profit-participation-to-team-budget-profit-participation.md`](product-economics-profit-participation-to-team-budget-profit-participation.md); its base is company-wide distributable profit for the financial year, measured once before any team's participation is deducted, paid once a year after the year-end close and outside audit; the Business Support and Technical shares use the same base. Nothing is calculated until the board sets the percentage (none proposed before the first audited yearly accounts). *Decided 11 December 2026 (fifth open register, bss5-052):* Business Support's own share goes to its Team budget & profit-share allocation on a fourth `events` entry, under [`product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation.md`](product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation.md); P-12 and P-08 apply. *Decided 11 December 2026 (bss5-051):* the company-wide base is worked out here from the closed books' total costs and the costs allocated to products, which Accounting & financial reporting supplies on the row widened to "team and corporate books & actuals". Both rows are drawn (Business Support context map).
8. *Decided 10 December 2026 (third open register, P-20):* service credits and refunds enter through the P&L of the period the books record them in (guarantee 10).
9. Record and retention of the result (entry, open question 10); the candidate mode (open question 12).
10. *Proposed.* The Management cross-domain contract asks who governs the returning half, the calculated allocations (its open question 2). This contract states what Business Support returns (Outputs; guarantee 2); whether that needs a contract of its own here is not decided.
