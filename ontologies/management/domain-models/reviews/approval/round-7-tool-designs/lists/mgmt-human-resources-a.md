# Round 7 review list: mgmt-human-resources-a

20 tool designs of your own (82 operations); 43 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/advancement-outcome-intake

File: `ontologies/management/tools/operations/advancement-outcome-intake.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/advancement-outcome-intake.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| advancement-outcome-intake/record-outcome | command | yes | - | - |
| advancement-outcome-intake/hand-over-outcome | command | yes | - | - |
| advancement-outcome-intake/read-outcome | query | yes | - | - |
| advancement-outcome-intake/withdraw-move | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/advancement-and-transfer-reporting/advancement-or-transfer-outcome-reported | consumes | An advancement or transfer outcome | tech:catalog/contract/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes | tech:subdomain/advancement-transfer-pathways | - |

### mgmt:tools/operations/aggregate-people-risk-reporting

File: `ontologies/management/tools/operations/aggregate-people-risk-reporting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/aggregate-people-risk-reporting.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| aggregate-people-risk-reporting/propose-people-risk-report | command | yes | G2 proposed | `mgmt.not-ready.people-risk-signals-not-available` draft; `mgmt.undecided.people-risk-report-content-and-timing` draft |
| aggregate-people-risk-reporting/approve-people-risk-report | command | yes | P3 proposed; G2 proposed | `mgmt.not-found.people-risk-report-not-found` draft |
| aggregate-people-risk-reporting/decline-people-risk-report | command | yes | G2 proposed | `mgmt.declined.people-risk-report-not-approved` draft; `mgmt.not-found.people-risk-report-not-found` draft |
| aggregate-people-risk-reporting/read-people-risk-report | query | yes | G2 proposed | `mgmt.not-found.people-risk-report-not-found` draft; `mgmt.not-ready.people-risk-report-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/aggregate-people-risk-reporting/aggregate-people-risk-reported | emits | The approved people-risk report | mgmt:catalog/contract/organizational-well-being-to-enterprise-risk-aggregate-people-risk | mgmt:subdomain/enterprise-risk | - |

### mgmt:tools/operations/benefits-administration

File: `ontologies/management/tools/operations/benefits-administration.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/benefits-administration.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| benefits-administration/list-plans-on-offer | query | yes | - | `mgmt.not-ready.no-benefit-plan-on-offer` draft |
| benefits-administration/request-provider-enrolment | command | yes | - | `mgmt.not-ready.no-benefit-plan-on-offer` draft; `mgmt.undecided.benefits-eligibility-and-enrolment-period` draft |
| benefits-administration/record-enrolment-confirmation | command | yes | - | `mgmt.provider-unavailable.benefits-enrolment-not-confirmed` draft |

### mgmt:tools/operations/benefits-programme-design

File: `ontologies/management/tools/operations/benefits-programme-design.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/benefits-programme-design.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| benefits-programme-design/hand-over-design-brief | command | yes | - | `mgmt.undecided.benefits-adviser-not-defined` draft; `mgmt.undecided.benefits-obligations-by-work-location` draft; `mgmt.provider-unavailable.benefits-options-not-delivered` draft |
| benefits-programme-design/record-adviser-options | command | no | P1 proposed | `mgmt.provider-unavailable.benefits-options-not-delivered` draft |
| benefits-programme-design/propose-benefits-programme | command | yes | P1 proposed; G1 proposed; G2 proposed | `mgmt.provider-unavailable.benefits-options-not-delivered` draft; `mgmt.undecided.benefits-obligations-by-work-location` draft; `mgmt.undecided.benefits-programme-change-with-enrolments` draft |
| benefits-programme-design/approve-benefits-programme | command | yes | P1 proposed; P2 proposed; G1 proposed; G2 proposed | `mgmt.not-ready.benefits-programme-not-approved` draft; `mgmt.declined.benefits-programme-not-approved` draft; `mgmt.undecided.benefits-programme-change-with-enrolments` draft |
| benefits-programme-design/read-plans-on-offer | query | no | P2 proposed; G2 proposed | `mgmt.not-ready.no-benefit-plan-on-offer` draft |

### mgmt:tools/operations/bonus-payout

File: `ontologies/management/tools/operations/bonus-payout.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/bonus-payout.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| bonus-payout/record-bonus-allocations | command | yes | - | - |
| bonus-payout/issue-bonuses-for-payment | command | yes | - | - |
| bonus-payout/check-bonus-payout | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/bonus-structure-design/bonus-allocations-agreed | consumes | The bonus allocations, a correction, or nothing allocated: the bonus each member is to be paid, with the team and the period they are for | pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations | pt:subdomain/profit-participation-allocation | - |
| tech:event/profit-share-allocation/bonus-allocations-agreed | consumes | The Technical Team's allocation for a period, for payout: the person, the amount and the allocating team, with its stated basis | tech:catalog/contract/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations | tech:subdomain/team-budget-profit-share-allocation | - |

