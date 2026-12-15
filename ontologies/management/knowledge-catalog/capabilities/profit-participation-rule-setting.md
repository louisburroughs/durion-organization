---
id: mgmt:catalog/capability/profit-participation-rule-setting
status: accepted
steward: mgmt:role/financial-controller
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/profit-participation-rule-setting]
sources:
  - ontologies/management/domain-models/domain-map.md (Accounting & financial reporting row; Decisions from review, the profit participation and profit sharing rows; open question 5)
  - ontologies/management/domain-models/context-map.md (Business Support Team and Accounting & financial reporting)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/domain-models/domain-map.md (open question 4)
  - mgmt:rag/organizational-operating-model
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 10)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-077)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-01, P-20, P-42, P-49, R-23)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (C-04, C-08, P-12, P-37, bss4-047)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-03, P-04, P-09, P-29, P-33)
---

# Profit participation rule-setting

Defines and maintains the profit participation rules that Business Support applies when it calculates each team's share.

This entry is written for the journey *Moving an employee between teams* (`mgmt:journey/employee-transfer-between-teams`, stage 3), where the rules are what says which profits the moved employee shares in. The other uses of the capability (the rule-change lifecycle, the yearly determination, a new venture's set-up) are listed under Used by and are covered only as far as the same rules and decisions reach.

## Where it sits

Accounting & financial reporting subdomain, Finance & Investor Relations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The calculation of each team's share under the rules sits in Business Support's Product economics & profit participation subdomain; allocating a team's resulting share sits in each team's own Profit participation allocation or Team budget & profit-share allocation subdomain; an individual employee's eligibility set-up sits in Payroll & benefits (see [HR/payroll system configuration](hr-payroll-system-configuration.md)).

## Roles

- Accountable: Financial controller (`mgmt:role/financial-controller`).
- Contributing: Management Team budget steward (`mgmt:role/management-budget-steward`), as liaison on profit participation figures for the Management Team's own share; Board member (`mgmt:role/board-member`), in the approval by the board as a group of the profit rules the Management Team is paid under.
- In the journeys that use it: the Profit participation calculator (Business Support Team) receives the rules in force; in *Moving an employee between teams*, the Payroll and benefits administrator works beside the Financial controller in stage 3.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: the rules decide what members earn, so people must set and stand behind them; AI models their effects.

## Starts when

- A team, Business Support or the Management Team raises a need to change the profit participation rules (trigger of `mgmt:journey/profit-participation-rule-change`). No capability covers receiving that request (gap, stage 1).
- In *Moving an employee between teams*: two teams have agreed that an employee moves, the role, pay and agreement are updated (stage 2), and the rule on which profits the employee now shares in is needed (stage 3).

## Ends when

- For a rule or a change: the rules are approved, published and applied from a stated period (outcome of `mgmt:journey/profit-participation-rule-change`), and are made known to Business Support.
- In *Moving an employee between teams*: the rule in force that applies to the move is made known, so that the employee's profit-share eligibility can match the new team (journey outcome). Where no rule covers the case, it ends with the open question raised, not with an answer.

## Exceptions

Settled by a recorded decision:

- A rule that the Management Team is paid under has not been approved by the board: it is not in force ([policy](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md), point 3).
- A proposed rule would give Product Team members a share in corporate profits, or would change base pay: it is outside the recorded decisions ([policy](../policies/profit-sharing-follows-team-membership.md), points 1 and 2).
- A team disagrees with a rule or with how it was applied. Settled (Financial Advisory 9): a dispute goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules.

Not settled; each is an open question:

- The year of a move: the rule's wording, which is not yet published (split by time is settled: Human Resources 14).
- A rule for the Product, Business Support or Technical Team shares awaits approval and nothing says who approves it.
- No rules are in force yet (the rules are in no knowledge catalog).

## Rules it depends on

- [Profit participation rules are set by the Management Team and applied by Business Support](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (Management Team, draft).
- [Which profits a member shares in follows the team the member belongs to](../policies/profit-sharing-follows-team-membership.md) (Management Team, draft).
- [Published roles and base pay](../policies/published-roles-and-base-pay.md) (Management Team, draft): base pay stays the published rate.
- [Bonus structure within corporate rules](../../../product-team/knowledge-catalog/policies/bonus-structure-within-corporate-rules.md) (Product Team, draft): a team's own bonus structure is the team's; whether the "corporate rules" it must fit are part of the profit participation rules is open.

## Used by

- `mgmt:journey/employee-transfer-between-teams`, stage 3, "Change of profit-share eligibility (corporate to product, or the reverse)".
- Also, per the graphs and not covered by this entry beyond the shared rules: `mgmt:journey/profit-participation-rule-change` (stages 2 and 4), `mgmt:journey/profit-participation-determination` (stage 2), `mgmt:journey/venture-financial-setup` (stage 3), `mgmt:journey/business-model-revision` (stage 3), `mgmt:journey/profit-share-bonus-payout` (stage 1), `mgmt:journey/mgmt-profit-share-allocation` (stage 1); `bss:journey/profit-participation-calculation` (stages 1 and 4), `bss:journey/profit-participation-query` (stage 5), `bss:journey/profit-rule-or-limit-change-impact` (stage 1), `bss:journey/profit-share-allocation` (stage 1); `pt:journey/profit-share-allocation` (stage 1); `tech:journey/profit-share-allocation-cycle` (stage 1).

## Specification

[`../specifications/profit-participation-rule-setting.feature`](../specifications/profit-participation-rule-setting.feature)

## Contract

[`../contracts/profit-participation-rule-setting.md`](../contracts/profit-participation-rule-setting.md) (draft). Cross-domain: [`../contracts/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md`](../contracts/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules.md) (draft).

## Open questions

1. **The year of a move: settled in principle.** In the year of a move, profit share is split by time in each team, product-to-product moves included, under a rule Accounting & financial reporting publishes and the eligibility set-up requires (Human Resources 14, 7 December 2026). The rule's wording is not yet published; until it is, the contract returns `mgmt.not-ready.profit-participation-rules-not-in-force` for that period (`mgmt.undecided.profit-share-apportionment-in-year-of-move` retired, open register 2, Confirmation 16).
2. **Approval of the other teams' rules.** Who approves the profit participation rules for the Product, Business Support and Technical Team shares is not stated (gap in `mgmt:journey/profit-participation-rule-change`, stage 3). Only the board's approval of the rules the Management Team is paid under is decided.
3. **The Management Team's share: answered** (The Board, P-42 and R-23, third open register, 10 December 2026, draft): a percentage of distributable profit, proposed yearly by the Management Team and set by the board; the Management Team budget steward prepares and the Financial controller supplies the figures. No percentage is proposed until the profit definitions are agreed ([policy](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md), point 6). The base and timing are now drafted (The Board, fourth open register, P-12, 11 December 2026): company-wide distributable profit for the financial year, measured once before any team's participation, the same base for the Business Support and Technical shares, paid once a year after the year-end close and the outside audit; no percentage until the first audited yearly accounts. The share is calculated in Business Support's Profit participation calculation and confirmed by Accounting & financial reporting (bss4-047); the Financial controller's part under R-23 is the booked results and their confirmation, not the arithmetic (C5 closed).
4. **The rules themselves.** Drafted in the [policy](../policies/profit-participation-rules-set-by-management-applied-by-business-support.md), points 4 to 8: distributable profit is the product P&L's operating profit less a reserve share, with losses carried forward (The Board, C-04, fourth open register, 11 December 2026, replacing the third register's P-49 wording); credits and refunds are booked as a cost in the period booked (The Board, K-23, 10 December 2026: the Product Team's Finance 10 kept; P-20 and P-49 changed to match); funding envelopes in two steps (C-08); the reserve is a percentage of a product's positive period profit, taken before the team's share, set by the board of directors each year with the operating budget, and funding for a product not yet profitable is a loss carried forward repaid before any participation (fourth register P-37). Still open: the reserve's percentage (set at the first operating budget), payout timing for the Product Teams' shares and the percentages (Product Team domain map, open question 4). `mgmt.undecided.profit-definitions-not-set` can narrow to those once the policy is agreed. Settled since: participation of a product that ends is settled to its end date (Finance & Investor Relations 7, 7 December 2026), read with the third register's P-37: supplier invoices and receipts reaching central accounting within 90 days after the end date are booked to the closing accounts, so the last participation is final only after that window (see [Period close](period-close.md)); the cost allocation method is an accounting policy of this subdomain (Finance & Investor Relations 10; see [Accounting policy maintenance](accounting-policy-maintenance.md)). *Fifth open register* (The Board, 11 December 2026, draft; policy points 6, 8, 9 and 10): the reserve figure is decided later, at the first operating budget (P-03); the Management Team's percentage waits for the first audited yearly accounts (P-04); lost card chargebacks and their fees, and services revenue, count in the product's profit and loss (P-09); a product is charged its direct costs only (P-29); the shares are measured once on company-wide distributable profit and are not charged to the product's profit and loss (P-33).
5. **What this capability does in a single move.** The graph description is about defining and maintaining rules; the journey uses the capability at the moment one employee's eligibility changes. This entry reads that use as "the rule in force that applies to the move is made known", with no fact about the employee crossing into Finance & Investor Relations. Whether the journey instead means a rule decision per move is not stated.
6. **How the rule reaches Payroll & benefits.** No context-map row carries profit participation rules or eligibility between Accounting & financial reporting and Payroll & benefits (the only row is "Payroll costs", the other way). Both are in the Management Team but in different domains, so only an agreed message may cross.
7. **Receiving a change need and settling a disagreement.** No capability receives a request to change the rules (gap in `mgmt:journey/profit-participation-rule-change`, stage 1). *Settled:* a team's dispute goes first to Product economics & profit participation, then to Accounting & financial reporting on the rules (Business Support decision Financial Advisory 9).
8. **Confirmation of calculated allocations: settled.** Figures that feed pay are reviewed by a Business Support role and confirmed against the books by Accounting & financial reporting before issue (Financial Advisory 9; Finance & Investor Relations agrees). The capability that confirms is [`mgmt:capability/calculated-allocation-confirmation`](calculated-allocation-confirmation.md) in this subdomain (open register items mgmt-077 and bss-027, confirmed 9 December 2026).
9. **Legal and tax treatment.** How a profit share paid to an employee is treated for wages, tax and benefit plans (US federal and the states involved, which are not listed; then Canada) is not stated here: no source for it was gathered for this capability (see [Bonus payout](bonus-payout.md) for what is held on paying a bonus).
