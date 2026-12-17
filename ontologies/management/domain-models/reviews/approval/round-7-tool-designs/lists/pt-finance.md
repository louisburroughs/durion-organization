# Round 7 review list: pt-finance

14 tool designs of your own (67 operations); 33 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/bonus-structure-design

File: `ontologies/product-team/tools/operations/bonus-structure-design.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/bonus-structure-design.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| bonus-structure-design/check-corporate-rule-fit | query | yes | - | `pt.undecided.corporate-bonus-rules-undefined` draft |
| bonus-structure-design/propose-bonus-structure | command | yes | - | `pt.undecided.corporate-bonus-rules-undefined` draft |
| bonus-structure-design/record-bonus-structure | command | yes | - | `pt.undecided.corporate-bonus-rules-undefined` draft |
| bonus-structure-design/propose-bonus-allocations | command | yes | - | `pt.undecided.bonus-portion-remainder` draft |
| bonus-structure-design/hand-over-bonus-allocations | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/bonus-structure-design/bonus-allocations-agreed | emits | The bonus allocations, a correction, or nothing allocated: the bonus each member is to be paid, with the team and the period they are for | pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations | mgmt:subdomain/payroll-benefits | - |
| pt:event/bonus-structure-design/bonus-structure-agreed | emits | The team's bonus structure: the structure the team agreed by consensus | pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure | pt:subdomain/responsibilities-tmlus | - |

### pt:tools/operations/budget-tracking-and-variance

File: `ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/budget-tracking-and-variance.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| budget-tracking-and-variance/record-budget-comparison | command | yes | - | `pt.undecided.budget-tracking-period-undefined` draft |
| budget-tracking-and-variance/read-budget-comparison | query | yes | - | `pt.undecided.variance-thresholds-undefined` draft |
| budget-tracking-and-variance/record-unplanned-need | command | yes | - | - |
| budget-tracking-and-variance/check-need-against-budget | query | no | - | `pt.undecided.budget-tracking-period-undefined` draft |
| budget-tracking-and-variance/record-need-deferral | command | no | - | - |
| budget-tracking-and-variance/request-extra-funding | command | no | - | - |
| budget-tracking-and-variance/record-funding-decision | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/budget-tracking-and-variance/extra-funding-requested | emits | A running team's funding request: the stated need, its cost and the shortfall against the agreed budget (Finance 9; pt-055; pt2-027) | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/investment-case-management/funding-request-decided | consumes | The decision back on a team's funding request: whether, and how much, extra funding is granted (Finance 9; confirmation 9) | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/team-spend-reporting/spend-report | consumes | The team's supplier, expense and company-card spend for the period, set against its budget, as information | mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget | mgmt:subdomain/payables | - |
| bss:event/team-usage-reporting/usage-report | consumes | The team's usage report for the period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports | bss:subdomain/service-usage-demand-reporting | - |

### pt:tools/operations/financial-risk-reporting

File: `ontologies/product-team/tools/operations/financial-risk-reporting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/financial-risk-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| financial-risk-reporting/propose-financial-risk-report | command | yes | P1 proposed | `pt.undecided.financial-risk-criteria-undefined` draft |
| financial-risk-reporting/approve-financial-risk-report | command | no | P1 proposed; G1 proposed | - |
| financial-risk-reporting/decline-financial-risk-report | command | no | - | - |
| financial-risk-reporting/read-financial-risk-report | query | yes | G1 proposed; G5 part proposed | `pt.undecided.financial-risk-report-handover-not-agreed` draft |
| financial-risk-reporting/hand-over-financial-risk-report | command | no | P1 proposed; G1 proposed; G5 part proposed | - |

### pt:tools/operations/marketing-fund-allocation

File: `ontologies/product-team/tools/operations/marketing-fund-allocation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/marketing-fund-allocation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| marketing-fund-allocation/propose-marketing-commitment | command | yes | - | `pt.undecided.marketing-commitment-beyond-marketing-portion` draft; `pt.undecided.profit-share-split-without-distributable-profit` draft |
| marketing-fund-allocation/record-marketing-commitment | command | yes | - | `pt.undecided.marketing-fund-carry-over` draft |
| marketing-fund-allocation/read-marketing-fund | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/marketing-fund-allocation/marketing-fund-committed | emits | The committed marketing fund, available to Marketing | pt:catalog/contract/profit-participation-allocation-to-marketing-marketing-fund | pt:subdomain/marketing | - |

