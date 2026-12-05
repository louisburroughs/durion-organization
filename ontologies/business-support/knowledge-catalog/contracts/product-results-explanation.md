---
id: bss:catalog/contract/product-results-explanation
status: draft
steward: TBD
version: 0.1.0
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
---

# Product results explanation: capability contract

Promises a team an explanation of its numbers: what drove the period's results, how its profit participation was derived and, when the Management Team changes a profit rule or a delegated limit, what the change does to those numbers. It never promises, and never returns, a changed figure, a changed rule or limit, an approval or a decision. Written for `bss:journey/profit-rule-or-limit-change-impact`, stage 3; the capability's other journeys were not examined (capability entry, "Used by").

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Product-level P&L view | The team's product results for the period (glossary, "Product-level P&L view") | Product economics & profit participation (Product P&L reporting, same subdomain) | no | when the period's results are explained |
| The team's profit participation and its derivation | The team's share as calculated and approved under the rules in force (Profit participation calculation contract, guarantees 1 and 2) | Product economics & profit participation (Profit participation calculation, same subdomain) | no: per team. Open whether it can ever name a member (Open question 7) | when the participation is explained |
| The changed rule or limit | The profit participation rule as the Management Team set it, or the delegated limit as published in the service catalog | Rules: Accounting & financial reporting (Management Team), over the row "profit rules ⇄ allocations". Limits: Service catalog & service levels (Business Support) | no | in this journey: always. The limits have no values yet |
| The modelled effect of the change | What the change does to the team's participation, pricing or budget, as modelled at stage 2 | Product economics & profit participation and Pricing, budgeting & expense advisory (same domain). What each capability of stage 2 hands over is Open (Open question 1) | no | in this journey: always |
| A team's question | That a team asks about a figure | Open: the row runs out to the team only; a question arrives through Service request intake in `bss:journey/profit-participation-query` | no | Open (Open question 5) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Team P&L explained | What drove the period's results and how the team's profit participation was derived (specification, scenario 1) | Over the row "team P&L explained, profit participation": Profit participation allocation (Product Team context map). The graph says Team budget & P&L (Open question 2) | no (subject to Open question 7) |
| The effect of a change, explained | What a changed rule or limit does to the team's numbers, with the rule or limit stated as the Management Team set it (scenario 2) | As above; in this journey the candidate roles Team finance steward and Pricing steward (Product Team). No row reaches Pricing & subscriptions (Open question 2) | no |
| Explanations given, for review | Open: nothing records a review or a record of the explanation (Open questions 6 and 8) | Candidate role Product economics analyst | Open |

## Preconditions

1. The figures to be explained exist: a product-level P&L view has been built for the team's product (Product P&L reporting contract, guarantee 1), and, where the participation is explained, the team's profit participation has been calculated and approved (Profit participation calculation contract). Specification, scenario 1.
2. In this journey: the Management Team has changed a profit participation rule or a delegated limit, and the change is in force or published (specification, scenario 2; policies `profit-participation-rules-set-by-management-applied-by-business-support` and `delegated-limits-set-by-the-management-team-published-in-the-service-catalog`). Business Support never makes this true itself.
3. In this journey: the effect of the change has been modelled for the team (specification, scenario 2; journey map, stage 2).

## Guarantees

1. The team is shown what drove the period's results and how its profit participation was derived from them. Scenario: "A team is walked through its numbers".
2. After a change, the team is shown what the change does to its numbers, and the changed rule or limit is stated as the Management Team set it. Scenario: "A team is shown what a changed rule or limit does to its numbers".
3. Explaining changes nothing: the figures stay as reported, the team books and actuals stay as the Management Team keeps them, and no rule or limit is changed, supplied or waived by the Business Support Team. Scenario: "Explaining the numbers changes none of them".
4. What the team does about its numbers stays with the team; the explanation is never an approval or a refusal. Scenario: "What the team does about its numbers stays with the team".
5. No charge is made for the explanation (domain map, scope decision "Funding"). No scenario.
6. The accountable role can review the explanations given, after they are given. This follows the capability's candidate mode in the graph, not a rule; no scenario covers it (Open question 6).

It does not guarantee that a team agrees with its numbers, nor that a disputed figure is corrected: where a dispute goes is Open (Open question 4).

