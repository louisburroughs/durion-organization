# Round 7 review list: tech-team-management

22 tool designs of your own (96 operations); 33 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### tech:tools/operations/budget-tracking

File: `ontologies/technical/tools/operations/budget-tracking.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/budget-tracking.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| budget-tracking/record-spend-against-budget | command | yes | - | `mgmt.undecided.spend-reporting-period` draft |
| budget-tracking/read-budget-position | query | no | - | - |
| budget-tracking/check-budget-variance | query | yes | - | `tech.undecided.budget-variance-not-defined` draft |
| budget-tracking/propose-plan-adjustment | command | yes | P3 proposed | `tech.undecided.budget-variance-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/team-usage-reporting/usage-report | consumes | The team's usage report for the period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports | bss:subdomain/service-usage-demand-reporting | - |

### tech:tools/operations/commitment-matching

File: `ontologies/technical/tools/operations/commitment-matching.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/commitment-matching.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| commitment-matching/read-commitment-matches | query | yes | - | - |
| commitment-matching/propose-commitment-match | command | yes | - | - |
| commitment-matching/approve-commitment-match | command | no | - | - |

### tech:tools/operations/conduct-and-conflict-of-interest-application

File: `ontologies/technical/tools/operations/conduct-and-conflict-of-interest-application.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/conduct-and-conflict-of-interest-application.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| conduct-and-conflict-of-interest-application/read-conduct-code-and-rule | query | yes | - | - |
| conduct-and-conflict-of-interest-application/record-interest-declaration | command | yes | - | - |
| conduct-and-conflict-of-interest-application/record-standing-aside | command | yes | - | `tech.not-ready.too-few-members-to-decide` draft |
| conduct-and-conflict-of-interest-application/list-declared-interests | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-technical-team | consumes | The code of conduct in force | mgmt:catalog/contract/governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | mgmt:subdomain/governance | - |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-technical-team | consumes | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | mgmt:subdomain/governance | - |

### tech:tools/operations/cross-team-improvement-sharing

File: `ontologies/technical/tools/operations/cross-team-improvement-sharing.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/cross-team-improvement-sharing.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| cross-team-improvement-sharing/list-improvements-to-show | query | no | - | - |
| cross-team-improvement-sharing/hand-over-improvements-for-walk | command | yes | P4 proposed; G3 proposed | `tech.undecided.improvement-sharing-limits-not-defined` draft |
| cross-team-improvement-sharing/record-lesson-from-walk | command | yes | P4 proposed; G3 proposed | `tech.undecided.improvement-sharing-limits-not-defined` draft |

### tech:tools/operations/emergency-referral-and-response

File: `ontologies/technical/tools/operations/emergency-referral-and-response.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/emergency-referral-and-response.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| emergency-referral-and-response/propose-emergency-referral | command | yes | P1 part proposed; G3 proposed | `tech.undecided.emergency-referral-matter-kind` draft; `mgmt.undecided.emergency-declaration-criteria` draft |
| emergency-referral-and-response/hand-over-emergency-referral | command | yes | P1 part proposed; P2 proposed; G3 proposed | `tech.not-ready.emergency-referral-not-judged-by-a-person` draft; `tech.undecided.emergency-referral-matter-kind` draft; `mgmt.undecided.emergency-declaration-criteria` draft |
| emergency-referral-and-response/record-emergency-outcome | command | yes | - | - |
| emergency-referral-and-response/record-binding-decision-action | command | yes | - | `mgmt.undecided.emergency-binding-decision-scope` draft; `tech.undecided.binding-decision-needs-production-operation` draft |
| emergency-referral-and-response/read-emergency-referral | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/emergency-referral-and-response/emergency-referral | emits | Emergency referrals to the Management Team | mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-technical-team | consumes | That the referred matter is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination | mgmt:subdomain/enterprise-risk | - |

### tech:tools/operations/escalation-to-management

