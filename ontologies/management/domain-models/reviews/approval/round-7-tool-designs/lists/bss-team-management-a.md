# Round 7 review list: bss-team-management-a

13 tool designs of your own (48 operations); 30 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/budget-to-actuals-tracking

File: `ontologies/business-support/tools/operations/budget-to-actuals-tracking.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/budget-to-actuals-tracking.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| budget-to-actuals-tracking/record-budget-comparison | command | yes | - | `bss.undecided.own-tracking-period-not-defined` draft; `bss.undecided.own-tracking-of-another-teams-spend` draft |
| budget-to-actuals-tracking/read-budget-comparison | query | yes | - | `bss.not-found.own-budget-comparison-not-found` draft; `bss.undecided.own-tracking-of-another-teams-spend` draft |
| budget-to-actuals-tracking/record-spend-divergence | command | yes | - | `bss.not-found.own-budget-comparison-not-found` draft; `bss.undecided.own-spend-divergence-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/team-usage-reporting/usage-report | consumes | The Business Support Team's own usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports | bss:subdomain/service-usage-demand-reporting | - |

### bss:tools/operations/consensus-decision-making

File: `ontologies/business-support/tools/operations/consensus-decision-making.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/consensus-decision-making.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| consensus-decision-making/request-team-decision | command | yes | - | `bss.undecided.own-personal-stake-in-decision` draft |
| consensus-decision-making/record-consensus-outcome | command | yes | - | `bss.undecided.own-personal-stake-in-decision` draft |
| consensus-decision-making/check-team-decision | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-business-support | consumes | The code of conduct in force | mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | mgmt:subdomain/governance | - |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-business-support | consumes | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | mgmt:subdomain/governance | - |
| bss:event/consensus-facilitation/help-ended | consumes | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation | bss:subdomain/consensus-facilitation-escalation-support | - |

### bss:tools/operations/cross-team-improvement-sharing

File: `ontologies/business-support/tools/operations/cross-team-improvement-sharing.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/cross-team-improvement-sharing.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| cross-team-improvement-sharing/list-improvements-to-show | query | no | - | `bss.not-found.own-process-change-not-found` draft |
| cross-team-improvement-sharing/propose-improvement-for-walk | command | yes | G4 proposed | `bss.not-permitted.own-walk-participation-by-ai-agent` draft |
| cross-team-improvement-sharing/record-improvement-brought-back | command | yes | G4 proposed | `bss.not-permitted.own-walk-participation-by-ai-agent` draft |
| cross-team-improvement-sharing/list-improvements-brought-back | query | no | - | `bss.not-found.own-improvement-brought-back-not-found` draft |

### bss:tools/operations/escalation-to-management-team

File: `ontologies/business-support/tools/operations/escalation-to-management-team.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/escalation-to-management-team.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| escalation-to-management-team/propose-escalation-record | command | yes | G5 proposed | - |
| escalation-to-management-team/hand-over-escalation | command | yes | G5 proposed | - |
| escalation-to-management-team/hand-over-emergency-referral | command | yes | - | `bss.undecided.own-emergency-referral-route` draft |
| escalation-to-management-team/record-escalation-outcome | command | yes | - | `bss.not-found.own-escalated-issue-not-found` draft; `bss.withdrawn.own-escalated-issue-resolved-in-team` draft |
| escalation-to-management-team/read-escalation | query | no | - | `bss.not-found.own-escalated-issue-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/escalation-to-management-team/own-hiring-decision-escalated | emits | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | mgmt:subdomain/governance | - |
| bss:event/escalation-to-management-team/matter-escalated | emits | A matter of the Business Support Team other than a hiring decision (a first TMLU not agreed included) that it cannot resolve by consensus after facilitation, what it is and which steps have been taken | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | mgmt:subdomain/governance | - |
| bss:event/escalation-to-management-team/emergency-referred | emits | That the Business Support Team has an issue that crosses teams or cannot wait for consensus, and what is known of it | bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's decision on an escalated matter, saying whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's decision on an escalated matter, saying whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board of directors' answer on a matter the Management Team could not agree and referred | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board of directors' answer on a matter the Management Team could not agree and referred | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | That the Management Team has not decided an escalated matter, and at which step | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | That the Management Team has not decided an escalated matter, and at which step | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | mgmt:subdomain/governance | - |

