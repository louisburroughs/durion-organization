---
id: bss:catalog/capability/profit-participation-calculation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [bss:capability/profit-participation-calculation]
sources:
  - mgmt:rag/organizational-operating-model
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 1)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-027)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-081)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-095)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-018)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-020)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-021)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-004)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-005)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-006)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-01, P-20, P-37, P-42, P-49, bss3-035)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-044, bss4-047, bss4-065, C-04, P-12, P-37, R-05)
---

# Profit participation calculation

Calculates each team's profit participation under the Management Team's profit rules and issues the result to the team.

This entry is a draft of a **candidate** capability (`props.status: candidate`, `basis: map` in the graph). Nothing here is agreed until the steward approves it.

## Where it sits

Subdomain **Product economics & profit participation**, in the **Financial Advisory** domain of the Business Support Team (`bss:subdomain/product-economics-profit-participation`). The domain map gives the subdomain "calculating each team's profit participation under the Management Team's rules".

The graph relates the capability to four other places:

- **Finance & Investor Relations** (Management Team), for the exchange of profit rules and allocations. The rules sit in Accounting & financial reporting (Management domain map, Decisions from review, "Who owns the profit participation rules?"); the context maps carry "profit rules ⇄ allocations" (Business Support) and "Profit participation rules out; calculated allocations back" (Management).
- **Profit participation allocation** (Product Team, Finance), **Team budget & profit-share allocation** (Technical Team) and **Team budget & profit-share allocation** (Business Support Team), each the destination of the amount that is allocated there.

The graph does not relate it to the Management Team's own profit-share allocation, although `bss:journey/profit-participation-calculation` says every team receives its figure. *Decided 11 December 2026 (fourth open register, bss4-047):* the Management Team's own share is calculated here and issued to its Team budget & profit-share allocation (`mgmt:subdomain/team-budget`); the graph edge and the context-map row are still to be added (Open questions, 8).

## Roles

All roles are candidates from the graph; none is agreed.

