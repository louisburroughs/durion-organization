# Round 7 review list: mgmt-team-management-a

13 tool designs of your own (46 operations); 20 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/budget-spend-tracking

File: `ontologies/management/tools/operations/budget-spend-tracking.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/budget-spend-tracking.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| budget-spend-tracking/record-spend-against-budget | command | yes | - | `mgmt.undecided.spend-reporting-period` draft; `mgmt.undecided.capital-plan-spend-tracking` draft |
| budget-spend-tracking/read-budget-position | query | no | - | - |
| budget-spend-tracking/check-budget-drift | query | yes | - | `mgmt.undecided.budget-drift-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/team-usage-reporting/usage-report | consumes | The team's usage report for the period | bss:catalog/contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports | bss:subdomain/service-usage-demand-reporting | - |

### mgmt:tools/operations/code-of-conduct-application

File: `ontologies/management/tools/operations/code-of-conduct-application.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/code-of-conduct-application.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| code-of-conduct-application/record-conduct-concern | command | yes | G5 proposed | - |
| code-of-conduct-application/hand-over-complaint-referral | command | yes | G5 proposed | `mgmt.undecided.conduct-complaint-referral-link-not-agreed` draft |
| code-of-conduct-application/record-in-team-handling | command | no | G5 proposed | - |

### mgmt:tools/operations/commitment-matching

File: `ontologies/management/tools/operations/commitment-matching.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/commitment-matching.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| commitment-matching/propose-commitment-match | command | yes | - | `mgmt.undecided.matching-and-plan-approval-order` draft; `mgmt.undecided.overcommitment-measure` draft |
| commitment-matching/approve-commitment-match | command | yes | - | `mgmt.undecided.declined-commitment-match` draft |
| commitment-matching/read-commitment-match | query | no | - | `mgmt.not-found.commitment-match-not-found` draft |

### mgmt:tools/operations/corporate-capital-spending-planning

File: `ontologies/management/tools/operations/corporate-capital-spending-planning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-capital-spending-planning.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-capital-spending-planning/read-capital-spending-plan | query | no | - | - |
| corporate-capital-spending-planning/propose-capital-item-case | command | yes | G6 proposed | `mgmt.undecided.capital-or-operating-spending` draft; `mgmt.undecided.capital-item-beyond-budget-or-cash` draft |
| corporate-capital-spending-planning/record-routine-item-decision | command | yes | - | `mgmt.undecided.capital-item-beyond-budget-or-cash` draft |
| corporate-capital-spending-planning/request-board-approval | command | yes | - | - |
| corporate-capital-spending-planning/record-board-outcome | command | yes | - | `mgmt.declined.board-approval-not-given` draft |

### mgmt:tools/operations/cross-team-improvement-sharing

File: `ontologies/management/tools/operations/cross-team-improvement-sharing.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/cross-team-improvement-sharing.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| cross-team-improvement-sharing/propose-improvement-to-show | command | yes | G5 proposed | `mgmt.undecided.shared-improvement-shows-member-work` draft |
| cross-team-improvement-sharing/hand-over-improvement-to-walk | command | yes | - | - |
| cross-team-improvement-sharing/record-improvement-taken-back | command | yes | G5 proposed | `mgmt.undecided.shared-improvement-shows-member-work` draft |
| cross-team-improvement-sharing/list-shared-improvements | query | no | - | `mgmt.not-found.shared-improvement-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/kaizen-and-gemba-walk-organization/walk-invitation | consumes | Walk invitation | bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks | bss:subdomain/team-individual-coaching | - |

### mgmt:tools/operations/decision-conflict-handling

File: `ontologies/management/tools/operations/decision-conflict-handling.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/decision-conflict-handling.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| decision-conflict-handling/record-personal-stake | command | yes | G5 proposed | `mgmt.undecided.personal-stake-in-decision` draft; `mgmt.undecided.personal-stake-found-after-decision` draft |
| decision-conflict-handling/list-personal-stakes | query | yes | G5 proposed | - |
| decision-conflict-handling/record-stake-handling | command | yes | G5 proposed; G8 part proposed | - |

### mgmt:tools/operations/key-person-dependency-management

