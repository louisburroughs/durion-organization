# Round 7 apply marks: pt-finance

Files: 14. Operations: 67 (proposed 55). Events: 35 (proposed 19).

| File | Id | Direction | Note |
|---|---|---|---|
| bonus-structure-design | pt:operation/bonus-structure-design/check-corporate-rule-fit | - | Open; cites draft code pt.undecided.corporate-bonus-rules-undefined (contract open question 1). |
| bonus-structure-design | pt:operation/bonus-structure-design/propose-bonus-structure | - | Open; cites draft code pt.undecided.corporate-bonus-rules-undefined; what a structure may be based on is open (contract open questions 1 and 5). |
| bonus-structure-design | pt:operation/bonus-structure-design/record-bonus-structure | - | Open; cites draft code pt.undecided.corporate-bonus-rules-undefined (contract open question 1). |
| bonus-structure-design | pt:operation/bonus-structure-design/propose-bonus-allocations | - | Open; cites draft code pt.undecided.bonus-portion-remainder; the lapse time limit of a held portion is a figure still to be set. |
| bonus-structure-design | pt:operation/bonus-structure-design/hand-over-bonus-allocations | - | Open; the period and the date by which allocations must arrive are not recorded (contract open question 7). |
| bonus-structure-design | pt:event/bonus-structure-design/bonus-allocations-agreed | emits | The contract between domains marks the period of the row "The team and the period the allocations are for" as Proposed. |
| budget-tracking-and-variance | pt:operation/budget-tracking-and-variance/record-budget-comparison | - | Open; cites draft code pt.undecided.budget-tracking-period-undefined; the usage report's "Needed" cell is Proposed. |
| budget-tracking-and-variance | pt:operation/budget-tracking-and-variance/read-budget-comparison | - | Open; cites draft code pt.undecided.variance-thresholds-undefined (contract open question 1). |
| budget-tracking-and-variance | pt:operation/budget-tracking-and-variance/record-unplanned-need | - | Open; who may state an unplanned need is the Proposed part of the Inputs row (contract open question 7). |
| budget-tracking-and-variance | pt:operation/budget-tracking-and-variance/check-need-against-budget | - | Cites draft code pt.undecided.budget-tracking-period-undefined on a Proposed error row. |
| budget-tracking-and-variance | mgmt:event/team-spend-reporting/spend-report | consumes | The contract between domains marks the schedule and the period in the row's "when available" cell as Proposed. |
| financial-risk-reporting | pt:operation/financial-risk-reporting/propose-financial-risk-report | - | Open; precondition 1 is Proposed; cites draft code pt.undecided.financial-risk-criteria-undefined. |
| financial-risk-reporting | pt:operation/financial-risk-reporting/approve-financial-risk-report | - | Precondition 1 and guarantee 1 are Proposed in the contract. |
| financial-risk-reporting | pt:operation/financial-risk-reporting/read-financial-risk-report | - | Open; guarantee 1 and part of guarantee 5 are Proposed; cites draft code pt.undecided.financial-risk-report-handover-not-agreed. |
| financial-risk-reporting | pt:operation/financial-risk-reporting/hand-over-financial-risk-report | - | Precondition 1, guarantee 1 and part of guarantee 5 are Proposed in the contract. |
| marketing-fund-allocation | pt:operation/marketing-fund-allocation/propose-marketing-commitment | - | Open; two Proposed input rows; cites draft codes pt.undecided.marketing-commitment-beyond-marketing-portion and pt.undecided.profit-share-split-without-distributable-profit. |
| marketing-fund-allocation | pt:operation/marketing-fund-allocation/record-marketing-commitment | - | Open; cites draft code pt.undecided.marketing-fund-carry-over (contract open question 3). |
| operating-budget-planning | pt:operation/operating-budget-planning/check-hire-budget-fit | - | Cites draft code pt.undecided.hire-budget-procedures-undefined on a Proposed error row. |
| operating-budget-planning | pt:operation/operating-budget-planning/record-alternative-decision | - | Open; what the team does after a result of does not fit is not recorded (contract open question 8). |
| operating-budget-planning | pt:operation/operating-budget-planning/propose-revised-budget | - | Open; whether it still has a use in the hiring journey, and the code for a failed consensus, are open (contract open question 2). |
| operating-budget-planning | pt:operation/operating-budget-planning/approve-budget-decision | - | Open; whether a single role may confirm the record is a role question no decision settles (contract open question 2). |
| operating-budget-planning | pt:event/operating-budget-planning/draft-budget-for-advice | emits | No operation of the file emits it and the contract between domains does not name the event; which operation sends the request is open. |
| operating-budget-planning | bss:event/budget-planning-advice/budget-advice | consumes | The contract between domains marks the service level in the row's "when available" cell as Proposed. |
| operating-budget-planning | bss:event/funding-and-phasing-options/alternatives-set-out | consumes | The contract between domains marks the service level in the row's "when available" cell as Proposed. |
| operating-budget-planning | bss:event/expense-advice/expense-advice | consumes | The contract between domains marks the service level in the row's "when available" cell as Proposed. |
| operating-budget-planning | pt:event/operating-budget-planning/agreed-budget-handed-over | emits | The contract between domains marks part of the row's "when available" cell as Proposed (the record approved as matching the agreement). |
| outside-service-contracting | pt:operation/outside-service-contracting/request-contract | - | Open; the destination of the Outputs row "The request for a contract" is Proposed; cites draft code pt.undecided.vendor-contract-handover-not-agreed. |
| outside-service-contracting | pt:operation/outside-service-contracting/record-agreed-terms | - | Open; whether accepting the terms needs consensus is open (contract open question 5); cites draft code pt.undecided.vendor-contract-handover-not-agreed. |
| outside-service-contracting | pt:operation/outside-service-contracting/check-signature-limit | - | Open; cites draft code bss.undecided.delegated-limit-values, a figure still to be set (contract open question 4). |
| outside-service-contracting | pt:operation/outside-service-contracting/hand-over-contract-for-signature | - | Open; cites draft codes bss.undecided.delegated-limit-values and pt.undecided.vendor-contract-handover-not-agreed (contract open question 3). |
| outside-service-contracting | pt:event/outside-service-contracting/vendor-check-requested | emits | The contract between domains marks the event that carries the request as Proposed (a draft name). |
| outside-service-contracting | bss:event/vendor-selection-guidance/vendor-selection-guidance | consumes | The contract between domains carries vendor advice only in a Proposed row (B19, open). |
| product-p-l-review | pt:operation/product-p-l-review/read-explained-p-l | - | Open; cites draft code mgmt.undecided.team-books-readers (contract open question 2). |
| product-p-l-review | pt:operation/product-p-l-review/record-p-l-reading | - | Open; guarantee 2 is Proposed; cites draft code pt.undecided.p-l-reading-found-wrong-at-review. |
| product-purchasing | pt:operation/product-purchasing/check-purchase-fit | - | Open; cites draft code mgmt.undecided.outside-buying-limit-not-defined; the limit's dollar value is a figure still to be set. |
| product-purchasing | pt:operation/product-purchasing/propose-order | - | Open; guarantee 2 is Proposed; cites three draft undecided codes (limit value, contract before order, contract hand-over). |
| product-purchasing | pt:operation/product-purchasing/approve-order | - | Open; precondition 4 and guarantee 1 are Proposed; cites draft code pt.undecided.order-approval-route. |
| product-purchasing | pt:operation/product-purchasing/request-order-under-shared-contract | - | Precondition 4 is Proposed; cites draft code pt.not-ready.order-not-approved. |
| product-purchasing | pt:operation/product-purchasing/decline-order | - | Guarantee 2 is Proposed; cites draft code pt.declined.order-not-accepted. |
| product-purchasing | pt:operation/product-purchasing/read-order | - | Guarantees 1 and 2 are Proposed; cites draft code pt.not-ready.order-not-approved. |
| product-purchasing | bss:event/sourcing-options-advice/sourcing-options | consumes | The contract between domains carries sourcing options only in a Proposed row. |
| product-purchasing | bss:event/quote-comparison/quote-comparison | consumes | The contract between domains carries the quote comparison only in a Proposed row. |
| product-purchasing | bss:event/purchase-requirements-definition/purchase-requirements-drafts | consumes | The contract between domains carries the drafts only in a Proposed row. |
| product-purchasing | mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held | consumes | The contract between domains marks what a team receives of the contract, and the receiving capability, as Proposed. |
| profit-share-allocation | pt:operation/profit-share-allocation/propose-split | - | Open; cites draft codes pt.undecided.profit-share-split-without-distributable-profit and pt.undecided.profit-share-use-or-remainder-undefined. |
| profit-share-allocation | pt:operation/profit-share-allocation/record-agreed-split | - | Open; cites draft codes pt.undecided.profit-share-split-revision and pt.not-found.profit-share-split-not-found (contract open question 5). |
| profit-share-allocation | pt:operation/profit-share-allocation/read-split | - | Cites draft code pt.not-found.profit-share-split-not-found. |
| profit-share-allocation | bss:event/profit-participation-calculation/profit-participation-issued | consumes | The contract between domains marks when and how often the participation is issued, and the statement that carries it, as Proposed. |
| purchase-submission-for-payment | pt:operation/purchase-submission-for-payment/record-receipt-confirmation | - | Open; cites draft code pt.undecided.partial-or-disputed-delivery; who may confirm receipt is open (contract open question 4). |
| purchase-submission-for-payment | pt:operation/purchase-submission-for-payment/hand-over-purchase-for-payment | - | Open; guarantee 5 and part of guarantee 1 are Proposed; cites three draft undecided codes. |
| purchase-submission-for-payment | pt:operation/purchase-submission-for-payment/read-purchase-submission | - | Part of guarantee 1 is Proposed; cites draft code pt.not-found.purchase-submission-not-found. |
| purchase-submission-for-payment | pt:event/purchase-submission-for-payment/purchase-for-payment | emits | The fact includes receipt, and the contract between domains carries "That what was ordered was received" only in a Proposed row. |
| r-d-fund-allocation | pt:operation/r-d-fund-allocation/propose-r-d-commitment | - | Open; cites draft codes pt.not-ready.r-d-work-not-named, pt.undecided.r-d-commitment-beyond-r-d-portion and pt.undecided.profit-share-split-without-distributable-profit. |
| r-d-fund-allocation | pt:operation/r-d-fund-allocation/record-r-d-commitment | - | Open; cites draft codes pt.undecided.r-d-fund-carry-over and pt.not-ready.r-d-work-not-named (contract open question 2). |
| revenue-and-cost-forecasting | pt:operation/revenue-and-cost-forecasting/propose-forecast | - | Open; cites draft code pt.undecided.forecast-periods-undefined and two draft not-ready codes (contract open questions 2 to 4). |
| revenue-and-cost-forecasting | pt:operation/revenue-and-cost-forecasting/approve-forecast | - | Open; cites draft code pt.not-found.forecast-not-found (contract open question 6). |
| revenue-and-cost-forecasting | pt:operation/revenue-and-cost-forecasting/decline-forecast | - | Cites draft code pt.not-found.forecast-not-found. |
| revenue-and-cost-forecasting | pt:operation/revenue-and-cost-forecasting/read-forecast | - | Open; cites draft codes pt.undecided.forecast-periods-undefined and pt.undecided.forecast-handover-not-agreed (contract open question 4). |
| team-vendor-exit-planning | pt:operation/team-vendor-exit-planning/propose-vendor-exit-plan | - | Open; part of guarantee 2 is Proposed; cites draft codes pt.undecided.vendor-exit-at-product-end and pt.not-found.team-vendor-not-found. |
| team-vendor-exit-planning | pt:operation/team-vendor-exit-planning/approve-vendor-exit-plan | - | Cites draft code pt.not-found.vendor-exit-plan-not-found. |
| team-vendor-exit-planning | pt:operation/team-vendor-exit-planning/decline-vendor-exit-plan | - | Part of guarantee 2 is Proposed; cites draft codes pt.declined.vendor-exit-plan-not-accepted and pt.not-found.vendor-exit-plan-not-found. |
| team-vendor-exit-planning | pt:operation/team-vendor-exit-planning/read-vendor-exit-plan | - | Open; part of guarantee 2 is Proposed; cites draft code pt.undecided.vendor-exit-handover-not-agreed (contract open question 4). |
| team-vendor-exit-planning | bss:event/vendor-dependency-advice/vendor-dependency-advice | consumes | The contract between domains carries vendor advice only in a Proposed row (B19, open). |
| team-vendor-exit-planning | bss:event/renewal-and-exit-advice/renewal-and-exit-advice | consumes | The contract between domains carries vendor advice only in a Proposed row (B19, open). |
| team-vendor-management | pt:operation/team-vendor-management/propose-vendor-record-entry | - | Open; where the signed copy is kept is not recorded (contract open question 6). |
| team-vendor-management | pt:operation/team-vendor-management/approve-vendor-record-entry | - | Cites draft code pt.not-found.team-vendor-not-found. |
| team-vendor-management | pt:operation/team-vendor-management/decline-vendor-record-entry | - | Cites draft code pt.not-found.team-vendor-not-found. |
| team-vendor-management | pt:operation/team-vendor-management/list-team-vendors | - | Open; cites draft code pt.undecided.signed-vendor-contract-handover-not-agreed (contract open question 3). |
| team-vendor-management | pt:operation/team-vendor-management/record-vendor-incident-summary | - | Cites draft code pt.not-found.team-vendor-not-found; no context-map row carries its input yet (pt-082). |
| team-vendor-management | pt:operation/team-vendor-management/dispose-vendor-records | - | Open; cites draft code pt.undecided.vendor-record-retention-period, a period still to be set (contract open question 5). |
| team-vendor-management | pt:operation/team-vendor-management/record-vendor-review | - | Open; what a performance review tests and how often is open (contract open question 4); cites draft code pt.not-found.team-vendor-not-found. |
| team-vendor-management | pt:operation/team-vendor-management/record-vendor-renewal-decision | - | Cites draft code pt.not-found.team-vendor-not-found. |
| team-vendor-management | bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance | consumes | The contract between domains carries vendor advice only in a Proposed row (B19, open). |
| team-vendor-management | bss:event/renewal-and-exit-advice/renewal-and-exit-advice | consumes | The contract between domains carries vendor advice only in a Proposed row (B19, open). |