File: `ontologies/technical/tools/operations/escalation-to-management.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/escalation-to-management.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| escalation-to-management/propose-escalation | command | no | - | - |
| escalation-to-management/record-facilitation-request | command | no | - | - |
| escalation-to-management/record-facilitation-request-closed | command | no | - | `tech.not-found.facilitation-request-not-recorded` draft |
| escalation-to-management/hand-over-escalation | command | no | - | - |
| escalation-to-management/record-escalation-outcome | command | no | - | - |
| escalation-to-management/withdraw-escalation | command | no | - | - |
| escalation-to-management/read-escalation | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/escalation-to-management/hiring-decision-escalated | emits | Hiring decisions escalated when consensus is still not reached after facilitation | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | mgmt:subdomain/governance | - |
| tech:event/escalation-to-management/matter-escalated | emits | A matter other than a hiring decision that the team still cannot agree after Business Support's facilitation | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | mgmt:subdomain/governance | - |
| tech:event/escalation-to-management/escalation-withdrawn | emits | That the escalated matter is settled in the team, and when; nothing more | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's decision on the escalated matter, saying whether it was a hiring decision (input) or not (binding) | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | That the escalated matter has stalled, and which step it is at | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board of directors' answer on the team's matter, given on the Management Team's referral | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's input on an escalated hiring decision (K-03), which goes back to the team's own consensus | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | That the escalated hiring decision has stalled, and which step it is at | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board of directors' answer on the escalated hiring decision, given on the Management Team's referral; input too | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | mgmt:subdomain/governance | - |
| bss:event/consensus-facilitation/help-ended | consumes | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation | bss:subdomain/consensus-facilitation-escalation-support | - |

### tech:tools/operations/hiring-within-corporate-procedures

File: `ontologies/technical/tools/operations/hiring-within-corporate-procedures.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/hiring-within-corporate-procedures.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| hiring-within-corporate-procedures/check-hire-readiness | query | yes | - | `mgmt.undecided.hiring-procedures-not-defined` draft |
| hiring-within-corporate-procedures/propose-hire-hand-over | command | yes | - | `mgmt.undecided.hiring-procedures-not-defined` draft |
| hiring-within-corporate-procedures/approve-hire-hand-over | command | yes | G3 proposed | - |
| hiring-within-corporate-procedures/hand-over-selected-hire | command | yes | G2 proposed; G3 proposed | `tech.not-ready.hand-over-not-approved` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/new-hire-intake/hire-approved | consumes | The hire approval | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/new-hire-intake/hire-declined-on-condition | consumes | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/new-hire-intake/selected-person-withdrew | consumes | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | mgmt:subdomain/talent-acquisition | - |

### tech:tools/operations/member-selection

File: `ontologies/technical/tools/operations/member-selection.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/common-member-selection.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-selection/request-screening | command | no | - | - |
| member-selection/request-training | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/member-selection/candidate-screening-requested | emits | Screening request | bss:catalog/contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates | bss:subdomain/candidate-screening-support | - |
| tech:event/member-selection/hiring-practice-training-requested | emits | Request for training | bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training | bss:subdomain/people-practice-training-materials | - |

### tech:tools/operations/membership-change-handling

File: `ontologies/technical/tools/operations/membership-change-handling.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/membership-change-handling.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| membership-change-handling/record-resignation | command | yes | G7 proposed | `tech.undecided.membership-change-route-not-defined` draft |
| membership-change-handling/hand-over-resignation | command | yes | G7 proposed | `tech.withdrawn.resignation-withdrawn-by-member` draft |
| membership-change-handling/record-membership-change | command | yes | G3 part proposed; G7 proposed | `tech.undecided.transfer-move-date` draft; `tech.undecided.membership-change-route-not-defined` draft |
| membership-change-handling/read-membership-change | query | no | - | - |
| membership-change-handling/issue-member-count | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/membership-change-handling/team-members-resignation | emits | A team member's resignation, passed on for the employment side | tech:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | mgmt:subdomain/employment-separation | - |

### tech:tools/operations/placed-person-admission