File: `ontologies/management/tools/operations/key-person-dependency-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/key-person-dependency-management.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| key-person-dependency-management/check-key-person-dependency | query | yes | - | `mgmt.undecided.critical-account-not-defined` draft; `mgmt.undecided.key-person-review-schedule-not-defined` draft |
| key-person-dependency-management/record-key-person-dependency | command | yes | - | - |
| key-person-dependency-management/hand-over-dependency | command | yes | P3 part proposed | `mgmt.not-found.key-person-dependency-not-found` draft; `mgmt.undecided.new-member-only-dependency-not-judged` draft |
| key-person-dependency-management/issue-continuity-input | command | yes | G6 proposed | `mgmt.not-found.key-person-dependency-not-found` draft; `mgmt.undecided.key-person-input-names-members` draft |

### mgmt:tools/operations/member-departure-handover

File: `ontologies/management/tools/operations/member-departure-handover.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/member-departure-handover.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-departure-handover/propose-handover-inventory | command | yes | G6 proposed | `mgmt.undecided.long-absence-not-defined` draft; `mgmt.undecided.team-notification-of-departure` draft |
| member-departure-handover/record-handover | command | yes | G6 proposed | `mgmt.not-ready.handover-not-confirmed` draft; `mgmt.not-found.departure-handover-not-started` draft |
| member-departure-handover/read-handover | query | no | - | `mgmt.not-found.departure-handover-not-started` draft |

### mgmt:tools/operations/member-resignation-intake

File: `ontologies/management/tools/operations/member-resignation-intake.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/member-resignation-intake.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-resignation-intake/record-resignation | command | yes | G6 proposed; G8 part proposed | `mgmt.undecided.resignation-recipient-not-named` draft; `mgmt.undecided.resignation-content-and-timing` draft |
| member-resignation-intake/hand-over-resignation | command | yes | G1 part proposed; G6 proposed; G8 part proposed | `mgmt.withdrawn.resignation-withdrawn-by-member` draft; `mgmt.undecided.resignation-content-and-timing` draft |
| member-resignation-intake/read-resignation | query | no | G6 proposed | `mgmt.not-found.resignation-not-recorded` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/member-resignation-intake/management-team-members-resignation | emits | A Management Team member's resignation | mgmt:catalog/contract/membership-hiring-to-employment-separation-management-team-members-resignation | mgmt:subdomain/employment-separation | - |

### mgmt:tools/operations/member-selection

File: `ontologies/management/tools/operations/member-selection.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/common-member-selection.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-selection/request-screening | command | yes | - | - |
| member-selection/request-training | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/member-selection/screening-requested | emits | Screening request | bss:catalog/contract/candidate-screening-support-to-mgmt-membership-hiring-screened-candidates | bss:subdomain/candidate-screening-support | - |
| mgmt:event/member-selection/training-requested | emits | Request for training | bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training | bss:subdomain/people-practice-training-materials | - |

### mgmt:tools/operations/member-tmlu-agreement