### pt:tools/operations/operating-budget-planning

File: `ontologies/product-team/tools/operations/operating-budget-planning.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/operating-budget-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| operating-budget-planning/check-hire-budget-fit | query | no | - | `pt.undecided.hire-budget-procedures-undefined` draft |
| operating-budget-planning/record-alternative-decision | command | yes | - | - |
| operating-budget-planning/propose-revised-budget | command | yes | - | - |
| operating-budget-planning/approve-budget-decision | command | yes | - | - |
| operating-budget-planning/hand-over-agreed-budget | command | yes | - | - |
| operating-budget-planning/request-extra-funding | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/operating-budget-planning/draft-budget-for-advice | emits | The team's request for advice with its draft operating budget, or the change to it, with the planned hire in it, and the product results, forecast and recorded spend the team has assembled (Financial Advisory 7) | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | bss:subdomain/pricing-budgeting-expense-advisory | - |
| bss:event/budget-planning-advice/budget-advice | consumes | Budget advice, and the offer of alternatives when the plan does not fit | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | bss:subdomain/pricing-budgeting-expense-advisory | - |
| bss:event/funding-and-phasing-options/alternatives-set-out | consumes | Funding, phasing or lower-cost alternatives for a plan that does not fit, as advice (Q-053, 10 December 2026) | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | bss:subdomain/pricing-budgeting-expense-advisory | - |
| bss:event/expense-advice/expense-advice | consumes | Advice on how an expense affects the team's product economics and budget and, when it does not fit, that alternatives are offered (Q-053, 10 December 2026) | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | bss:subdomain/pricing-budgeting-expense-advisory | - |
| pt:event/operating-budget-planning/agreed-budget-handed-over | emits | The operating budget, or an agreed change to it, as the team recorded it after its consensus (Finance 8; pt2-027) | pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget | mgmt:subdomain/accounting-financial-reporting | - |
| pt:event/operating-budget-planning/extra-funding-requested | emits | A funding request for a new product's first budget: the need for funding beyond what the team holds, with its cost (Finance 9; pt-055; pt2-027) | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | mgmt:subdomain/product-portfolio-management | - |

### pt:tools/operations/outside-service-contracting

File: `ontologies/product-team/tools/operations/outside-service-contracting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/outside-service-contracting.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| outside-service-contracting/request-contract | command | yes | - | `pt.undecided.vendor-contract-handover-not-agreed` draft |
| outside-service-contracting/request-vendor-check | command | yes | - | - |
| outside-service-contracting/record-agreed-terms | command | yes | - | `pt.undecided.vendor-contract-handover-not-agreed` draft |
| outside-service-contracting/check-signature-limit | query | yes | - | `bss.undecided.delegated-limit-values` draft |
| outside-service-contracting/hand-over-contract-for-signature | command | yes | - | `bss.undecided.delegated-limit-values` draft; `pt.undecided.vendor-contract-handover-not-agreed` draft |
| outside-service-contracting/withdraw-contract | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/outside-service-contracting/vendor-check-requested | emits | The team's request for a vendor security check: which vendor, for what purchase or renewal, with the vendor's evidence | bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check | bss:subdomain/security-policy-risk | - |
| bss:event/vendor-selection-guidance/vendor-selection-guidance | consumes | Guidance on the criteria and steps for the team's choice of vendor, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/vendor-management | - |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | consumes | The signed-off result of a vendor security check (passed, not passed), as advice before the team's choice; never an approval of the purchase | bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check | bss:subdomain/security-policy-risk | - |

### pt:tools/operations/product-p-l-review

