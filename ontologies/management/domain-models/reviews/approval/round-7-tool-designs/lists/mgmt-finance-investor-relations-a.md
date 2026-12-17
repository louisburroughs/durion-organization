# Round 7 review list: mgmt-finance-investor-relations-a

23 tool designs of your own (104 operations); 29 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/accounting-policy-maintenance

File: `ontologies/management/tools/operations/accounting-policy-maintenance.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/accounting-policy-maintenance.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| accounting-policy-maintenance/propose-accounting-policy | command | yes | G2 proposed; G5 proposed | `mgmt.undecided.accounting-standards-not-chosen` draft; `mgmt.undecided.revenue-recognition-policy-not-defined` draft; `mgmt.not-ready.financial-reporting-obligations-not-published` draft |
| accounting-policy-maintenance/publish-accounting-policy | command | yes | P2 proposed; G2 proposed; G5 proposed | `mgmt.not-ready.accounting-policy-not-set` draft; `mgmt.undecided.accounting-standards-not-chosen` draft; `mgmt.undecided.accounting-policy-change-and-closed-periods` draft |
| accounting-policy-maintenance/record-finance-system-requirement | command | yes | P2 proposed | `mgmt.not-ready.accounting-policy-not-set` draft |
| accounting-policy-maintenance/read-accounting-policy | query | yes | G2 proposed | `mgmt.undecided.revenue-recognition-policy-not-defined` draft |

### mgmt:tools/operations/billing-operations

File: `ontologies/management/tools/operations/billing-operations.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/billing-operations.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| billing-operations/issue-invoice | command | yes | - | `mgmt.not-ready.subscription-billing-data-not-received` draft; `mgmt.not-ready.plan-not-set-up-for-billing` draft; `mgmt.undecided.billing-part-in-taking-an-order` draft; `mgmt.undecided.screening-handover-not-agreed` draft; `mgmt.undecided.invoice-content-and-timing-not-defined` draft; `mgmt.undecided.billing-in-another-currency` draft; `mgmt.provider-unavailable.billing-run-not-completed` draft |
| billing-operations/record-payment-collection | command | yes | - | `mgmt.provider-unavailable.billing-run-not-completed` draft |
| billing-operations/check-billing-readiness | query | yes | - | `mgmt.not-ready.subscription-billing-data-not-received` draft; `mgmt.not-ready.plan-not-set-up-for-billing` draft; `mgmt.undecided.billing-part-in-taking-an-order` draft |
| billing-operations/read-billing-record | query | yes | - | `mgmt.not-found.billing-record-not-found` draft |
| billing-operations/hand-over-billing-and-revenue-data | command | yes | - | `mgmt.not-found.billing-record-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/billing-operations/billing-and-revenue-data-made-available | emits | Billing and revenue data | mgmt:catalog/contract/revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data | pt:subdomain/business-analytics | - |
| pt:event/subscription-order-handling/billing-data | consumes | Billing data | pt:catalog/contract/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data | pt:subdomain/pricing-subscriptions | - |

### mgmt:tools/operations/billing-provider-management

File: `ontologies/management/tools/operations/billing-provider-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/billing-provider-management.md`. Mode ai-assisted, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| billing-provider-management/record-provider-matter | command | yes | P2 proposed | `mgmt.not-ready.provider-matter-not-stated` draft; `mgmt.undecided.provider-matter-to-procurement-handover` draft |
| billing-provider-management/request-provider-action | command | yes | P2 proposed; G2 proposed; G7 proposed | `mgmt.not-found.provider-matter-not-found` draft; `mgmt.undecided.customer-data-shared-with-billing-provider` draft |
| billing-provider-management/record-provider-outcome | command | yes | P3 proposed; G2 proposed | `mgmt.provider-unavailable.billing-provider-not-answered` draft; `mgmt.not-found.provider-matter-not-found` draft; `mgmt.undecided.sales-tax-work-division-with-oversight` draft |
| billing-provider-management/read-provider-matter | query | no | G2 proposed | `mgmt.not-found.provider-matter-not-found` draft |

### mgmt:tools/operations/billing-service-configuration

File: `ontologies/management/tools/operations/billing-service-configuration.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/billing-service-configuration.md`. Mode ai-led-human-approved, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| billing-service-configuration/propose-configuration-change | command | yes | G2 proposed | `mgmt.undecided.billing-service-change-testing` draft |
| billing-service-configuration/approve-configuration-change | command | yes | - | `mgmt.not-found.billing-service-change-not-found` draft; `mgmt.provider-unavailable.billing-service-change-not-confirmed` draft; `mgmt.undecided.billing-change-effect-on-existing-subscribers` draft |
| billing-service-configuration/decline-configuration-change | command | yes | G3 proposed | `mgmt.not-found.billing-service-change-not-found` draft; `mgmt.declined.billing-service-change-not-accepted` draft |
| billing-service-configuration/read-billing-configuration | query | yes | G2 proposed | `mgmt.not-found.billing-service-change-not-found` draft |
| billing-service-configuration/issue-wind-down-notice | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/billing-service-sourcing/standard-billing-service-sourced | consumes | The standard billing service, made known as sourced | tech:catalog/contract/component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service | tech:subdomain/component-sourcing-build-or-buy | - |

### mgmt:tools/operations/calculated-allocation-confirmation

File: `ontologies/management/tools/operations/calculated-allocation-confirmation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/calculated-allocation-confirmation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| calculated-allocation-confirmation/check-allocation-against-books | query | no | - | - |
| calculated-allocation-confirmation/approve-calculated-allocation | command | yes | - | - |
| calculated-allocation-confirmation/decline-calculated-allocation | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed | emits | That Accounting & financial reporting has confirmed the calculated allocation against the books (the confirmed outcome only) | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | bss:subdomain/product-economics-profit-participation | - |
| mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined | emits | That Accounting & financial reporting has declined to confirm the calculated allocation, with the reason (which test failed and the difference found) | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | bss:subdomain/product-economics-profit-participation | - |
| bss:event/profit-participation-calculation/calculated-allocation-returned | consumes | The calculated allocation: a team's share as calculated under the rules, returned | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | bss:subdomain/product-economics-profit-participation | - |