File: `ontologies/technical/tools/operations/placed-person-admission.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/placed-person-admission.md`. Mode human-only, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| placed-person-admission/record-admission | command | no | G1 part proposed | - |
| placed-person-admission/record-decline | command | no | G1 part proposed | - |
| placed-person-admission/record-decline-record-legal-hold | command | yes | - | - |
| placed-person-admission/dispose-decline-record | command | yes | - | `tech.declined.decline-record-under-legal-hold` draft; `tech.not-ready.decline-record-retention-period-not-passed` draft |
| placed-person-admission/read-admission-status | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/placed-person-admission/placement-declined | emits | That the team declines the placed person, with the team-level reason and its statement on a further ask | tech:catalog/contract/membership-hiring-to-talent-acquisition-declined-placement | mgmt:subdomain/talent-acquisition | - |

### tech:tools/operations/profit-share-allocation

File: `ontologies/technical/tools/operations/profit-share-allocation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/profit-share-allocation.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| profit-share-allocation/read-allocation-status | query | no | - | `tech.not-found.no-profit-share-allocation` draft |
| profit-share-allocation/record-allocation-proposal | command | yes | G4 proposed | `tech.not-permitted.profit-share-allocation-by-ai-agent` draft; `tech.undecided.profit-share-allocation-basis-not-defined` draft; `tech.undecided.profit-share-use-not-defined` draft; `tech.undecided.profit-share-coverage-on-membership-change` draft; `tech.undecided.allocation-total-against-calculated-share` draft |
| profit-share-allocation/record-agreed-allocation | command | yes | G4 proposed | `mgmt.undecided.personal-stake-in-decision` draft; `tech.not-permitted.profit-share-allocation-by-ai-agent` draft |
| profit-share-allocation/hand-over-agreed-allocation | command | no | - | `tech.not-permitted.profit-share-allocation-by-ai-agent` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/profit-share-allocation/bonus-allocations-agreed | emits | The Technical Team's allocation for a period, for payout: the person, the amount and the allocating team, with its stated basis | tech:catalog/contract/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations | mgmt:subdomain/payroll-benefits | - |
| bss:event/profit-participation-calculation/profit-participation-issued | consumes | A team's profit participation, calculated under the profit participation rules in force (for the Technical Team: its share of total company profits for the period, one per period) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation | bss:subdomain/product-economics-profit-participation | - |

### tech:tools/operations/progress-tracking

File: `ontologies/technical/tools/operations/progress-tracking.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/progress-tracking.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| progress-tracking/record-work-status | command | yes | P3 proposed; G2 proposed; G3 proposed | `tech.provider-unavailable.work-status-not-readable` draft; `tech.undecided.work-systems-for-tracking-not-defined` draft; `tech.undecided.tracked-status-found-wrong-at-review` draft |
| progress-tracking/publish-team-progress | command | yes | P3 proposed; G1 proposed; G2 proposed; G3 proposed | `tech.undecided.member-progress-visibility-not-defined` draft |
| progress-tracking/list-team-progress | query | no | G1 proposed; G2 proposed | `tech.undecided.member-progress-visibility-not-defined` draft |
| progress-tracking/check-delivered-work-against-commitments | query | yes | - | `tech.not-found.no-matched-work-for-member` draft; `tech.undecided.member-progress-visibility-not-defined` draft |

### tech:tools/operations/responsibility-allocation

File: `ontologies/technical/tools/operations/responsibility-allocation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/responsibility-allocation.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| responsibility-allocation/read-allocation | query | yes | - | - |
| responsibility-allocation/check-allocation-load-and-gaps | query | yes | - | - |
| responsibility-allocation/record-allocation | command | no | - | - |

### tech:tools/operations/responsibility-cover-planning

File: `ontologies/technical/tools/operations/responsibility-cover-planning.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/responsibility-cover-planning.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| responsibility-cover-planning/list-single-holder-dependencies | query | yes | - | - |
| responsibility-cover-planning/propose-cover-arrangement | command | yes | - | `tech.undecided.long-absence-not-defined` draft; `tech.undecided.absence-notice-route` draft |
| responsibility-cover-planning/approve-cover-arrangement | command | no | - | `tech.not-ready.cover-not-agreed` draft |
| responsibility-cover-planning/record-cover-gap | command | yes | - | - |
| responsibility-cover-planning/request-emergency-access | command | yes | - | - |
| responsibility-cover-planning/record-emergency-access-use | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/responsibility-cover-planning/emergency-access-requested | emits | The request to use emergency access | mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access | mgmt:subdomain/workplace-technology-support | - |
| mgmt:event/break-glass-access-custody/emergency-access-used | consumes | That emergency access was used: the account, the date of the use and that the account was handed to an authorised holder | mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access | mgmt:subdomain/workplace-technology-support | - |