File: `ontologies/product-team/tools/operations/product-p-l-review.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-p-l-review.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-p-l-review/read-explained-p-l | query | yes | - | `mgmt.undecided.team-books-readers` draft |
| product-p-l-review/record-p-l-reading | command | yes | G2 proposed | `pt.undecided.p-l-reading-found-wrong-at-review` draft |
| product-p-l-review/read-p-l-reading | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/product-results-explanation/team-p-l-explained | consumes | Team P&L explained: what drove the period's results, how the team's profit participation was derived and, after a change, what the change does to them | bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation | bss:subdomain/product-economics-profit-participation | - |

### pt:tools/operations/product-purchasing

File: `ontologies/product-team/tools/operations/product-purchasing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/product-purchasing.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-purchasing/check-purchase-fit | query | yes | - | `mgmt.undecided.outside-buying-limit-not-defined` draft |
| product-purchasing/request-budget-and-limit-guidance | command | yes | - | - |
| product-purchasing/propose-order | command | yes | G2 proposed | `mgmt.undecided.outside-buying-limit-not-defined` draft; `pt.undecided.purchase-contract-before-order` draft; `pt.undecided.vendor-contract-handover-not-agreed` draft |
| product-purchasing/approve-order | command | yes | P4 proposed; G1 proposed | `mgmt.undecided.outside-buying-limit-not-defined` draft; `pt.undecided.order-approval-route` draft; `pt.undecided.unattended-routine-buy` draft |
| product-purchasing/request-order-under-shared-contract | command | yes | P4 proposed | `pt.not-ready.order-not-approved` draft |
| product-purchasing/decline-order | command | no | G2 proposed | `pt.declined.order-not-accepted` draft |
| product-purchasing/read-order | query | no | G1 proposed; G2 proposed | `pt.not-ready.order-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/product-purchasing/budget-and-limit-guidance-request | emits | The team's request for budget and limit guidance: the planned buying and, only if the team chooses, the budget line and amount | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/sourcing-purchasing | - |
| bss:event/delegated-limits-publication/published-limits | consumes | The limits for outside buying, delegated contract signature and team pricing as they stand in the service catalog | bss:catalog/contract/service-catalog-service-levels-to-purchasing-outside-services-service-catalog | bss:subdomain/service-catalog-service-levels | - |
| bss:event/budget-and-limit-guidance/budget-and-limit-guidance | consumes | Guidance on how the team's planned buying fits within its budget and the published outside-buying limits and, when it does not fit the budget, a pointer to alternatives (advice only) | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/sourcing-purchasing | - |
| bss:event/sourcing-options-advice/sourcing-options | consumes | The sourcing routes open to the team for its need, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/sourcing-purchasing | - |
| bss:event/quote-comparison/quote-comparison | consumes | A like-for-like comparison of the vendor quotes the team provided, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/sourcing-purchasing | - |
| bss:event/purchase-requirements-definition/purchase-requirements-drafts | consumes | Draft purchase requirements and a draft request the team can send to vendors, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/sourcing-purchasing | - |
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held | consumes | The contract with a vendor every product depends on, and what it covers | mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors | mgmt:subdomain/procurement | - |

### pt:tools/operations/profit-share-allocation

File: `ontologies/product-team/tools/operations/profit-share-allocation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/profit-share-allocation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| profit-share-allocation/propose-split | command | yes | - | `pt.undecided.profit-share-split-without-distributable-profit` draft; `pt.undecided.profit-share-use-or-remainder-undefined` draft |
| profit-share-allocation/record-agreed-split | command | yes | - | `pt.not-found.profit-share-split-not-found` draft; `pt.undecided.profit-share-split-revision` draft |
| profit-share-allocation/read-split | query | no | - | `pt.not-found.profit-share-split-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/profit-participation-calculation/profit-participation-issued | consumes | The team's profit participation for the period, calculated under the profit participation rules in force | bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation | bss:subdomain/product-economics-profit-participation | - |

### pt:tools/operations/purchase-submission-for-payment

File: `ontologies/product-team/tools/operations/purchase-submission-for-payment.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/purchase-submission-for-payment.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| purchase-submission-for-payment/record-receipt-confirmation | command | yes | - | `pt.undecided.partial-or-disputed-delivery` draft |
| purchase-submission-for-payment/hand-over-purchase-for-payment | command | yes | G1 part proposed; G5 proposed | `pt.undecided.payment-before-receipt` draft; `pt.undecided.partial-or-disputed-delivery` draft; `pt.undecided.invoice-matching-place` draft |
| purchase-submission-for-payment/read-purchase-submission | query | no | G1 part proposed | `pt.not-found.purchase-submission-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/purchase-submission-for-payment/purchase-for-payment | emits | The purchase for payment: that the team made a purchase within its limits and received it, with the supplier, the amount and the team | pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment | mgmt:subdomain/payables | - |

### pt:tools/operations/r-d-fund-allocation

File: `ontologies/product-team/tools/operations/r-d-fund-allocation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/r-d-fund-allocation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| r-d-fund-allocation/propose-r-d-commitment | command | yes | - | `pt.not-ready.r-d-work-not-named` draft; `pt.undecided.r-d-commitment-beyond-r-d-portion` draft; `pt.undecided.profit-share-split-without-distributable-profit` draft |
| r-d-fund-allocation/record-r-d-commitment | command | yes | - | `pt.not-ready.r-d-work-not-named` draft; `pt.undecided.r-d-fund-carry-over` draft |
| r-d-fund-allocation/read-r-d-fund | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/r-d-fund-allocation/r-d-fund-committed | emits | The committed R&D fund, available to the roadmap | pt:catalog/contract/profit-participation-allocation-to-product-roadmap-improvement-r-d-fund | pt:subdomain/product-roadmap-improvement | - |