### mgmt:tools/operations/capital-allocation

File: `ontologies/management/tools/operations/capital-allocation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/capital-allocation.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| capital-allocation/read-funding-envelopes | query | yes | - | `mgmt.undecided.funding-envelope-recipient-not-agreed` draft |
| capital-allocation/propose-allocation | command | yes | - | `mgmt.undecided.capital-short-of-investment-cases` draft |
| capital-allocation/record-allocation-decision | command | no | - | `mgmt.declined.board-approval-not-given` draft; `mgmt.undecided.funding-envelope-change-between-rounds` draft |
| capital-allocation/hand-over-funding-envelopes | command | no | - | `mgmt.undecided.funding-envelope-recipient-not-agreed` draft |
| capital-allocation/hand-over-funding-request-part | command | yes | - | `mgmt.undecided.funding-envelope-change-between-rounds` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/capital-allocation/funding-envelopes-set | emits | The funding envelope for the portfolio: the capital available for ventures and any conditions on its use (C-08) | mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/capital-allocation/funding-request-part-given | emits | Capital planning's part in the answer on a team's funding request | mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/investment-case-management/investment-case-sent | consumes | The investment case for a product and its Product Team | mgmt:catalog/contract/product-portfolio-management-to-capital-planning-investment-cases | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/strategic-theme-setting/strategic-priorities-published | consumes | The strategic priorities | mgmt:catalog/contract/strategy-to-capital-planning-strategic-priorities | mgmt:subdomain/strategy | - |

### mgmt:tools/operations/cash-flow-and-treasury-management

File: `ontologies/management/tools/operations/cash-flow-and-treasury-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/cash-flow-and-treasury-management.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| cash-flow-and-treasury-management/read-cash-forecast | query | yes | G2 proposed | `mgmt.not-found.cash-forecast-not-prepared` draft |
| cash-flow-and-treasury-management/propose-cash-forecast | command | yes | G2 proposed | `mgmt.undecided.cash-forecast-content-not-defined` draft; `mgmt.undecided.open-period-figures-in-forecast` draft |
| cash-flow-and-treasury-management/approve-cash-forecast | command | yes | G2 proposed | `mgmt.not-found.cash-forecast-not-prepared` draft |
| cash-flow-and-treasury-management/decline-cash-forecast | command | yes | G2 proposed | `mgmt.declined.cash-forecast-not-approved` draft; `mgmt.not-found.cash-forecast-not-prepared` draft |
| cash-flow-and-treasury-management/hand-over-financial-exposure | command | yes | - | `mgmt.undecided.financial-exposure-content-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/cash-flow-and-treasury-management/financial-exposure-reported | emits | Financial exposure | mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure | mgmt:subdomain/enterprise-risk | - |

### mgmt:tools/operations/central-revenue-collection

File: `ontologies/management/tools/operations/central-revenue-collection.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/central-revenue-collection.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| central-revenue-collection/record-collected-revenue | command | yes | - | `mgmt.not-ready.billing-data-not-supplied` draft; `mgmt.undecided.revenue-by-team-content-not-defined` draft; `mgmt.provider-unavailable.collected-payments-not-reported` draft |
| central-revenue-collection/hand-over-revenue-by-team | command | yes | - | `mgmt.undecided.billing-to-finance-system-interface-not-defined` draft; `mgmt.undecided.revenue-by-team-content-not-defined` draft |
| central-revenue-collection/hand-over-cash-receipts | command | yes | - | `mgmt.undecided.cash-receipts-content-not-defined` draft; `mgmt.provider-unavailable.collected-payments-not-reported` draft |
| central-revenue-collection/read-collected-revenue | query | yes | - | `mgmt.not-found.collected-revenue-not-found` draft |
| central-revenue-collection/record-suspense-money-return | command | yes | - | `mgmt.not-found.collected-revenue-not-found` draft; `mgmt.undecided.unclaimed-property-state-not-known` draft |