### bss:tools/operations/hiring-under-corporate-procedures

File: `ontologies/business-support/tools/operations/hiring-under-corporate-procedures.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/hiring-under-corporate-procedures.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| hiring-under-corporate-procedures/check-hire-readiness | query | yes | - | `mgmt.undecided.hiring-procedures-not-defined` draft |
| hiring-under-corporate-procedures/hand-over-selected-hire | command | yes | - | `mgmt.undecided.hiring-procedures-not-defined` draft |
| hiring-under-corporate-procedures/record-hire-outcome | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/new-hire-intake/hire-approved | consumes | The hire approval | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/new-hire-intake/hire-declined-on-condition | consumes | The decline and the published condition it rests on, never the findings of a check | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/new-hire-intake/selected-person-withdrew | consumes | That the selected person withdrew; no reason and no other personal data | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | mgmt:subdomain/talent-acquisition | - |

### bss:tools/operations/member-departure-handover

File: `ontologies/business-support/tools/operations/member-departure-handover.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/member-departure-handover.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-departure-handover/list-open-responsibilities-and-work | query | yes | G3 proposed; G8 proposed | `bss.undecided.departure-or-absence-notice-to-team` draft |
| member-departure-handover/record-responsibility-reallocation | command | yes | G3 proposed | `bss.not-ready.taking-member-not-agreed` draft; `bss.undecided.return-from-long-absence` draft |
| member-departure-handover/record-work-in-progress-handover | command | no | G3 proposed | `bss.not-ready.taking-member-not-agreed` draft |
| member-departure-handover/read-handover-status | query | yes | G8 proposed | - |

### bss:tools/operations/member-selection

File: `ontologies/business-support/tools/operations/member-selection.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/member-selection.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-selection/check-selection-readiness | query | no | - | - |
| member-selection/request-screening | command | yes | - | - |
| member-selection/request-training | command | yes | - | - |
| member-selection/list-candidates | query | yes | G5 proposed | - |
| member-selection/record-team-selection | command | yes | G5 proposed | `bss.declined.own-selection-not-by-consensus` draft; `bss.undecided.own-personal-stake-in-decision` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/member-selection/screening-requested | emits | That the Business Support Team has an open vacancy and asks for preliminary screening; no candidate data | bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates | bss:subdomain/candidate-screening-support | - |
| bss:event/member-selection/training-requested | emits | That the Business Support Team wants hiring and interviewing training; names only the members who ask, no candidate data | bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training | bss:subdomain/people-practice-training-materials | - |
| bss:event/preliminary-candidate-screening/screened-candidates | consumes | Screened candidates for the team's own vacancy, with the reasons each passed | bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates | bss:subdomain/candidate-screening-support | - |

### bss:tools/operations/new-member-onboarding

File: `ontologies/business-support/tools/operations/new-member-onboarding.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/new-member-onboarding.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| new-member-onboarding/check-new-member-arrival | query | yes | - | `bss.undecided.onboarding-without-working-setup` draft |
| new-member-onboarding/record-ways-of-working-introduction | command | yes | - | `bss.undecided.onboarding-coverage-and-completion` draft; `bss.undecided.new-member-left-during-onboarding` draft |
| new-member-onboarding/hand-over-new-member-for-first-tmlu | command | yes | - | `bss.undecided.new-member-left-during-onboarding` draft |

### bss:tools/operations/operating-budget-management