### mgmt:tools/operations/collective-separation-measures

File: `ontologies/management/tools/operations/collective-separation-measures.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/collective-separation-measures.md`. Mode ai-assisted, provider in-house, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| collective-separation-measures/record-measure-plan | command | yes | - | `mgmt.undecided.collective-measure-threshold` draft; `mgmt.undecided.redeployment-before-separation` draft |
| collective-separation-measures/record-people-affected | command | yes | - | `mgmt.undecided.affected-people-criteria` draft; `mgmt.undecided.redeployment-before-separation` draft |
| collective-separation-measures/check-notice-and-consultation-obligations | query | yes | - | `mgmt.not-ready.notice-obligations-not-published-for-work-location` draft; `mgmt.undecided.collective-measure-threshold` draft |
| collective-separation-measures/record-notices-and-consultation-done | command | yes | - | `mgmt.not-ready.notice-obligations-not-published-for-work-location` draft; `mgmt.undecided.consultation-and-notice-parties` draft |
| collective-separation-measures/hand-over-people-affected | command | yes | - | - |

### mgmt:tools/operations/complainant-protection-and-support

File: `ontologies/management/tools/operations/complainant-protection-and-support.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/complainant-protection-and-support.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| complainant-protection-and-support/record-protection-taken-up | command | yes | G1 proposed | `mgmt.undecided.complainant-handover-from-governance-not-agreed` draft; `mgmt.undecided.protection-measures-not-defined` draft; `mgmt.undecided.protection-provider-party-to-complaint` draft |
| complainant-protection-and-support/record-follow-up-after-outcome | command | yes | G1 proposed | `mgmt.not-found.protection-record-not-found` draft; `mgmt.undecided.protection-measures-not-defined` draft |
| complainant-protection-and-support/record-protection-ended | command | yes | G1 proposed | `mgmt.undecided.protection-end-not-defined` draft; `mgmt.not-found.protection-record-not-found` draft |
| complainant-protection-and-support/read-protection-record | query | no | G1 proposed | `mgmt.not-found.protection-record-not-found` draft |

### mgmt:tools/operations/complaint-intake

File: `ontologies/management/tools/operations/complaint-intake.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/complaint-intake.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| complaint-intake/check-complaint-route | query | yes | - | `mgmt.undecided.complaint-or-peer-disagreement` draft |
| complaint-intake/record-complaint | command | yes | G1 part proposed | `mgmt.not-permitted.complaint-received-by-ai-agent` draft; `mgmt.undecided.complaint-content` draft |
| complaint-intake/hand-over-complaint | command | yes | - | `mgmt.undecided.complaint-withdrawn` draft |
| complaint-intake/hand-over-complainant | command | no | - | `mgmt.undecided.complaint-withdrawn` draft |
| complaint-intake/read-complaint | query | no | - | `mgmt.not-found.complaint-not-recorded` draft |

### mgmt:tools/operations/complaint-investigation