### tech:tools/operations/team-decision-record-keeping

File: `ontologies/technical/tools/operations/team-decision-record-keeping.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/team-decision-record-keeping.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-decision-record-keeping/record-team-decision | command | yes | G7 proposed | `tech.undecided.non-team-outcome-in-decision-record` draft; `tech.undecided.decision-revisiting` draft |
| team-decision-record-keeping/list-team-decisions | query | yes | - | `tech.undecided.decision-record-access` draft |
| team-decision-record-keeping/read-team-decision | query | yes | - | `tech.not-found.team-decision-not-recorded` draft; `tech.undecided.decision-record-access` draft |
| team-decision-record-keeping/record-legal-hold | command | yes | - | `tech.not-found.team-decision-not-recorded` draft |
| team-decision-record-keeping/dispose-decision-record | command | yes | - | `tech.not-found.team-decision-not-recorded` draft; `tech.undecided.decision-record-retention-period` draft |

### tech:tools/operations/team-process-improvement

File: `ontologies/technical/tools/operations/team-process-improvement.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/team-process-improvement.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-process-improvement/list-process-measurements | query | yes | P4 proposed | `tech.undecided.process-measures-not-defined` draft |
| team-process-improvement/propose-process-change | command | yes | - | `tech.undecided.service-review-handover-not-defined` draft |
| team-process-improvement/record-agreed-process-change | command | yes | - | `tech.undecided.service-review-improvement-binding-not-defined` draft |
| team-process-improvement/hand-over-agreed-change-for-sharing | command | no | - | - |

### tech:tools/operations/team-risk-reporting

File: `ontologies/technical/tools/operations/team-risk-reporting.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/team-risk-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-risk-reporting/list-team-risks | query | yes | G6 proposed | - |
| team-risk-reporting/propose-team-risk-report | command | yes | G6 proposed | `tech.not-permitted.member-named-in-team-risk-report` draft; `tech.undecided.team-risk-scope-not-defined` draft |
| team-risk-reporting/approve-team-risk-report | command | yes | G6 proposed | `tech.declined.team-risk-report-not-accepted` draft; `tech.not-permitted.member-named-in-team-risk-report` draft |
| team-risk-reporting/read-team-risk-report | query | yes | G6 proposed | `tech.not-found.no-team-risk-report` draft |
| team-risk-reporting/record-risk-insight | command | no | G6 proposed; G9 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/team-risk-reporting/team-risk-report-approved | emits | The team's risks, reported | mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/risk-insight-sharing/risk-insight-issued | consumes | Insight from Enterprise risk that concerns the team's reported risks | mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report | mgmt:subdomain/enterprise-risk | - |

### tech:tools/operations/team-work-planning

File: `ontologies/technical/tools/operations/team-work-planning.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/team-work-planning.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-work-planning/read-work-plan | query | yes | - | - |
| team-work-planning/check-fixed-dates | query | no | - | - |
| team-work-planning/propose-work-plan-draft | command | yes | - | - |
| team-work-planning/record-work-plan | command | yes | - | - |

### tech:tools/operations/tmlu-negotiation