File: `ontologies/business-support/tools/operations/operating-budget-management.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/operating-budget-management.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| operating-budget-management/check-vacancy-budget-fit | query | yes | - | - |
| operating-budget-management/propose-budget-change | command | no | - | - |
| operating-budget-management/record-agreed-budget-change | command | no | - | - |

### bss:tools/operations/profit-share-allocation

File: `ontologies/business-support/tools/operations/profit-share-allocation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/profit-share-allocation.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| profit-share-allocation/propose-allocation | command | yes | G6 proposed | `bss.not-permitted.own-profit-share-allocation-by-ai-agent` draft; `bss.undecided.own-personal-stake-in-decision` draft; `bss.undecided.own-profit-share-uses` draft; `bss.undecided.own-profit-share-allocation-not-equal-to-share` draft |
| profit-share-allocation/record-agreed-allocation | command | yes | G6 proposed | `bss.not-permitted.own-profit-share-allocation-by-ai-agent` draft |
| profit-share-allocation/read-agreed-allocation | query | yes | - | `bss.not-found.own-profit-share-allocation-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/profit-participation-calculation/profit-participation-issued | consumes | The Business Support Team's own share of company-wide distributable profit, issued once confirmed against the books (P-12) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation | bss:subdomain/product-economics-profit-participation | - |

### bss:tools/operations/progress-tracking

File: `ontologies/business-support/tools/operations/progress-tracking.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/progress-tracking.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| progress-tracking/record-work-status | command | yes | P3 proposed; G2 proposed; G3 proposed | `bss.provider-unavailable.own-work-status-not-readable` draft; `bss.undecided.own-work-status-sources-not-defined` draft; `bss.undecided.own-tracked-status-found-wrong-at-review` draft |
| progress-tracking/publish-team-progress | command | yes | P3 proposed; G1 proposed; G2 proposed; G3 proposed | `bss.undecided.own-member-progress-visibility-not-defined` draft; `bss.undecided.own-plan-deviation-not-defined` draft; `bss.undecided.own-progress-review-not-defined` draft |
| progress-tracking/list-team-progress | query | no | G1 proposed; G2 proposed | `bss.undecided.own-member-progress-visibility-not-defined` draft |
| progress-tracking/check-delivered-work | query | yes | P2 proposed; G4 proposed | `bss.not-found.own-tracked-person-not-a-team-member` draft; `bss.not-found.own-no-matched-work-for-member` draft; `bss.undecided.own-member-progress-visibility-not-defined` draft |

### bss:tools/operations/resignation-receipt

