# Round 7 review list: bss-financial-advisory

10 tool designs of your own (28 operations); 20 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/budget-planning-advice

File: `ontologies/business-support/tools/operations/budget-planning-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/budget-planning-advice.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| budget-planning-advice/propose-budget-advice | command | no | - | `bss.not-ready.draft-budget-missing` draft; `bss.undecided.advice-for-other-teams` draft |
| budget-planning-advice/approve-budget-advice | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/operating-budget-planning/draft-budget-for-advice | consumes | That a team asks for budget planning advice, with its draft operating budget or the change to it, and the product results, forecast and recorded spend it has assembled (Financial Advisory 7) | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | pt:subdomain/team-budget-pl | - |
| bss:event/budget-planning-advice/budget-advice | emits | Advice on whether the plan fits the team's operating budget and, when it does not, that alternatives are offered | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | pt:subdomain/team-budget-pl | - |

### bss:tools/operations/cost-allocation

File: `ontologies/business-support/tools/operations/cost-allocation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/cost-allocation.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| cost-allocation/record-cost-allocation | command | yes | - | `bss.not-ready.team-books-and-actuals-not-received` draft |
| cost-allocation/read-cost-allocation | query | yes | - | `bss.not-found.no-cost-allocation-made` draft; `bss.undecided.cost-allocation-readers` draft |

### bss:tools/operations/cost-driver-analysis

File: `ontologies/business-support/tools/operations/cost-driver-analysis.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/cost-driver-analysis.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| cost-driver-analysis/propose-cost-driver-analysis | command | no | G3 proposed | `bss.not-ready.team-books-and-actuals-not-received` draft; `bss.not-found.no-p-l-view-built` draft; `bss.undecided.advice-for-other-teams` draft |
| cost-driver-analysis/approve-cost-driver-analysis | command | yes | G3 proposed | `bss.declined.cost-driver-analysis-not-accepted` draft |
| cost-driver-analysis/read-cost-driver-analysis | query | no | G3 proposed | `bss.not-found.no-cost-driver-analysis-made` draft; `bss.not-ready.cost-driver-analysis-not-approved` draft |

### bss:tools/operations/credit-and-refund-advice

File: `ontologies/business-support/tools/operations/credit-and-refund-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/credit-and-refund-advice.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| credit-and-refund-advice/issue-financial-effect-advice | command | yes | - | `bss.not-ready.credit-or-refund-not-stated` draft; `bss.undecided.delegated-limit-values` draft |
| credit-and-refund-advice/read-financial-effect-advice | query | yes | - | `bss.not-found.no-financial-effect-advice-given` draft |
| credit-and-refund-advice/list-financial-effect-advice | query | yes | - | `bss.not-found.no-financial-effect-advice-given` draft; `bss.undecided.financial-effect-advice-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/credit-and-refund-advice/financial-effect-advice | emits | Advice on the financial effect of a service credit or refund the team is considering or has promised | bss:catalog/contract/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect | pt:subdomain/customer-success-accounts | - |

### bss:tools/operations/expense-advice

File: `ontologies/business-support/tools/operations/expense-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/expense-advice.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| expense-advice/propose-expense-advice | command | no | - | `bss.not-ready.expense-not-stated` draft; `bss.not-ready.draft-budget-missing` draft; `bss.undecided.delegated-limit-values` draft; `bss.undecided.advice-for-other-teams` draft |
| expense-advice/approve-expense-advice | command | yes | G9 part proposed | - |
| expense-advice/hand-over-team-budget | command | yes | - | - |
| expense-advice/list-expense-advice | query | yes | - | `bss.not-found.no-expense-advice-given` draft; `bss.undecided.expense-advice-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/expense-advice/expense-advice | emits | Advice on how an expense affects the team's product economics and budget and, when it does not fit, that alternatives are offered | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | pt:subdomain/team-budget-pl | - |
| bss:event/expense-advice/team-budget-for-sourcing | emits | The budget line and amount the team shared with its request, for sourcing advice | bss:catalog/contract/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets | bss:subdomain/sourcing-purchasing | - |

### bss:tools/operations/funding-and-phasing-options

File: `ontologies/business-support/tools/operations/funding-and-phasing-options.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/funding-and-phasing-options.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| funding-and-phasing-options/propose-alternatives | command | yes | - | `bss.not-ready.plan-and-shortfall-not-stated` draft; `bss.undecided.funding-for-not-yet-profitable-product` draft; `bss.undecided.delegated-limit-values` draft; `bss.undecided.advice-for-other-teams` draft |
| funding-and-phasing-options/issue-alternatives | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/funding-and-phasing-options/alternatives-set-out | emits | Funding, phasing or lower-cost alternatives for a plan that does not fit, as advice | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | pt:subdomain/team-budget-pl | - |