- **Accountable:** Profit participation calculator (`bss:role/profit-participation-calculator`). *Decided 10 December 2026 (third open register, R-01):* issuing a team's profit participation is approved by a holder of this role who is a different person from the one who calculated it.
- **Contributing:** Product economics analyst (`bss:role/product-economics-analyst`), for the product-level P&L the calculation starts from. *Decided 11 December 2026 (fourth open register, R-05 A):* the Service credit financial advisor (`bss:role/service-credit-financial-advisor`) no longer contributes; its link to this capability is removed from the graph (the steward's change), and it stays accountable for Credit and refund advice only. Since P-20 the effect of a credit or refund comes through the books.
- **On the other sides:** Financial controller (`mgmt:role/financial-controller`), named by the journey maps for the rules and the returned allocations; Profit participation steward (`pt:role/profit-participation-steward`) in a Product Team.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**, secondary mode **deterministic**, provider **in-house**. Reason given there: "The calculation follows Management's rules in code, but each result feeds people's pay, so an accountable role approves it before issue."

It was decided on 7 December 2026 (steward survey, Financial Advisory 9) that figures that feed pay are reviewed by a Business Support role **and** confirmed against the books by Accounting & financial reporting (Management Team) before they are issued to a team. A team that disputes a figure takes it first to Product economics & profit participation, then to Accounting & financial reporting on the rules.

## Starts when

A product-level P&L view exists for the product for a closed period (Financial Advisory 1) and the profit participation rules in force apply to it.

It was decided on 7 December 2026 (Financial Advisory 10) that no profit participation figure is given for a proposed or pre-profit product until it has profit, and that stage 5 ("Inclusion in profit participation") leaves `bss:journey/new-product-economics`, the journey this entry was first written for.

## Ends when

The calculated allocation has been reviewed by the accountable Business Support role, returned to Accounting & financial reporting and confirmed there against the books, and the team has then been issued its profit participation (Financial Advisory 9). The capability ends with a confirmed figure issued: it allocates nothing inside the team and pays nothing.

## Exceptions

- **The product still runs on a funding envelope, before any profit.** No figure is calculated or issued until the product has profit (Financial Advisory 10). Whether the rules need a pre-profit rule of their own is for Accounting & financial reporting.
- **Accounting & financial reporting does not confirm the figure against the books.** Nothing is issued to the team; the figure is calculated again (Financial Advisory 9). The decline carries a reason in words, saying which team's figure or which total does not agree with the books (which of the confirmation's tests failed and the difference found, with no personal data), and arrives on its own event, `mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined`, which starts the recalculation (decided 10 December 2026, open register 2, mgmt2-005 and mgmt2-006).
- **A team disputes its figure.** The dispute comes first to Product economics & profit participation; a dispute about the rules then goes to Accounting & financial reporting (Financial Advisory 9).
- **No profit participation rule is in force.** Nothing is calculated (Management cross-domain contract for the rules, Error behaviour).
- **A case no rule covers**, or a rule that turns on a definition that is not set (distributable profit, losses, reserves). Business Support supplies no rule of its own; the case goes back as undecided (same contract, Permitted interactions and Error behaviour).
- **The period is not closed.** No product-level P&L view is built for it (Financial Advisory 1), so nothing is calculated.
- **No cost allocation method is in force.** A participation that feeds people's pay is not calculated on the interim method, even though the P&L view and cost driver analysis may use it labelled provisional (Financial Advisory 2): the method is an accounting policy set in Accounting & financial reporting and must be in force (Finance & Investor Relations 10). Decided 10 December 2026 (second confirmation cycle, Q-091); the code is `bss.not-ready.cost-allocation-method-not-in-force`. *Decided 11 December 2026 (fifth open register, P-29 A; X6):* the method is direct costs only, so corporate costs are not allocated to products (matching P-12's base); it is set out by Accounting & financial reporting as an accounting policy, and until it is in force there the interim method and its "provisional" label stay.
- **A team questions its figure.** The route is set out above; the journey is `bss:journey/profit-participation-query`, not covered here. A team that is not a Product Team asking about its own share of company profits uses the same route, not Product results explanation (third open register, bss3-035).
- **A service credit or refund** (decided 10 December 2026, third open register, P-20): it counts through the P&L, booked as a cost, lowering profit and participation in the period the books record it (The Board, K-23, 10 December 2026: a cost, not a lowering of revenue; replaces P-20's wording); a closed period is never reopened. Nothing is added to the calculation apart from the books.
- **Lost card chargebacks and services revenue** (decided 11 December 2026, fifth open register, P-09 A): lost chargebacks and their fees are costs of the product that made the sale, and revenue from services sold with or for a product is that product's revenue; both count in the product's P&L for participation.
- **A profit share or bonus portion is held back** (decided 11 December 2026, fifth open register, P-28 A): it stays in the team's share and is carried into its next allocation. The issued figure is not recalculated, and the held portion does not change the next period's participation. The time limit after which it lapses back to the company is for The Board to set; needs evidence on deferred-pay rules (US federal, the states where members work; Canada differs).
- **A product that is wound down** (decided 10 December 2026, P-37): supplier invoices or receipts received within 90 days after the product ends go to the closing accounts, and the team's participation is finalised after that window.

## Rules it depends on

- [Profit participation rules are set by the Management Team and applied by Business Support](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (`mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support`, Management Team, draft): the rules sit in Accounting & financial reporting; Business Support applies them and returns the calculated allocations.
- [Which profits a member shares in follows the team the member belongs to](../../../management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md) (Management Team, draft). This capability calculates a team's share, not a member's; the rule is linked because it says which profits a team's members share in.
- [The team sets its own bonus structure, within corporate rules](../../../product-team/knowledge-catalog/policies/bonus-structure-within-corporate-rules.md) (Product Team, draft): what a team does with its share is the team's, in Profit participation allocation; not this capability's.

Not rule entries, but recorded in the domain maps: finance transactions (the books, payables, payroll) sit with the Management Team (Business Support domain map, Decisions from review, "Who handles finance transactions?"; scope decision "Payroll and benefits"), so this capability records nothing in the books and pays nothing; and a Product Team allocates its own share to marketing, bonuses or R&D (Product Team domain map, Profit participation allocation).

The profit participation rules themselves are in no knowledge catalog (the Management policy's open questions; Product Team domain map, open question 4).

## Used by

- `bss:journey/new-product-economics`, "Setting up the economics of a new product", **stage 5**, "Inclusion in profit participation". By the decision of 7 December 2026 (Financial Advisory 10) this stage leaves the journey; the use is to be removed from the graph.
- Other Business Support journeys: `bss:journey/profit-participation-calculation` (stages 3, 4 and 5), `bss:journey/profit-participation-query` (2 and 4), `bss:journey/credit-refund-financial-effect` (6), `bss:journey/product-end-economics` (5), `bss:journey/profit-rule-or-limit-change-impact` (2), `bss:journey/profit-share-allocation` (1).
- Management Team journeys: `mgmt:journey/profit-participation-determination` (2), `mgmt:journey/profit-participation-rule-change` (5), `mgmt:journey/product-financial-wind-down` (5), `mgmt:journey/profit-share-bonus-payout` (1), `mgmt:journey/mgmt-profit-share-allocation` (1).
- Product Team journey: `pt:journey/profit-share-allocation` (2). Technical Team journey: `tech:journey/profit-share-allocation-cycle` (1).

Only the first was examined for this draft.

## Specification

[`../specifications/profit-participation-calculation.feature`](../specifications/profit-participation-calculation.feature)

## Contract

[`../contracts/profit-participation-calculation.md`](../contracts/profit-participation-calculation.md) (draft). The hand-over to a Product Team is in the cross-domain contract [`product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md`](../contracts/product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md) (draft); the hand-over to the Technical Team in [`product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md`](../contracts/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation.md) (draft; Q-054); the hand-over of the Management Team's own share in [`product-economics-profit-participation-to-team-budget-profit-participation.md`](../contracts/product-economics-profit-participation-to-team-budget-profit-participation.md) (draft; fourth open register, bss4-047).

## Open questions

1. *Decided 7 December 2026 (Financial Advisory 10):* no figure until the product has profit; stage 5 leaves `bss:journey/new-product-economics`. From which point a product counts as having profit, and whether the rules need a pre-profit rule, is for Accounting & financial reporting (`mgmt-finance-investor-relations`).
2. **The rules themselves are not recorded**, nor are most of the definitions they turn on: cost allocation, payout timing (Management policy, open questions). P-49 (third open register) recorded two definitions of profit. *Decided 11 December 2026 (fourth open register, C-04):* profit for profit sharing is Financial Advisory's definition, the product P&L's operating profit less a reserve share, with losses carried forward. *Decided 11 December 2026 (P-37):* the reserve is a percentage of a product's positive period profit, taken before the team's participation share; The Board sets it each year with the operating budget and states the first value at the first operating budget; funding for a product not yet profitable comes from its P-01 envelope, counts as a loss carried forward, and is repaid from later profit before any participation is paid. No reserve percentage is set. Writing both into the rules is Accounting & financial reporting's (`mgmt-finance-investor-relations`); until the rules carry them and the reserve is set, a rule that turns on them still stops with `mgmt.undecided.profit-definitions-not-set`. The calculation cannot be specified beyond "under the rules in force". Where the cost allocation method is set is decided (7 December 2026, Management, Finance & Investor Relations 10): an accounting policy in Accounting & financial reporting, which Business Support advises on and applies; its content is still not recorded.
3. *Decided 7 December 2026 (Financial Advisory 9):* Accounting & financial reporting confirms the calculated figures against the books before they are issued to the team; so the allocation is returned first and the figure is issued after confirmation. *Decided 9 December 2026 (open register bss-027, mgmt-077):* the confirming step is `mgmt:capability/calculated-allocation-confirmation`, `part_of` Accounting & financial reporting, mode ai-led-human-approved with secondary deterministic, provider in-house; a person there confirms before the figures issue. The tool design has two operations after the review, return (`approve-profit-participation`) and, once the confirmation is consumed, issue (`issue-profit-participation`) (bss-081). The issued figure reaches a Product Team in Team budget & P&L, where Profit participation allocation reads it (Financial Advisory 3; bss-095). *Decided 10 December 2026 (open register 2):* stage 4 of `bss:journey/profit-participation-calculation` uses `mgmt:capability/calculated-allocation-confirmation`, and this capability `requires` it; the reverse `relates_to` is replaced, so there is no `requires` cycle (bss2-018, Board answer 2). The issue consumes `mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed`, which carries the confirmed outcome only; a decline travels on `calculated-allocation-declined` with its reason, consumed by the propose operation (bss2-020, mgmt2-005, mgmt2-006). The confirmation tests three things only: each team's results used equal its closed results in the books, the sum of the shares equals the participation total the rules give on the closed consolidated results, and the rules version applied is the one in force; it does not re-judge how the rules were applied to a team, which keeps the Financial Advisory 9 dispute route (mgmt2-004; the Management Team's step). The issued profit participation itself, not only the explanation, lands in Team budget & P&L (bss2-021).
4. **The profit participation statement is not defined.** The context map lists it as a message still to define as a catalog entry ("Next steps", 2). What is issued to a team is described here only as "its profit participation".
5. **When and how often the calculation is made.** Not recorded. It rests on a view for a closed period only (Financial Advisory 1).
6. **When the new product enters the calculation**: once it has profit (Financial Advisory 10); what counts as having profit is not recorded.
7. **Whether a calculated allocation ever names a member.** The maps say "each team's share" (Management cross-domain contract, open question 3). Treated here as per team and not personal data; if it can name a member, it is personal data and feeds a person's pay.
8. **Teams without a product.** The domain map says "each team's profit participation"; the Technical and Business Support Teams are funded by a share of company profits, and the graph gives no destination in the Management Team. What the calculation starts from for those teams (there is no product-level P&L) is not recorded. No context-map row carries profit participation to Business Support's own Team budget & profit-share allocation or to the Management Team's. *Decided 10 December 2026 (second confirmation cycle, Q-054):* the Technical Team's share is issued on the same event as every team's, one per team per period, under its own cross-domain contract. *Decided 10 December 2026 (third open register, P-42, R-23):* the Management Team's share is a percentage of distributable profit that the Management Team proposes yearly and the board sets; the budget steward prepares and the Financial controller supplies figures. *Decided 11 December 2026 (fourth open register, bss4-047; C5 closed):* this capability calculates that share, under the same rules as every team's, approved by a different person (R-01), confirmed by Accounting & financial reporting and issued on `profit-participation-issued` to `mgmt:subdomain/team-budget` under its own cross-domain contract; R-23's "supplies the figures" means the Financial controller's inputs and confirmation, not the arithmetic. *Decided 11 December 2026 (P-12):* the base is company-wide distributable profit for the financial year (all products' distributable profit minus corporate costs not allocated to a product), measured once before any team's participation is deducted, and paid once a year after the year-end close and the outside audit; the Business Support and Technical shares use the same base; no percentage is proposed until the first audited yearly accounts, so nothing is calculated until then (`mgmt.not-ready.management-profit-share-not-calculated` on the Management side). *Decided 11 December 2026 (fifth open register, bss5-052):* Business Support's own share is issued on the same event to its Team budget & profit-share allocation, under its own cross-domain contract; P-12 and P-08 apply. *Decided 11 December 2026 (bss5-051):* the corporate costs not allocated to a product are worked out here, from the closed books' total costs and the costs allocated to products that Accounting & financial reporting supplies on the row widened to "team and corporate books & actuals". Still open: the context-map rows to the Management Team and to Business Support's own budget. *Decided 11 December 2026 (bss4-044 A):* one event, one `events` entry per contract. *Decided 10 December 2026 (bss3-035):* a non-Product team's question about its own share is a profit participation query; the Management Team's row for it is not drawn (third open register, `FINAL-SET.md` section 8.2, R2-4.5).
9. *Decided 10 December 2026 (third open register, P-20):* **service credits and refunds** enter through the P&L, in the period the books record them; a closed period is never reopened. *Decided 11 December 2026 (fourth open register, R-05 A):* the Service credit financial advisor no longer contributes to this capability.
10. **Is the result recorded, and for how long?** Not stated. A figure that feeds pay is likely a company record; retention would sit with Records management & retention (`bss-data-management-security`) and no source in the RAG covers it.
11. **Tax or accounting treatment of profit participation** (US federal and state; Canada) is not this capability's and has no source in the RAG beyond the Management notes on bonus pay. Nothing is stated here.
12. **The mode and the role names are candidates.**
