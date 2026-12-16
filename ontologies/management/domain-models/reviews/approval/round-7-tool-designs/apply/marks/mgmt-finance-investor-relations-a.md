# Round 7 apply marks: mgmt-finance-investor-relations-a

Files: 23. Operations: 104 (proposed 101). Events: 22 (proposed 9).

| File | Id | Direction | Note |
|---|---|---|---|
| accounting-policy-maintenance | mgmt:operation/accounting-policy-maintenance/propose-accounting-policy | - | Guarantees 2 and 5 are proposed in the contract; the accounting standards and the revenue recognition policy are open. |
| accounting-policy-maintenance | mgmt:operation/accounting-policy-maintenance/publish-accounting-policy | - | Precondition 2 and guarantees 2 and 5 are proposed in the contract; what makes a policy material is open. |
| accounting-policy-maintenance | mgmt:operation/accounting-policy-maintenance/record-finance-system-requirement | - | Precondition 2 is proposed in the contract and the code mgmt.not-ready.accounting-policy-not-set is draft. |
| accounting-policy-maintenance | mgmt:operation/accounting-policy-maintenance/read-accounting-policy | - | Guarantee 2 is proposed in the contract and the code mgmt.undecided.revenue-recognition-policy-not-defined is draft. |
| billing-operations | mgmt:operation/billing-operations/issue-invoice | - | Draft codes; how far the rule of Shared Operations 15 and conflict 15 reaches is open, with contract open questions 1, 2 and 4. |
| billing-operations | mgmt:operation/billing-operations/record-payment-collection | - | The code mgmt.provider-unavailable.billing-run-not-completed is draft; how far the rule of Shared Operations 15 and conflict 15 reaches is open. |
| billing-operations | mgmt:operation/billing-operations/check-billing-readiness | - | The code mgmt.undecided.billing-part-in-taking-an-order is draft; no context-map row carries the answer to the Product Team. |
| billing-operations | mgmt:operation/billing-operations/read-billing-record | - | The code mgmt.not-found.billing-record-not-found is draft; whether a Product Team may read the record is open. |
| billing-operations | mgmt:operation/billing-operations/hand-over-billing-and-revenue-data | - | How often the data is made available is proposed in the contract between domains, and its only error code is draft. |
| billing-operations | mgmt:event/billing-operations/billing-and-revenue-data-made-available | emits | The contract between domains marks the event id and the receiving capabilities as proposed. |
| billing-operations | pt:event/subscription-order-handling/billing-data | consumes | The Exposed row Billing data is proposed in part: what else billing data holds is open (its open question 2). |
| billing-provider-management | mgmt:operation/billing-provider-management/record-provider-matter | - | Precondition 2 is proposed in the contract; the code mgmt.undecided.provider-matter-to-procurement-handover is draft. |
| billing-provider-management | mgmt:operation/billing-provider-management/request-provider-action | - | Precondition 2 and guarantees 2 and 7 are proposed in the contract; what customer data may be shared is open. |
| billing-provider-management | mgmt:operation/billing-provider-management/record-provider-outcome | - | Precondition 3 and guarantee 2 are proposed in the contract; the code mgmt.undecided.sales-tax-work-division-with-oversight is draft. |
| billing-provider-management | mgmt:operation/billing-provider-management/read-provider-matter | - | Guarantee 2 is proposed in the contract and its only code is draft. |
| billing-service-configuration | mgmt:operation/billing-service-configuration/propose-configuration-change | - | Guarantee 2 is proposed in the contract; the code mgmt.undecided.billing-service-change-testing is draft. |
| billing-service-configuration | mgmt:operation/billing-service-configuration/approve-configuration-change | - | Who may approve is proposed in the contract (Inputs row 3) and three codes are draft. |
| billing-service-configuration | mgmt:operation/billing-service-configuration/decline-configuration-change | - | Guarantee 3 and the decline are proposed in the contract and both codes are draft. |
| billing-service-configuration | mgmt:operation/billing-service-configuration/read-billing-configuration | - | Guarantee 2 is proposed in the contract and the code mgmt.not-found.billing-service-change-not-found is draft. |
| billing-service-configuration | mgmt:operation/billing-service-configuration/issue-wind-down-notice | - | The 60-day figure (P-35) still needs evidence and state law is not checked (E-03 parked), so the operation stays open. |
| billing-service-configuration | tech:event/billing-service-sourcing/standard-billing-service-sourced | consumes | The Exposed row is proposed in part: what else is handed back and when are open in the Technical Team contract. |
| calculated-allocation-confirmation | mgmt:operation/calculated-allocation-confirmation/check-allocation-against-books | - | Its output, the result of the three tests, is no row of the contract's Outputs table; that the comparison runs by rule is the proposed mode. |
| calculated-allocation-confirmation | mgmt:operation/calculated-allocation-confirmation/approve-calculated-allocation | - | Inputs row The decision to confirm or to decline is proposed in part: which role confirms is open. |
| calculated-allocation-confirmation | mgmt:operation/calculated-allocation-confirmation/decline-calculated-allocation | - | Inputs rows for the decision and the reason are proposed in part; what bounds repeated declines is open (contract open question 2). |
| capital-allocation | mgmt:operation/capital-allocation/read-funding-envelopes | - | The code mgmt.undecided.funding-envelope-recipient-not-agreed is draft; contract open questions 2 and 3 are open. |
| capital-allocation | mgmt:operation/capital-allocation/propose-allocation | - | The code mgmt.undecided.capital-short-of-investment-cases is draft; no rule ranks investment cases when capital is short. |
| capital-allocation | mgmt:operation/capital-allocation/record-allocation-decision | - | The codes mgmt.declined.board-approval-not-given and mgmt.undecided.funding-envelope-change-between-rounds are draft. |
| capital-allocation | mgmt:operation/capital-allocation/hand-over-funding-envelopes | - | The code mgmt.undecided.funding-envelope-recipient-not-agreed is draft. |
| capital-allocation | mgmt:operation/capital-allocation/hand-over-funding-request-part | - | The code mgmt.undecided.funding-envelope-change-between-rounds is draft; what the part holds is open (contract open question 6). |
| cash-flow-and-treasury-management | mgmt:operation/cash-flow-and-treasury-management/read-cash-forecast | - | Guarantee 2 is proposed in the contract; what the forecast contains is open. |
| cash-flow-and-treasury-management | mgmt:operation/cash-flow-and-treasury-management/propose-cash-forecast | - | Guarantee 2 is proposed in the contract and two undecided codes are draft. |
| cash-flow-and-treasury-management | mgmt:operation/cash-flow-and-treasury-management/approve-cash-forecast | - | Guarantee 2 is proposed in the contract; who may approve is open (contract open question 4). |
| cash-flow-and-treasury-management | mgmt:operation/cash-flow-and-treasury-management/decline-cash-forecast | - | Guarantee 2 is proposed in the contract and both codes are draft. |
| cash-flow-and-treasury-management | mgmt:operation/cash-flow-and-treasury-management/hand-over-financial-exposure | - | The code mgmt.undecided.financial-exposure-content-not-defined is draft; what counts as financial exposure is open. |
| cash-flow-and-treasury-management | mgmt:event/cash-flow-and-treasury-management/financial-exposure-reported | emits | The Exposed rows A funding gap and A commitment are proposed in part in the contract between domains. |
| central-revenue-collection | mgmt:operation/central-revenue-collection/record-collected-revenue | - | The code mgmt.undecided.revenue-by-team-content-not-defined is draft; contract open question 2 is open. |
| central-revenue-collection | mgmt:operation/central-revenue-collection/hand-over-revenue-by-team | - | Two undecided codes are draft; how revenue passes to the finance system is open (contract open question 3). |
| central-revenue-collection | mgmt:operation/central-revenue-collection/hand-over-cash-receipts | - | The code mgmt.undecided.cash-receipts-content-not-defined is draft; what cash receipts contain is open. |
| central-revenue-collection | mgmt:operation/central-revenue-collection/read-collected-revenue | - | The code mgmt.not-found.collected-revenue-not-found is draft; whether a Product Team role may read is open. |
| central-revenue-collection | mgmt:operation/central-revenue-collection/record-suspense-money-return | - | The code mgmt.undecided.unclaimed-property-state-not-known is draft; the 12-month period (P-38) needs evidence and state law is not researched. |
| company-card-administration | mgmt:operation/company-card-administration/propose-card-issue | - | Guarantee 2 is proposed in the contract; who may hold a card and its limit are open (contract open question 1). |
| company-card-administration | mgmt:operation/company-card-administration/approve-card-issue | - | Guarantee 2 is proposed in the contract and three codes are draft. |
| company-card-administration | mgmt:operation/company-card-administration/decline-card-issue | - | Guarantee 2 is proposed in the contract and its only code is draft. |
| company-card-administration | mgmt:operation/company-card-administration/withdraw-company-card | - | Precondition 3 is proposed in part in the contract; the leaver signal and its approval are open. |
| company-card-administration | mgmt:operation/company-card-administration/record-card-spend-settlement | - | Two undecided codes are draft; what spend is matched against and how the card issuer is paid are open. |
| credit-facility-management | mgmt:operation/credit-facility-management/read-facilities | - | The code mgmt.undecided.cash-forecast-content-not-defined is draft. |
| credit-facility-management | mgmt:operation/credit-facility-management/record-facility | - | The code mgmt.declined.board-approval-not-given is draft; what follows a board refusal is not recorded. |
| credit-facility-management | mgmt:operation/credit-facility-management/propose-covenant-report | - | Guarantee 5 is proposed in the contract and two undecided codes are draft. |
| credit-facility-management | mgmt:operation/credit-facility-management/approve-covenant-report | - | Guarantee 5 is proposed in the contract; who may approve is not recorded. |
| credit-facility-management | mgmt:operation/credit-facility-management/issue-covenant-report | - | Guarantee 5 is proposed in the contract; the code mgmt.undecided.disclosure-gate-for-lender-reporting is draft. |
| due-diligence-support | mgmt:operation/due-diligence-support/propose-due-diligence-answer | - | Guarantee 2 is proposed in the contract and two undecided codes are draft. |
| due-diligence-support | mgmt:operation/due-diligence-support/approve-due-diligence-release | - | Guarantee 2 is proposed in the contract; what the disclosure policy lets a prospective investor see is open. |
| due-diligence-support | mgmt:operation/due-diligence-support/decline-due-diligence-release | - | Guarantee 2 is proposed in the contract and its only code is draft. |
| due-diligence-support | mgmt:operation/due-diligence-support/issue-due-diligence-answer | - | Guarantee 2 is proposed in the contract; whether what was released is kept on record is open (contract open question 5). |
| due-diligence-support | mgmt:operation/due-diligence-support/hand-over-counterparty-financial-findings | - | The code mgmt.not-ready.due-diligence-release-not-approved is draft, on a proposed error row of the contract between domains. |
| due-diligence-support | mgmt:event/due-diligence-support/counterparty-financial-findings-handed-over | emits | The contract between domains marks the event id as proposed (a draft name). |
| due-diligence-support | mgmt:event/due-diligence-support/counterparty-answer-released | emits | The contract between domains marks the event id as proposed (a draft name). |
| employee-expense-reimbursement | mgmt:operation/employee-expense-reimbursement/record-expense-claim | - | The code mgmt.not-ready.expense-claim-team-not-stated is draft; how a claim reaches Payables is open (contract open question 3). |
| employee-expense-reimbursement | mgmt:operation/employee-expense-reimbursement/check-expense-claim | - | Precondition 2 and guarantee 3 are proposed in the contract; the expense rules are recorded nowhere. |
| employee-expense-reimbursement | mgmt:operation/employee-expense-reimbursement/issue-expense-reimbursement | - | Precondition 2 and guarantee 3 are proposed in the contract; the expense rules, the payment route and the AI limits are open. |
| finance-system-configuration | mgmt:operation/finance-system-configuration/check-envelope-configuration | - | Guarantee 2 is proposed in the contract; the code mgmt.undecided.funding-envelope-content-not-defined is draft. |
| finance-system-configuration | mgmt:operation/finance-system-configuration/propose-configuration-change | - | Guarantee 2 is proposed in the contract; the code mgmt.undecided.funding-envelope-content-not-defined is draft. |
| finance-system-configuration | mgmt:operation/finance-system-configuration/approve-configuration-change | - | Guarantee 2 is proposed in the contract; how a test is recorded is open (contract open question 1). |
| finance-system-configuration | mgmt:operation/finance-system-configuration/decline-configuration-change | - | Guarantee 2 is proposed in the contract and its only code is draft. |
| finance-system-configuration | mgmt:operation/finance-system-configuration/record-configuration-change-test | - | Guarantee 2 is proposed in the contract; how a test is run is open (contract open question 1). |
| finance-system-configuration | mgmt:operation/finance-system-configuration/withdraw-configuration-change | - | The code mgmt.not-ready.finance-system-change-not-approved is draft, on a proposed error row. |
| financial-fraud-controls | mgmt:operation/financial-fraud-controls/record-transaction-check | - | Guarantee 7 is proposed in the contract; what the controls are is open (contract open question 1). |
| financial-fraud-controls | mgmt:operation/financial-fraud-controls/issue-fraud-alert | - | Guarantee 4 is proposed in the contract. |
| financial-fraud-controls | mgmt:operation/financial-fraud-controls/list-fraud-alerts | - | Precondition 3 and guarantee 4 are proposed in the contract and its only code is draft. |
| financial-fraud-controls | mgmt:operation/financial-fraud-controls/issue-held-transaction-release | - | Precondition 3 and guarantee 4 are proposed in the contract; the code mgmt.not-found.fraud-alert-not-found is draft. |
| financial-fraud-investigation | mgmt:operation/financial-fraud-investigation/record-investigation | - | Guarantee 1 is proposed in the contract and two undecided codes are draft. |
| financial-fraud-investigation | mgmt:operation/financial-fraud-investigation/record-findings | - | Guarantee 1 is proposed in the contract; the code mgmt.undecided.fraud-report-to-authorities is draft. |
| financial-fraud-investigation | mgmt:operation/financial-fraud-investigation/read-findings | - | Precondition 4 and its input row are proposed in the contract and its only code is draft. |
| financial-fraud-investigation | mgmt:event/financial-fraud-investigation/fraud-loss-and-risk-entry-reported | emits | The contract between domains marks the event id, the risk entry and the area of the loss as proposed. |
| financial-fraud-investigation | mgmt:event/financial-fraud-investigation/fraud-loss-reported-for-claim | emits | The contract between domains marks the event id as proposed (a draft name). |
| financial-statement-preparation | mgmt:operation/financial-statement-preparation/propose-financial-statements | - | Guarantee 2 is proposed in the contract; which statements and standards are open (contract open question 3). |
| financial-statement-preparation | mgmt:operation/financial-statement-preparation/approve-financial-statements | - | Guarantee 2 is proposed in the contract; who else approves is open (contract open question 4). |
| financial-statement-preparation | mgmt:operation/financial-statement-preparation/decline-financial-statements | - | Guarantee 2 is proposed in the contract and both codes are draft. |
| financial-statement-preparation | mgmt:operation/financial-statement-preparation/read-financial-statements | - | Guarantee 2 is proposed in the contract; the code mgmt.undecided.audited-statements-for-a-raise is draft. |
| financial-statement-preparation | mgmt:operation/financial-statement-preparation/record-audit-answer | - | The code mgmt.undecided.correction-of-approved-statements is draft; contract open questions 2 and 6 are open. |
| financing-counsel-instruction | mgmt:operation/financing-counsel-instruction/propose-financing-counsel-instruction | - | Guarantee 3 is proposed in the contract. |
| financing-counsel-instruction | mgmt:operation/financing-counsel-instruction/issue-financing-counsel-instruction | - | Guarantee 3 is proposed in the contract; who signs the engagement and the limits are open. |
| fixed-asset-accounting | mgmt:operation/fixed-asset-accounting/record-asset-acquisition | - | Three undecided codes are draft; no accounting policy is recorded (contract open questions 1 and 3). |
| fixed-asset-accounting | mgmt:operation/fixed-asset-accounting/record-depreciation | - | Two undecided codes are draft; no depreciation rule is recorded (contract open question 1). |
| fixed-asset-accounting | mgmt:operation/fixed-asset-accounting/propose-asset-judgement | - | Guarantee 3 is proposed in the contract and three undecided codes are draft. |
| fixed-asset-accounting | mgmt:operation/fixed-asset-accounting/approve-asset-judgement | - | Precondition 3 is proposed in part in the contract; who may approve is open (contract open question 5). |
| fixed-asset-accounting | mgmt:operation/fixed-asset-accounting/decline-asset-judgement | - | Guarantee 3 is proposed in the contract and both codes are draft. |
| fixed-asset-accounting | mgmt:operation/fixed-asset-accounting/read-financial-asset-register | - | Guarantee 3 is proposed in the contract and both codes are draft. |
| funding-envelope-accounting | mgmt:operation/funding-envelope-accounting/record-funding-envelope | - | Precondition 1 and guarantees 1 and 4 are proposed in the contract; what an envelope contains is open. |
| funding-envelope-accounting | mgmt:operation/funding-envelope-accounting/record-spend-against-envelopes | - | Precondition 1 and guarantee 4 are proposed in the contract; the code mgmt.undecided.spend-beyond-funding-envelope is draft. |
| funding-envelope-accounting | mgmt:operation/funding-envelope-accounting/read-use-of-capital | - | Guarantee 4 is proposed in the contract; the code mgmt.undecided.funding-envelope-recipient-not-agreed is draft. |
| investor-feedback-handling | mgmt:operation/investor-feedback-handling/record-investor-feedback | - | The code mgmt.undecided.investor-feedback-outside-strategy is draft; contract open questions 2 and 5 are open. |
| investor-feedback-handling | mgmt:operation/investor-feedback-handling/propose-feedback-summary | - | Guarantees 2 and 5 are proposed in the contract; whether a summary may name an investor is open. |
| investor-feedback-handling | mgmt:operation/investor-feedback-handling/hand-over-investor-feedback | - | Precondition 3 and guarantees 1 (in part), 2 and 5 are proposed in the contract; attribution is open. |
| investor-feedback-handling | mgmt:operation/investor-feedback-handling/list-investor-feedback | - | Guarantee 2 is proposed in the contract and its only code is draft. |
| investor-feedback-handling | mgmt:event/investor-feedback-handling/investor-feedback | emits | The Exposed row Investor feedback is proposed in part: the confirmation and whether it names an investor. |
| investor-pitching | mgmt:operation/investor-pitching/propose-pitch-material | - | Guarantee 3 is proposed in the contract; where the decision to raise sits is open (contract open question 1). |
| investor-pitching | mgmt:operation/investor-pitching/check-pitch-material-clearance | - | The code mgmt.undecided.disclosure-clearance-for-due-diligence is draft; contract open questions 2 and 3 are open. |
| investor-pitching | mgmt:operation/investor-pitching/record-pitch-presented | - | Guarantees 3 and 5 (in part) are proposed in the contract and two undecided codes are draft. |
| investor-reporting | mgmt:operation/investor-reporting/propose-investor-report | - | Guarantee 2 is proposed in the contract and three undecided codes are draft. |
| investor-reporting | mgmt:operation/investor-reporting/approve-investor-report | - | Guarantee 2 is proposed in the contract; how the report passes the disclosure gate is not recorded. |
| investor-reporting | mgmt:operation/investor-reporting/decline-investor-report | - | Guarantee 2 is proposed in the contract and its only code is draft. |
| investor-reporting | mgmt:operation/investor-reporting/issue-investor-report | - | Guarantee 2 is proposed in the contract; contract open question 6 is open. |
| investor-reporting | mgmt:operation/investor-reporting/read-investor-report | - | Guarantee 2 is proposed in the contract and its only code is draft. |
| non-payment-service-stop | mgmt:operation/non-payment-service-stop/record-service-stop | - | The code mgmt.undecided.what-a-stop-withholds is draft; what a stop withholds is open. |
| non-payment-service-stop | mgmt:operation/non-payment-service-stop/record-service-resumption | - | The 4-hour figure (P-33) still needs evidence, so the operation stays open. |
| non-payment-service-stop | mgmt:operation/non-payment-service-stop/issue-customer-notice | - | The code mgmt.undecided.non-payment-notice-not-defined is draft; the resumption notice's content is not set. |
| non-payment-service-stop | mgmt:operation/non-payment-service-stop/read-stopped-service-status | - | The code mgmt.not-found.stopped-service-status-not-found is draft, on a proposed error row. |
| non-payment-service-stop | mgmt:operation/non-payment-service-stop/record-subscription-end | - | The code mgmt.not-found.stopped-service-status-not-found is draft; the 90-day figure (P-34) needs evidence. |
| non-payment-service-stop | mgmt:operation/non-payment-service-stop/issue-stopped-subscription-reminder | - | Guarantee 6 is proposed in part in the contract, its only code is draft, and state law is not checked (E-03 parked). |