File: `ontologies/management/tools/operations/complaint-investigation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/complaint-investigation.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| complaint-investigation/check-investigator-independence | query | yes | - | - |
| complaint-investigation/record-investigation-opened | command | no | - | `mgmt.undecided.investigation-of-own-work` draft |
| complaint-investigation/record-findings | command | yes | G2 part proposed | `mgmt.undecided.code-of-conduct-changed-during-investigation` draft; `mgmt.not-permitted.finding-made-by-ai-agent` draft; `mgmt.undecided.investigation-of-own-work` draft; `mgmt.undecided.investigation-notice-to-people-concerned` draft |
| complaint-investigation/hand-over-findings-to-executives | command | yes | - | `mgmt.not-found.investigation-findings-not-recorded` draft; `mgmt.undecided.findings-handover-to-executives-not-agreed` draft |
| complaint-investigation/read-findings | query | no | - | `mgmt.not-found.investigation-findings-not-recorded` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-investigations | consumes | The code of conduct in force | mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct | mgmt:subdomain/governance | - |
| mgmt:event/management-member-complaint-intake/complaint-about-a-management-team-member | consumes | A complaint about a Management Team member below C-level, for investigation | mgmt:catalog/contract/governance-to-employment-separation-complaints-about-management-team-members | mgmt:subdomain/governance | - |

### mgmt:tools/operations/conditions-of-employment-publication

File: `ontologies/management/tools/operations/conditions-of-employment-publication.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/conditions-of-employment-publication.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| conditions-of-employment-publication/list-published-conditions | query | yes | G4 proposed | `mgmt.undecided.conditions-not-defined` draft |
| conditions-of-employment-publication/propose-condition | command | yes | G4 proposed | `mgmt.undecided.condition-scope` draft; `mgmt.undecided.condition-changed-mid-hire` draft |
| conditions-of-employment-publication/approve-condition | command | yes | P3 proposed; G4 proposed | `mgmt.undecided.condition-scope` draft; `mgmt.undecided.condition-changed-mid-hire` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position | consumes | A condition insurers or the risk position require, with its source | mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/conditions-of-employment-publication/conditions-published | emits | The published conditions of employment, each with its source | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | pt:subdomain/membership-hiring | - |

### mgmt:tools/operations/corrective-outcome-decisions

File: `ontologies/management/tools/operations/corrective-outcome-decisions.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corrective-outcome-decisions.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corrective-outcome-decisions/record-corrective-outcome | command | yes | G1 part proposed | `mgmt.undecided.corrective-outcomes-not-defined` draft; `mgmt.undecided.outcome-notice-to-people-concerned` draft |
| corrective-outcome-decisions/hand-over-pay-correction | command | yes | - | `mgmt.undecided.pay-correction-content-and-timing` draft |
| corrective-outcome-decisions/hand-over-case-for-termination-decision | command | yes | - | - |
| corrective-outcome-decisions/read-corrective-outcome | query | no | G1 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/financial-fraud-investigation/employee-findings-handed-over | consumes | The findings of a fraud investigation that concern an employee | mgmt:catalog/contract/accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee | mgmt:subdomain/accounting-financial-reporting | - |

### mgmt:tools/operations/employee-hr-enquiries

File: `ontologies/management/tools/operations/employee-hr-enquiries.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/employee-hr-enquiries.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| employee-hr-enquiries/record-enquiry | command | yes | - | `mgmt.undecided.enquiry-not-from-the-employee-concerned` draft |
| employee-hr-enquiries/issue-answer | command | yes | - | `mgmt.not-found.no-record-or-published-rule-for-enquiry` draft; `mgmt.undecided.sensitive-or-disputed-enquiry-not-defined` draft; `mgmt.undecided.enquiry-answer-limits-not-set` draft; `mgmt.undecided.enquiry-not-from-the-employee-concerned` draft |
| employee-hr-enquiries/hand-over-enquiry | command | yes | G2 part proposed | `mgmt.not-found.enquiry-not-recorded` draft; `mgmt.undecided.sensitive-or-disputed-enquiry-not-defined` draft; `mgmt.undecided.long-absence-not-defined` draft; `mgmt.undecided.privacy-request-in-enquiry` draft |
| employee-hr-enquiries/hand-over-complaint | command | yes | - | `mgmt.not-found.enquiry-not-recorded` draft |
| employee-hr-enquiries/read-enquiry | query | no | - | `mgmt.not-found.enquiry-not-recorded` draft |