### mgmt:tools/operations/company-card-administration

File: `ontologies/management/tools/operations/company-card-administration.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/company-card-administration.md`. Mode ai-led-human-approved, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| company-card-administration/propose-card-issue | command | yes | G2 proposed | `mgmt.undecided.card-eligibility-and-limits-not-defined` draft |
| company-card-administration/approve-card-issue | command | yes | G2 proposed | `mgmt.undecided.card-eligibility-and-limits-not-defined` draft; `mgmt.provider-unavailable.card-issuer-not-confirmed` draft; `mgmt.not-ready.card-issue-not-approved` draft |
| company-card-administration/decline-card-issue | command | no | G2 proposed | `mgmt.declined.card-issue-not-approved` draft |
| company-card-administration/withdraw-company-card | command | yes | P3 part proposed | `mgmt.not-found.company-card-not-found` draft; `mgmt.undecided.leaver-signal-not-defined` draft; `mgmt.undecided.card-withdrawal-approval-for-a-leaver` draft; `mgmt.provider-unavailable.card-issuer-not-confirmed` draft |
| company-card-administration/record-card-spend-settlement | command | yes | - | `mgmt.not-found.company-card-not-found` draft; `mgmt.undecided.card-spend-not-reconciled` draft; `mgmt.undecided.card-issuer-settlement-route` draft |

### mgmt:tools/operations/credit-facility-management

File: `ontologies/management/tools/operations/credit-facility-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/credit-facility-management.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| credit-facility-management/read-facilities | query | yes | - | `mgmt.undecided.cash-forecast-content-not-defined` draft |
| credit-facility-management/record-facility | command | yes | - | `mgmt.declined.board-approval-not-given` draft |
| credit-facility-management/propose-covenant-report | command | yes | G5 proposed | `mgmt.undecided.covenant-at-risk-or-not-met` draft; `mgmt.undecided.open-period-covenant-figures` draft |
| credit-facility-management/approve-covenant-report | command | yes | G5 proposed | `mgmt.undecided.covenant-at-risk-or-not-met` draft |
| credit-facility-management/issue-covenant-report | command | yes | G5 proposed | `mgmt.not-ready.covenant-report-not-approved` draft; `mgmt.undecided.disclosure-gate-for-lender-reporting` draft |

### mgmt:tools/operations/due-diligence-support

File: `ontologies/management/tools/operations/due-diligence-support.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/due-diligence-support.md`. Mode ai-led-human-approved, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| due-diligence-support/propose-due-diligence-answer | command | yes | G2 proposed | `mgmt.not-found.due-diligence-information-not-held` draft; `mgmt.undecided.personal-data-in-due-diligence` draft; `mgmt.undecided.disclosure-clearance-for-due-diligence` draft |
| due-diligence-support/approve-due-diligence-release | command | yes | G2 proposed | `mgmt.undecided.disclosure-clearance-for-due-diligence` draft; `mgmt.undecided.personal-data-in-due-diligence` draft |
| due-diligence-support/decline-due-diligence-release | command | no | G2 proposed | `mgmt.declined.due-diligence-release-not-approved` draft |
| due-diligence-support/issue-due-diligence-answer | command | yes | G2 proposed | `mgmt.not-ready.due-diligence-release-not-approved` draft; `mgmt.withdrawn.due-diligence-request-withdrawn` draft |
| due-diligence-support/hand-over-counterparty-financial-findings | command | yes | - | `mgmt.not-ready.due-diligence-release-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/due-diligence-support/counterparty-financial-findings-handed-over | emits | Financial diligence findings on the counterparty | mgmt:catalog/contract/new-investor-relations-to-strategy-due-diligence-findings-and-answers | mgmt:subdomain/strategy | - |
| mgmt:event/due-diligence-support/counterparty-answer-released | emits | The answer released, for the counterparty | mgmt:catalog/contract/new-investor-relations-to-strategy-due-diligence-findings-and-answers | mgmt:subdomain/strategy | - |