### pt:tools/operations/revenue-and-cost-forecasting

File: `ontologies/product-team/tools/operations/revenue-and-cost-forecasting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/revenue-and-cost-forecasting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| revenue-and-cost-forecasting/propose-forecast | command | yes | - | `pt.not-ready.revenue-expectations-not-available` draft; `pt.not-ready.planned-spend-not-available` draft; `pt.undecided.forecast-periods-undefined` draft |
| revenue-and-cost-forecasting/approve-forecast | command | yes | - | `pt.not-found.forecast-not-found` draft |
| revenue-and-cost-forecasting/decline-forecast | command | no | - | `pt.not-found.forecast-not-found` draft |
| revenue-and-cost-forecasting/read-forecast | query | yes | - | `pt.not-found.forecast-not-found` draft; `pt.undecided.forecast-periods-undefined` draft; `pt.undecided.forecast-handover-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/revenue-expectation-forecasting/revenue-expectations-approved | consumes | The approved revenue expectations: what the product is expected to earn, with the assumptions it rests on | pt:catalog/contract/pricing-subscriptions-to-team-budget-pl-revenue-expectations | pt:subdomain/pricing-subscriptions | - |

### pt:tools/operations/team-vendor-exit-planning

File: `ontologies/product-team/tools/operations/team-vendor-exit-planning.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/team-vendor-exit-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-vendor-exit-planning/propose-vendor-exit-plan | command | yes | G2 part proposed | `pt.not-found.team-vendor-not-found` draft; `pt.undecided.vendor-exit-at-product-end` draft |
| team-vendor-exit-planning/approve-vendor-exit-plan | command | yes | - | `pt.not-found.vendor-exit-plan-not-found` draft |
| team-vendor-exit-planning/decline-vendor-exit-plan | command | no | G2 part proposed | `pt.declined.vendor-exit-plan-not-accepted` draft; `pt.not-found.vendor-exit-plan-not-found` draft |
| team-vendor-exit-planning/read-vendor-exit-plan | query | yes | G2 part proposed | `pt.not-found.vendor-exit-plan-not-found` draft; `pt.undecided.vendor-exit-handover-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/team-vendor-exit-planning/vendor-exit-plan-approved | emits | The decision to leave the vendor: the team vendor and the exit plan the Product Team agreed by consensus | pt:catalog/contract/purchasing-outside-services-to-devops-vendor-exit-plan | pt:subdomain/devops | - |
| bss:event/vendor-dependency-advice/vendor-dependency-advice | consumes | Approved advice on a vendor dependency: a fallback source, the return of the team's data and a planned way out (advice only, never a drafted plan) | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/vendor-management | - |
| bss:event/renewal-and-exit-advice/renewal-and-exit-advice | consumes | Approved advice on whether and how to renew, renegotiate or end a vendor relationship; consumed here for the exit side only | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/vendor-management | - |

### pt:tools/operations/team-vendor-management