File: `ontologies/technical/tools/operations/tmlu-negotiation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/tmlu-negotiation.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-negotiation/read-negotiation-status | query | no | - | - |
| tmlu-negotiation/record-negotiation-opened | command | no | G4 proposed | `tech.not-permitted.tmlu-negotiation-by-ai-agent` draft |
| tmlu-negotiation/record-negotiation-concluded | command | yes | G4 proposed | `tech.not-permitted.tmlu-negotiation-by-ai-agent` draft |

### tech:tools/operations/tmlu-record-keeping

File: `ontologies/technical/tools/operations/tmlu-record-keeping.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/tmlu-record-keeping.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-record-keeping/record-agreed-tmlu | command | yes | - | - |
| tmlu-record-keeping/read-tmlu-record | query | yes | - | `tech.not-found.tmlu-record-not-found` draft |
| tmlu-record-keeping/check-tmlu-record | query | no | - | `tech.not-found.tmlu-record-not-found` draft |
| tmlu-record-keeping/record-tmlu-record-closed | command | yes | - | `tech.not-found.tmlu-record-not-found` draft |
| tmlu-record-keeping/record-legal-hold | command | yes | - | `tech.not-found.tmlu-record-not-found` draft |
| tmlu-record-keeping/dispose-tmlu-record | command | yes | - | `tech.not-found.tmlu-record-not-found` draft |
| tmlu-record-keeping/hand-over-tmlu-original | command | yes | - | `tech.not-found.tmlu-record-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/termination-decision/case-start-notified | consumes | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-tech-responsibilities-tmlus-case-start-notice | mgmt:subdomain/employment-separation | - |
| tech:event/tmlu-record-keeping/tmlu-original-handed-over | emits | The original of the member's TMLU, handed over when a termination case concerning the member has started; the team keeps a marked copy | tech:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu | mgmt:subdomain/governance | - |

### tech:tools/operations/tmlu-review

File: `ontologies/technical/tools/operations/tmlu-review.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/tmlu-review.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-review/check-commitment-evidence | query | yes | - | `tech.not-found.tmlu-record-not-found` draft |
| tmlu-review/record-review-result | command | yes | G1 proposed | `tech.not-found.tmlu-record-not-found` draft; `tech.undecided.tmlu-review-interval-not-set` draft; `tech.undecided.tmlu-revision-route-not-defined` draft; `tech.undecided.tmlu-review-conduct-not-defined` draft |
| tmlu-review/read-review-status | query | no | - | `tech.not-found.tmlu-record-not-found` draft |

### tech:tools/operations/work-coordination