### mgmt:tools/operations/employee-expense-reimbursement

File: `ontologies/management/tools/operations/employee-expense-reimbursement.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/employee-expense-reimbursement.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| employee-expense-reimbursement/record-expense-claim | command | yes | - | `mgmt.not-ready.expense-claim-team-not-stated` draft |
| employee-expense-reimbursement/check-expense-claim | query | yes | P2 proposed; G3 proposed | `mgmt.undecided.expense-rules-not-defined` draft; `mgmt.not-found.expense-claim-not-found` draft; `mgmt.undecided.team-confirmation-of-expense-claim` draft |
| employee-expense-reimbursement/issue-expense-reimbursement | command | yes | P2 proposed; G3 proposed | `mgmt.undecided.expense-rules-not-defined` draft; `mgmt.not-ready.expense-exception-not-decided` draft; `mgmt.declined.expense-claim-outside-rules` draft; `mgmt.withdrawn.expense-claim-withdrawn` draft; `mgmt.undecided.reimbursement-payment-route` draft; `mgmt.undecided.expense-ai-limits-not-set` draft; `mgmt.provider-unavailable.bank-payment-not-confirmed` draft |

### mgmt:tools/operations/finance-system-configuration

File: `ontologies/management/tools/operations/finance-system-configuration.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/finance-system-configuration.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| finance-system-configuration/check-envelope-configuration | query | yes | G2 proposed | `mgmt.not-ready.finance-system-change-not-approved` draft; `mgmt.undecided.funding-envelope-content-not-defined` draft |
| finance-system-configuration/propose-configuration-change | command | yes | G2 proposed | `mgmt.not-ready.finance-platform-work-not-done` draft; `mgmt.undecided.funding-envelope-content-not-defined` draft |
| finance-system-configuration/approve-configuration-change | command | yes | G2 proposed | `mgmt.not-ready.finance-platform-work-not-done` draft |
| finance-system-configuration/decline-configuration-change | command | no | G2 proposed | `mgmt.declined.finance-system-change-not-accepted` draft |
| finance-system-configuration/record-configuration-change-test | command | yes | G2 proposed | - |
| finance-system-configuration/withdraw-configuration-change | command | yes | - | `mgmt.not-ready.finance-system-change-not-approved` draft |
| finance-system-configuration/record-preservation-instruction | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named | consumes | Which records Accounting & financial reporting must preserve under the legal hold Compliance requested | mgmt:catalog/contract/compliance-to-accounting-financial-reporting-records-to-preserve | mgmt:subdomain/compliance | - |

### mgmt:tools/operations/financial-fraud-controls

File: `ontologies/management/tools/operations/financial-fraud-controls.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/financial-fraud-controls.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| financial-fraud-controls/record-transaction-check | command | yes | G7 proposed | `mgmt.undecided.fraud-controls-not-defined` draft; `mgmt.undecided.fraud-controls-outside-named-areas` draft |
| financial-fraud-controls/issue-fraud-alert | command | yes | G4 proposed | - |
| financial-fraud-controls/list-fraud-alerts | query | yes | P3 proposed; G4 proposed | `mgmt.not-found.fraud-alert-not-found` draft |
| financial-fraud-controls/issue-held-transaction-release | command | yes | P3 proposed; G4 proposed | `mgmt.not-found.fraud-alert-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/fraud-prevention-strategy/strategy-published | consumes | The fraud-prevention strategy, or its revision | mgmt:catalog/contract/compliance-to-accounting-financial-reporting-fraud-prevention-strategy | mgmt:subdomain/compliance | - |

### mgmt:tools/operations/financial-fraud-investigation

