---
id: pt:catalog/contract/budget-tracking-and-variance
status: accepted
steward: pt:role/team-finance-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/budget-tracking-and-variance
graph_nodes: [pt:capability/budget-tracking-and-variance]
sources:
  - pt:catalog/capability/budget-tracking-and-variance
  - pt:catalog/specification/budget-tracking-and-variance
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/operating-budget-planning
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget
  - bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports
  - bss:catalog/policy/usage-is-not-a-basis-for-charging
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 10)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 6)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-055)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-027)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-130)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-047, P-15, P-20, R-09)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (R-14)
---

# Budget tracking and variance: capability contract

Promises a Product Team that it can see its actuals against its agreed budget, and whether the budget covers a need that has arisen, and that seeing it decides nothing. Written for `pt:journey/budget-revision`, stage 1 ("Statement of the unplanned need and its cost"); the capability's other journeys were read for inputs and triggers only. The capability sits in **Team budget & P&L** (`pt:subdomain/team-budget-pl`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed operating budget | The budget the actuals and the need are set against | Team budget & P&L (`pt:capability/operating-budget-planning`) | no | always |
| The spend report | The team's expense and company-card spend for the period, as issued | Payables (Management Team), over `mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget` | *Proposed:* Open; flagged yes until decided: whether the report shows which person claimed or spent is open in that contract. Held in Payables | for a comparison |
| The usage report | The team's use of Business Support's services for the period, as counts per team and service; no group under 5 is reported (P-15) | Service usage & demand reporting (Business Support Team), over `bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports`. Read in the team by its budget steward, the Team finance steward, for its own team's report only (third open register, R-09, The Board, 10 December 2026; that the Product Team's budget steward is `pt:role/team-finance-steward`, with no new role, is confirmed by the fourth open register, R-14, The Board, 11 December 2026) | no | *Proposed:* Open: what it adds to the comparison (question 5) |
| The tracked capacity cost | What running the product cost in cloud and technology capacity, read by DevOps from the providers' own usage and cost figures | DevOps (Product Team), on the existing row "DevOps \| Team budget & P&L \| Capacity cost" (third open register, pt3-047 `capacity-cost-tracking-source-undefined`, retired with `pt-product-development`'s Proposal) | no | for a comparison; this capability reconciles it against the spend the Management Team reports back |
| Reports of purchase spend | What the team has bought and committed | Purchasing & outside services; Team purchasing coordinator (same domain) | no | for a comparison |
| Revenue and cost actuals | What the product earned and cost in the period, from the books (Finance 8) | Accounting & financial reporting (Management Team), on the context-map row "Actuals from the books, including issued credits and refunds as costs"; no cross-domain contract yet (question 3) | no | for a comparison, and to work out the remaining budget |
| The cost of issued service credits and refunds | Part of the actuals from the books: once issued through central billing, it reduces net subscription profit (Finance 10). It is booked as a cost in the period the books record it (K-23), and a closed period is never reopened (third open register, P-20, The Board, 10 December 2026; draft) | Accounting & financial reporting (Management Team), with the actuals | *Proposed:* Open: no, if only totals are carried | for a comparison |
| The unplanned need and its cost | A need the budget may not cover, with what it would cost | Team finance steward; Team purchasing coordinator. *Proposed:* Open: whether any member may state it (question 7) | no | to set a need against the budget |
| The decision back on a funding request | Whether, and how much, extra funding is granted, for a running team's shortfall or a new product's first budget | Product portfolio management (Management Team), which answers with Capital planning (`mgmt:capability/investment-case-management`), as the event `mgmt:event/investment-case-management/funding-request-decided` under `pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests` (Finance 9; The Board's confirmation 9, 10 December 2026) | no | after each funding request the team sent |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The comparison | Actuals against the agreed budget for the period, with the variances | Team budget & P&L; Team finance steward; the Product Team | *Proposed:* Open, following the spend report |
| The stated need set against the budget | The need, its cost, and whether what remains of the agreed budget, worked out from the latest actuals, covers it (covers / does not cover); a shortfall is made known (Finance 8 and 9) | The Product Team, for the stages of the journey that follow; Team finance steward | no |
| A recorded deferral or refusal | That the team deferred or refused a need it could not cover (Finance 9) | Team budget & P&L | no |
| A funding request for a running team's shortfall | The stated need, its cost and the shortfall (Finance 9; pt-055) | Product portfolio management (Management Team), as the event `pt:event/budget-tracking-and-variance/extra-funding-requested` under the two-way cross-domain contract `pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests`, on the row "Funding requests; the decision back" (pt2-027) | no |
| The recorded decision back | The decision on a funding request, recorded against the request it answers, for the team's consensus on any revision of its budget (confirmation 9) | Team budget & P&L; Team finance steward | no |

Apart from the funding request, nothing leaves the team from this capability; the decision back returns here on the same two-way row. The comparison reaches Business Support's advisors only as part of the product results, forecast and recorded spend the team assembles and shares when it asks for advice, on the row "Team budget & P&L | expense, budget and funding advice" (Financial Advisory 7); a financial risk reaches Enterprise risk only inside the team's one risk report (L3). Neither is an output of this capability (question 4, settled).

## Preconditions

1. The team has an agreed operating budget (scenarios "Actuals are compared with the agreed budget and the variances are known to the team" and "An unplanned need and its cost are set against what remains of the budget"; made true by `pt:capability/operating-budget-planning`).
2. For a comparison: the spend report for the period has been issued to the team (first scenario; made true by `mgmt:capability/team-spend-reporting`).
3. To set a need against the budget: the need and its cost have been stated (second scenario; journey stage 1).
4. For a comparison, and to work out the remaining budget: the revenue and cost actuals for the period have come back from the books (scenarios "Actuals are compared with the agreed budget and the variances are known to the team" and "An unplanned need and its cost are set against what remains of the budget"; Finance 8; made true by `mgmt:capability/team-and-consolidated-bookkeeping`).

## Guarantees

1. The comparison shows the actuals for the period against the agreed budget, includes the expense and company-card spend that was reported, and makes the variances known to the team (scenario "Actuals are compared with the agreed budget and the variances are known to the team").
2. For a stated need, the team knows whether what remains of the agreed budget covers it (scenario "An unplanned need and its cost are set against what remains of the budget").
3. It decides nothing: the budget is unchanged until the team agrees a change by consensus, and no purchase, hire or spending is approved or stopped by a comparison (scenario "A variance or an uncovered need changes nothing by itself"; `pt:catalog/invariant/consensus-not-voting`).
4. The comparison shows no actual that the reports do not hold, is not a record in the books, and the spend report it reads approves nothing (scenario "The spend report informs the comparison and approves nothing"; `mgmt:catalog/policy/spend-reported-back-to-each-team`, point 4).

5. The remaining budget is worked out from the latest actuals from the books, and a shortfall is made known to the team (scenario "An unplanned need and its cost are set against what remains of the budget"; Finance 8 and 9).
6. A deferral or refusal of a need is recorded here; a revised draft budget goes to the team's consensus, and extra funding is a separate funding request to Product portfolio management, never carried inside a comparison or a results report. This capability sends that request for a running team's shortfall (pt-055, 9 December 2026; the operation `request-extra-funding`), and the operation `record-need-deferral` records a deferral or refusal (scenarios "A deferral or refusal of a need is recorded in budget tracking" and "Covering a shortfall goes through a revised budget or a separate funding request"; Finance 9).
7. An issued service credit or refund is in the comparison as a cost from the books that reduces net subscription profit; one decided but not issued is not (scenario "An issued credit or refund reaches the team from the books as a cost"; Finance 10).
8. The decision back on a funding request, whether it was sent from here or from Operating budget planning, is received and recorded here against the request it answers (operation `record-funding-decision`). Recording it changes no budget and opens no vacancy: a grant is taken into the budget only by a revision the team agrees by consensus (scenario "The decision back on a funding request is recorded and changes no budget"; Finance 9; The Board's confirmation 9, 10 December 2026; `pt:catalog/invariant/consensus-not-voting`).

It promises nothing about which variances are flagged for the team's decision or about the periods compared (questions 1 and 2).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The team has no operating budget to compare with (precondition 1) | `pt.not-ready.operating-budget-missing` | No comparison and no result is given | Set the team's operating budget first |
| The spend report for the period has not been issued (precondition 2) | `mgmt.not-found.spend-report-not-issued` | No comparison is given for that period; earlier comparisons are unchanged | Ask again once Payables has issued the report |
| A need is to be set against the budget and its cost has not been stated (precondition 3) | `pt.not-ready.unplanned-need-cost-not-stated` (*new*) | No result is given; the budget is unchanged | State the need and its cost, then ask again |
| A comparison is looked for and none exists for the period | `pt.not-found.budget-comparison-not-found` (*new*) | Nothing is returned | Have the comparison made |
| *Proposed.* The caller asks which variances call for the team's decision, or whether one is a matter for the Management Team | `pt.undecided.variance-thresholds-undefined` (*new*) | Every variance is shown; none is ranked on an assumed threshold | Stop and raise the open question (question 1) |
| *Proposed.* The comparison is asked for a period no rule defines | `pt.undecided.budget-tracking-period-undefined` (*new*) | Open | Stop and raise the open question (question 2) |
| The actuals for the period have not come back from the books (precondition 4) | `pt.not-ready.actuals-not-received` | No comparison is given for that period, and no remaining budget is worked out; earlier comparisons are unchanged | Ask again once the books have sent the actuals |

No longer raised here (second confirmation cycle, 10 December 2026, Q-130): `pt.undecided.budget-comparison-handover-not-agreed`, retired with no replacement (open question 4).

Failures of the spend report and the usage report themselves are defined by the Management and Business Support contracts, not here.

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 3.
- `mgmt:catalog/policy/spend-reported-back-to-each-team` (the Management Team's rule; honoured from the team's side): guarantee 4.
- `bss:catalog/policy/usage-is-not-a-basis-for-charging`: the usage report enters as use, never as a charge (Inputs).
- The absence of an approval rests on the candidate mode in the graph (deterministic), not on a catalog rule.
- Precondition 4 and guarantees 5 to 7 rest on the steward survey decisions Finance 8 to 10 (Product Team, Decisions from review).

## Related capabilities

Edges within `pt:journey/budget-revision` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/budget-tracking-and-variance` | parallel_with | `pt:capability/revenue-and-cost-forecasting` | Both in stage 1, "Statement of the unplanned need and its cost"; no source shows either using the other's output |
| `pt:capability/budget-tracking-and-variance` | precedes | `bss:capability/funding-and-phasing-options` | Stage 1 before stage 2. Mere order: nothing requires the team to ask for advice |
| `pt:capability/budget-tracking-and-variance` | precedes | `bss:capability/budget-and-limit-guidance` | Stage 1 before stage 2 |
| `pt:capability/budget-tracking-and-variance` | requires | `mgmt:capability/team-and-consolidated-bookkeeping` | Revenue and cost actuals for the comparison come back from the books, and remaining budget is worked out from the latest actuals (steward survey, Finance 8). Not in this journey; listed for the graph |

Not reported: `requires` on `pt:capability/operating-budget-planning` (it makes precondition 1 true, but in this journey it is used at stage 3, after this capability; the edge would contradict the stage order).

## Links

- Capability entry: [`../capabilities/budget-tracking-and-variance.md`](../capabilities/budget-tracking-and-variance.md)
- Specification: [`../specifications/budget-tracking-and-variance.feature`](../specifications/budget-tracking-and-variance.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`spend-reported-back-to-each-team`](../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md); [`usage-is-not-a-basis-for-charging`](../../../business-support/knowledge-catalog/policies/usage-is-not-a-basis-for-charging.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Management domain map, "Who owns employee expenses, company cards and financial fraud?"; Product Team domain map, "Which Product Team subdomain decides a service credit or refund for a customer?".
- Cross-domain contracts it relies on: [`payables-to-team-budget-pl-spend-against-budget`](../../../management/knowledge-catalog/contracts/payables-to-team-budget-pl-spend-against-budget.md) (Management Team's); [`service-usage-demand-reporting-to-team-budget-pl-usage-reports`](../../../business-support/knowledge-catalog/contracts/service-usage-demand-reporting-to-team-budget-pl-usage-reports.md) (Business Support's). [`team-budget-pl-to-product-portfolio-management-funding-requests`](team-budget-pl-to-product-portfolio-management-funding-requests.md) (Product Team's; pt2-027). None is written for the row "Team budget & P&L | Purchasing & outside services | spend within budget": it is inside one domain.

## Open questions

For the steward: none that would change this journey's stages, the capability's owner or a scenario above.

Parked:

1. **Variance thresholds**, and when a variance becomes a matter for the Management Team.
2. **The budget period and the reporting period.**
3. Settled (Finance 8 and 10): revenue and cost actuals, with the cost of issued credits and refunds, come from Accounting & financial reporting. The context-map row "Actuals from the books, including issued credits and refunds as costs" carries them; its cross-domain contract is not written yet. Settled (third open register, P-20, The Board, 10 December 2026; draft): a credit or refund counts through the P&L as a cost (K-23), lowering profit and participation in the period the books record it; a closed period is never reopened. Reconciling DevOps' tracked capacity cost against the spend reported back sits here (pt3-047; Finance's round-3 consent).
4. Settled (open register 2, Q-130, consent of `bss-financial-advisory`; confirmed by The Board, 10 December 2026): the comparison leaves the team only inside the team's own request for advice (Financial Advisory 7, on the row "Team budget & P&L | expense, budget and funding advice", narrowed under Q-089); the dispute row is not a second route; Enterprise risk receives only the team's risk report (L3). `pt.undecided.budget-comparison-handover-not-agreed` is retired with no replacement.
5. **What the usage report adds to the comparison.**
6. Settled in part (Finance 8): the agreed budget goes to Accounting & financial reporting and the team makes the comparison from the actuals. Settled (conflict 6): the books register the agreed budget once; Payables reads it there and compares all spend, supplier spend included, against it, and does not hold it.
7. **Who may state an unplanned need.**
8. **Personal data** if the spend report shows spend by person; **people costs and supplier spend** in the comparison; **carry-over of unspent profit-share funds**.
9. Settled (The Board's confirmation 9, 10 December 2026): the decision back on a funding request is answered by Product portfolio management with Capital planning (`mgmt:capability/investment-case-management`) and received here (guarantee 8).
