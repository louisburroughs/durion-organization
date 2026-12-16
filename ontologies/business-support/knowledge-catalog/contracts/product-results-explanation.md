---
id: bss:catalog/contract/product-results-explanation
status: accepted
steward: bss:role/product-economics-analyst
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/product-results-explanation
graph_nodes: [bss:capability/product-results-explanation]
sources:
  - bss:catalog/capability/product-results-explanation
  - bss:catalog/specification/product-results-explanation
  - bss:catalog/policy/financial-advice-is-advisory
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation
  - bss:catalog/contract/product-p-l-reporting
  - bss:catalog/contract/profit-participation-calculation
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 11)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-055)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-069)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-080)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-095)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-035)
---

# Product results explanation: capability contract

Promises a team an explanation of its numbers: what drove the period's results, how its profit participation was derived and, when the Management Team changes a profit rule or a delegated limit, what the change does to those numbers. It never promises, and never returns, a changed figure, a changed rule or limit, an approval or a decision. Written for `bss:journey/profit-rule-or-limit-change-impact`, stage 3; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Product-level P&L view | The team's product results for the period (glossary, "Product-level P&L view") | Product economics & profit participation (Product P&L reporting, same subdomain) | no | when the period's results are explained |
| The team's profit participation and its derivation | The team's share as calculated, approved and confirmed against the books by Accounting & financial reporting under the rules in force (Profit participation calculation contract, guarantees 1 and 2; Financial Advisory 9) | Product economics & profit participation (Profit participation calculation, same subdomain) | no: per team. *Proposed:* Open whether it can ever name a member (Open question 7) | when the participation is explained; for a change, only when a profit rule changed (Financial Advisory 11) |
| The changed rule or limit, with its effective date | The profit participation rule as the Management Team set it, or the team pricing limit as published in the service catalog, and the date from which it applies (Financial Advisory 11) | Rules: Accounting & financial reporting (Management Team), over the row "profit rules ⇄ allocations". Limits: Service catalog & service levels (Business Support) | no | in this journey: always. The team pricing limit's values are decided (P-31, P-17; the cap a rule under P-03 with no dollar amount until the first operating budget) but not yet published |
| The modelled effect of the change | What the change does to the team's participation, pricing or budget, as a modelled figure before the effective date (Financial Advisory 11) | Product economics & profit participation and Pricing, budgeting & expense advisory (same domain). *Proposed:* What each capability of stage 2 hands over is Open (Open question 1) | no | in this journey: always |
| A team's question or dispute | That a team asks about or disputes a figure, any figure of an explained P&L (second confirmation cycle, Q-095); a dispute comes first to Product economics & profit participation (Financial Advisory 9) | The team (Product Team, or any affected team); a Product Team's dispute arrives from Team budget & P&L (Q-095); a question arrives through Service request intake in `bss:journey/profit-participation-query` | no | when a team asks or disputes |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Team P&L explained | What drove the period's results and how the team's profit participation was derived (specification, scenario 1); also carries the reviewed cost driver analysis | Team budget & P&L (Product Team), as one message, where Profit participation allocation reads it (Financial Advisory 3; Q-089) | no (*Proposed:* subject to Open question 7) |
| The effect of a change, explained | What a changed rule or limit does to the team's numbers, on a modelled figure before the effective date, stating the date, with the rule or limit stated as the Management Team set it (scenarios 2 and 3) | Every affected team: for a Product Team, Team budget & P&L (Financial Advisory 3); for the Technical, Business Support and Management Teams, Team budget & profit-share allocation (Open question 3; open register bss-069) | no |
| A dispute about the rules, passed on | A team's dispute that turns on the rules (Financial Advisory 9) | Accounting & financial reporting (Management Team) | no |
| Explanations prepared, for review before issue | An explanation of figures that feed pay, awaiting a Business Support role's review (Financial Advisory 9) | Product economics analyst (`bss:role/product-economics-analyst`) | *Proposed:* Open |

## Preconditions

1. The figures to be explained exist: a product-level P&L view has been built for the team's product (Product P&L reporting contract, guarantee 1), and, where the participation is explained, the team's profit participation has been calculated, approved and confirmed against the books by Accounting & financial reporting (Profit participation calculation contract, guarantee 2; Financial Advisory 9). Specification, scenario 1.
2. In this journey: the Management Team has changed a profit participation rule or the team pricing limit and set the date from which the change applies (specification, scenarios 2 and 3; Financial Advisory 11; policies `profit-participation-rules-set-by-management-applied-by-business-support` and `delegated-limits-set-by-the-management-team-published-in-the-service-catalog`). The change need not yet be in force: it is explained before the effective date. Business Support never makes this true itself.
3. In this journey: the effect of the change has been modelled for the team (specification, scenario 2; journey map, stage 2). A calculated profit participation is needed for this only when a profit rule changed (Financial Advisory 11).

## Guarantees

