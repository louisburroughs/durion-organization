# Round 7 marks: mgmt-risk-compliance-b

Files: 13. Operations: 57 (proposed 52). Events: 14 (proposed 4).

| File | Id | Direction | Note |
|---|---|---|---|
| lawsuit-and-claim-intake | mgmt:operation/lawsuit-and-claim-intake/propose-claim-record | - | Open (when a vendor issue becomes a claim, contract open question 8); draft codes vendor-issue-to-claim-handover and jurisdictions-not-listed. |
| lawsuit-and-claim-intake | mgmt:operation/lawsuit-and-claim-intake/approve-claim-record | - | Open (contract open questions 2 and 3); the output row to Accounting & financial reporting is Proposed; two draft codes. |
| lawsuit-and-claim-intake | mgmt:operation/lawsuit-and-claim-intake/propose-legal-hold-request | - | Open: what a legal hold request must hold is not recorded (contract open question 5). |
| lawsuit-and-claim-intake | mgmt:operation/lawsuit-and-claim-intake/approve-legal-hold-request | - | Open (contract open questions 4 and 5); draft code legal-hold-release-not-defined. |
| lawsuit-and-claim-intake | mgmt:event/payment-dispute-handling/chargeback-handed-back | consumes | Part B point B3 is open: the accepted contract names Escalated chargeback takeover as the receiving capability. |
| obligations-register-publication | mgmt:operation/obligations-register-publication/hand-over-identification-request | - | Open (who instructs counsel, entry open question 6); draft codes counsel-identification-not-delivered and jurisdictions-not-listed. |
| obligations-register-publication | mgmt:operation/obligations-register-publication/record-reserved-matter-referral | - | Open: contract open question 8, and no scenario covers the step. |
| obligations-register-publication | mgmt:operation/obligations-register-publication/record-counsel-identification | - | Open (counsel cannot say); draft code counsel-identification-not-delivered. |
| obligations-register-publication | mgmt:operation/obligations-register-publication/propose-register-version | - | Open (entry open questions 2 and 7); draft codes published-form-of-obligations and jurisdictions-not-listed. |
| obligations-register-publication | mgmt:operation/obligations-register-publication/approve-register-version | - | Open (what the approval covers, entry open question 9); draft code obligation-change-notice. |
| obligations-register-publication | mgmt:operation/obligations-register-publication/read-published-obligations | - | Draft code jurisdictions-not-listed. |
| obligations-register-publication | mgmt:operation/obligations-register-publication/read-required-condition-entry | - | Open (the Talent acquisition caller is a candidate); draft code jurisdictions-not-listed. |
| obligations-register-publication | mgmt:event/obligations-register-publication/register-version-published | emits | The contract between domains carries the fact in a Proposed row (Exposed, row 2); mgmt3-054 is not confirmed. |
| outbound-disclosure-compliance-check | mgmt:operation/outbound-disclosure-compliance-check/propose-check-result | - | Open (entry open questions 2 and 3); three draft codes, among them disclosure-gate-scope. |
| outbound-disclosure-compliance-check | mgmt:operation/outbound-disclosure-compliance-check/approve-clearance | - | Open (contract open question 1); draft code compliance-check-without-published-obligations. |
| outbound-disclosure-compliance-check | mgmt:operation/outbound-disclosure-compliance-check/decline-clearance | - | Open (entry open question 4); draft code material-not-cleared-against-obligations. |
| outbound-disclosure-compliance-check | mgmt:operation/outbound-disclosure-compliance-check/read-check-outcome | - | Draft code material-changed-after-compliance-clearance. |
| outside-counsel-instruction | mgmt:operation/outside-counsel-instruction/propose-counsel-instruction | - | Open (contract open questions 3 and 4); the input row Legal background and earlier advice is Proposed in part; two draft codes. |
| outside-counsel-instruction | mgmt:operation/outside-counsel-instruction/issue-counsel-instruction | - | Open (contract open questions 1, 2 and 3); four draft codes, among them purchase-need-handover-not-agreed. |
| outside-counsel-instruction | mgmt:operation/outside-counsel-instruction/record-counsel-bill-review | - | Open (contract open question 5); the output row The bill review is Proposed; draft code counsel-bill-approval-and-payment-route. |
| regulator-relationship-management | mgmt:operation/regulator-relationship-management/record-dealing | - | Guarantee 4 (part) and guarantee 5 are Proposed; open (contract open questions 2 and 3); three draft codes. |
| regulator-relationship-management | mgmt:operation/regulator-relationship-management/read-regulator-history | - | Guarantee 4 is Proposed in part. |
| regulator-relationship-management | mgmt:operation/regulator-relationship-management/list-entries-awaiting-review | - | Draft code regulator-history-review-not-defined; the review exists only because of the mode. |
| regulatory-filings-and-inspections | mgmt:operation/regulatory-filings-and-inspections/propose-filing | - | Guarantee 4 (part) and guarantee 7 are Proposed; open (contract open question 6); draft code jurisdictions-not-listed. |
| regulatory-filings-and-inspections | mgmt:operation/regulatory-filings-and-inspections/approve-filing | - | Guarantee 4 (part) and the input row The signature are Proposed; open (contract open questions 3 and 4); two draft codes. |
| regulatory-filings-and-inspections | mgmt:operation/regulatory-filings-and-inspections/record-notice-triage | - | Open (contract open question 2); draft code routine-notice-or-inquiry. |
| regulatory-filings-and-inspections | mgmt:operation/regulatory-filings-and-inspections/record-inspection-outcome | - | Draft code routine-notice-or-inquiry. |
| revenue-concentration-monitoring | mgmt:operation/revenue-concentration-monitoring/record-concentration-thresholds | - | Guarantee 2 is Proposed; open (contract open question 1); the thresholds are figures still to be set. |
| revenue-concentration-monitoring | mgmt:operation/revenue-concentration-monitoring/record-concentration-measure | - | Guarantees 2 and 4 are Proposed; open (contract open questions 1, 2 and 4); four draft codes. |
| revenue-concentration-monitoring | mgmt:operation/revenue-concentration-monitoring/read-concentration-exposure | - | Open (contract open question 3); draft code customer-named-in-concentration-measure. |
| risk-appetite-reporting | mgmt:operation/risk-appetite-reporting/propose-risk-position-report | - | Open (the thresholds are not set, contract open question 1); draft codes risk-appetite-not-set and risk-position-with-reports-missing. |
| risk-appetite-reporting | mgmt:operation/risk-appetite-reporting/approve-risk-position-report | - | Guarantee 2 is Proposed; open (contract open question 5); draft code risk-position-report-not-found. |
| risk-appetite-reporting | mgmt:operation/risk-appetite-reporting/decline-risk-position-report | - | Guarantee 2 is Proposed; draft codes risk-position-report-not-accepted and risk-position-report-not-found. |
| risk-appetite-reporting | mgmt:operation/risk-appetite-reporting/read-risk-appetite-reporting | - | Guarantee 2 is Proposed; draft code risk-position-report-not-approved. |
| risk-appetite-reporting | mgmt:event/risk-appetite-reporting/risk-appetite-reporting | emits | The contract row is Proposed in part: what the report contains, how it is measured and when the periodic report is available. |
| risk-assessment-and-treatment | mgmt:operation/risk-assessment-and-treatment/record-risk-assessment | - | Guarantee 6 is Proposed; open (contract open question 4); draft codes risk-appetite-not-set and risk-ranking-method-not-defined. |
| risk-assessment-and-treatment | mgmt:operation/risk-assessment-and-treatment/propose-risk-treatment | - | Open (contract open question 5); draft code risk-owner-not-identified. |
| risk-assessment-and-treatment | mgmt:operation/risk-assessment-and-treatment/record-agreed-treatment | - | Guarantee 6 is Proposed; open: how the owner's agreement arrives (contract open question 5). |
| risk-assessment-and-treatment | mgmt:operation/risk-assessment-and-treatment/record-treatment-progress | - | Open: how progress comes back from the owner (contract open question 5). |
| risk-assessment-and-treatment | mgmt:operation/risk-assessment-and-treatment/read-risk-assessment | - | Open (which owners may read which risks); draft code risk-input-to-delegated-limits. |
| risk-insight-sharing | mgmt:operation/risk-insight-sharing/issue-risk-insight | - | Precondition 2 and the input row The limits of sharing are Proposed; open (contract open questions 2, 4 and 6); four draft codes. |
| risk-insight-sharing | mgmt:operation/risk-insight-sharing/read-risk-insight | - | Open, and the output row Risk insight is Proposed in part: the receiving role (contract open questions 1 and 4). |
| risk-insight-sharing | mgmt:operation/risk-insight-sharing/list-insight-awaiting-review | - | Open (contract open question 6); draft code risk-insight-review-not-defined. |
| sanctions-and-export-screening | mgmt:operation/sanctions-and-export-screening/record-party-screening | - | Open (contract open questions 1 and 5); the input row The party to be screened is Proposed in part; four draft codes. |
| sanctions-and-export-screening | mgmt:operation/sanctions-and-export-screening/record-match-decision | - | Open (contract open questions 2 and 3); draft code action-after-screening-match. |
| sanctions-and-export-screening | mgmt:operation/sanctions-and-export-screening/read-screening-result | - | Open (contract open question 6); the input row The party to be screened is Proposed in part (which facts). |
| sanctions-and-export-screening | mgmt:event/sanctions-and-export-screening/screening-result | emits | The contract row is Proposed in part: where the result is held and for how long. |
| supplier-claim-pursuit | mgmt:operation/supplier-claim-pursuit/record-pursuit-decision | - | Open: the limits' dollar figures are still to be set (fourth open register, P-01) and contract open question 3; three draft codes. |
| supplier-claim-pursuit | mgmt:operation/supplier-claim-pursuit/hand-over-pursuit-direction | - | Open (contract open question 2); draft codes counsel-need-for-claim-pursuit and jurisdictions-not-listed. |
| supplier-claim-pursuit | mgmt:operation/supplier-claim-pursuit/record-counsel-report | - | Open (counsel does not deliver); draft code outside-counsel-not-delivering. |
| supplier-claim-pursuit | mgmt:operation/supplier-claim-pursuit/read-pursuit | - | Open: who may read a pursuit record and how privilege is kept (contract open question 7). |
| trade-compliance-programme | mgmt:operation/trade-compliance-programme/hand-over-counsel-question | - | Precondition 1, guarantee 2 and its input and output rows are Proposed; draft code trade-counsel-identification-not-delivered. |
| trade-compliance-programme | mgmt:operation/trade-compliance-programme/record-referred-trade-matter | - | Open: no scenario covers the step (contract guarantee 7, fifth open register, mgmt5-016). |
| trade-compliance-programme | mgmt:operation/trade-compliance-programme/record-counsel-identification | - | Precondition 1, guarantee 2 and the input row Counsel's identification are Proposed; draft code trade-counsel-identification-not-delivered. |
| trade-compliance-programme | mgmt:operation/trade-compliance-programme/publish-programme-version | - | Precondition 2 (part) and guarantees 2 and 3 are Proposed; open (contract open questions 1 and 3); three draft codes. |
| trade-compliance-programme | mgmt:operation/trade-compliance-programme/read-programme | - | Guarantee 3 is Proposed; draft code trade-programme-not-published. |