File: `ontologies/management/tools/operations/financial-fraud-investigation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/financial-fraud-investigation.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| financial-fraud-investigation/record-investigation | command | yes | G1 proposed | `mgmt.undecided.fraud-investigation-outside-named-areas` draft; `mgmt.undecided.fraud-records-preservation-route` draft |
| financial-fraud-investigation/record-findings | command | yes | G1 proposed | `mgmt.undecided.fraud-report-to-authorities` draft |
| financial-fraud-investigation/hand-over-findings | command | yes | - | - |
| financial-fraud-investigation/read-findings | query | yes | P4 proposed | `mgmt.not-found.fraud-investigation-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/financial-fraud-investigation/employee-findings-handed-over | emits | The findings | mgmt:catalog/contract/accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee | mgmt:subdomain/employment-separation | - |
| mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported | emits | The loss and the risk entry, for Enterprise risk | mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/financial-fraud-investigation/fraud-loss-reported-for-claim | emits | A report of a failure by a supplier or another party | mgmt:catalog/contract/accounting-financial-reporting-to-disputes-claims-fraud-finding-that-caused-a-loss | mgmt:subdomain/disputes-claims | - |

### mgmt:tools/operations/financial-statement-preparation

File: `ontologies/management/tools/operations/financial-statement-preparation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/financial-statement-preparation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| financial-statement-preparation/propose-financial-statements | command | yes | G2 proposed | `mgmt.undecided.financial-statement-content-and-standards` draft |
| financial-statement-preparation/approve-financial-statements | command | yes | G2 proposed | `mgmt.not-found.financial-statements-not-prepared` draft |
| financial-statement-preparation/decline-financial-statements | command | no | G2 proposed | `mgmt.declined.financial-statements-not-approved` draft; `mgmt.not-found.financial-statements-not-prepared` draft |
| financial-statement-preparation/read-financial-statements | query | yes | G2 proposed | `mgmt.not-found.financial-statements-not-prepared` draft; `mgmt.not-ready.financial-statements-not-approved` draft; `mgmt.undecided.audited-statements-for-a-raise` draft |
| financial-statement-preparation/record-audit-answer | command | yes | - | `mgmt.undecided.correction-of-approved-statements` draft |

### mgmt:tools/operations/financing-counsel-instruction

File: `ontologies/management/tools/operations/financing-counsel-instruction.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/financing-counsel-instruction.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| financing-counsel-instruction/propose-financing-counsel-instruction | command | yes | G3 proposed | - |
| financing-counsel-instruction/issue-financing-counsel-instruction | command | yes | G3 proposed | `mgmt.not-ready.financing-counsel-instruction-not-confirmed` draft; `mgmt.provider-unavailable.outside-counsel-not-delivering` draft; `mgmt.undecided.purchase-need-handover-not-agreed` draft; `mgmt.undecided.purchase-contract-and-signature` draft |
| financing-counsel-instruction/hand-over-financing-dispute | command | yes | - | - |

### mgmt:tools/operations/fixed-asset-accounting

