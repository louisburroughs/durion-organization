# Round 7 marks: mgmt-human-resources-a

Files: 20. Operations: 82 (proposed 79). Events: 10 (proposed 4).

| File | Id | Direction | Note |
|---|---|---|---|
| advancement-outcome-intake | mgmt:operation/advancement-outcome-intake/record-outcome | - | The input "The team the employee has moved to" is a proposed row and the source of the member's agreement is open. |
| advancement-outcome-intake | mgmt:operation/advancement-outcome-intake/hand-over-outcome | - | Whether the outcome also passes to Employment & separation is open. |
| advancement-outcome-intake | mgmt:operation/advancement-outcome-intake/read-outcome | - | The output "The outcome, for placement and workforce planning" is a proposed row of the contract. |
| advancement-outcome-intake | mgmt:operation/advancement-outcome-intake/withdraw-move | - | No error code covers a withdrawn move and withdrawals from other teams have no context-map row. |
| advancement-outcome-intake | tech:event/advancement-and-transfer-reporting/advancement-or-transfer-outcome-reported | consumes | The contract between domains carries the fact in a row whose "when it is available" cell and role-after-the-move part are proposed. |
| aggregate-people-risk-reporting | mgmt:operation/aggregate-people-risk-reporting/propose-people-risk-report | - | Guarantee 2 and the engagement-signals input are proposed and two cited codes are draft. |
| aggregate-people-risk-reporting | mgmt:operation/aggregate-people-risk-reporting/approve-people-risk-report | - | Precondition 3 and guarantee 2 are proposed and the code mgmt.not-found.people-risk-report-not-found is draft. |
| aggregate-people-risk-reporting | mgmt:operation/aggregate-people-risk-reporting/decline-people-risk-report | - | Guarantee 2 and the output row are proposed, both codes are draft and the grounds are open. |
| aggregate-people-risk-reporting | mgmt:operation/aggregate-people-risk-reporting/read-people-risk-report | - | Guarantee 2 is proposed and two cited codes are draft. |
| aggregate-people-risk-reporting | mgmt:event/aggregate-people-risk-reporting/aggregate-people-risk-reported | emits | The contract between domains carries the fact in a row proposed in part (which signals it must contain and how often). |
| benefits-administration | mgmt:operation/benefits-administration/list-plans-on-offer | - | The code mgmt.not-ready.no-benefit-plan-on-offer is draft on a proposed row and whether plans differ by work location is open. |
| benefits-administration | mgmt:operation/benefits-administration/request-provider-enrolment | - | Two cited codes are draft, the row for a withdrawn person is proposed and eligibility and the time to choose are open. |
| benefits-administration | mgmt:operation/benefits-administration/record-enrolment-confirmation | - | The provider's confirmation input and the enrolled output are proposed rows and the code for an unconfirmed enrolment is draft. |
| benefits-programme-design | mgmt:operation/benefits-programme-design/hand-over-design-brief | - | The brief's input and output rows are proposed and all three cited codes are draft. |
| benefits-programme-design | mgmt:operation/benefits-programme-design/record-adviser-options | - | Precondition 1 and the adviser-options input row are proposed and the cited code is draft. |
| benefits-programme-design | mgmt:operation/benefits-programme-design/propose-benefits-programme | - | Precondition 1 and guarantees 1 and 2 are proposed and three cited codes are draft. |
| benefits-programme-design | mgmt:operation/benefits-programme-design/approve-benefits-programme | - | Preconditions 1 and 2 and guarantees 1 and 2 are proposed and three cited codes are draft. |
| benefits-programme-design | mgmt:operation/benefits-programme-design/read-plans-on-offer | - | Precondition 2 and guarantee 2 are proposed and the code mgmt.not-ready.no-benefit-plan-on-offer is draft. |
| bonus-payout | mgmt:operation/bonus-payout/record-bonus-allocations | - | The source of the bonus portion is open and the row for mgmt.not-ready.bonus-allocation-facts-missing is proposed. |
| bonus-payout | mgmt:operation/bonus-payout/issue-bonuses-for-payment | - | The withholding input is a proposed row and the pay cycle and the approval before money moves are open. |
| bonus-payout | mgmt:operation/bonus-payout/check-bonus-payout | - | The output "That the team's bonuses have been paid" is a proposed row and who receives it is open. |
| bonus-payout | pt:event/bonus-structure-design/bonus-allocations-agreed | consumes | The fact names the period, which the contract between domains carries only in the proposed part of its row. |
| collective-separation-measures | mgmt:operation/collective-separation-measures/record-measure-plan | - | The plan output is a proposed row and two cited codes are draft. |
| collective-separation-measures | mgmt:operation/collective-separation-measures/record-people-affected | - | Two cited codes are draft and the criteria for who is affected are open. |
| collective-separation-measures | mgmt:operation/collective-separation-measures/check-notice-and-consultation-obligations | - | Two cited codes are draft and no context-map row carries the obligations from Compliance. |
| collective-separation-measures | mgmt:operation/collective-separation-measures/record-notices-and-consultation-done | - | Two cited codes are draft and the parties to consultation and the report back to Compliance are open. |
| collective-separation-measures | mgmt:operation/collective-separation-measures/hand-over-people-affected | - | Whether the measure covers people who leave by agreement or by transfer to a buyer is open. |
| complainant-protection-and-support | mgmt:operation/complainant-protection-and-support/record-protection-taken-up | - | Guarantee 1 and the record output row are proposed and three cited codes are draft. |
| complainant-protection-and-support | mgmt:operation/complainant-protection-and-support/record-follow-up-after-outcome | - | Guarantee 1 and the record output row are proposed and two cited codes are draft. |
| complainant-protection-and-support | mgmt:operation/complainant-protection-and-support/record-protection-ended | - | Guarantee 1 is proposed, when protection ends is not recorded and two cited codes are draft. |
| complainant-protection-and-support | mgmt:operation/complainant-protection-and-support/read-protection-record | - | Guarantee 1 and the record output row are proposed and the code mgmt.not-found.protection-record-not-found is draft. |
| complaint-intake | mgmt:operation/complaint-intake/check-complaint-route | - | The code mgmt.undecided.complaint-or-peer-disagreement is draft and who says a matter is a peer disagreement is open. |
| complaint-intake | mgmt:operation/complaint-intake/record-complaint | - | Part of guarantee 1 is proposed and two cited codes are draft. |
| complaint-intake | mgmt:operation/complaint-intake/hand-over-complaint | - | The code mgmt.undecided.complaint-withdrawn is draft. |
| complaint-intake | mgmt:operation/complaint-intake/hand-over-complainant | - | The code mgmt.undecided.complaint-withdrawn is draft. |
| complaint-intake | mgmt:operation/complaint-intake/read-complaint | - | The code mgmt.not-found.complaint-not-recorded is draft on a proposed row. |
| complaint-investigation | mgmt:operation/complaint-investigation/record-investigation-opened | - | The code mgmt.undecided.investigation-of-own-work is draft. |
| complaint-investigation | mgmt:operation/complaint-investigation/record-findings | - | Part of guarantee 2 and the employment-rules input row are proposed and four cited codes are draft. |
| complaint-investigation | mgmt:operation/complaint-investigation/hand-over-findings-to-executives | - | Both cited codes are draft and no context-map row carries the findings to the C-level executives. |
| complaint-investigation | mgmt:operation/complaint-investigation/read-findings | - | The code mgmt.not-found.investigation-findings-not-recorded is draft on a proposed row. |
| conditions-of-employment-publication | mgmt:operation/conditions-of-employment-publication/list-published-conditions | - | Guarantee 4 is proposed, the code mgmt.undecided.conditions-not-defined is draft and the list itself is open. |
| conditions-of-employment-publication | mgmt:operation/conditions-of-employment-publication/propose-condition | - | Guarantee 4 is proposed and two cited codes are draft. |
| conditions-of-employment-publication | mgmt:operation/conditions-of-employment-publication/approve-condition | - | Precondition 3 (which role approves) and guarantee 4 are proposed and two cited codes are draft. |
| corrective-outcome-decisions | mgmt:operation/corrective-outcome-decisions/record-corrective-outcome | - | Part of guarantee 1 is proposed, two cited codes are draft and no row carries the executives' or the board's decision. |
| corrective-outcome-decisions | mgmt:operation/corrective-outcome-decisions/hand-over-pay-correction | - | The code mgmt.undecided.pay-correction-content-and-timing is draft. |
| corrective-outcome-decisions | mgmt:operation/corrective-outcome-decisions/hand-over-case-for-termination-decision | - | Whether the referral is the termination decision's findings input is not stated (contract open question 6). |
| corrective-outcome-decisions | mgmt:operation/corrective-outcome-decisions/read-corrective-outcome | - | It cites guarantee 1, which is proposed in part ("never by an AI agent", resting on the mode). |
| employee-hr-enquiries | mgmt:operation/employee-hr-enquiries/record-enquiry | - | The enquiry record output is a proposed row and the cited undecided code is draft. |
| employee-hr-enquiries | mgmt:operation/employee-hr-enquiries/issue-answer | - | The input "The limits the AI agent answers within" is a proposed row and four cited codes are draft. |
| employee-hr-enquiries | mgmt:operation/employee-hr-enquiries/hand-over-enquiry | - | Part of guarantee 2 is proposed and four cited codes are draft. |
| employee-hr-enquiries | mgmt:operation/employee-hr-enquiries/hand-over-complaint | - | The code mgmt.not-found.enquiry-not-recorded is draft. |
| employee-hr-enquiries | mgmt:operation/employee-hr-enquiries/read-enquiry | - | The enquiry record output is a proposed row and the code mgmt.not-found.enquiry-not-recorded is draft. |
| employee-record-keeping | mgmt:operation/employee-record-keeping/record-new-employee | - | The role, team and agreement inputs are proposed rows and who supplies the work location is open. |
| employee-record-keeping | mgmt:operation/employee-record-keeping/read-employee-record | - | Who may see the record and under which privacy and retention rules is open and its error row is proposed. |
| employment-agreements | mgmt:operation/employment-agreements/propose-employment-agreement | - | Which terms the agreement carries beyond role and base pay is open (contract open question 3). |
| employment-agreements | mgmt:operation/employment-agreements/propose-agreement-update | - | The source of a change is open and the contract defines no error for an update. |
| employment-agreements | mgmt:operation/employment-agreements/approve-employment-agreement | - | Who signs for the corporation is a proposed row and the code mgmt.undecided.signing-authority-not-named is draft. |
| employment-agreements | mgmt:operation/employment-agreements/record-agreement-acceptance | - | The code mgmt.undecided.signing-authority-not-named is draft. |
| employment-agreements | mgmt:operation/employment-agreements/record-withdrawn-hire-closure | - | Retention for a person who withdrew is evidenced at US federal level only (evidence still needed, E-02). |
| employment-eligibility-verification | mgmt:operation/employment-eligibility-verification/request-eligibility-verification | - | The source of the jurisdiction where the person will work is open. |
| employment-eligibility-verification | mgmt:operation/employment-eligibility-verification/record-verification-outcome | - | The evidence input is a proposed row and the law is evidenced at US and Canadian federal level only. |
| engagement-measurement | mgmt:operation/engagement-measurement/request-engagement-signals | - | Precondition 1 and guarantee 5 are proposed and two cited codes are draft. |
| engagement-measurement | mgmt:operation/engagement-measurement/record-engagement-signals | - | Precondition 1, guarantees 2 and 5 and two input rows are proposed and four cited codes are draft. |
| engagement-measurement | mgmt:operation/engagement-measurement/hand-over-engagement-signals | - | Two cited codes are draft and levels of aggregation other than the under-5 rule are open. |
| engagement-measurement | mgmt:operation/engagement-measurement/read-engagement-signals | - | Two cited codes are draft and levels of aggregation other than the under-5 rule are open. |
| exit-feedback-collection | mgmt:operation/exit-feedback-collection/request-exit-feedback | - | Two cited codes are draft and the limits the AI agent works within are open. |
| exit-feedback-collection | mgmt:operation/exit-feedback-collection/record-exit-feedback | - | Two cited codes are draft and what may be kept and for how long is open. |
| exit-feedback-collection | mgmt:operation/exit-feedback-collection/hand-over-conversation | - | Guarantee 3 and the input row are proposed and which role is the person available is a parked role question. |
| exit-feedback-collection | mgmt:operation/exit-feedback-collection/hand-over-aggregate-signal | - | The code mgmt.not-found.exit-feedback-not-recorded is draft and other levels of aggregation are open. |
| exit-feedback-collection | mgmt:operation/exit-feedback-collection/read-exit-feedback | - | The code mgmt.not-found.exit-feedback-not-recorded is draft and what retention work takes from the feedback is open. |
| governance-report-handling | mgmt:operation/governance-report-handling/record-report-received | - | Guarantee 7 is proposed (it rests on the mode) and the code for handling by an AI agent is draft. |
| governance-report-handling | mgmt:operation/governance-report-handling/check-report-route | - | The code mgmt.not-ready.governance-report-not-received is draft. |
| governance-report-handling | mgmt:operation/governance-report-handling/hand-over-report-for-investigation | - | Guarantee 7 is proposed and two cited codes are draft. |
| governance-report-handling | mgmt:operation/governance-report-handling/hand-over-report-to-board | - | Guarantee 7 and the output row are proposed, three cited codes are draft and the route to the board of directors is not decided. |
| governance-report-handling | mgmt:operation/governance-report-handling/hand-over-findings-to-decider | - | Guarantee 7 and the output row are proposed, four cited codes are draft and the route and the decider are open. |
| hiring-procedures | mgmt:operation/hiring-procedures/read-hiring-procedures | - | The output for training and screening criteria is a proposed row and the code mgmt.undecided.hiring-procedures-not-defined is draft. |
| hiring-procedures | mgmt:operation/hiring-procedures/propose-procedures-revision | - | Precondition 3 and the lesson-or-request input row are proposed and the cited code is draft. |
| hiring-procedures | mgmt:operation/hiring-procedures/approve-procedures-revision | - | Precondition 3 (which role approves) and an output row are proposed and the cited code is draft. |
| hiring-procedures | mgmt:event/hiring-procedures/hiring-procedures-published | emits | The contract between domains carries the hiring procedures only in a proposed row. |
| hr-payroll-system-configuration | mgmt:operation/hr-payroll-system-configuration/check-loaded-rates | - | The output is a proposed row and the code mgmt.undecided.published-rate-form is draft. |
| hr-payroll-system-configuration | mgmt:operation/hr-payroll-system-configuration/propose-rate-load | - | Guarantee 2 is proposed and three cited codes are draft. |
| hr-payroll-system-configuration | mgmt:operation/hr-payroll-system-configuration/approve-rate-load | - | Guarantee 2 is proposed, two cited codes are draft and who may approve is open. |
| hr-payroll-system-configuration | mgmt:operation/hr-payroll-system-configuration/decline-rate-load | - | Guarantee 2 is proposed and the code mgmt.declined.configuration-change-not-accepted is draft. |