## Error behaviour

Codes are new unless marked existing; the new ones are in this run's notes for [`errors.md`](errors.md). No scenario covers any of these; the handling is *Proposed:* shape only, and the `undecided` ones stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| No product-level P&L view has been built (precondition 1) | `bss.not-found.no-p-l-view-built` (existing) | Nothing is explained as the period's results | Asks for the view to be built, or waits for the books |
| No profit participation has been calculated (precondition 1) | `bss.not-found.no-profit-participation-calculated` (existing) | No derivation is explained | Waits for the calculation |
| The profit participation has been calculated and not yet approved | `bss.not-ready.profit-participation-result-not-approved` (existing) | No unapproved figure is explained as the team's participation | Waits for the approval |
| No profit participation rule is in force (precondition 2) | `mgmt.not-ready.profit-participation-rules-not-in-force` (existing, Management Team) | No effect of a rule is explained | Waits for the Management Team |
| The limit whose change is to be explained has no value (precondition 2) | `bss.undecided.delegated-limit-values` (existing) | No effect is stated against a limit with no value | Open: the limits have no values yet |
| The effect of the change has not been modelled for the team (precondition 3) | `bss.not-ready.effect-of-change-not-modelled` | No effect is explained | Waits for stage 2; what it hands over is Open (Open question 1) |
| The team disputes a figure that was explained to it | `bss.undecided.disputed-figure-route` | The figure stays as reported (guarantee 3); nothing is decided for the team | Open: waits on Open question 4. The candidate journey `bss:journey/profit-participation-query` starts at Service request intake |
| The explanation is for a team that is not a Product Team | `bss.undecided.results-explanation-for-other-teams` | Open: no context-map row carries an explanation to that team | Open: waits on Open question 3 |
| The explanation is to arrive somewhere other than where the row ends (Team budget & P&L, Pricing & subscriptions) | `bss.undecided.results-explanation-destination` | The explanation is given only over the recorded row | Open: waits on Open question 2 |
| The review afterwards finds an explanation that was wrong | `bss.undecided.results-explanation-found-wrong-at-review` | Open | Open: waits on Open question 6 |
| Explanations given are asked for and none has been given | `bss.not-found.no-results-explanation-given` | Nothing is returned | Nothing to review |

## Rules enforced

- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`: precondition 2, guarantees 2 and 3. Honoured from this side; the rule is the Management Team's.
- `bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog`: precondition 2, guarantees 2 and 3.
- `bss:catalog/policy/financial-advice-is-advisory`: guarantee 4.
- Business Support domain map, Decisions from review, "Who handles finance transactions?" (a decision, not a rule entry): guarantee 3, for the books.

## Related capabilities

Edges within `bss:journey/profit-rule-or-limit-change-impact` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/product-results-explanation` | requires | `bss:capability/profit-participation-calculation` | Precondition 1 (the participation and its derivation exist) and precondition 3 hold only because the calculation produced the figure under the rules (its guarantees 1 and 2) |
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

1. What stage 2 hands to the explanation, and whether the effect of a change is modelled before the changed rule has been applied to a real period (entry, open question 1). Would change precondition 3 and the edges to Pricing advice and Budget planning advice.
2. Where the explanation arrives: Profit participation allocation (the Product Team context map's row), Team budget & P&L (the graph), or also Pricing & subscriptions (this journey's Pricing steward) (entry, open question 2). Would change the outputs and scenario 2.
3. Which teams are explained to: the journey says each affected team; rows exist only for Product Teams (entry, open question 3). Would add scenarios and context-map rows.
4. What happens when a team disputes its numbers (entry, open question 4). Would add a scenario and, if a person must step in before the team relies on anything, change the mode.
5. Whether the explanation is reviewed by a person before the team receives it, given that the figures feed people's pay (entry, open question 6). Would change guarantee 6 and the mode.

Parked:

6. Whether an explanation is given unasked on every change or only on request (entry, open question 5).
7. Whether the explanation can name a member (entry, open question 7). Needs agreement from `bss-data-management-security`.
8. Record and retention of the explanation; the candidate role names (entry, open questions 8 and 9).
9. The cross-domain contract's "Team P&L explained" row is still Open there.
10. What "its numbers" are for a change to the outside-buying or signature limit (entry, Exceptions).