File: `ontologies/management/tools/operations/fixed-asset-accounting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/fixed-asset-accounting.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| fixed-asset-accounting/record-asset-acquisition | command | yes | - | `mgmt.undecided.capitalisation-and-depreciation-policy-not-defined` draft; `mgmt.undecided.asset-report-handover-not-agreed` draft; `mgmt.undecided.entry-for-closed-period` draft |
| fixed-asset-accounting/record-depreciation | command | yes | - | `mgmt.not-found.asset-not-in-financial-register` draft; `mgmt.undecided.capitalisation-and-depreciation-policy-not-defined` draft; `mgmt.undecided.entry-for-closed-period` draft |
| fixed-asset-accounting/propose-asset-judgement | command | yes | G3 proposed | `mgmt.not-found.asset-not-in-financial-register` draft; `mgmt.undecided.capitalisation-and-depreciation-policy-not-defined` draft; `mgmt.undecided.product-assets-at-wind-down` draft; `mgmt.undecided.asset-report-handover-not-agreed` draft |
| fixed-asset-accounting/approve-asset-judgement | command | yes | P3 part proposed | `mgmt.not-found.asset-judgement-not-found` draft; `mgmt.undecided.entry-for-closed-period` draft |
| fixed-asset-accounting/decline-asset-judgement | command | no | G3 proposed | `mgmt.not-found.asset-judgement-not-found` draft; `mgmt.declined.asset-judgement-not-accepted` draft |
| fixed-asset-accounting/read-financial-asset-register | query | no | G3 proposed | `mgmt.not-found.asset-not-in-financial-register` draft; `mgmt.not-ready.asset-judgement-not-approved` draft |

### mgmt:tools/operations/funding-envelope-accounting

File: `ontologies/management/tools/operations/funding-envelope-accounting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/funding-envelope-accounting.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| funding-envelope-accounting/record-funding-envelope | command | yes | P1 proposed; G1 proposed; G4 proposed | `mgmt.undecided.funding-envelope-change-between-rounds` draft; `mgmt.undecided.funding-envelope-content-not-defined` draft |
| funding-envelope-accounting/record-spend-against-envelopes | command | yes | P1 proposed; G4 proposed | `mgmt.undecided.spend-beyond-funding-envelope` draft; `mgmt.undecided.funding-envelope-content-not-defined` draft |
| funding-envelope-accounting/read-use-of-capital | query | yes | G4 proposed | `mgmt.undecided.funding-envelope-recipient-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/new-venture-authorization/venture-envelope-set | consumes | The venture envelope set at authorization (amount, time box, milestones) | mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope | mgmt:subdomain/product-portfolio-management | - |

### mgmt:tools/operations/investor-feedback-handling

File: `ontologies/management/tools/operations/investor-feedback-handling.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/investor-feedback-handling.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| investor-feedback-handling/record-investor-feedback | command | yes | - | `mgmt.undecided.investor-feedback-outside-strategy` draft |
| investor-feedback-handling/propose-feedback-summary | command | yes | G2 proposed; G5 proposed | `mgmt.not-found.investor-feedback-not-gathered` draft; `mgmt.undecided.investor-feedback-attribution` draft |
| investor-feedback-handling/hand-over-investor-feedback | command | yes | P3 proposed; G1 part proposed; G2 proposed; G5 proposed | `mgmt.not-ready.investor-feedback-not-confirmed` draft; `mgmt.not-found.investor-feedback-not-gathered` draft; `mgmt.undecided.investor-feedback-attribution` draft; `mgmt.undecided.investor-feedback-outside-strategy` draft; `mgmt.undecided.reply-to-investor-feedback` draft |
| investor-feedback-handling/list-investor-feedback | query | no | G2 proposed | `mgmt.not-found.investor-feedback-not-gathered` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/investor-feedback-handling/investor-feedback | emits | Investor feedback | mgmt:catalog/contract/existing-investor-relations-to-strategy-investor-feedback | mgmt:subdomain/strategy | - |

### mgmt:tools/operations/investor-pitching