### mgmt:tools/operations/employee-record-keeping

File: `ontologies/management/tools/operations/employee-record-keeping.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/employee-record-keeping.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| employee-record-keeping/record-new-employee | command | yes | - | - |
| employee-record-keeping/read-employee-record | query | yes | - | - |
| employee-record-keeping/check-work-location | query | no | - | - |

### mgmt:tools/operations/employment-agreements

File: `ontologies/management/tools/operations/employment-agreements.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/employment-agreements.md`. Mode ai-led-human-approved, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| employment-agreements/propose-employment-agreement | command | yes | - | - |
| employment-agreements/propose-agreement-update | command | yes | - | - |
| employment-agreements/approve-employment-agreement | command | yes | - | `mgmt.undecided.signing-authority-not-named` draft |
| employment-agreements/record-agreement-acceptance | command | yes | - | `mgmt.undecided.signing-authority-not-named` draft |
| employment-agreements/record-withdrawn-hire-closure | command | yes | - | - |

### mgmt:tools/operations/employment-eligibility-verification

File: `ontologies/management/tools/operations/employment-eligibility-verification.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/employment-eligibility-verification.md`. Mode ai-assisted, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| employment-eligibility-verification/request-eligibility-verification | command | yes | - | - |
| employment-eligibility-verification/record-verification-outcome | command | yes | - | - |

### mgmt:tools/operations/engagement-measurement

File: `ontologies/management/tools/operations/engagement-measurement.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/engagement-measurement.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| engagement-measurement/request-engagement-signals | command | yes | P1 proposed; G5 proposed | `mgmt.undecided.engagement-measurement-method` draft; `mgmt.undecided.engagement-privacy-limits-not-set` draft |
| engagement-measurement/record-engagement-signals | command | yes | P1 proposed; G2 proposed; G5 proposed | `mgmt.undecided.engagement-measurement-method` draft; `mgmt.undecided.engagement-privacy-limits-not-set` draft; `mgmt.undecided.engagement-participation` draft; `mgmt.undecided.complaint-raised-in-engagement-signal` draft |
| engagement-measurement/hand-over-engagement-signals | command | yes | - | `mgmt.not-found.engagement-signals-not-gathered` draft; `mgmt.undecided.engagement-signals-to-a-team` draft |
| engagement-measurement/read-engagement-signals | query | yes | - | `mgmt.not-found.engagement-signals-not-gathered` draft; `mgmt.undecided.engagement-signals-to-a-team` draft |

### mgmt:tools/operations/exit-feedback-collection

File: `ontologies/management/tools/operations/exit-feedback-collection.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/exit-feedback-collection.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| exit-feedback-collection/request-exit-feedback | command | yes | - | `mgmt.undecided.exit-feedback-for-other-departures` draft; `mgmt.undecided.exit-feedback-limits-not-set` draft |
| exit-feedback-collection/record-exit-feedback | command | yes | - | `mgmt.undecided.exit-feedback-limits-not-set` draft; `mgmt.undecided.complaint-raised-in-exit-feedback` draft |
| exit-feedback-collection/hand-over-conversation | command | yes | G3 proposed | - |
| exit-feedback-collection/hand-over-aggregate-signal | command | yes | - | `mgmt.not-found.exit-feedback-not-recorded` draft |
| exit-feedback-collection/read-exit-feedback | query | yes | - | `mgmt.not-found.exit-feedback-not-recorded` draft |

### mgmt:tools/operations/governance-report-handling

File: `ontologies/management/tools/operations/governance-report-handling.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/governance-report-handling.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| governance-report-handling/record-report-received | command | no | G7 proposed | `mgmt.not-permitted.governance-report-handled-by-ai-agent` draft |
| governance-report-handling/check-report-route | query | yes | - | `mgmt.not-ready.governance-report-not-received` draft |
| governance-report-handling/hand-over-report-for-investigation | command | no | G7 proposed | `mgmt.not-ready.governance-report-not-received` draft; `mgmt.not-permitted.governance-report-handled-by-ai-agent` draft |
| governance-report-handling/hand-over-report-to-board | command | yes | G7 proposed | `mgmt.not-ready.governance-report-not-received` draft; `mgmt.undecided.governance-report-route-to-board` draft; `mgmt.not-permitted.governance-report-handled-by-ai-agent` draft |
| governance-report-handling/hand-over-findings-to-decider | command | yes | G7 proposed | `mgmt.not-found.investigation-findings-not-recorded` draft; `mgmt.undecided.findings-handover-to-executives-not-agreed` draft; `mgmt.undecided.governance-report-decider-not-defined` draft; `mgmt.undecided.investigation-notice-to-people-concerned` draft |

