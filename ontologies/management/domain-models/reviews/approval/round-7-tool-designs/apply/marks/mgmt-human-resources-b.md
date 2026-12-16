# Round 7 marks: mgmt-human-resources-b

Files: 20. Operations: 85 (proposed 78). Events: 34 (proposed 4).

| File | Id | Direction | Note |
|---|---|---|---|
| leave-administration | mgmt:operation/leave-administration/record-leave | - | Three draft undecided codes; the Outputs row on what leave means for pay and benefits is proposed, and timing agreement is open. |
| leave-administration | mgmt:operation/leave-administration/check-leave-entitlement | - | Guarantee 2 is proposed in part; two draft codes; no leave rules or leave benefits are published. |
| leave-administration | mgmt:operation/leave-administration/read-leave-record | - | Draft code mgmt.not-found.leave-record-not-found on a proposed error row. |
| leave-administration | mgmt:operation/leave-administration/hand-over-leave-balance-at-separation | - | Two draft codes; whether unused leave is paid, carried or lost is open (contract open question 1). |
| leave-administration | mgmt:operation/leave-administration/record-long-absence | - | The Inputs row on a long absence is proposed; two draft codes; what makes an absence long is open. |
| new-hire-intake | mgmt:operation/new-hire-intake/record-selected-hire | - | Inputs row The selected hire is proposed in part; two draft undecided codes. |
| new-hire-intake | mgmt:operation/new-hire-intake/propose-hire-decision | - | Four draft codes on proposed error rows; whether a selection outside the procedures counts as a condition is open. |
| new-hire-intake | mgmt:operation/new-hire-intake/approve-hire | - | Outputs row on the hire approval is proposed in part; draft code mgmt.undecided.conditions-not-defined. |
| new-hire-intake | mgmt:operation/new-hire-intake/decline-hire | - | Outputs row and the error row for published-condition-not-met are proposed in part: what the team is told and what follows for the vacancy are open. |
| new-hire-intake | mgmt:operation/new-hire-intake/hand-over-employee | - | When a person counts as employed is open (contract open question 3). |
| new-hire-intake | mgmt:operation/new-hire-intake/hand-over-joiner-signal | - | What the joiner signal carries is not recorded, and no context-map row carries it. |
| new-hire-intake | pt:event/member-selection-and-hiring/selected-hire-handed-over | consumes | The contract between domains carries the selected hire only in a proposed row. |
| offboarding | mgmt:operation/offboarding/record-departure | - | The Inputs row That the person has died is proposed: from whom a death reaches offboarding is open. |
| offboarding | mgmt:operation/offboarding/hand-over-ending-of-pay-and-benefits | - | Draft code mgmt.undecided.separation-obligations-by-work-location; the date of final pay is open. |
| offboarding | mgmt:operation/offboarding/request-leaver-recovery | - | Draft code mgmt.undecided.leaver-signal-not-defined; when the leaver signal is given is open (contract open question 2). |
| offboarding | mgmt:operation/offboarding/propose-close-out | - | Guarantee 1 is proposed; draft code mgmt.undecided.close-out-with-items-outstanding. |
| offboarding | mgmt:operation/offboarding/approve-close-out | - | Guarantee 1 is proposed; two draft codes; contract open questions 4 and 5 are open. |
| offboarding | mgmt:operation/offboarding/decline-close-out | - | Guarantee 1 is proposed; draft code mgmt.declined.close-out-not-approved. |
| offboarding | tech:event/membership-change-handling/team-members-resignation | consumes | The Technical Team's side holds it proposed: the contract names no event id and what the resignation holds is open. |
| offboarding | mgmt:event/workplace-asset-register/overdue-device-decision-requested | consumes | The contract between domains marks the event id a Proposal (fifth open register, stage 2). |
| offer-of-employment | mgmt:operation/offer-of-employment/propose-offer | - | Inputs row on the published conditions is proposed in part; draft code mgmt.undecided.conditions-not-defined. |
| offer-of-employment | mgmt:operation/offer-of-employment/approve-offer | - | The Inputs row on approval to make the offer is proposed; draft code mgmt.undecided.offer-authority-not-named. |
| offer-of-employment | mgmt:operation/offer-of-employment/record-offer-answer | - | Two draft undecided codes; what the team is told of the answer is open (contract open question 5). |
| outplacement-support | mgmt:operation/outplacement-support/propose-outplacement-arrangement | - | Scope of the arrangement is proposed; draft code mgmt.undecided.outplacement-eligibility-and-scope. |
| outplacement-support | mgmt:operation/outplacement-support/approve-outplacement-arrangement | - | Guarantee 1 is proposed; one draft undecided code. |
| outplacement-support | mgmt:operation/outplacement-support/decline-outplacement-arrangement | - | Guarantee 1 is proposed; draft code mgmt.declined.outplacement-arrangement-not-approved. |
| outplacement-support | mgmt:operation/outplacement-support/hand-over-departing-employee-to-provider | - | Guarantees 1 and 5 are proposed; three draft codes; which facts may go to the provider is open. |
| outplacement-support | mgmt:operation/outplacement-support/record-provider-outcome | - | The Outputs row on what comes back from the provider is proposed; one draft code. |
| pay-and-reward-decisions | mgmt:operation/pay-and-reward-decisions/check-pay-within-published-rates | - | Draft code mgmt.undecided.high-wage-area-adjustment; the first Inputs row is proposed in part. |
| pay-and-reward-decisions | mgmt:operation/pay-and-reward-decisions/record-pay-and-reward-decision | - | Guarantee 4 is proposed in part; three draft undecided codes; what reward covers is open. |
| payroll-processing | mgmt:operation/payroll-processing/record-employee-on-payroll | - | The Inputs row on how the employee is to be paid is proposed; two draft codes. |
| payroll-processing | mgmt:operation/payroll-processing/check-payroll-set-up | - | Who receives the fact that the employee is on payroll is proposed; draft code mgmt.not-ready.payroll-set-up-facts-missing. |
| payroll-tax-withholding | mgmt:operation/payroll-tax-withholding/record-withholding-set-up | - | The Inputs row on the facts the employee supplies is proposed; draft code mgmt.undecided.withholding-facts-not-given. |
| payroll-tax-withholding | mgmt:operation/payroll-tax-withholding/record-payroll-tax-registration | - | The Outputs row is proposed in part; which states apply and what each requires is not in the RAG. |
| payroll-tax-withholding | mgmt:operation/payroll-tax-withholding/record-new-hire-report | - | Content, timing and party of the state new-hire report are proposed in the Outputs row. |
| payroll-tax-withholding | mgmt:operation/payroll-tax-withholding/check-withholding-set-up | - | It cites mgmt.not-ready.payroll-rules-not-published-for-work-location on an error row the contract marks proposed. |
| people-strategy | mgmt:operation/people-strategy/record-strategy-draft | - | Two Inputs rows are proposed; draft code mgmt.undecided.people-strategy-content-not-defined. |
| people-strategy | mgmt:operation/people-strategy/propose-strategy-for-agreement | - | The Outputs row on the drafted strategy is proposed in part; draft code mgmt.not-found.people-strategy-not-set. |
| people-strategy | mgmt:operation/people-strategy/record-agreed-strategy | - | The Outputs row on the agreed strategy is proposed in part; it cites mgmt.declined.consensus-not-reached on a proposed error row. |
| people-strategy | mgmt:operation/people-strategy/read-agreed-strategy | - | Draft code mgmt.not-found.people-strategy-not-set on a proposed error row. |
| pre-employment-background-check | mgmt:operation/pre-employment-background-check/hand-over-check-request | - | Two Inputs rows are proposed; two draft codes; the person's part in the check is open. |
| pre-employment-background-check | mgmt:operation/pre-employment-background-check/record-provider-findings | - | Draft code mgmt.provider-unavailable.background-check-not-delivered on a proposed error row. |
| pre-employment-background-check | mgmt:operation/pre-employment-background-check/propose-check-outcome | - | Draft code mgmt.undecided.background-check-consent-or-dispute. |
| pre-employment-background-check | mgmt:operation/pre-employment-background-check/approve-check-outcome | - | Draft code mgmt.undecided.background-check-consent-or-dispute; what the team is told on a decline is open (contract open question 3). |
| retention-risk-review | mgmt:operation/retention-risk-review/propose-retention-risk-review | - | Precondition 2 and guarantee 2 are proposed; one draft code. |
| retention-risk-review | mgmt:operation/retention-risk-review/approve-retention-risk-review | - | Preconditions 2 and 3 and guarantee 2 are proposed; one draft code. |
| retention-risk-review | mgmt:operation/retention-risk-review/decline-retention-risk-review | - | Guarantee 2 is proposed; two draft codes. |
| retention-risk-review | mgmt:operation/retention-risk-review/read-retention-risk-review | - | Guarantee 2 is proposed; three draft codes; who may read a review is open. |
| role-and-pay-frameworks | mgmt:operation/role-and-pay-frameworks/read-published-role | - | Draft code mgmt.undecided.high-wage-area-adjustment; the error row for role-not-published is proposed. |
| role-and-pay-frameworks | mgmt:operation/role-and-pay-frameworks/propose-framework-revision | - | Precondition 2 (no headquarters named outside the US) and the pay data sources of the pay benchmark are open. |
| role-competency-definition | mgmt:operation/role-competency-definition/read-role-competencies | - | Guarantee 1 is proposed in part; draft code mgmt.not-ready.role-competencies-not-approved. |
| role-competency-definition | mgmt:operation/role-competency-definition/check-need-against-published-roles | - | Guarantee 5 is proposed; draft code mgmt.undecided.new-role-request. |
| role-competency-definition | mgmt:operation/role-competency-definition/propose-role-competencies | - | Draft code mgmt.undecided.new-role-request on a proposed error row. |
| role-competency-definition | mgmt:operation/role-competency-definition/approve-role-competencies | - | Guarantee 1 is proposed in part; one draft code; contract open question 5 on who approves is open. |
| technical-team-placement | mgmt:operation/technical-team-placement/propose-placement-options | - | Guarantee 3 is proposed; draft code mgmt.undecided.developing-employee-proposal-and-consent. |
| technical-team-placement | mgmt:operation/technical-team-placement/record-placement | - | Guarantee 3 is proposed; two draft undecided codes. |
| technical-team-placement | mgmt:operation/technical-team-placement/record-placement-decline | - | Guarantee 3 is proposed; the error row for placement-not-decided is proposed. |
| technical-team-placement | mgmt:operation/technical-team-placement/hand-over-placed-person | - | Guarantee 3 is proposed; draft code mgmt.withdrawn.placement-withdrawn. |
| technical-team-placement | mgmt:operation/technical-team-placement/read-placement | - | Guarantee 3 is proposed; draft code mgmt.not-found.no-placement-recorded. |
| technical-team-placement | tech:event/placed-person-admission/placement-declined | consumes | The contract between domains marks the event id a Proposal (tech5-018). |
| termination-decision | mgmt:operation/termination-decision/record-termination-case | - | Draft code mgmt.undecided.termination-grounds-and-process; what a case holds is open (contract open question 1). |
| termination-decision | mgmt:operation/termination-decision/record-termination-decision | - | Proposed only through the draft code mgmt.undecided.termination-grounds-and-process; who decides is settled (Human Resources 1). |
| termination-decision | mgmt:operation/termination-decision/read-termination-decision | - | Draft code mgmt.not-found.termination-decision-not-made on a proposed error row. |
| termination-execution | mgmt:operation/termination-execution/propose-termination-documents | - | Two Inputs rows and the Outputs row on the documents are proposed; two draft undecided codes. |
| termination-execution | mgmt:operation/termination-execution/record-employee-told | - | Guarantee 2 is proposed in part; draft code mgmt.undecided.access-revocation-before-telling. |
| termination-execution | mgmt:operation/termination-execution/hand-over-to-offboarding | - | Guarantee 2 is proposed in part: the order rests on candidate journeys (contract open question 2). |
| time-recording | mgmt:operation/time-recording/record-time-worked | - | The Inputs row Time worked is proposed; two draft undecided codes. |
| time-recording | mgmt:operation/time-recording/check-time-record-against-rules | - | Guarantee 2 is proposed in part; two draft codes; no wage and hour rules are published. |
| time-recording | mgmt:operation/time-recording/hand-over-time-worked-for-pay-period | - | Two draft codes; the pay period is not defined. |
| time-recording | mgmt:operation/time-recording/read-time-record | - | Draft code mgmt.not-found.time-record-not-found on a proposed error row. |
| well-being-programmes | mgmt:operation/well-being-programmes/record-programme | - | Guarantee 1 and the Inputs and Outputs rows on the programme are proposed. |
| well-being-programmes | mgmt:operation/well-being-programmes/read-programme | - | Precondition 3 and guarantee 1 are proposed; one draft code. |
| well-being-programmes | mgmt:operation/well-being-programmes/record-support-made-available | - | Two draft undecided codes; how long support lasts and what it holds are open. |
| well-being-programmes | mgmt:operation/well-being-programmes/read-take-up-in-aggregate | - | Precondition 3 is proposed; two draft codes; the aggregation level for take-up is not decided. |
| workforce-planning | mgmt:operation/workforce-planning/read-workforce-plan | - | The Outputs row on the plan to be read is proposed; draft code mgmt.not-found.workforce-plan-not-made. |
| workforce-planning | mgmt:operation/workforce-planning/propose-workforce-plan | - | Two Inputs rows are proposed; draft code mgmt.undecided.staffing-intentions-collection. |
| workforce-planning | mgmt:operation/workforce-planning/hand-over-plan-changes | - | It cites mgmt.declined.consensus-not-reached on a proposed error row; contract open question 6 is open. |
| workplace-health-and-safety | mgmt:operation/workplace-health-and-safety/record-health-and-safety-report | - | Two draft undecided codes; where reports are kept is open. |
| workplace-health-and-safety | mgmt:operation/workplace-health-and-safety/record-follow-up | - | Guarantee 2 is proposed in part; four draft codes. |
| workplace-health-and-safety | mgmt:operation/workplace-health-and-safety/hand-over-incident-facts | - | Proposed only through the draft code mgmt.not-found.health-and-safety-report-not-recorded; that the facts identify nobody is settled (Risk & Compliance 7). |
| workplace-health-and-safety | mgmt:operation/workplace-health-and-safety/read-health-and-safety-record | - | Draft code mgmt.not-found.health-and-safety-report-not-recorded on a proposed error row. |
| workplace-health-and-safety | mgmt:operation/workplace-health-and-safety/read-trends-in-aggregate | - | Two draft codes, one of them mgmt.undecided.health-and-safety-aggregation-level. |