1. The team is shown what drove the period's results and how its profit participation was derived from them. Scenario: "A team is walked through its numbers".
2. After a change, the team is shown what the change does to its numbers, and the changed rule or limit is stated as the Management Team set it. Scenario: "A team is shown what a changed rule or limit does to its numbers".
3. Explaining changes nothing: the figures stay as reported, the team books and actuals stay as the Management Team keeps them, and no rule or limit is changed, supplied or waived by the Business Support Team. Scenario: "Explaining the numbers changes none of them".
4. What the team does about its numbers stays with the team; the explanation is never an approval or a refusal. Scenario: "What the team does about its numbers stays with the team".
5. No charge is made for the explanation (domain map, scope decision "Funding"). No scenario.
6. An explanation of figures that feed pay is not given to the team until a Business Support role has reviewed it. Scenario: "An explanation of figures that feed pay is reviewed before the team receives it" (Financial Advisory 9). *Proposed:* The graph's mode is ai-led-human-approved (secondary ai-assisted). The tool design shows the review as `propose-results-explanation` and `approve-results-explanation` (approval before the effect), and `bss.declined.results-explanation-not-accepted` belongs to the approve operation (open register bss-080).
7. Every affected team, the Technical, Business Support and Management Teams included, is told of a change in a profit rule or the team pricing limit, before the effective date, on a modelled figure that states the date. Scenario: "Every affected team is told of a change before it applies" (Financial Advisory 11).
8. A change to the pricing limit alone is explained without a calculated participation. Scenario: "A change to the pricing limit is explained without a calculated participation" (Financial Advisory 11).
9. A team's dispute is taken up first in Product economics & profit participation; a dispute about the rules goes on to Accounting & financial reporting. Scenario: "A disputed figure goes first to Product economics & profit participation" (Financial Advisory 9).
10. The explanation reaches a Product Team as "team P&L explained", in Team budget & P&L. Scenario: "A team is walked through its numbers" (Financial Advisory 3).
11. The explanation of a period's results is given to Product Teams only; a team that is not a Product Team asking about its own share of company profits is answered as a profit participation query, received by Product economics & profit participation (The Board, K-29, 10 December 2026). Scenario: "Another team's question on its share is a profit participation query" (third open register, bss3-035).

It does not guarantee that a team agrees with its numbers, nor that a disputed figure is corrected.

## Error behaviour

Codes are defined in [`errors.md`](errors.md). Rows 5, 6 and 9 rest on decisions (Financial Advisory 9; bss-080; bss3-035); no scenario covers the others; the handling is *Proposed:* shape only, and the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No product-level P&L view has been built (precondition 1) | `bss.not-found.no-p-l-view-built` (existing) | Nothing is explained as the period's results | Asks for the view to be built, or waits for the books |
| *Proposed.* No profit participation has been calculated (precondition 1) | `bss.not-found.no-profit-participation-calculated` (existing) | No derivation is explained | Waits for the calculation |
| *Proposed.* The profit participation has been calculated and not yet approved | `bss.not-ready.profit-participation-result-not-approved` (existing) | No unapproved figure is explained as the team's participation | Waits for the approval |
| *Proposed.* No profit participation rule is in force or set with an effective date (precondition 2) | `mgmt.not-ready.profit-participation-rules-not-in-force` (existing, Management Team) | No effect of a rule is explained | Waits for the Management Team |
| The calculated profit participation has not been confirmed by Accounting & financial reporting (precondition 1) | `bss.not-ready.allocation-not-confirmed-by-accounting` (survey knock-on notes; Financial Advisory 9) | No unconfirmed figure is explained as the team's participation | Waits for the confirmation |
| The reviewing role does not accept a prepared explanation of figures that feed pay (guarantee 6) | `bss.declined.results-explanation-not-accepted` (survey knock-on notes; Financial Advisory 9) | Nothing is given to the team | The explanation is prepared again |
| *Proposed.* The limit whose change is to be explained has no value (precondition 2) | `bss.undecided.delegated-limit-values` (existing) | No effect is stated against a limit with no value | Open: the values are decided (P-31) but not yet published, and the cap has no dollar amount (P-03) |
| *Proposed.* The effect of the change has not been modelled for the team (precondition 3) | `bss.not-ready.effect-of-change-not-modelled` | No effect is explained | Waits for stage 2; what it hands over is Open (Open question 1) |
| The explanation of a period's results (not of a change) is asked for a team that is not a Product Team | None: not an error. Product results explanation covers Product Teams only; another team's question about its own share of company profits is a profit participation query (`bss:journey/profit-participation-query`; for the Technical Team, the Q-054 contract). It replaces `bss.undecided.results-explanation-for-other-teams`, which retires (third open register, bss3-035) | No explanation of a period's results is given to that team here (guarantee 11). A change is still explained to every affected team (guarantee 7) | Asks its question as a profit participation query |
| *Proposed.* The review afterwards finds an explanation that was wrong (explanations with no pay-related figure, while the mode stays AI-autonomous for them) | `bss.undecided.results-explanation-found-wrong-at-review` | Open | Open: whether such explanations are reviewed before issue is not stated |
| *Proposed.* Explanations given are asked for and none has been given | `bss.not-found.no-results-explanation-given` | Nothing is returned | Nothing to review |