### mgmt:tools/operations/hiring-procedures

File: `ontologies/management/tools/operations/hiring-procedures.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/hiring-procedures.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| hiring-procedures/read-hiring-procedures | query | yes | - | `mgmt.undecided.hiring-procedures-not-defined` draft |
| hiring-procedures/propose-procedures-revision | command | yes | P3 proposed | `mgmt.undecided.hiring-procedures-not-defined` draft |
| hiring-procedures/approve-procedures-revision | command | yes | P3 proposed | `mgmt.undecided.hiring-procedures-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/hiring-procedures/hiring-procedures-published | emits | The published hiring procedures | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | pt:subdomain/membership-hiring | - |

### mgmt:tools/operations/hr-payroll-system-configuration

File: `ontologies/management/tools/operations/hr-payroll-system-configuration.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/hr-payroll-system-configuration.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| hr-payroll-system-configuration/check-loaded-rates | query | yes | - | `mgmt.undecided.published-rate-form` draft |
| hr-payroll-system-configuration/propose-rate-load | command | yes | G2 proposed | `mgmt.not-ready.platform-work-not-done` draft; `mgmt.undecided.published-rate-form` draft; `mgmt.undecided.high-wage-area-adjustment` draft |
| hr-payroll-system-configuration/record-configuration-change-test | command | no | - | - |
| hr-payroll-system-configuration/approve-rate-load | command | yes | G2 proposed | `mgmt.not-ready.configuration-change-not-approved` draft; `mgmt.not-ready.platform-work-not-done` draft |
| hr-payroll-system-configuration/decline-rate-load | command | no | G2 proposed | `mgmt.declined.configuration-change-not-accepted` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/board-reporting/successor-appointed | emits | The board's appointee as successor CEO or CTO, for the usual new-hire intake | mgmt:catalog/contract/governance-to-talent-acquisition-board-appointees | ontologies/management/tools/operations/board-reporting.yaml | mgmt-strategy-governance |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-investigations | emits | The code of conduct in force | mgmt:catalog/contract/governance-to-employment-separation-code-of-conduct | ontologies/management/tools/operations/code-of-conduct-stewardship.yaml | mgmt-strategy-governance |
| mgmt:event/device-provisioning-and-lifecycle/device-not-returned | emits | That a leaver's device is not returned | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | ontologies/management/tools/operations/device-provisioning-and-lifecycle.yaml | mgmt-shared-operations |
| mgmt:event/aggregate-people-risk-reporting/aggregate-people-risk-reported | consumes | The approved people-risk report | mgmt:catalog/contract/organizational-well-being-to-enterprise-risk-aggregate-people-risk | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| mgmt:event/financial-fraud-investigation/employee-findings-handed-over | emits | The findings | mgmt:catalog/contract/accounting-financial-reporting-to-employment-separation-fraud-findings-about-an-employee | ontologies/management/tools/operations/financial-fraud-investigation.yaml | mgmt-finance-investor-relations |
| mgmt:event/health-and-safety-obligation-tracking/health-and-safety-obligations-published | emits | The health and safety obligations, as published | mgmt:catalog/contract/compliance-to-organizational-well-being-health-and-safety-obligations | ontologies/management/tools/operations/health-and-safety-obligation-tracking.yaml | mgmt-risk-compliance |
| mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position | emits | A condition insurers or the risk position require, with its source | mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required | ontologies/management/tools/operations/insurance-programme-management.yaml | mgmt-risk-compliance |
| mgmt:event/management-member-complaint-intake/complaint-about-a-management-team-member | emits | A complaint about a Management Team member below C-level, for investigation | mgmt:catalog/contract/governance-to-employment-separation-complaints-about-management-team-members | ontologies/management/tools/operations/management-member-complaint-intake.yaml | mgmt-strategy-governance |
| mgmt:event/member-resignation-intake/management-team-members-resignation | emits | A Management Team member's resignation | mgmt:catalog/contract/membership-hiring-to-employment-separation-management-team-members-resignation | ontologies/management/tools/operations/member-resignation-intake.yaml | mgmt-team-management |
| mgmt:event/termination-decision/case-start-notified | consumes | Notice that a case under the TMLU procedures concerning a Management Team member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-responsibilities-tmlus-case-start-notice | ontologies/management/tools/operations/member-tmlu-record-keeping.yaml | mgmt-team-management |
| mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position | emits | A condition insurers or the risk position require, with its source | mgmt:catalog/contract/enterprise-risk-to-talent-acquisition-conditions-required | ontologies/management/tools/operations/risk-assessment-and-treatment.yaml | mgmt-risk-compliance |
| mgmt:event/new-hire-intake/hire-approved | consumes | That the hire was approved against the published conditions of employment | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | ontologies/management/tools/operations/team-hiring-within-procedures.yaml | mgmt-team-management |
| mgmt:event/new-hire-intake/hire-declined-on-condition | consumes | That the hire was declined, and the published condition it rests on | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | ontologies/management/tools/operations/team-hiring-within-procedures.yaml | mgmt-team-management |
| mgmt:event/new-hire-intake/selected-person-withdrew | consumes | That the selected person withdrew (the fact only, no reason) | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | ontologies/management/tools/operations/team-hiring-within-procedures.yaml | mgmt-team-management |
| mgmt:event/tmlu-procedure-stewardship/original-tmlu-supplied | emits | The original TMLU, supplied to the case | mgmt:catalog/contract/governance-to-employment-separation-original-tmlus | ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml | mgmt-strategy-governance |
| mgmt:event/venture-establishment/team-capacity-needs-stated | emits | Team capacity needs | mgmt:catalog/contract/product-portfolio-management-to-talent-acquisition-team-capacity-needs | ontologies/management/tools/operations/venture-establishment.yaml | mgmt-strategy-governance |
| mgmt:event/workplace-asset-register/overdue-device-decision-requested | emits | The renewed request for a decision on an overdue device | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | ontologies/management/tools/operations/workplace-asset-register.yaml | mgmt-shared-operations |
| mgmt:event/offboarding/device-asset-status-decided | consumes | The asset status of a device not returned | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | ontologies/management/tools/operations/workplace-asset-register.yaml | mgmt-shared-operations |
| mgmt:event/new-hire-intake/hire-approved | consumes | The hire approval | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | ontologies/business-support/tools/operations/hiring-under-corporate-procedures.yaml | bss-team-management |
| mgmt:event/new-hire-intake/hire-declined-on-condition | consumes | The decline and the published condition it rests on, never the findings of a check | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | ontologies/business-support/tools/operations/hiring-under-corporate-procedures.yaml | bss-team-management |
| mgmt:event/new-hire-intake/selected-person-withdrew | consumes | That the selected person withdrew; no reason and no other personal data | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | ontologies/business-support/tools/operations/hiring-under-corporate-procedures.yaml | bss-team-management |
| bss:event/resignation-receipt/team-members-resignation | emits | A team member's resignation, passed on for the employment side | bss:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | ontologies/business-support/tools/operations/resignation-receipt.yaml | bss-team-management |
| mgmt:event/role-and-pay-frameworks/frameworks-published-for-training | consumes | The role and pay frameworks, as published | mgmt:catalog/contract/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks | ontologies/business-support/tools/operations/role-and-pay-framework-alignment.yaml | bss-people-enablement |
| mgmt:event/termination-decision/case-start-notified | consumes | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice | ontologies/business-support/tools/operations/tmlu-record-keeping.yaml | bss-team-management |
| tech:event/advancement-and-transfer-reporting/advancement-or-transfer-outcome-reported | emits | An advancement or transfer outcome | tech:catalog/contract/advancement-transfer-pathways-to-talent-retention-advancement-transfer-outcomes | ontologies/technical/tools/operations/advancement-and-transfer-reporting.yaml | tech-talent-development |
| tech:event/advancement-and-transfer-reporting/advancement-criteria-reported | emits | Agreed advancement criteria | tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria | ontologies/technical/tools/operations/advancement-and-transfer-reporting.yaml | tech-talent-development |
| mgmt:event/new-hire-intake/hire-approved | consumes | The hire approval | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml | tech-team-management |
| mgmt:event/new-hire-intake/hire-declined-on-condition | consumes | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml | tech-team-management |
| mgmt:event/new-hire-intake/selected-person-withdrew | consumes | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml | tech-team-management |
| tech:event/membership-change-handling/team-members-resignation | emits | A team member's resignation, passed on for the employment side | tech:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | ontologies/technical/tools/operations/membership-change-handling.yaml | tech-team-management |
| mgmt:event/technical-team-placement/person-placed | consumes | That the person is placed in the Technical Team, and whether as a new hire or as a developing employee | mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people | ontologies/technical/tools/operations/new-hire-onboarding.yaml | tech-talent-development |
| tech:event/placed-person-admission/placement-declined | emits | That the team declines the placed person, with the team-level reason and its statement on a further ask | tech:catalog/contract/membership-hiring-to-talent-acquisition-declined-placement | ontologies/technical/tools/operations/placed-person-admission.yaml | tech-team-management |
| tech:event/profit-share-allocation/bonus-allocations-agreed | emits | The Technical Team's allocation for a period, for payout: the person, the amount and the allocating team, with its stated basis | tech:catalog/contract/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations | ontologies/technical/tools/operations/profit-share-allocation.yaml | tech-team-management |
| mgmt:event/termination-decision/case-start-notified | consumes | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-tech-responsibilities-tmlus-case-start-notice | ontologies/technical/tools/operations/tmlu-record-keeping.yaml | tech-team-management |
| pt:event/bonus-structure-design/bonus-allocations-agreed | emits | The bonus allocations, a correction, or nothing allocated: the bonus each member is to be paid, with the team and the period they are for | pt:catalog/contract/profit-participation-allocation-to-payroll-benefits-bonus-allocations | ontologies/product-team/tools/operations/bonus-structure-design.yaml | pt-finance |
| pt:event/member-departure-handling/team-members-resignation | emits | A team member's resignation, passed on for the employment side | pt:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | ontologies/product-team/tools/operations/member-departure-handling.yaml | pt-management |
| pt:event/member-selection-and-hiring/selected-hire-handed-over | emits | The selected person's identity and the published role the person was selected for | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| mgmt:event/new-hire-intake/hire-approved | consumes | The hire approval | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| mgmt:event/new-hire-intake/hire-declined-on-condition | consumes | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| mgmt:event/new-hire-intake/selected-person-withdrew | consumes | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| mgmt:event/new-hire-intake/employee-handed-back | consumes | The employee, handed back to the team | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/product-team/tools/operations/member-selection-and-hiring.yaml | pt-management |
| mgmt:event/new-hire-intake/employee-handed-back | consumes | The employee, handed back to the team | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/product-team/tools/operations/new-member-onboarding.yaml | pt-management |
| mgmt:event/termination-decision/case-start-notified | consumes | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-pt-responsibilities-tmlus-case-start-notice | ontologies/product-team/tools/operations/tmlu-record-keeping.yaml | pt-management |
