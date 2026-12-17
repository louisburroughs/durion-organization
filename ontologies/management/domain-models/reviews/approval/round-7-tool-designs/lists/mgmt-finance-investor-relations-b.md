# Round 7 review list: mgmt-finance-investor-relations-b

22 tool designs of your own (102 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/offering-filings

File: `ontologies/management/tools/operations/offering-filings.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/offering-filings.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| offering-filings/hand-over-filing-instruction | command | yes | - | `mgmt.undecided.offering-filing-requirements` draft |
| offering-filings/record-prepared-filing | command | no | G2 proposed | `mgmt.provider-unavailable.offering-filing-not-prepared` draft |
| offering-filings/approve-offering-filing | command | yes | G2 proposed | `mgmt.not-found.offering-filing-not-found` draft |
| offering-filings/decline-offering-filing | command | no | G2 proposed | `mgmt.declined.offering-filing-not-approved` draft; `mgmt.not-found.offering-filing-not-found` draft |
| offering-filings/issue-offering-filing | command | no | G2 proposed | `mgmt.not-ready.offering-filing-not-approved` draft |
| offering-filings/hand-over-committed-investor | command | yes | - | `mgmt.undecided.capital-receipt-not-matched` draft |
| offering-filings/hand-over-regulator-inquiry | command | yes | - | `mgmt.not-found.offering-filing-not-found` draft |

### mgmt:tools/operations/overdue-payment-follow-up

File: `ontologies/management/tools/operations/overdue-payment-follow-up.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/overdue-payment-follow-up.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| overdue-payment-follow-up/record-payment-retry | command | yes | G5 proposed | `mgmt.provider-unavailable.billing-run-not-completed` draft; `mgmt.undecided.payment-retry-schedule-not-defined` draft |
| overdue-payment-follow-up/record-follow-up-outcome | command | yes | - | `mgmt.not-found.failed-payment-not-found` draft; `mgmt.undecided.payment-retry-schedule-not-defined` draft; `mgmt.undecided.failed-payment-resolution-not-defined` draft |
| overdue-payment-follow-up/issue-payment-reminder | command | yes | - | `mgmt.undecided.payment-reminder-not-defined` draft; `mgmt.not-found.failed-payment-not-found` draft |
| overdue-payment-follow-up/read-failed-payment | query | yes | - | `mgmt.not-found.failed-payment-not-found` draft; `mgmt.undecided.payment-question-answer-limits` draft |

### mgmt:tools/operations/payment-dispute-handling

File: `ontologies/management/tools/operations/payment-dispute-handling.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/payment-dispute-handling.md`. Mode ai-autonomous, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| payment-dispute-handling/read-payment-dispute | query | no | - | `mgmt.not-found.payment-dispute-not-found` draft |
| payment-dispute-handling/record-payment-dispute | command | yes | - | `mgmt.undecided.payment-dispute-limits-not-set` draft |
| payment-dispute-handling/request-chargeback-evidence | command | yes | - | `mgmt.not-found.payment-dispute-not-found` draft |
| payment-dispute-handling/issue-chargeback-response | command | yes | P5 proposed | `mgmt.not-found.payment-dispute-not-found` draft; `mgmt.undecided.payment-dispute-limits-not-set` draft; `mgmt.undecided.customer-data-shared-with-billing-provider` draft; `mgmt.provider-unavailable.billing-provider-not-answered` draft |
| payment-dispute-handling/record-chargeback-outcome | command | yes | - | `mgmt.not-found.payment-dispute-not-found` draft; `mgmt.undecided.revenue-by-team-content-not-defined` draft |
| payment-dispute-handling/hand-over-handed-back-chargeback | command | yes | - | `mgmt.not-found.payment-dispute-not-found` draft; `mgmt.undecided.customer-data-in-chargeback-handover` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/payment-dispute-handling/chargeback-handed-back | emits | A chargeback handed back, with its evidence | mgmt:catalog/contract/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back | mgmt:subdomain/disputes-claims | - |

### mgmt:tools/operations/payment-run-planning

File: `ontologies/management/tools/operations/payment-run-planning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/payment-run-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| payment-run-planning/read-payment-run | query | yes | G2 proposed | `mgmt.not-found.payment-run-not-prepared` draft |
| payment-run-planning/propose-payment-run | command | yes | G2 proposed | `mgmt.undecided.payments-held-outside-cash-plan` draft; `mgmt.undecided.payment-run-schedule-not-defined` draft |
| payment-run-planning/approve-payment-run | command | yes | G2 proposed | `mgmt.not-found.payment-run-not-prepared` draft |
| payment-run-planning/decline-payment-run | command | yes | G2 proposed | `mgmt.declined.payment-run-not-approved` draft; `mgmt.not-found.payment-run-not-prepared` draft |

### mgmt:tools/operations/period-close

File: `ontologies/management/tools/operations/period-close.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/period-close.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| period-close/propose-period-close | command | yes | G2 proposed; G7 proposed | `mgmt.undecided.financial-period-not-defined` draft; `mgmt.undecided.close-readiness-not-defined` draft; `mgmt.undecided.team-accounts-closing-at-wind-down` draft; `mgmt.undecided.reopening-a-closed-period` draft |
| period-close/approve-period-close | command | yes | - | `mgmt.not-found.period-close-not-found` draft |
| period-close/decline-period-close | command | no | G3 proposed | `mgmt.not-found.period-close-not-found` draft; `mgmt.declined.period-close-not-accepted` draft |
| period-close/check-period-closed | query | no | G2 proposed | `mgmt.undecided.entry-for-closed-period` draft |

### mgmt:tools/operations/periodic-regulatory-disclosure

File: `ontologies/management/tools/operations/periodic-regulatory-disclosure.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/periodic-regulatory-disclosure.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| periodic-regulatory-disclosure/hand-over-disclosure-instruction | command | yes | G6 proposed; G7 proposed | `mgmt.undecided.periodic-disclosure-requirements` draft; `mgmt.undecided.securities-service-engagement-for-disclosure` draft; `mgmt.undecided.open-period-figures-in-periodic-disclosure` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| periodic-regulatory-disclosure/record-prepared-disclosure | command | no | G2 proposed | `mgmt.provider-unavailable.periodic-disclosure-not-prepared` draft |
| periodic-regulatory-disclosure/approve-periodic-disclosure | command | yes | G2 proposed | `mgmt.not-found.periodic-disclosure-not-found` draft; `mgmt.undecided.periodic-disclosure-signatory` draft |
| periodic-regulatory-disclosure/decline-periodic-disclosure | command | no | G2 proposed; G5 proposed | `mgmt.declined.periodic-disclosure-not-approved` draft; `mgmt.not-found.periodic-disclosure-not-found` draft |
| periodic-regulatory-disclosure/issue-periodic-disclosure | command | yes | G2 proposed; G7 proposed | `mgmt.not-ready.periodic-disclosure-not-approved` draft; `mgmt.not-found.periodic-disclosure-not-found` draft; `mgmt.undecided.periodic-disclosure-signatory` draft |
| periodic-regulatory-disclosure/hand-over-regulator-inquiry | command | yes | - | `mgmt.not-found.periodic-disclosure-not-found` draft |

### mgmt:tools/operations/profit-participation-rule-setting

File: `ontologies/management/tools/operations/profit-participation-rule-setting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/profit-participation-rule-setting.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| profit-participation-rule-setting/read-rules-in-force | query | yes | G7 proposed | - |
| profit-participation-rule-setting/check-rule-for-move | query | yes | - | - |
| profit-participation-rule-setting/propose-rule | command | yes | G7 proposed | `mgmt.undecided.profit-definitions-not-set` draft; `mgmt.undecided.management-profit-share-not-set` draft |
| profit-participation-rule-setting/record-rule-in-force | command | yes | P2 proposed; G7 proposed | `mgmt.undecided.profit-rule-approval-not-defined` draft; `mgmt.undecided.profit-definitions-not-set` draft; `mgmt.undecided.management-profit-share-not-set` draft |
| profit-participation-rule-setting/publish-rules-in-force | command | yes | G7 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/profit-participation-rule-setting/profit-participation-rules-in-force | emits | The profit participation rules in force, or a change to them | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-profit-participation-rules | bss:subdomain/product-economics-profit-participation | - |

### mgmt:tools/operations/provision-and-liability-accounting

File: `ontologies/management/tools/operations/provision-and-liability-accounting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/provision-and-liability-accounting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| provision-and-liability-accounting/propose-provision | command | yes | G2 proposed | `mgmt.undecided.provision-recognition-policy-not-defined` draft; `mgmt.undecided.remaining-obligations-at-wind-down` draft; `mgmt.undecided.obligation-handover-not-agreed` draft; `mgmt.undecided.provision-release-not-defined` draft |
| provision-and-liability-accounting/approve-provision | command | yes | - | `mgmt.not-found.provision-not-found` draft; `mgmt.undecided.entry-for-closed-period` draft |
| provision-and-liability-accounting/decline-provision | command | yes | G3 proposed | `mgmt.not-found.provision-not-found` draft; `mgmt.declined.provision-not-accepted` draft |
| provision-and-liability-accounting/read-provision | query | no | G2 proposed | `mgmt.not-found.provision-not-found` draft; `mgmt.not-ready.provision-not-approved` draft |

### mgmt:tools/operations/refund-and-credit-issuance

File: `ontologies/management/tools/operations/refund-and-credit-issuance.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/refund-and-credit-issuance.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| refund-and-credit-issuance/issue-credit-or-refund | command | yes | - | `mgmt.undecided.credit-or-refund-above-pricing-limit` draft |
| refund-and-credit-issuance/record-credit-or-refund-issued | command | yes | - | `mgmt.provider-unavailable.credit-or-refund-not-confirmed` draft; `mgmt.undecided.refund-failed-or-returned` draft; `mgmt.undecided.billing-to-finance-system-interface-not-defined` draft |
| refund-and-credit-issuance/check-credit-or-refund | query | yes | - | `mgmt.not-found.credit-or-refund-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/service-credit-and-refund-decisions/decided-credit-or-refund | consumes | The decided credit or refund | pt:catalog/contract/customer-success-accounts-to-revenue-collection-billing-operations-service-credits-and-refunds-decided | pt:subdomain/customer-success-accounts | - |

### mgmt:tools/operations/sales-tax-oversight

File: `ontologies/management/tools/operations/sales-tax-oversight.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/sales-tax-oversight.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sales-tax-oversight/record-sales-tax-check | command | yes | P3 proposed; G1 proposed; G7 proposed | `mgmt.undecided.sales-tax-check-rule-not-defined` draft; `mgmt.undecided.sales-tax-oversight-at-set-up` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| sales-tax-oversight/issue-sales-tax-difference | command | yes | P3 proposed; G7 proposed | `mgmt.not-found.sales-tax-check-not-found` draft; `mgmt.undecided.sales-tax-work-division-with-oversight` draft |
| sales-tax-oversight/list-sales-tax-checks | query | no | P4 proposed; G1 proposed | `mgmt.not-found.sales-tax-check-not-found` draft |
| sales-tax-oversight/record-sales-tax-difference-decision | command | yes | P4 proposed | `mgmt.not-found.sales-tax-check-not-found` draft |

### mgmt:tools/operations/shareholder-vote-administration

File: `ontologies/management/tools/operations/shareholder-vote-administration.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/shareholder-vote-administration.md`. Mode ai-led-human-approved, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| shareholder-vote-administration/propose-voting-materials | command | yes | P3 proposed; G2 proposed | `mgmt.undecided.shareholder-vote-rules-not-recorded` draft |
| shareholder-vote-administration/approve-voting-materials | command | yes | G2 proposed | `mgmt.undecided.shareholder-vote-rules-not-recorded` draft |
| shareholder-vote-administration/decline-voting-materials | command | no | G2 proposed | `mgmt.declined.voting-materials-not-approved` draft |
| shareholder-vote-administration/issue-vote-notice | command | yes | P3 proposed; G2 proposed | `mgmt.not-ready.voting-materials-not-approved` draft; `mgmt.undecided.shareholder-vote-rules-not-recorded` draft; `mgmt.withdrawn.vote-matter-withdrawn` draft |
| shareholder-vote-administration/record-vote-count | command | yes | P3 proposed; G3 proposed | `mgmt.not-found.shareholder-vote-not-found` draft; `mgmt.undecided.shareholder-vote-rules-not-recorded` draft; `mgmt.withdrawn.vote-matter-withdrawn` draft |
| shareholder-vote-administration/approve-vote-outcome | command | yes | P3 proposed; G3 proposed | `mgmt.undecided.shareholder-vote-rules-not-recorded` draft; `mgmt.undecided.vote-outcome-disputed` draft |
| shareholder-vote-administration/read-vote-outcome | query | no | G3 proposed | `mgmt.not-found.shareholder-vote-not-found` draft |

### mgmt:tools/operations/statutory-financial-filing

File: `ontologies/management/tools/operations/statutory-financial-filing.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/statutory-financial-filing.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| statutory-financial-filing/hand-over-filing-instruction | command | yes | P3 proposed; G7 part proposed | `mgmt.undecided.statutory-filing-requirements` draft; `mgmt.undecided.outside-filing-service-engagement` draft |
| statutory-financial-filing/record-prepared-filing | command | no | G2 proposed | `mgmt.provider-unavailable.statutory-filing-not-prepared` draft |
| statutory-financial-filing/approve-statutory-filing | command | yes | P4 proposed; G2 proposed | `mgmt.not-found.statutory-filing-not-found` draft |
| statutory-financial-filing/decline-statutory-filing | command | no | P4 proposed; G2 proposed | `mgmt.declined.statutory-filing-not-approved` draft; `mgmt.not-found.statutory-filing-not-found` draft |
| statutory-financial-filing/issue-statutory-filing | command | yes | P4 proposed; P6 proposed; G1 proposed; G2 proposed | `mgmt.not-ready.statutory-filing-not-approved` draft; `mgmt.undecided.filing-signatory-not-named` draft; `mgmt.undecided.tax-or-statutory-filing-late-or-rejected` draft |

### mgmt:tools/operations/supplier-invoice-processing

File: `ontologies/management/tools/operations/supplier-invoice-processing.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/supplier-invoice-processing.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| supplier-invoice-processing/record-supplier-invoice | command | yes | - | `mgmt.undecided.supplier-invoice-received-twice` draft |
| supplier-invoice-processing/record-invoice-match | command | yes | G3 proposed; G6 proposed; G7 proposed | `mgmt.declined.supplier-invoice-does-not-match-purchase` draft; `mgmt.undecided.invoice-match-tolerance-not-defined` draft; `mgmt.undecided.team-purchase-invoice-matching-owner` draft |
| supplier-invoice-processing/list-unmatched-invoices | query | yes | G3 proposed | `mgmt.undecided.mismatched-invoice-resolution` draft |
| supplier-invoice-processing/check-invoice-match | query | yes | - | `mgmt.not-found.supplier-invoice-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/corporate-purchasing/purchase-passed-for-payment | consumes | The purchase for payment | mgmt:catalog/contract/procurement-to-payables-purchases-for-payment | mgmt:subdomain/procurement | - |

### mgmt:tools/operations/supplier-payment

File: `ontologies/management/tools/operations/supplier-payment.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/supplier-payment.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| supplier-payment/record-payment-due | command | yes | - | - |
| supplier-payment/issue-supplier-payment | command | yes | - | `mgmt.provider-unavailable.bank-payment-not-confirmed` draft |
| supplier-payment/record-payment-made | command | yes | - | `mgmt.provider-unavailable.bank-payment-not-confirmed` draft; `mgmt.undecided.supplier-payment-returned-or-in-error` draft; `mgmt.undecided.corporate-purchase-accounts-not-defined` draft |
| supplier-payment/check-supplier-payment | query | yes | - | `mgmt.not-found.supplier-payment-not-found` draft |

### mgmt:tools/operations/tax-assessment-handling

File: `ontologies/management/tools/operations/tax-assessment-handling.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/tax-assessment-handling.md`. Mode ai-led-human-approved, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tax-assessment-handling/propose-assessment-supply | command | yes | G2 proposed | `mgmt.undecided.routine-notice-or-inquiry` draft; `mgmt.undecided.direct-exchange-with-tax-authority-during-assessment` draft; `mgmt.undecided.personal-data-in-tax-records-supply` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| tax-assessment-handling/approve-assessment-supply | command | yes | G2 proposed | `mgmt.not-found.tax-assessment-supply-not-found` draft |
| tax-assessment-handling/decline-assessment-supply | command | no | G2 proposed | `mgmt.declined.tax-facts-and-records-not-approved` draft; `mgmt.not-found.tax-assessment-supply-not-found` draft |
| tax-assessment-handling/hand-over-facts-and-records | command | yes | G2 proposed | `mgmt.not-found.tax-assessment-supply-not-found` draft; `mgmt.undecided.personal-data-in-tax-records-supply` draft; `mgmt.undecided.contested-tax-assessment-route` draft |
| tax-assessment-handling/hand-over-legal-hold-need | command | yes | - | - |
| tax-assessment-handling/read-assessment-supply | query | no | G2 proposed | `mgmt.not-found.tax-assessment-supply-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/tax-assessment-handling/facts-and-records-for-a-government-inquiry | emits | Facts and records for a government inquiry | mgmt:catalog/contract/tax-statutory-filings-to-compliance-facts-and-records-for-a-government-inquiry | mgmt:subdomain/compliance | - |
| mgmt:event/tax-assessment-handling/need-for-a-legal-hold | emits | The need for a legal hold | mgmt:catalog/contract/tax-statutory-filings-to-compliance-the-need-for-a-legal-hold | mgmt:subdomain/compliance | - |

### mgmt:tools/operations/tax-planning

File: `ontologies/management/tools/operations/tax-planning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/tax-planning.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tax-planning/read-tax-plan | query | yes | G4 proposed | `mgmt.not-found.tax-plan-not-found` draft |
| tax-planning/hand-over-planning-request | command | yes | P2 part proposed; P3 proposed | `mgmt.undecided.outside-tax-firm-engagement` draft; `mgmt.undecided.jurisdictions-not-listed` draft; `mgmt.undecided.employee-work-places-for-tax-not-carried` draft |
| tax-planning/record-adviser-advice | command | yes | P3 proposed; G4 proposed | `mgmt.provider-unavailable.tax-planning-advice-not-delivered` draft |
| tax-planning/record-tax-plan | command | yes | P2 part proposed; P4 proposed; G4 proposed | `mgmt.undecided.tax-plan-content-and-cycle` draft; `mgmt.undecided.tax-registration-capability-missing` draft; `mgmt.undecided.jurisdictions-not-listed` draft |
| tax-planning/hand-over-expected-tax-payments | command | yes | P4 proposed | `mgmt.not-found.tax-plan-not-found` draft; `mgmt.not-ready.tax-plan-not-decided` draft; `mgmt.undecided.expected-tax-payments-handover` draft |

### mgmt:tools/operations/tax-return-preparation

File: `ontologies/management/tools/operations/tax-return-preparation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/tax-return-preparation.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tax-return-preparation/hand-over-return-instruction | command | yes | P3 proposed; G7 part proposed | `mgmt.undecided.tax-return-requirements` draft; `mgmt.undecided.outside-tax-firm-engagement` draft |
| tax-return-preparation/record-prepared-return | command | no | G2 proposed | `mgmt.provider-unavailable.tax-return-not-prepared` draft |
| tax-return-preparation/approve-tax-return | command | yes | P4 proposed; G2 proposed | `mgmt.not-found.tax-return-not-found` draft; `mgmt.undecided.filing-before-audit-and-board-stage` draft |
| tax-return-preparation/decline-tax-return | command | no | P4 proposed; G2 proposed | `mgmt.declined.tax-return-not-approved` draft; `mgmt.not-found.tax-return-not-found` draft |
| tax-return-preparation/issue-tax-return | command | yes | P4 proposed; P6 proposed; G1 proposed; G2 proposed | `mgmt.not-ready.tax-return-not-approved` draft; `mgmt.undecided.filing-signatory-not-named` draft; `mgmt.undecided.tax-or-statutory-filing-late-or-rejected` draft; `mgmt.undecided.correction-of-filed-return` draft |
| tax-return-preparation/hand-over-tax-due-or-refund | command | yes | P4 proposed | `mgmt.not-found.tax-return-not-found` draft; `mgmt.undecided.tax-payment-or-refund-handover` draft |

### mgmt:tools/operations/team-and-consolidated-bookkeeping

File: `ontologies/management/tools/operations/team-and-consolidated-bookkeeping.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-and-consolidated-bookkeeping.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-and-consolidated-bookkeeping/record-book-entry | command | yes | G5 proposed | `mgmt.not-ready.book-entry-team-not-stated` draft; `mgmt.undecided.entry-for-closed-period` draft; `mgmt.undecided.cost-attribution-across-teams` draft; `mgmt.undecided.bookkeeping-ai-limits-not-set` draft |
| team-and-consolidated-bookkeeping/record-agreed-budget | command | yes | - | - |
| team-and-consolidated-bookkeeping/read-team-books | query | yes | - | `mgmt.undecided.open-period-team-actuals` draft; `mgmt.undecided.team-books-readers` draft |
| team-and-consolidated-bookkeeping/check-team-accounts | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/team-and-consolidated-bookkeeping/team-books-and-actuals | emits | Team books and actuals | mgmt:catalog/contract/accounting-financial-reporting-to-product-economics-profit-participation-team-books-and-actuals | bss:subdomain/product-economics-profit-participation | - |
| pt:event/operating-budget-planning/agreed-budget-handed-over | consumes | A Product Team's operating budget, agreed by consensus and recorded, handed over to be registered in its books | pt:catalog/contract/team-budget-pl-to-accounting-financial-reporting-agreed-budget | pt:subdomain/team-budget-pl | - |

### mgmt:tools/operations/team-purchase-payment

File: `ontologies/management/tools/operations/team-purchase-payment.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-purchase-payment.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-purchase-payment/record-team-purchase-for-payment | command | yes | - | `mgmt.undecided.team-purchase-from-a-team-other-than-a-product-team` draft; `mgmt.undecided.outside-buying-limit-not-defined` draft; `mgmt.undecided.invoice-differs-from-team-purchase` draft |
| team-purchase-payment/check-team-purchase-payment | query | yes | - | - |
| team-purchase-payment/issue-supplier-payment | command | yes | - | `mgmt.provider-unavailable.bank-payment-not-confirmed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/purchase-submission-for-payment/purchase-for-payment | consumes | The purchase for payment: that the team made a purchase within its limits and received it, with the supplier, the amount and the team | pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment | pt:subdomain/purchasing-outside-services | - |

### mgmt:tools/operations/team-spend-reporting

File: `ontologies/management/tools/operations/team-spend-reporting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-spend-reporting.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-spend-reporting/issue-spend-report | command | yes | P3 part proposed; G9 proposed | `mgmt.undecided.spend-reporting-period` draft |
| team-spend-reporting/read-spend-report | query | yes | - | `mgmt.undecided.spend-reporting-period` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/team-spend-reporting/spend-report | emits | A Product Team's supplier, expense and company-card spend for the period covered, set against its budget, as information | mgmt:catalog/contract/payables-to-team-budget-pl-spend-against-budget | pt:subdomain/team-budget-pl | - |

### mgmt:tools/operations/term-sheet-negotiation

File: `ontologies/management/tools/operations/term-sheet-negotiation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/term-sheet-negotiation.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| term-sheet-negotiation/propose-term-comparison | command | no | G2 proposed | - |
| term-sheet-negotiation/record-term-assessment | command | yes | - | `mgmt.undecided.terms-outside-capital-plan` draft |
| term-sheet-negotiation/record-term-sheet-agreed | command | yes | G2 proposed | `mgmt.undecided.signing-authority-not-defined` draft; `mgmt.declined.board-approval-not-given` draft; `mgmt.withdrawn.prospective-investor-withdrew` draft |
| term-sheet-negotiation/record-negotiation-ended | command | yes | - | `mgmt.declined.term-sheet-not-agreed` draft; `mgmt.withdrawn.prospective-investor-withdrew` draft |

### mgmt:tools/operations/treasury-controls-administration

File: `ontologies/management/tools/operations/treasury-controls-administration.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/treasury-controls-administration.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| treasury-controls-administration/check-bank-controls-against-authority | query | yes | - | `mgmt.undecided.signing-authority-not-defined` draft; `mgmt.undecided.treasury-controls-link-not-recorded` draft |
| treasury-controls-administration/propose-control-change | command | yes | G4 proposed | `mgmt.not-found.bank-account-or-control-not-found` draft; `mgmt.undecided.treasury-procedures-not-defined` draft |
| treasury-controls-administration/record-control-change | command | yes | - | `mgmt.undecided.signing-authority-not-defined` draft; `mgmt.provider-unavailable.bank-change-not-confirmed` draft; `mgmt.undecided.treasury-controls-link-not-recorded` draft |
| treasury-controls-administration/record-capital-receipt | command | yes | P4 part proposed | `mgmt.undecided.capital-receipt-not-matched` draft |
| treasury-controls-administration/issue-payment-run-release | command | yes | - | `mgmt.undecided.signing-authority-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/signing-authority-register/signing-authority-changed | consumes | That the signing authority or the bank mandate has changed | mgmt:catalog/contract/governance-to-capital-planning-signing-authority-and-the-bank-mandate | mgmt:subdomain/governance | - |