A team's dispute is no longer an error: it follows the route in guarantee 9 (Financial Advisory 9), and the figure stays as reported until the route ends. The destination is settled (Financial Advisory 3). `bss.undecided.disputed-figure-route` and `bss.undecided.results-explanation-destination` are no longer raised here. Under the wide reading confirmed on 10 December 2026 (second confirmation cycle, Q-095), Financial Advisory 9 covers every figure of an explained P&L, not only one that feeds pay, so `bss.undecided.disputed-figure-route` retires; the dispute arrives on the row "Dispute of a figure in an explained P&L, from Team budget & P&L".

## Rules enforced

- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: precondition 2, guarantees 2 and 3. Honoured from this side; the rule is the Management Team's.
- `bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog`: precondition 2, guarantees 2 and 3.
- `bss:catalog/policy/financial-advice-is-advisory`: guarantee 4.
- Business Support domain map, Decisions from review, "Who handles finance transactions?" (a decision, not a rule entry): guarantee 3, for the books.

## Related capabilities

Edges within `bss:journey/profit-rule-or-limit-change-impact` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/profit-participation-calculation` | precedes | `bss:capability/product-results-explanation` | A calculated participation is required only for a profit-rule change, not for a change to the pricing limit (Financial Advisory 11), so the edge is not `requires` for the journey as a whole (in the graph) |
| `bss:capability/pricing-advice` | precedes | `bss:capability/product-results-explanation` | Stage 2 comes before stage 3. Not `requires`: no source says what Pricing advice hands to the explanation (Open question 1) |
| `bss:capability/budget-planning-advice` | precedes | `bss:capability/product-results-explanation` | Stage 2 comes before stage 3; the same |
| `bss:capability/product-results-explanation` | precedes | `pt:capability/price-setting` | Stage 3 comes before stage 4. Not `requires`: the team may set its prices without the explanation (guarantee 4) |
| `bss:capability/product-results-explanation` | precedes | `pt:capability/operating-budget-planning` | Stage 3 comes before stage 4; the same |

No edge is reported to the stage 1 capabilities (`mgmt:capability/profit-participation-rule-setting`, `mgmt:capability/delegated-limit-setting`, `bss:capability/delegated-limits-publication`): precondition 2 rests on them, but they reach this capability only through stage 2 in this journey.

## Links

- Capability entry: [`../capabilities/product-results-explanation.md`](../capabilities/product-results-explanation.md)
- Specification: [`../specifications/product-results-explanation.feature`](../specifications/product-results-explanation.feature)
- Rules: [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md); [`delegated-limits-set-by-the-management-team-published-in-the-service-catalog`](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md); [`financial-advice-is-advisory`](../policies/financial-advice-is-advisory.md)
- Decisions: Business Support domain map, Decisions from review ("Who handles finance transactions?"; "Who sets the limits for outside buying, delegated signature and team pricing?") and scope decision "Funding"
- Cross-domain contracts it relies on: [`product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md`](product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md), over the row "team P&L explained, profit participation". That contract already exists, so none was written; its "Team P&L explained" row is marked Open and can now be filled from this contract (it was not edited in this run). The P&L view, the participation and the modelled effect pass inside the Financial Advisory domain (a shared model).

## Open questions

For the steward (the answer would change a stage or a specification outcome):

1. What stage 2 hands to the explanation (entry, open question 1). That the effect is modelled before the effective date is decided (Financial Advisory 11).
2. *Decided 7 December 2026 (Financial Advisory 3):* Team budget & P&L, as "team P&L explained"; Profit participation allocation reads it there (Q-089) (guarantee 10).
3. *Decided 7 December 2026 (Financial Advisory 11):* every affected team (guarantee 7). *Decided 9 December 2026 (open register bss-069, bss-055):* it lands in Team budget & profit-share allocation in each of the Technical, Business Support and Management Teams; the rows exist. No link exists, and none is drawn, between a team pricing limit and the operating budget or profit share: only the notice of a change to the limit is drawn, as this row.
4. *Decided 7 December 2026 (Financial Advisory 9):* the dispute route (guarantee 9).
5. *Decided 7 December 2026 (Financial Advisory 9):* reviewed before issue when the figures feed pay (guarantee 6). The graph's mode is ai-led-human-approved (bss-080).

Parked:

6. Whether an explanation is given unasked on every change or only on request (entry, open question 5).
7. Whether the explanation can name a member (entry, open question 7). Needs agreement from `bss-data-management-security`.
8. Record and retention of the explanation (entry, open question 8).
9. The cross-domain contract's "Team P&L explained" row is filled from this contract (round 6).
10. What "its numbers" are for a change to the outside-buying or signature limit (entry, Exceptions).
