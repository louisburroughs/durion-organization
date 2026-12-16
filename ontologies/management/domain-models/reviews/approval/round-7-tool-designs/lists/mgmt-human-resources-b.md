# Round 7 review list: mgmt-human-resources-b

20 tool designs of your own (85 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/leave-administration

File: `ontologies/management/tools/operations/leave-administration.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/leave-administration.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| leave-administration/record-leave | command | yes | - | `mgmt.undecided.leave-outside-entitlement` draft; `mgmt.undecided.leave-timing-agreement` draft; `mgmt.undecided.absence-notice-to-team` draft |
| leave-administration/check-leave-entitlement | query | yes | G2 part proposed | `mgmt.not-ready.leave-rules-not-published-for-work-location` draft; `mgmt.undecided.leave-benefits-not-defined` draft |
| leave-administration/read-leave-record | query | no | - | `mgmt.not-found.leave-record-not-found` draft |
| leave-administration/hand-over-leave-balance-at-separation | command | yes | - | `mgmt.not-found.leave-record-not-found` draft; `mgmt.undecided.separation-obligations-by-work-location` draft |
| leave-administration/record-long-absence | command | yes | - | `mgmt.not-ready.leave-rules-not-published-for-work-location` draft; `mgmt.undecided.long-absence-not-defined` draft |

### mgmt:tools/operations/new-hire-intake

File: `ontologies/management/tools/operations/new-hire-intake.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/new-hire-intake.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| new-hire-intake/record-selected-hire | command | yes | - | `mgmt.undecided.hire-outside-procedures-budget-or-rate` draft; `mgmt.undecided.conditions-not-defined` draft |
| new-hire-intake/propose-hire-decision | command | yes | - | `mgmt.undecided.conditions-not-defined` draft; `mgmt.undecided.hire-outside-procedures-budget-or-rate` draft; `mgmt.provider-unavailable.background-check-not-delivered` draft; `mgmt.undecided.background-check-consent-or-dispute` draft |
| new-hire-intake/approve-hire | command | yes | - | `mgmt.undecided.conditions-not-defined` draft |
| new-hire-intake/decline-hire | command | yes | - | - |
| new-hire-intake/hand-over-employee | command | yes | - | - |
| new-hire-intake/hand-over-joiner-signal | command | yes | - | - |
| new-hire-intake/record-withdrawal | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/member-selection-and-hiring/selected-hire-handed-over | consumes | The selected hire and the published role the person was selected for | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | pt:subdomain/membership-hiring | - |
| mgmt:event/board-reporting/successor-appointed | consumes | The board's appointee as successor CEO or CTO, for the usual new-hire intake | mgmt:catalog/contract/governance-to-talent-acquisition-board-appointees | mgmt:subdomain/governance | - |
| mgmt:event/new-hire-intake/hire-approved | emits | The hire approval | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | pt:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/hire-declined-on-condition | emits | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | pt:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/employee-handed-back | emits | The employee, handed back to the team | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | pt:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/selected-person-withdrew | emits | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | pt:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/hire-approved | emits | The hire approval | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | bss:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/hire-declined-on-condition | emits | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | bss:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/selected-person-withdrew | emits | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | bss:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/hire-approved | emits | The hire approval | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | tech:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/hire-declined-on-condition | emits | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | tech:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/selected-person-withdrew | emits | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | tech:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/hire-approved | emits | The hire approval | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | mgmt:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/hire-declined-on-condition | emits | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | mgmt:subdomain/membership-hiring | - |
| mgmt:event/new-hire-intake/selected-person-withdrew | emits | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | mgmt:subdomain/membership-hiring | - |

### mgmt:tools/operations/offboarding

File: `ontologies/management/tools/operations/offboarding.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/offboarding.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| offboarding/record-departure | command | yes | - | - |
| offboarding/hand-over-ending-of-pay-and-benefits | command | yes | - | `mgmt.undecided.separation-obligations-by-work-location` draft |
| offboarding/request-leaver-recovery | command | yes | - | `mgmt.undecided.leaver-signal-not-defined` draft |
| offboarding/propose-close-out | command | yes | G1 proposed | `mgmt.undecided.close-out-with-items-outstanding` draft |
| offboarding/approve-close-out | command | yes | G1 proposed | `mgmt.not-ready.close-out-not-approved` draft; `mgmt.undecided.close-out-with-items-outstanding` draft |
| offboarding/decline-close-out | command | no | G1 proposed | `mgmt.declined.close-out-not-approved` draft |
| offboarding/issue-departure-notice-to-team | command | yes | - | - |
| offboarding/record-device-not-returned-decision | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/member-departure-handling/team-members-resignation | consumes | A team member's resignation, passed on for the employment side | pt:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | pt:subdomain/membership-hiring | - |
| bss:event/resignation-receipt/team-members-resignation | consumes | A team member's resignation, passed on for the employment side | bss:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | bss:subdomain/membership-hiring | - |
| tech:event/membership-change-handling/team-members-resignation | consumes | A team member's resignation, passed on for the employment side | tech:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | tech:subdomain/membership-hiring | - |
| mgmt:event/member-resignation-intake/management-team-members-resignation | consumes | A Management Team member's resignation | mgmt:catalog/contract/membership-hiring-to-employment-separation-management-team-members-resignation | mgmt:subdomain/membership-hiring | - |
| mgmt:event/device-provisioning-and-lifecycle/device-not-returned | consumes | That a leaver's device is not returned | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | mgmt:subdomain/workplace-technology-support | - |
| mgmt:event/offboarding/device-asset-status-decided | emits | The asset status of a device not returned (written off, recovered or still pending); the device id and the status only | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | mgmt:subdomain/workplace-technology-support | - |
| mgmt:event/workplace-asset-register/overdue-device-decision-requested | consumes | The renewed request for a decision on an overdue device | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | mgmt:subdomain/workplace-technology-support | - |

### mgmt:tools/operations/offer-of-employment

File: `ontologies/management/tools/operations/offer-of-employment.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/offer-of-employment.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| offer-of-employment/propose-offer | command | yes | - | `mgmt.undecided.conditions-not-defined` draft |
| offer-of-employment/approve-offer | command | yes | - | `mgmt.undecided.offer-authority-not-named` draft |
| offer-of-employment/record-offer-answer | command | yes | - | `mgmt.undecided.offer-terms-outside-published` draft; `mgmt.undecided.offer-unanswered-or-selection-withdrawn` draft |

### mgmt:tools/operations/outplacement-support

File: `ontologies/management/tools/operations/outplacement-support.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/outplacement-support.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| outplacement-support/propose-outplacement-arrangement | command | yes | - | `mgmt.undecided.outplacement-eligibility-and-scope` draft |
| outplacement-support/approve-outplacement-arrangement | command | no | G1 proposed | `mgmt.undecided.outplacement-eligibility-and-scope` draft |
| outplacement-support/decline-outplacement-arrangement | command | yes | G1 proposed | `mgmt.declined.outplacement-arrangement-not-approved` draft |
| outplacement-support/hand-over-departing-employee-to-provider | command | yes | G1 proposed; G5 proposed | `mgmt.not-ready.outplacement-arrangement-not-approved` draft; `mgmt.withdrawn.outplacement-not-taken-up` draft; `mgmt.undecided.personal-data-to-outplacement-provider` draft |
| outplacement-support/record-provider-outcome | command | yes | - | `mgmt.provider-unavailable.outplacement-support-not-delivered` draft |

### mgmt:tools/operations/pay-and-reward-decisions

File: `ontologies/management/tools/operations/pay-and-reward-decisions.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/pay-and-reward-decisions.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| pay-and-reward-decisions/check-pay-within-published-rates | query | no | - | `mgmt.undecided.high-wage-area-adjustment` draft |
| pay-and-reward-decisions/record-pay-and-reward-decision | command | yes | G4 part proposed | `mgmt.undecided.inflation-measure-not-defined` draft; `mgmt.undecided.high-wage-area-adjustment` draft; `mgmt.undecided.pay-and-reward-discretion` draft |

### mgmt:tools/operations/payroll-processing

File: `ontologies/management/tools/operations/payroll-processing.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/payroll-processing.md`. Mode deterministic, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| payroll-processing/record-employee-on-payroll | command | yes | - | `mgmt.not-ready.payroll-set-up-facts-missing` draft; `mgmt.undecided.high-wage-area-adjustment` draft |
| payroll-processing/check-payroll-set-up | query | yes | - | `mgmt.not-ready.payroll-set-up-facts-missing` draft |

### mgmt:tools/operations/payroll-tax-withholding

File: `ontologies/management/tools/operations/payroll-tax-withholding.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/payroll-tax-withholding.md`. Mode deterministic, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| payroll-tax-withholding/record-withholding-set-up | command | yes | - | `mgmt.undecided.withholding-facts-not-given` draft |
| payroll-tax-withholding/record-payroll-tax-registration | command | yes | - | - |
| payroll-tax-withholding/record-new-hire-report | command | yes | - | - |
| payroll-tax-withholding/check-withholding-set-up | query | no | - | - |

### mgmt:tools/operations/people-strategy

File: `ontologies/management/tools/operations/people-strategy.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/people-strategy.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| people-strategy/record-strategy-draft | command | yes | - | `mgmt.undecided.people-strategy-content-not-defined` draft |
| people-strategy/propose-strategy-for-agreement | command | yes | - | `mgmt.not-found.people-strategy-not-set` draft |
| people-strategy/record-agreed-strategy | command | yes | - | - |
| people-strategy/read-agreed-strategy | query | no | - | `mgmt.not-found.people-strategy-not-set` draft |

### mgmt:tools/operations/pre-employment-background-check

File: `ontologies/management/tools/operations/pre-employment-background-check.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/pre-employment-background-check.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| pre-employment-background-check/hand-over-check-request | command | yes | - | `mgmt.undecided.background-check-consent-or-dispute` draft; `mgmt.provider-unavailable.background-check-not-delivered` draft |
| pre-employment-background-check/record-provider-findings | command | yes | - | `mgmt.provider-unavailable.background-check-not-delivered` draft |
| pre-employment-background-check/propose-check-outcome | command | no | - | `mgmt.undecided.background-check-consent-or-dispute` draft |
| pre-employment-background-check/approve-check-outcome | command | yes | - | `mgmt.undecided.background-check-consent-or-dispute` draft |

### mgmt:tools/operations/retention-risk-review

File: `ontologies/management/tools/operations/retention-risk-review.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/retention-risk-review.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| retention-risk-review/propose-retention-risk-review | command | yes | P2 proposed; G2 proposed | `mgmt.not-ready.retention-risk-signals-not-available` draft |
| retention-risk-review/approve-retention-risk-review | command | yes | P2 proposed; P3 proposed; G2 proposed | `mgmt.not-found.retention-risk-review-not-found` draft |
| retention-risk-review/decline-retention-risk-review | command | no | G2 proposed | `mgmt.declined.retention-risk-review-not-accepted` draft; `mgmt.not-found.retention-risk-review-not-found` draft |
| retention-risk-review/read-retention-risk-review | query | yes | G2 proposed | `mgmt.not-found.retention-risk-review-not-found` draft; `mgmt.not-ready.retention-risk-review-not-approved` draft; `mgmt.undecided.retention-risk-findings-to-a-team` draft |

### mgmt:tools/operations/role-and-pay-frameworks

File: `ontologies/management/tools/operations/role-and-pay-frameworks.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/role-and-pay-frameworks.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| role-and-pay-frameworks/list-published-roles | query | yes | - | - |
| role-and-pay-frameworks/read-published-role | query | no | - | `mgmt.undecided.high-wage-area-adjustment` draft |
| role-and-pay-frameworks/propose-framework-revision | command | yes | - | - |
| role-and-pay-frameworks/approve-framework-revision | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/role-and-pay-frameworks/frameworks-published-for-training | emits | The role and pay frameworks, as published | mgmt:catalog/contract/talent-acquisition-to-people-practice-training-materials-role-and-pay-frameworks | bss:subdomain/people-practice-training-materials | - |
| mgmt:event/role-and-pay-frameworks/roles-and-rates-published | emits | The published roles and their base pay rates | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | pt:subdomain/membership-hiring | - |
| tech:event/advancement-and-transfer-reporting/advancement-criteria-reported | consumes | Agreed advancement criteria | tech:catalog/contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria | tech:subdomain/advancement-transfer-pathways | - |

### mgmt:tools/operations/role-competency-definition

File: `ontologies/management/tools/operations/role-competency-definition.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/role-competency-definition.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| role-competency-definition/read-role-competencies | query | yes | G1 part proposed | `mgmt.not-ready.role-competencies-not-approved` draft |
| role-competency-definition/check-need-against-published-roles | query | yes | G5 proposed | `mgmt.undecided.new-role-request` draft |
| role-competency-definition/propose-role-competencies | command | yes | - | `mgmt.undecided.new-role-request` draft |
| role-competency-definition/approve-role-competencies | command | yes | G1 part proposed | `mgmt.declined.role-competencies-not-accepted` draft |

### mgmt:tools/operations/technical-team-placement

File: `ontologies/management/tools/operations/technical-team-placement.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/technical-team-placement.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| technical-team-placement/propose-placement-options | command | yes | G3 proposed | `mgmt.undecided.developing-employee-proposal-and-consent` draft |
| technical-team-placement/record-placement | command | yes | G3 proposed | `mgmt.undecided.developing-employee-proposal-and-consent` draft; `mgmt.undecided.placement-effect-on-record-and-pay` draft |
| technical-team-placement/record-placement-decline | command | yes | G3 proposed | - |
| technical-team-placement/hand-over-placed-person | command | yes | G3 proposed | `mgmt.withdrawn.placement-withdrawn` draft |
| technical-team-placement/read-placement | query | no | G3 proposed | `mgmt.not-found.no-placement-recorded` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/technical-team-placement/person-placed | emits | That the person is placed in the Technical Team, and whether as a new hire or a developing employee | mgmt:catalog/contract/talent-acquisition-to-onboarding-capability-assessment-placed-people | tech:subdomain/onboarding-capability-assessment | - |
| tech:event/placed-person-admission/placement-declined | consumes | That the team declines the placed person, with the team-level reason and its statement on a further ask | tech:catalog/contract/membership-hiring-to-talent-acquisition-declined-placement | tech:subdomain/membership-hiring | - |

### mgmt:tools/operations/termination-decision

File: `ontologies/management/tools/operations/termination-decision.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/termination-decision.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| termination-decision/record-termination-case | command | yes | - | `mgmt.undecided.termination-grounds-and-process` draft |
| termination-decision/request-original-tmlu | command | yes | - | - |
| termination-decision/record-termination-decision | command | no | - | `mgmt.undecided.termination-grounds-and-process` draft |
| termination-decision/read-termination-decision | query | no | - | `mgmt.not-found.termination-decision-not-made` draft |
| termination-decision/notify-team-of-case-start | event | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/tmlu-procedure-stewardship/original-tmlu-supplied | consumes | The original TMLU, supplied to the case | mgmt:catalog/contract/governance-to-employment-separation-original-tmlus | mgmt:subdomain/governance | - |
| mgmt:event/termination-decision/case-start-notified | emits | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-responsibilities-tmlus-case-start-notice | mgmt:subdomain/responsibilities-tmlus | - |
| mgmt:event/termination-decision/case-start-notified | emits | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-pt-responsibilities-tmlus-case-start-notice | pt:subdomain/responsibilities-tmlus | - |
| mgmt:event/termination-decision/case-start-notified | emits | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice | bss:subdomain/responsibilities-tmlus | - |
| mgmt:event/termination-decision/case-start-notified | emits | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-tech-responsibilities-tmlus-case-start-notice | tech:subdomain/responsibilities-tmlus | - |

### mgmt:tools/operations/termination-execution

File: `ontologies/management/tools/operations/termination-execution.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/termination-execution.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| termination-execution/propose-termination-documents | command | yes | - | `mgmt.undecided.separation-obligations-by-work-location` draft; `mgmt.undecided.access-revocation-before-telling` draft |
| termination-execution/record-employee-told | command | yes | G2 part proposed | `mgmt.undecided.access-revocation-before-telling` draft |
| termination-execution/hand-over-to-offboarding | command | yes | G2 part proposed | - |

### mgmt:tools/operations/time-recording

File: `ontologies/management/tools/operations/time-recording.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/time-recording.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| time-recording/record-time-worked | command | yes | - | `mgmt.undecided.time-record-source-and-confirmation` draft; `mgmt.undecided.time-record-correction` draft |
| time-recording/check-time-record-against-rules | query | yes | G2 part proposed | `mgmt.not-ready.wage-and-hour-rules-not-published-for-work-location` draft; `mgmt.not-found.time-record-not-found` draft |
| time-recording/hand-over-time-worked-for-pay-period | command | yes | - | `mgmt.undecided.pay-period-not-defined` draft; `mgmt.not-found.time-record-not-found` draft |
| time-recording/read-time-record | query | no | - | `mgmt.not-found.time-record-not-found` draft |

### mgmt:tools/operations/well-being-programmes

File: `ontologies/management/tools/operations/well-being-programmes.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/well-being-programmes.md`. Mode ai-assisted, provider third-party, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| well-being-programmes/record-programme | command | yes | G1 proposed | - |
| well-being-programmes/read-programme | query | no | P3 proposed; G1 proposed | `mgmt.not-found.well-being-programme-not-recorded` draft |
| well-being-programmes/record-support-made-available | command | yes | - | `mgmt.undecided.well-being-support-recipients-and-content` draft; `mgmt.undecided.personal-data-to-well-being-provider` draft |
| well-being-programmes/read-take-up-in-aggregate | query | yes | P3 proposed | `mgmt.not-found.well-being-programme-not-recorded` draft; `mgmt.undecided.well-being-aggregation-level` draft |

### mgmt:tools/operations/workforce-planning

File: `ontologies/management/tools/operations/workforce-planning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/workforce-planning.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| workforce-planning/read-workforce-plan | query | yes | - | `mgmt.not-found.workforce-plan-not-made` draft |
| workforce-planning/propose-workforce-plan | command | yes | - | `mgmt.undecided.staffing-intentions-collection` draft |
| workforce-planning/hand-over-plan-changes | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/venture-establishment/team-capacity-needs-stated | consumes | Team capacity needs | mgmt:catalog/contract/product-portfolio-management-to-talent-acquisition-team-capacity-needs | mgmt:subdomain/product-portfolio-management | - |

### mgmt:tools/operations/workplace-health-and-safety

File: `ontologies/management/tools/operations/workplace-health-and-safety.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/workplace-health-and-safety.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| workplace-health-and-safety/record-health-and-safety-report | command | yes | - | `mgmt.undecided.workplace-accommodation-request` draft; `mgmt.undecided.workers-compensation-claim` draft |
| workplace-health-and-safety/record-follow-up | command | yes | G2 part proposed | `mgmt.not-found.health-and-safety-report-not-recorded` draft; `mgmt.undecided.equipment-request-route` draft; `mgmt.undecided.return-to-work-follow-up-content` draft; `mgmt.undecided.workplace-accommodation-request` draft |
| workplace-health-and-safety/hand-over-incident-facts | command | no | - | `mgmt.not-found.health-and-safety-report-not-recorded` draft |
| workplace-health-and-safety/read-health-and-safety-record | query | no | - | `mgmt.not-found.health-and-safety-report-not-recorded` draft |
| workplace-health-and-safety/read-trends-in-aggregate | query | yes | - | `mgmt.not-found.health-and-safety-report-not-recorded` draft; `mgmt.undecided.health-and-safety-aggregation-level` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/health-and-safety-obligation-tracking/health-and-safety-obligations-published | consumes | The health and safety obligations, as published | mgmt:catalog/contract/compliance-to-organizational-well-being-health-and-safety-obligations | mgmt:subdomain/compliance | - |