### bss:tools/operations/pricing-advice

File: `ontologies/business-support/tools/operations/pricing-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/pricing-advice.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| pricing-advice/propose-pricing-options | command | yes | G7 proposed | `bss.not-ready.pricing-question-not-stated` draft; `bss.undecided.delegated-limit-values` draft; `bss.not-found.no-cost-driver-analysis-made` draft; `bss.undecided.advice-for-other-teams` draft |
| pricing-advice/approve-pricing-options | command | yes | G7 proposed | `bss.declined.pricing-options-not-accepted` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/pricing-advice/pricing-options-given | emits | Pricing options within the published team pricing limit, and the effect of each, as advice, for an existing product | bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice | pt:subdomain/pricing-subscriptions | - |
| bss:event/pricing-advice/proposed-product-pricing-options-given | emits | Pricing options within the team pricing limit as it would apply, and the effect of each, as advice, for a proposed product | bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice | pt:subdomain/new-product-ontology-proposals | - |
| pt:event/price-setting/pricing-advice-requested | consumes | A request for pricing advice on an existing product, with the pricing question (and, when asked, the option whose effect is wanted); asking is never a gate | bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice | pt:subdomain/pricing-subscriptions | - |
| pt:event/product-business-model-outline/proposed-product-pricing-advice-requested | consumes | A request for pricing advice on a proposed product, with the pricing question; asking is never a gate | bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice | pt:subdomain/new-product-ontology-proposals | - |

### bss:tools/operations/product-p-l-reporting

File: `ontologies/business-support/tools/operations/product-p-l-reporting.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/product-p-l-reporting.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-p-l-reporting/record-product-p-l-view | command | yes | - | `bss.not-ready.team-books-and-actuals-not-received` draft; `bss.undecided.p-l-view-for-team-without-product` draft |
| product-p-l-reporting/read-product-p-l-view | query | yes | - | `bss.not-found.no-p-l-view-built` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/reporting-standards-definition/reporting-standard-published | consumes | Published reporting standard | bss:catalog/contract/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards | bss:subdomain/business-analytics-methods-training | - |

### bss:tools/operations/product-results-explanation

File: `ontologies/business-support/tools/operations/product-results-explanation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/product-results-explanation.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-results-explanation/propose-results-explanation | command | yes | - | `bss.not-found.no-p-l-view-built` draft; `bss.not-found.no-profit-participation-calculated` draft; `bss.not-ready.profit-participation-result-not-approved` draft; `bss.undecided.delegated-limit-values` draft; `bss.not-ready.effect-of-change-not-modelled` draft |
| product-results-explanation/approve-results-explanation | command | yes | G6 part proposed | - |
| product-results-explanation/list-product-results-explanations | query | yes | - | `bss.not-found.no-results-explanation-given` draft; `bss.undecided.results-explanation-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/product-results-explanation/team-p-l-explained | emits | The team's numbers explained: what drove the period's results, how its profit participation was derived and, after a change, what the change does to them | bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation | pt:subdomain/team-budget-pl | - |