File: `ontologies/business-support/tools/operations/resignation-receipt.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/resignation-receipt.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| resignation-receipt/record-resignation | command | yes | G4 proposed | `bss.undecided.departure-route-not-defined` draft; `bss.undecided.resignation-receiver-not-defined` draft |
| resignation-receipt/hand-over-resignation | command | yes | G4 proposed | `bss.withdrawn.resignation-withdrawn-by-member` draft |
| resignation-receipt/read-resignation-status | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/resignation-receipt/team-members-resignation | emits | A team member's resignation, passed on for the employment side | bss:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | mgmt:subdomain/employment-separation | - |

### bss:tools/operations/responsibility-allocation

File: `ontologies/business-support/tools/operations/responsibility-allocation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/responsibility-allocation.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| responsibility-allocation/list-responsibility-spread | query | yes | G3 proposed | `bss.undecided.own-responsibilities-list-source` draft |
| responsibility-allocation/record-responsibility-allocation | command | yes | G1 proposed; G2 proposed; G3 proposed | `bss.not-ready.own-allocation-member-not-agreed` draft; `bss.not-permitted.own-responsibility-allocation-by-ai-agent` draft; `bss.undecided.own-first-responsibilities-not-agreed` draft; `bss.undecided.return-from-long-absence` draft |
| responsibility-allocation/withdraw-responsibility-allocation | command | yes | G3 proposed | `bss.not-permitted.own-responsibility-allocation-by-ai-agent` draft; `bss.undecided.return-from-long-absence` draft |
| responsibility-allocation/request-emergency-access | command | yes | - | - |
| responsibility-allocation/record-emergency-access-use | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/responsibility-allocation/emergency-access-requested | emits | A request to use emergency (break-glass) access to a registered critical account whose holder is absent or has left, with who asks | mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access | mgmt:subdomain/workplace-technology-support | - |
| mgmt:event/break-glass-access-custody/emergency-access-used | consumes | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access | mgmt:subdomain/workplace-technology-support | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| bss:event/responsibility-allocation/emergency-access-requested | consumes | The request to use emergency access | mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access | ontologies/management/tools/operations/break-glass-access-custody.yaml | mgmt-shared-operations |
| mgmt:event/break-glass-access-custody/emergency-access-used | emits | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access | ontologies/management/tools/operations/break-glass-access-custody.yaml | mgmt-shared-operations |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-business-support | emits | The code of conduct in force | mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/management/tools/operations/code-of-conduct-stewardship.yaml | mgmt-strategy-governance |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-business-support | emits | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/management/tools/operations/conflict-of-interest-rule-setting.yaml | mgmt-strategy-governance |
| bss:event/escalation-to-management-team/emergency-referred | consumes | That the Business Support Team has an issue that crosses teams or cannot wait for consensus, and what is known of it | bss:catalog/contract/consensus-decisions-escalation-to-enterprise-risk-emergency-referral | ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml | mgmt-risk-compliance |
| bss:event/team-risk-reporting/team-risk-report-approved | consumes | The approved report of the Business Support Team's delivery and budget risks for the quarter, or 'no risk', in the team's own terms | mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | bss:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| bss:event/escalation-to-management-team/own-hiring-decision-escalated | consumes | Business Support's own hiring decisions escalated when consensus is still not reached after facilitation | bss:catalog/contract/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/new-hire-intake/hire-approved | emits | The hire approval | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/hire-declined-on-condition | emits | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/selected-person-withdrew | emits | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-bss-membership-hiring-hire-outcomes | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| bss:event/resignation-receipt/team-members-resignation | consumes | A team member's resignation, passed on for the employment side | bss:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | ontologies/management/tools/operations/offboarding.yaml | mgmt-human-resources |
| mgmt:event/risk-insight-sharing/risk-insight-issued | emits | The risk insight that concerns the receiving team, for the quarter or the follow-up; no personal data | mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report | ontologies/management/tools/operations/risk-insight-sharing.yaml | mgmt-risk-compliance |
| mgmt:event/termination-decision/case-start-notified | emits | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice | ontologies/management/tools/operations/termination-decision.yaml | mgmt-human-resources |
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | emits | The TMLU procedures in force | mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures | ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml | mgmt-strategy-governance |
| bss:event/consensus-facilitation/help-ended | emits | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation | ontologies/business-support/tools/operations/consensus-facilitation.yaml | bss-coaching-advice |
| bss:event/member-selection/training-requested | consumes | Request for training | bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/hiring-and-interviewing-training/training-delivered | emits | Training delivered | bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/hiring-and-interviewing-training/current-materials | emits | Current hiring and interviewing materials | bss:catalog/contract/people-practice-training-materials-to-bss-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/member-selection/screening-requested | consumes | Screening request | bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/preliminary-candidate-screening.yaml | bss-people-enablement |
| bss:event/preliminary-candidate-screening/screened-candidates | emits | Screened candidates | bss:catalog/contract/candidate-screening-support-to-bss-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/preliminary-candidate-screening.yaml | bss-people-enablement |
| bss:event/profit-participation-calculation/profit-participation-issued | emits | Business Support's own share of company-wide distributable profit, calculated under the same rules on the P-12 base, approved by a different person (R-01) and confirmed by Accounting & financial reporting (fifth open register, bss5-052) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-bss-profit-participation | ontologies/business-support/tools/operations/profit-participation-calculation.yaml | bss-financial-advisory |
| bss:event/team-usage-reporting/usage-report | emits | A team's usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports | ontologies/business-support/tools/operations/team-usage-reporting.yaml | bss-service-management |
| tech:event/member-transfer-handover/hand-over-made-to-receiving-team | emits | The hand-over to the receiving team | bss:catalog/contract/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over | ontologies/technical/tools/operations/member-transfer-handover.yaml | tech-talent-development |
| tech:event/member-transfer-handover/member-declined-move | emits | That the member has declined the move | bss:catalog/contract/advancement-transfer-pathways-to-bss-membership-hiring-member-hand-over | ontologies/technical/tools/operations/member-transfer-handover.yaml | tech-talent-development |