File: `ontologies/management/tools/operations/member-tmlu-agreement.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/member-tmlu-agreement.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-tmlu-agreement/read-tmlu-status | query | no | - | - |
| member-tmlu-agreement/propose-tmlu-draft | command | yes | - | - |
| member-tmlu-agreement/record-tmlu-agreed | command | yes | - | `mgmt.undecided.tmlu-procedures-changed-mid-negotiation` draft; `mgmt.undecided.tmlu-facilitation-for-management-team` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | consumes | The TMLU procedures in force and their changes | mgmt:catalog/contract/governance-to-responsibilities-tmlus-tmlu-procedures | mgmt:subdomain/governance | - |
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | consumes | The version of the TMLU procedures in force when the negotiation opened | mgmt:catalog/contract/governance-to-responsibilities-tmlus-tmlu-procedures | mgmt:subdomain/governance | - |

### mgmt:tools/operations/member-tmlu-record-keeping

File: `ontologies/management/tools/operations/member-tmlu-record-keeping.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/member-tmlu-record-keeping.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-tmlu-record-keeping/record-agreed-member-tmlu | command | no | - | - |
| member-tmlu-record-keeping/check-member-tmlu-record | query | no | - | `mgmt.not-found.member-tmlu-record-not-found` draft |
| member-tmlu-record-keeping/read-member-tmlu-content | query | yes | - | `mgmt.not-found.member-tmlu-record-not-found` draft |
| member-tmlu-record-keeping/record-member-tmlu-record-closed | command | no | - | `mgmt.not-found.member-tmlu-record-not-found` draft |
| member-tmlu-record-keeping/record-member-tmlu-legal-hold | command | yes | - | `mgmt.not-found.member-tmlu-record-not-found` draft |
| member-tmlu-record-keeping/dispose-member-tmlu-record | command | yes | - | `mgmt.not-found.member-tmlu-record-not-found` draft |
| member-tmlu-record-keeping/hand-over-member-tmlu-original | command | yes | - | `mgmt.not-found.member-tmlu-record-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/termination-decision/case-start-notified | consumes | Notice that a case under the TMLU procedures concerning a Management Team member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-responsibilities-tmlus-case-start-notice | mgmt:subdomain/employment-separation | - |

### mgmt:tools/operations/new-member-onboarding

File: `ontologies/management/tools/operations/new-member-onboarding.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/new-member-onboarding.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| new-member-onboarding/read-onboarding-context | query | yes | - | - |
| new-member-onboarding/record-onboarding-start | command | yes | - | - |
| new-member-onboarding/record-onboarding-completion | command | yes | - | `mgmt.undecided.onboarding-completion-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/member-transfer-handover/hand-over-made-to-receiving-team | consumes | The hand-over from the Technical Team: the member's skills and remaining development needs, with the member taking part | tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over | tech:subdomain/advancement-transfer-pathways | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/new-hire-intake/hire-approved | emits | The hire approval | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/hire-declined-on-condition | emits | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/selected-person-withdrew | emits | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/member-resignation-intake/management-team-members-resignation | consumes | A Management Team member's resignation | mgmt:catalog/contract/membership-hiring-to-employment-separation-management-team-members-resignation | ontologies/management/tools/operations/offboarding.yaml | mgmt-human-resources |
| mgmt:event/risk-insight-sharing/risk-insight-issued | emits | The risk insight that concerns the receiving team, for the quarter or the follow-up; no personal data | mgmt:catalog/contract/enterprise-risk-to-project-management-team-risk-report | ontologies/management/tools/operations/risk-insight-sharing.yaml | mgmt-risk-compliance |
| mgmt:event/termination-decision/case-start-notified | emits | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-responsibilities-tmlus-case-start-notice | ontologies/management/tools/operations/termination-decision.yaml | mgmt-human-resources |
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | emits | The TMLU procedures in force | mgmt:catalog/contract/governance-to-responsibilities-tmlus-tmlu-procedures | ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml | mgmt-strategy-governance |
| bss:event/consensus-facilitation/help-ended | emits | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | ontologies/business-support/tools/operations/consensus-facilitation.yaml | bss-coaching-advice |
| bss:event/escalation-process-history/steps-already-taken | emits | The steps already taken on the Management Team's own deadlock, never what was said | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | ontologies/business-support/tools/operations/escalation-process-history.yaml | bss-coaching-advice |
| mgmt:event/own-deadlock-handling/steps-already-taken-requested | consumes | That the Management Team's Consensus facilitator asks which steps were already taken on its own deadlock; the matter's reference only, never coaching content | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | ontologies/business-support/tools/operations/escalation-process-history.yaml | bss-coaching-advice |
| mgmt:event/member-selection/training-requested | consumes | Request for training | bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/hiring-and-interviewing-training/training-delivered | emits | Training delivered | bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/hiring-and-interviewing-training/current-materials | emits | Current hiring and interviewing materials | bss:catalog/contract/people-practice-training-materials-to-mgmt-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/kaizen-and-gemba-walk-organization/walk-invitation | emits | Walk invitation | bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks | ontologies/business-support/tools/operations/kaizen-and-gemba-walk-organization.yaml | bss-coaching-advice |
| mgmt:event/member-selection/screening-requested | consumes | Screening request | bss:catalog/contract/candidate-screening-support-to-mgmt-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/preliminary-candidate-screening.yaml | bss-people-enablement |
| bss:event/preliminary-candidate-screening/screened-candidates | emits | Screened candidates | bss:catalog/contract/candidate-screening-support-to-mgmt-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/preliminary-candidate-screening.yaml | bss-people-enablement |
| bss:event/profit-participation-calculation/profit-participation-issued | emits | The Management Team's own share of company-wide distributable profit, calculated under the same rules, approved by a different person (R-01) and confirmed by Accounting & financial reporting (fourth open register, bss4-047, P-12) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation | ontologies/business-support/tools/operations/profit-participation-calculation.yaml | bss-financial-advisory |
| bss:event/team-usage-reporting/usage-report | emits | A team's usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports | ontologies/business-support/tools/operations/team-usage-reporting.yaml | bss-service-management |
| tech:event/member-transfer-handover/hand-over-made-to-receiving-team | emits | The hand-over to the receiving team | tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over | ontologies/technical/tools/operations/member-transfer-handover.yaml | tech-talent-development |
| tech:event/member-transfer-handover/member-declined-move | emits | That the member has declined the move | tech:catalog/contract/advancement-transfer-pathways-to-mgmt-membership-hiring-member-hand-over | ontologies/technical/tools/operations/member-transfer-handover.yaml | tech-talent-development |