### bss:tools/operations/profit-participation-calculation

File: `ontologies/business-support/tools/operations/profit-participation-calculation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/profit-participation-calculation.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| profit-participation-calculation/propose-profit-participation | command | yes | - | `mgmt.undecided.profit-definitions-not-set` draft; `bss.undecided.profit-rule-does-not-cover-case` draft; `bss.not-found.no-p-l-view-built` draft |
| profit-participation-calculation/approve-profit-participation | command | yes | - | `bss.declined.profit-participation-result-not-accepted` draft |
| profit-participation-calculation/issue-profit-participation | command | yes | - | - |
| profit-participation-calculation/hand-over-rules-dispute | command | yes | - | - |
| profit-participation-calculation/read-profit-participation | query | yes | - | `bss.not-ready.profit-participation-result-not-approved` draft; `bss.not-found.no-profit-participation-calculated` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/profit-participation-calculation/profit-participation-issued | emits | A team's profit participation, calculated under the profit participation rules in force | bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation | pt:subdomain/team-budget-pl | - |
| bss:event/profit-participation-calculation/profit-participation-issued | emits | The Technical Team's profit participation, calculated under the profit participation rules in force (one per team per period; Q-054) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation | tech:subdomain/team-budget-profit-share-allocation | - |
| bss:event/profit-participation-calculation/profit-participation-issued | emits | The Management Team's own share of company-wide distributable profit, calculated under the same rules, approved by a different person (R-01) and confirmed by Accounting & financial reporting (fourth open register, bss4-047, P-12) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation | mgmt:subdomain/team-budget | - |
| bss:event/profit-participation-calculation/profit-participation-issued | emits | Business Support's own share of company-wide distributable profit, calculated under the same rules on the P-12 base, approved by a different person (R-01) and confirmed by Accounting & financial reporting (fifth open register, bss5-052) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation | bss:subdomain/team-budget-profit-share-allocation | - |
| bss:event/profit-participation-calculation/calculated-allocation-returned | emits | The calculated allocation: a team's share as calculated under the rules, returned | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | mgmt:subdomain/accounting-financial-reporting | - |
| mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed | consumes | That Accounting & financial reporting has confirmed the calculated allocation against the books (the confirmed outcome only; open register 2, bss2-020) | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | mgmt:subdomain/accounting-financial-reporting | - |
| mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined | consumes | That Accounting & financial reporting has declined to confirm the calculated allocation, with the reason: which team's figure or which total does not agree with the books (open register 2, mgmt2-005 and mgmt2-006) | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | mgmt:subdomain/accounting-financial-reporting | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed | emits | That Accounting & financial reporting has confirmed the calculated allocation against the books (the confirmed outcome only) | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | ontologies/management/tools/operations/calculated-allocation-confirmation.yaml | mgmt-finance-investor-relations |
| mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined | emits | That Accounting & financial reporting has declined to confirm the calculated allocation, with the reason (which test failed and the difference found) | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | ontologies/management/tools/operations/calculated-allocation-confirmation.yaml | mgmt-finance-investor-relations |
| bss:event/profit-participation-calculation/calculated-allocation-returned | consumes | The calculated allocation: a team's share as calculated under the rules, returned | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | ontologies/management/tools/operations/calculated-allocation-confirmation.yaml | mgmt-finance-investor-relations |
| mgmt:event/profit-participation-rule-setting/profit-participation-rules-in-force | emits | The profit participation rules in force, or a change to them | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | ontologies/management/tools/operations/profit-participation-rule-setting.yaml | mgmt-finance-investor-relations |
| bss:event/profit-participation-calculation/profit-participation-issued | consumes | The Management Team's own share of company-wide distributable profit for the period | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation | ontologies/management/tools/operations/profit-share-allocation.yaml | mgmt-team-management |
| mgmt:event/team-and-consolidated-bookkeeping/team-books-and-actuals | emits | Team books and actuals | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals | ontologies/management/tools/operations/team-and-consolidated-bookkeeping.yaml | mgmt-finance-investor-relations |
| bss:event/profit-participation-calculation/profit-participation-issued | consumes | The Business Support Team's own share of company-wide distributable profit, issued once confirmed against the books (P-12) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation | ontologies/business-support/tools/operations/profit-share-allocation.yaml | bss-team-management |
| bss:event/reporting-standards-definition/reporting-standard-published | emits | Published reporting standard | bss:catalog/contract/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards | ontologies/business-support/tools/operations/reporting-standards-definition.yaml | bss-marketing-analytics-enablement |
| bss:event/profit-participation-calculation/profit-participation-issued | consumes | A team's profit participation, calculated under the profit participation rules in force (for the Technical Team: its share of total company profits for the period, one per period) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation | ontologies/technical/tools/operations/profit-share-allocation.yaml | tech-team-management |
| pt:event/operating-budget-planning/draft-budget-for-advice | emits | The team's request for advice with its draft operating budget, or the change to it, with the planned hire in it, and the product results, forecast and recorded spend the team has assembled (Financial Advisory 7) | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | ontologies/product-team/tools/operations/operating-budget-planning.yaml | pt-finance |
| bss:event/budget-planning-advice/budget-advice | consumes | Budget advice, and the offer of alternatives when the plan does not fit | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | ontologies/product-team/tools/operations/operating-budget-planning.yaml | pt-finance |
| bss:event/funding-and-phasing-options/alternatives-set-out | consumes | Funding, phasing or lower-cost alternatives for a plan that does not fit, as advice (Q-053, 10 December 2026) | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | ontologies/product-team/tools/operations/operating-budget-planning.yaml | pt-finance |
| bss:event/expense-advice/expense-advice | consumes | Advice on how an expense affects the team's product economics and budget and, when it does not fit, that alternatives are offered (Q-053, 10 December 2026) | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | ontologies/product-team/tools/operations/operating-budget-planning.yaml | pt-finance |
| pt:event/price-setting/pricing-advice-requested | emits | The pricing advice request: the pricing question and, where wanted, the option whose effect is asked for | bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice | ontologies/product-team/tools/operations/price-setting.yaml | pt-go-to-market |
| bss:event/pricing-advice/pricing-options-given | consumes | Pricing options within the published team pricing limit, and the effect of each, as advice | bss:catalog/contract/pricing-budgeting-expense-advisory-to-pricing-subscriptions-pricing-advice | ontologies/product-team/tools/operations/price-setting.yaml | pt-go-to-market |
| pt:event/product-business-model-outline/proposed-product-pricing-advice-requested | emits | A request for pricing advice for the proposed product, with the pricing question; sent only when the team chooses to ask | bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice | ontologies/product-team/tools/operations/product-business-model-outline.yaml | pt-product-evolution |
| bss:event/pricing-advice/proposed-product-pricing-options-given | consumes | Pricing options and the effect of each for the proposed product, as advice; a conditional input, never a precondition | bss:catalog/contract/pricing-budgeting-expense-advisory-to-new-product-ontology-proposals-pricing-advice | ontologies/product-team/tools/operations/product-business-model-outline.yaml | pt-product-evolution |
| bss:event/product-results-explanation/team-p-l-explained | consumes | Team P&L explained: what drove the period's results, how the team's profit participation was derived and, after a change, what the change does to them | bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation | ontologies/product-team/tools/operations/product-p-l-review.yaml | pt-finance |
| bss:event/profit-participation-calculation/profit-participation-issued | consumes | The team's profit participation for the period, calculated under the profit participation rules in force | bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation | ontologies/product-team/tools/operations/profit-share-allocation.yaml | pt-finance |
| bss:event/credit-and-refund-advice/financial-effect-advice | consumes | Advice on the financial effect | bss:catalog/contract/pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect | ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml | pt-customer-experience |