File: `ontologies/management/tools/operations/investor-pitching.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/investor-pitching.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| investor-pitching/propose-pitch-material | command | yes | G3 proposed | `mgmt.undecided.decision-to-raise-authority` draft |
| investor-pitching/check-pitch-material-clearance | query | yes | - | `mgmt.undecided.disclosure-clearance-for-due-diligence` draft |
| investor-pitching/record-pitch-presented | command | yes | G3 proposed; G5 part proposed | `mgmt.undecided.prospective-investor-approach-rules` draft; `mgmt.undecided.answers-beyond-cleared-pitch-material` draft; `mgmt.withdrawn.prospective-investor-withdrew` draft |

### mgmt:tools/operations/investor-reporting

File: `ontologies/management/tools/operations/investor-reporting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/investor-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| investor-reporting/propose-investor-report | command | yes | G2 proposed | `mgmt.undecided.open-period-figures-in-investor-report` draft; `mgmt.undecided.investor-report-content-and-dates` draft; `mgmt.undecided.transaction-reporting-to-investors` draft |
| investor-reporting/approve-investor-report | command | yes | G2 proposed | `mgmt.undecided.transaction-reporting-to-investors` draft |
| investor-reporting/decline-investor-report | command | no | G2 proposed | `mgmt.declined.investor-report-not-approved` draft |
| investor-reporting/issue-investor-report | command | yes | G2 proposed | `mgmt.not-ready.investor-report-not-approved` draft |
| investor-reporting/read-investor-report | query | no | G2 proposed | `mgmt.not-found.investor-report-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/disclosure-policy/disclosure-policy-in-force | consumes | The disclosure policy in force | mgmt:catalog/contract/governance-to-existing-investor-relations-disclosure-policy | mgmt:subdomain/governance | - |

### mgmt:tools/operations/non-payment-service-stop

File: `ontologies/management/tools/operations/non-payment-service-stop.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/non-payment-service-stop.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| non-payment-service-stop/record-service-stop | command | yes | - | `mgmt.undecided.what-a-stop-withholds` draft |
| non-payment-service-stop/record-service-resumption | command | yes | - | - |
| non-payment-service-stop/issue-customer-notice | command | yes | - | `mgmt.undecided.non-payment-notice-not-defined` draft |
| non-payment-service-stop/read-stopped-service-status | query | yes | - | `mgmt.not-found.stopped-service-status-not-found` draft |
| non-payment-service-stop/record-subscription-end | command | yes | G6 part proposed | `mgmt.not-found.stopped-service-status-not-found` draft |
| non-payment-service-stop/issue-stopped-subscription-reminder | command | yes | G6 part proposed | `mgmt.not-found.stopped-service-status-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/non-payment-service-stop/service-stopped | emits | The stopped-service status: service stopped for non-payment | mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status | pt:subdomain/customer-support | - |
| mgmt:event/non-payment-service-stop/service-resumed | emits | The stopped-service status: service resumed on payment | mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status | pt:subdomain/customer-support | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/corporate-purchasing/purchase-passed-for-payment | emits | The purchase for payment | mgmt:catalog/contract/procurement-to-payables-purchases-for-payment | ontologies/management/tools/operations/corporate-purchasing.yaml | mgmt-shared-operations |
| mgmt:event/financial-fraud-investigation/employee-findings-handed-over | consumes | The findings of a fraud investigation that concern an employee | mgmt:catalog/contract/accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee | ontologies/management/tools/operations/corrective-outcome-decisions.yaml | mgmt-human-resources |
| mgmt:event/disclosure-policy/disclosure-policy-in-force | emits | The disclosure policy in force | mgmt:catalog/contract/governance-to-existing-investor-relations-disclosure-policy | ontologies/management/tools/operations/disclosure-policy.yaml | mgmt-strategy-governance |
| mgmt:event/cash-flow-and-treasury-management/financial-exposure-reported | consumes | Financial exposure | mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported | consumes | The loss and the risk entry from a fraud investigation, for Enterprise risk | mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| mgmt:event/fraud-prevention-strategy/strategy-published | emits | The fraud-prevention strategy, or its revision | mgmt:catalog/contract/compliance-to-accounting-financial-reporting-fraud-prevention-strategy | ontologies/management/tools/operations/fraud-prevention-strategy.yaml | mgmt-risk-compliance |
| mgmt:event/tax-assessment-handling/facts-and-records-for-a-government-inquiry | consumes | Facts and records for a government inquiry | mgmt:catalog/contract/tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry | ontologies/management/tools/operations/government-inquiry-response.yaml | mgmt-risk-compliance |
| mgmt:event/tax-assessment-handling/need-for-a-legal-hold | consumes | The need for a legal hold | mgmt:catalog/contract/tax-statutory-filings-to-compliance-the-need-for-a-legal-hold | ontologies/management/tools/operations/government-inquiry-response.yaml | mgmt-risk-compliance |
| mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported | consumes | The loss and the risk entry from a fraud investigation; a loss that may be insured is also notice to Insurance programme management | mgmt:catalog/contract/accounting-financial-reporting-to-enterprise-risk-fraud-loss-and-risk-entry | ontologies/management/tools/operations/insurance-programme-management.yaml | mgmt-risk-compliance |
| mgmt:event/investment-case-management/investment-case-sent | emits | The investment case for a product and its Product Team | mgmt:catalog/contract/product-portfolio-management-to-capital-planning-investment-cases | ontologies/management/tools/operations/investment-case-management.yaml | mgmt-strategy-governance |
| mgmt:event/capital-allocation/funding-envelopes-set | consumes | The funding envelope for each product and team | mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes | ontologies/management/tools/operations/investment-case-management.yaml | mgmt-strategy-governance |
| mgmt:event/capital-allocation/funding-request-part-given | consumes | Capital planning's part in the answer on a team's funding request | mgmt:catalog/contract/capital-planning-to-product-portfolio-management-funding-envelopes | ontologies/management/tools/operations/investment-case-management.yaml | mgmt-strategy-governance |
| mgmt:event/investor-feedback-handling/investor-feedback | consumes | Investor feedback | mgmt:catalog/contract/existing-investor-relations-to-strategy-investor-feedback | ontologies/management/tools/operations/investor-feedback-intake.yaml | mgmt-strategy-governance |
| mgmt:event/payment-dispute-handling/chargeback-handed-back | consumes | A chargeback handed back, with its evidence | mgmt:catalog/contract/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back | ontologies/management/tools/operations/lawsuit-and-claim-intake.yaml | mgmt-risk-compliance |
| mgmt:event/new-venture-authorization/venture-envelope-set | emits | The venture envelope set at authorization (amount, time box, milestones) | mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope | ontologies/management/tools/operations/new-venture-authorization.yaml | mgmt-strategy-governance |
| mgmt:event/signing-authority-register/signing-authority-changed | emits | That the signing authority or the bank mandate has changed | mgmt:catalog/contract/governance-to-capital-planning-signing-authority-and-the-bank-mandate | ontologies/management/tools/operations/signing-authority-register.yaml | mgmt-strategy-governance |
| mgmt:event/strategic-theme-setting/strategic-priorities-published | emits | The strategic priorities | mgmt:catalog/contract/strategy-to-capital-planning-strategic-priorities | ontologies/management/tools/operations/strategic-theme-setting.yaml | mgmt-strategy-governance |
| bss:event/profit-participation-calculation/calculated-allocation-returned | emits | The calculated allocation: a team's share as calculated under the rules, returned | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | ontologies/business-support/tools/operations/profit-participation-calculation.yaml | bss-financial-advisory |
| mgmt:event/calculated-allocation-confirmation/calculated-allocation-confirmed | consumes | That Accounting & financial reporting has confirmed the calculated allocation against the books (the confirmed outcome only; open register 2, bss2-020) | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | ontologies/business-support/tools/operations/profit-participation-calculation.yaml | bss-financial-advisory |
| mgmt:event/calculated-allocation-confirmation/calculated-allocation-declined | consumes | That Accounting & financial reporting has declined to confirm the calculated allocation, with the reason: which team's figure or which total does not agree with the books (open register 2, mgmt2-005 and mgmt2-006) | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | ontologies/business-support/tools/operations/profit-participation-calculation.yaml | bss-financial-advisory |
| tech:event/billing-service-sourcing/standard-billing-service-sourced | emits | The standard billing service, made known as sourced | tech:catalog/contract/component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service | ontologies/technical/tools/operations/billing-service-sourcing.yaml | tech-architecture-standards |
| mgmt:event/billing-operations/billing-and-revenue-data-made-available | consumes | Billing and revenue data | mgmt:catalog/contract/revenue-collection-billing-operations-to-business-analytics-billing-and-revenue-data | ontologies/product-team/tools/operations/analytics-data-preparation.yaml | pt-go-to-market |
| mgmt:event/team-spend-reporting/spend-report | consumes | The team's supplier, expense and company-card spend for the period, set against its budget, as information | mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget | ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml | pt-finance |
| pt:event/operating-budget-planning/agreed-budget-handed-over | emits | The operating budget, or an agreed change to it, as the team recorded it after its consensus (Finance 8; pt2-027) | pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget | ontologies/product-team/tools/operations/operating-budget-planning.yaml | pt-finance |
| pt:event/purchase-submission-for-payment/purchase-for-payment | emits | The purchase for payment: that the team made a purchase within its limits and received it, with the supplier, the amount and the team | pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment | ontologies/product-team/tools/operations/purchase-submission-for-payment.yaml | pt-finance |
| pt:event/service-credit-and-refund-decisions/decided-credit-or-refund | emits | The decided credit or refund | pt:catalog/contract/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided | ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml | pt-customer-experience |
| mgmt:event/non-payment-service-stop/service-stopped | consumes | The stopped-service status: service stopped for non-payment | mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status | ontologies/product-team/tools/operations/stopped-service-customer-handling.yaml | pt-customer-experience |
| mgmt:event/non-payment-service-stop/service-resumed | consumes | The stopped-service status: service resumed on payment | mgmt:catalog/contract/revenue-collection-billing-operations-to-customer-support-stopped-service-status | ontologies/product-team/tools/operations/stopped-service-customer-handling.yaml | pt-customer-experience |
| pt:event/subscription-order-handling/billing-data | emits | Billing data | pt:catalog/contract/pricing-subscriptions-to-revenue-collection-billing-operations-billing-data | ontologies/product-team/tools/operations/subscription-order-handling.yaml | pt-go-to-market |