File: `ontologies/product-team/tools/operations/team-vendor-management.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/team-vendor-management.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-vendor-management/propose-vendor-record-entry | command | yes | - | - |
| team-vendor-management/approve-vendor-record-entry | command | no | - | `pt.not-found.team-vendor-not-found` draft |
| team-vendor-management/decline-vendor-record-entry | command | no | - | `pt.not-found.team-vendor-not-found` draft |
| team-vendor-management/list-team-vendors | query | yes | - | `pt.not-found.team-vendor-not-found` draft; `pt.undecided.signed-vendor-contract-handover-not-agreed` draft |
| team-vendor-management/record-vendor-incident-summary | command | yes | - | `pt.not-found.team-vendor-not-found` draft |
| team-vendor-management/dispose-vendor-records | command | yes | - | `pt.undecided.vendor-record-retention-period` draft |
| team-vendor-management/record-vendor-review | command | yes | - | `pt.not-found.team-vendor-not-found` draft |
| team-vendor-management/record-vendor-renewal-decision | command | yes | - | `pt.not-found.team-vendor-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance | consumes | Guidance on how to track and review a vendor's performance | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/vendor-management | - |
| bss:event/renewal-and-exit-advice/renewal-and-exit-advice | consumes | Approved advice on whether and how to renew, renegotiate or end a vendor relationship; consumed here for the renewal side | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | bss:subdomain/vendor-management | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| pt:event/bonus-structure-design/bonus-allocations-agreed | consumes | The bonus allocations, a correction, or nothing allocated: the bonus each member is to be paid, with the team and the period they are for | pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations | ontologies/management/tools/operations/bonus-payout.yaml | mgmt-human-resources |
| pt:event/operating-budget-planning/extra-funding-requested | consumes | A funding request for a new product's first budget | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | ontologies/management/tools/operations/investment-case-management.yaml | mgmt-strategy-governance |
| pt:event/budget-tracking-and-variance/extra-funding-requested | consumes | A funding request for a running team's shortfall | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | ontologies/management/tools/operations/investment-case-management.yaml | mgmt-strategy-governance |
| mgmt:event/investment-case-management/funding-request-decided | emits | The decision back on a team's funding request | pt:catalog/contract/team-budget-pl-to-product-portfolio-management-funding-requests | ontologies/management/tools/operations/investment-case-management.yaml | mgmt-strategy-governance |
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held | emits | The contract with a vendor every product depends on | mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors | ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml | mgmt-shared-operations |
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed | emits | The list of shared vendors | mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors | ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml | mgmt-shared-operations |
| pt:event/operating-budget-planning/agreed-budget-handed-over | consumes | A Product Team's operating budget, agreed by consensus and recorded, handed over to be registered in its books | pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget | ontologies/management/tools/operations/team-and-consolidated-bookkeeping.yaml | mgmt-finance-investor-relations |
| pt:event/purchase-submission-for-payment/purchase-for-payment | consumes | The purchase for payment: that the team made a purchase within its limits and received it, with the supplier, the amount and the team | pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment | ontologies/management/tools/operations/team-purchase-payment.yaml | mgmt-finance-investor-relations |
| mgmt:event/team-spend-reporting/spend-report | emits | A Product Team's supplier, expense and company-card spend for the period covered, set against its budget, as information | mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget | ontologies/management/tools/operations/team-spend-reporting.yaml | mgmt-finance-investor-relations |
| pt:event/product-purchasing/budget-and-limit-guidance-request | consumes | That a team asks for budget and limit guidance, with its planned buying (what and expected cost) and, only if the team chooses, the budget line and amount it shares | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/business-support/tools/operations/budget-and-limit-guidance.yaml | bss-procurement-advisory |
| bss:event/budget-and-limit-guidance/budget-and-limit-guidance | emits | Guidance on how the team's planned buying fits within its budget and the published outside-buying limits and, when it does not fit the budget, a pointer to alternatives | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/business-support/tools/operations/budget-and-limit-guidance.yaml | bss-procurement-advisory |
| pt:event/operating-budget-planning/draft-budget-for-advice | consumes | That a team asks for budget planning advice, with its draft operating budget or the change to it, and the product results, forecast and recorded spend it has assembled (Financial Advisory 7) | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | ontologies/business-support/tools/operations/budget-planning-advice.yaml | bss-financial-advisory |
| bss:event/budget-planning-advice/budget-advice | emits | Advice on whether the plan fits the team's operating budget and, when it does not, that alternatives are offered | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | ontologies/business-support/tools/operations/budget-planning-advice.yaml | bss-financial-advisory |
| bss:event/delegated-limits-publication/published-limits | emits | The limits for outside buying, delegated contract signature and team pricing as they stand in the service catalog | bss:catalog/contract/service-catalog-service-levels-to-purchasing-outside-services-service-catalog | ontologies/business-support/tools/operations/delegated-limits-publication.yaml | bss-service-management |
| bss:event/expense-advice/expense-advice | emits | Advice on how an expense affects the team's product economics and budget and, when it does not fit, that alternatives are offered | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | ontologies/business-support/tools/operations/expense-advice.yaml | bss-financial-advisory |
| bss:event/funding-and-phasing-options/alternatives-set-out | emits | Funding, phasing or lower-cost alternatives for a plan that does not fit, as advice | bss:catalog/contract/pricing-budgeting-expense-advisory-to-team-budget-pl-advice | ontologies/business-support/tools/operations/funding-and-phasing-options.yaml | bss-financial-advisory |
| bss:event/product-results-explanation/team-p-l-explained | emits | The team's numbers explained: what drove the period's results, how its profit participation was derived and, after a change, what the change does to them | bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation | ontologies/business-support/tools/operations/product-results-explanation.yaml | bss-financial-advisory |
| bss:event/profit-participation-calculation/profit-participation-issued | emits | A team's profit participation, calculated under the profit participation rules in force | bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation | ontologies/business-support/tools/operations/profit-participation-calculation.yaml | bss-financial-advisory |
| bss:event/purchase-requirements-definition/purchase-requirements-drafts | emits | Draft purchase requirements and a draft request the team can send to vendors | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/business-support/tools/operations/purchase-requirements-definition.yaml | bss-procurement-advisory |
| bss:event/quote-comparison/quote-comparison | emits | A like-for-like comparison of the vendor quotes the team provided | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/business-support/tools/operations/quote-comparison.yaml | bss-procurement-advisory |
| bss:event/renewal-and-exit-advice/renewal-and-exit-advice | emits | Approved advice on whether and how to renew, renegotiate or end a vendor relationship | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/business-support/tools/operations/renewal-and-exit-advice.yaml | bss-procurement-advisory |
| bss:event/sourcing-options-advice/sourcing-options | emits | The sourcing routes open to the team for its need, as advice | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/business-support/tools/operations/sourcing-options-advice.yaml | bss-procurement-advisory |
| bss:event/team-usage-reporting/usage-report | emits | A team's usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports | ontologies/business-support/tools/operations/team-usage-reporting.yaml | bss-service-management |
| bss:event/vendor-dependency-advice/vendor-dependency-advice | emits | Approved advice on a vendor dependency: a fallback source, the return of the team's data and a planned way out | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/business-support/tools/operations/vendor-dependency-advice.yaml | bss-procurement-advisory |
| bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance | emits | Guidance on how to track and review a vendor's performance | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/business-support/tools/operations/vendor-performance-review-guidance.yaml | bss-procurement-advisory |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | emits | That a vendor security check result has been signed off: which published requirements the vendor's evidence meets and what is missing (passed, not passed or not yet done) | bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check | ontologies/business-support/tools/operations/vendor-security-requirements.yaml | bss-data-management-security |
| pt:event/outside-service-contracting/vendor-check-requested | consumes | The team's request for a vendor security check: which vendor, for what purchase or renewal, with the vendor's evidence | bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check | ontologies/business-support/tools/operations/vendor-security-requirements.yaml | bss-data-management-security |
| bss:event/vendor-selection-guidance/vendor-selection-guidance | emits | Guidance on the criteria and steps for the team's choice of vendor | bss:catalog/contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice | ontologies/business-support/tools/operations/vendor-selection-guidance.yaml | bss-procurement-advisory |
| pt:event/marketing-fund-allocation/marketing-fund-committed | consumes | The committed marketing fund, available to Marketing | pt:catalog/contract/profit-participation-allocation-to-marketing-marketing-fund | ontologies/product-team/tools/operations/campaign-management.yaml | pt-go-to-market |
| pt:event/revenue-expectation-forecasting/revenue-expectations-approved | emits | The approved revenue expectations: what the product is expected to earn, with the assumptions it rests on | pt:catalog/contract/pricing-subscriptions-to-team-budget-pl-revenue-expectations | ontologies/product-team/tools/operations/revenue-expectation-forecasting.yaml | pt-go-to-market |
| pt:event/r-d-fund-allocation/r-d-fund-committed | consumes | The committed R&D fund, available to the roadmap | pt:catalog/contract/profit-participation-allocation-to-product-roadmap-improvement-r-d-fund | ontologies/product-team/tools/operations/roadmap-prioritization.yaml | pt-product-evolution |
| pt:event/bonus-structure-design/bonus-structure-agreed | consumes | The team's bonus structure: the structure the team agreed by consensus | pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure | ontologies/product-team/tools/operations/tmlu-negotiation.yaml | pt-management |
| pt:event/team-vendor-exit-planning/vendor-exit-plan-approved | consumes | The decision to leave the vendor: the team vendor and the exit plan the Product Team agreed by consensus | pt:catalog/contract/purchasing-outside-services-to-devops-vendor-exit-plan | ontologies/product-team/tools/operations/vendor-data-recovery.yaml | pt-product-development |