File: `ontologies/technical/tools/operations/work-coordination.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/work-coordination.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| work-coordination/list-dependencies-and-hand-offs | query | no | G2 proposed | - |
| work-coordination/notify-dependency-or-hand-off-due | event | yes | P2 part proposed; G1 proposed | `tech.not-found.work-dependency-not-in-plan` draft |
| work-coordination/record-dependency-met | command | no | P2 part proposed; G2 proposed | `tech.not-found.work-dependency-not-in-plan` draft |
| work-coordination/record-priority-clash | command | no | P2 part proposed | `tech.not-found.work-dependency-not-in-plan` draft |
| work-coordination/record-agreed-priorities | command | yes | - | - |
| work-coordination/record-decision-dependencies | command | yes | G6 proposed | `tech.not-found.team-decision-not-recorded` draft; `mgmt.undecided.emergency-binding-decision-scope` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| tech:event/profit-share-allocation/bonus-allocations-agreed | consumes | The Technical Team's allocation for a period, for payout: the person, the amount and the allocating team, with its stated basis | tech:catalog/contract/team-budget-profit-share-allocation-to-payroll-benefits-bonus-allocations | ontologies/management/tools/operations/bonus-payout.yaml | mgmt-human-resources |
| tech:event/responsibility-cover-planning/emergency-access-requested | consumes | The request to use emergency access | mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access | ontologies/management/tools/operations/break-glass-access-custody.yaml | mgmt-shared-operations |
| mgmt:event/break-glass-access-custody/emergency-access-used | emits | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access | ontologies/management/tools/operations/break-glass-access-custody.yaml | mgmt-shared-operations |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-technical-team | emits | The code of conduct in force | mgmt:catalog/contract/governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/management/tools/operations/code-of-conduct-stewardship.yaml | mgmt-strategy-governance |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-technical-team | emits | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-tech-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/management/tools/operations/conflict-of-interest-rule-setting.yaml | mgmt-strategy-governance |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-technical-team | emits | That the referred matter is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml | mgmt-risk-compliance |
| tech:event/emergency-referral-and-response/emergency-referral | consumes | An emergency referral from the Technical Team, for an incident in its own tooling | mgmt:catalog/contract/enterprise-risk-to-tech-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml | mgmt-risk-compliance |
| tech:event/team-risk-reporting/team-risk-report-approved | consumes | The approved report of the Technical Team's risks for the quarter, or 'no risk', in the team's own terms | mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| tech:event/escalation-to-management/hiring-decision-escalated | consumes | Hiring decisions the Technical Team escalated when consensus is still not reached after facilitation | tech:catalog/contract/consensus-decisions-escalation-to-governance-hiring-decisions-escalated | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| tech:event/escalation-to-management/matter-escalated | consumes | A matter other than a hiring decision that the Technical Team still cannot agree after Business Support's facilitation | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| tech:event/escalation-to-management/escalation-withdrawn | consumes | That the Technical Team's escalated matter is settled in the team, and when; nothing more | tech:catalog/contract/consensus-decisions-escalation-to-governance-escalated-matters | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/new-hire-intake/hire-approved | emits | The hire approval | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/hire-declined-on-condition | emits | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/selected-person-withdrew | emits | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-tech-membership-hiring-hire-outcomes | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| tech:event/membership-change-handling/team-members-resignation | consumes | A team member's resignation, passed on for the employment side | tech:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | ontologies/management/tools/operations/offboarding.yaml | mgmt-human-resources |
| mgmt:event/risk-insight-sharing/risk-insight-issued | emits | The risk insight that concerns the receiving team, for the quarter or the follow-up; no personal data | mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report | ontologies/management/tools/operations/risk-insight-sharing.yaml | mgmt-risk-compliance |
| tech:event/placed-person-admission/placement-declined | consumes | That the team declines the placed person, with the team-level reason and its statement on a further ask | tech:catalog/contract/membership-hiring-to-talent-acquisition-declined-placement | ontologies/management/tools/operations/technical-team-placement.yaml | mgmt-human-resources |
| mgmt:event/termination-decision/case-start-notified | emits | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-tech-responsibilities-tmlus-case-start-notice | ontologies/management/tools/operations/termination-decision.yaml | mgmt-human-resources |
| tech:event/tmlu-record-keeping/tmlu-original-handed-over | consumes | The original of the member's TMLU, handed over when a termination case concerning the member has started; the team keeps a marked copy | tech:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu | ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml | mgmt-strategy-governance |
| bss:event/consensus-facilitation/help-ended | emits | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation | ontologies/business-support/tools/operations/consensus-facilitation.yaml | bss-coaching-advice |
| tech:event/member-selection/hiring-practice-training-requested | consumes | Request for training | bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/hiring-and-interviewing-training/training-delivered | emits | Training delivered | bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/hiring-and-interviewing-training/current-materials | emits | Current hiring and interviewing materials | bss:catalog/contract/people-practice-training-materials-to-tech-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| tech:event/member-selection/candidate-screening-requested | consumes | Screening request | bss:catalog/contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/preliminary-candidate-screening.yaml | bss-people-enablement |
| bss:event/preliminary-candidate-screening/screened-candidates | emits | Screened candidates | bss:catalog/contract/candidate-screening-support-to-tech-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/preliminary-candidate-screening.yaml | bss-people-enablement |
| bss:event/profit-participation-calculation/profit-participation-issued | emits | The Technical Team's profit participation, calculated under the profit participation rules in force (one per team per period; Q-054) | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation | ontologies/business-support/tools/operations/profit-participation-calculation.yaml | bss-financial-advisory |
| bss:event/team-usage-reporting/usage-report | emits | A team's usage report for a reporting period, as information and never as a charge | bss:catalog/contract/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports | ontologies/business-support/tools/operations/team-usage-reporting.yaml | bss-service-management |
