# Round 7 review list: pt-management-a

13 tool designs of your own (59 operations); 45 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/commitment-and-capacity-matching

File: `ontologies/product-team/tools/operations/commitment-and-capacity-matching.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/commitment-and-capacity-matching.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| commitment-and-capacity-matching/read-commitment-matches | query | yes | - | `pt.not-found.commitment-match-not-found` draft; `pt.undecided.budget-input-from-matching` draft |
| commitment-and-capacity-matching/propose-commitment-match | command | yes | - | `pt.undecided.unmatched-work-not-defined` draft; `pt.undecided.member-capacity-not-defined` draft |
| commitment-and-capacity-matching/approve-commitment-match | command | yes | - | `pt.not-ready.commitment-match-not-approved` draft |

### pt:tools/operations/conflict-of-interest-handling

File: `ontologies/product-team/tools/operations/conflict-of-interest-handling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/conflict-of-interest-handling.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| conflict-of-interest-handling/check-known-stakes | query | yes | G3 proposed | `pt.undecided.known-stakes-not-defined` draft |
| conflict-of-interest-handling/record-declared-interest | command | yes | G3 proposed | `pt.undecided.undeclared-or-late-stake` draft |
| conflict-of-interest-handling/record-rule-applied | command | no | - | `pt.not-found.declared-interest-not-found` draft |
| conflict-of-interest-handling/read-declared-interests | query | no | - | `pt.not-found.declared-interest-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-product-teams | consumes | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | mgmt:subdomain/governance | - |

### pt:tools/operations/consensus-decision-making

File: `ontologies/product-team/tools/operations/consensus-decision-making.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/consensus-decision-making.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| consensus-decision-making/request-team-decision | command | yes | - | - |
| consensus-decision-making/record-consensus-outcome | command | yes | - | - |
| consensus-decision-making/check-team-decision | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-product-teams | consumes | The code of conduct in force | mgmt:catalog/contract/governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | mgmt:subdomain/governance | - |

### pt:tools/operations/cross-team-improvement-sharing

File: `ontologies/product-team/tools/operations/cross-team-improvement-sharing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/cross-team-improvement-sharing.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| cross-team-improvement-sharing/list-improvements-to-show | query | no | - | - |
| cross-team-improvement-sharing/propose-improvement-to-show | command | yes | P4 proposed | `pt.undecided.walk-material-confidentiality` draft |
| cross-team-improvement-sharing/record-walk-lesson | command | yes | - | `pt.undecided.walk-material-confidentiality` draft |
| cross-team-improvement-sharing/hand-over-walk-lesson-for-decision | command | no | - | - |

### pt:tools/operations/deadlock-escalation

File: `ontologies/product-team/tools/operations/deadlock-escalation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/deadlock-escalation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| deadlock-escalation/propose-escalation | command | no | - | - |
| deadlock-escalation/hand-over-escalation | command | no | - | - |
| deadlock-escalation/withdraw-escalation | command | no | - | `pt.not-found.no-escalated-issue` draft |
| deadlock-escalation/record-escalation-outcome | command | yes | - | `pt.not-found.no-escalated-issue` draft |
| deadlock-escalation/read-escalation | query | no | - | `pt.not-found.no-escalated-issue` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/deadlock-escalation/issue-escalated | emits | That the team has an issue it cannot resolve by consensus, set out in P-35's six items | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | mgmt:subdomain/governance | - |
| pt:event/deadlock-escalation/escalation-withdrawn | emits | That the escalated matter is settled in the team, and when; nothing more | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | consumes | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | consumes | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | mgmt:subdomain/governance | - |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | consumes | Only that a team's escalated matter has stalled and which step it is at | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | mgmt:subdomain/governance | - |

### pt:tools/operations/emergency-referral-and-response

File: `ontologies/product-team/tools/operations/emergency-referral-and-response.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/emergency-referral-and-response.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| emergency-referral-and-response/propose-referral | command | yes | G3 proposed | `mgmt.undecided.emergency-declaration-criteria` draft; `pt.undecided.emergency-referral-content` draft |
| emergency-referral-and-response/hand-over-referral | command | yes | G3 proposed | `pt.not-ready.emergency-referral-not-judged-by-a-person` draft; `mgmt.undecided.emergency-declaration-criteria` draft; `pt.undecided.emergency-referral-decision-without-consensus` draft; `pt.undecided.action-pending-emergency-declaration` draft; `pt.undecided.security-incident-referral-route` draft; `pt.undecided.emergency-referral-content` draft |
| emergency-referral-and-response/record-management-answer | command | yes | G4 proposed | `pt.not-found.emergency-referral-not-found` draft; `mgmt.undecided.emergency-binding-decision-scope` draft |
| emergency-referral-and-response/read-referral | query | no | G4 proposed | `pt.not-found.emergency-referral-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/emergency-referral-and-response/emergency-referred | emits | That the team has a situation that crosses teams or cannot wait for consensus, and what is known of it | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-product-team | consumes | That the referred incident is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team | consumes | That the declared emergency is closed | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | mgmt:subdomain/enterprise-risk | - |

### pt:tools/operations/facilitation-and-mediation-requests

File: `ontologies/product-team/tools/operations/facilitation-and-mediation-requests.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/facilitation-and-mediation-requests.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| facilitation-and-mediation-requests/read-help-request | query | no | - | `pt.not-found.help-request-not-found` draft |
| facilitation-and-mediation-requests/request-help | command | yes | - | `pt.undecided.help-request-content` draft |
| facilitation-and-mediation-requests/withdraw-help-request | command | yes | - | `pt.not-found.help-request-not-found` draft; `bss.undecided.service-request-withdrawn-or-changed` draft |
| facilitation-and-mediation-requests/record-help-request-closed | command | no | - | `pt.not-found.help-request-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/consensus-facilitation/help-ended | consumes | Business Support's report that the help asked for has ended; never anything said | bss:catalog/contract/consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation | bss:subdomain/consensus-facilitation-escalation-support | - |
| bss:event/disagreement-mediation/help-ended | consumes | Business Support's report that the help asked for has ended; never anything said | bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching | bss:subdomain/mediation-conflict-resolution | - |

### pt:tools/operations/long-absence-cover

File: `ontologies/product-team/tools/operations/long-absence-cover.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/long-absence-cover.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| long-absence-cover/read-cover-plan | query | yes | - | `pt.not-found.cover-plan-not-found` draft |
| long-absence-cover/propose-cover-plan | command | yes | - | `pt.undecided.long-absence-not-defined` draft |
| long-absence-cover/record-cover-arrangement | command | yes | - | `pt.undecided.cover-effect-on-tmlu` draft |
| long-absence-cover/hand-over-uncovered-responsibility | command | no | - | - |
| long-absence-cover/record-hand-back | command | yes | - | `pt.undecided.hand-back-on-return-not-defined` draft; `pt.undecided.cover-effect-on-tmlu` draft |
| long-absence-cover/record-cover-ended-after-non-return | command | no | - | `pt.not-found.cover-plan-not-found` draft |

### pt:tools/operations/mandatory-change-planning

File: `ontologies/product-team/tools/operations/mandatory-change-planning.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/mandatory-change-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mandatory-change-planning/propose-plan | command | yes | G2 proposed | `mgmt.undecided.mandatory-change-method-and-tooling-route` draft |
| mandatory-change-planning/approve-plan | command | yes | P2 proposed; G1 proposed | `pt.declined.work-plan-not-accepted` draft; `pt.undecided.work-plan-approval-by-members` draft |
| mandatory-change-planning/propose-progress-report | command | yes | G2 proposed | `pt.undecided.mandatory-change-progress-content` draft; `mgmt.undecided.fixed-date-choice-and-change` draft; `mgmt.undecided.missed-fixed-date-handling` draft |
| mandatory-change-planning/approve-progress-report | command | yes | - | `pt.undecided.mandatory-change-progress-content` draft; `mgmt.undecided.missed-fixed-date-handling` draft |
| mandatory-change-planning/read-plan | query | no | G2 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/mandatory-change-planning/progress-reported | emits | How far the team has come toward making and showing the change by the fixed date | mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates | mgmt:subdomain/shared-services-management | - |
| mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published | consumes | The declared mandatory change and its fixed date | mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates | mgmt:subdomain/shared-services-management | - |

### pt:tools/operations/member-departure-handling

File: `ontologies/product-team/tools/operations/member-departure-handling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/member-departure-handling.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-departure-handling/record-resignation | command | yes | G8 proposed | - |
| member-departure-handling/record-departure-notice | command | no | - | - |
| member-departure-handling/hand-over-resignation | command | yes | G8 proposed | `pt.withdrawn.resignation-withdrawn-by-member` draft |
| member-departure-handling/read-departure | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/member-departure-handling/team-members-resignation | emits | A team member's resignation, passed on for the employment side | pt:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | mgmt:subdomain/employment-separation | - |

### pt:tools/operations/member-exchange

File: `ontologies/product-team/tools/operations/member-exchange.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/member-exchange.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-exchange/record-exchange-proposal | command | yes | G6 proposed | `pt.undecided.member-exchange-procedure` draft |
| member-exchange/record-exchange-outcome | command | yes | G6 proposed | `pt.undecided.member-exchange-procedure` draft |
| member-exchange/read-agreed-exchange | query | yes | G6 proposed | `pt.not-found.agreed-exchange-not-found` draft |

### pt:tools/operations/member-removal-from-team

File: `ontologies/product-team/tools/operations/member-removal-from-team.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/member-removal-from-team.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-removal-from-team/record-removal-raised | command | no | G4 proposed | - |
| member-removal-from-team/record-member-removed | command | yes | G4 proposed | `pt.undecided.removal-referral-not-agreed` draft; `pt.undecided.tmlu-record-on-member-leaving` draft |
| member-removal-from-team/check-removal | query | no | - | `pt.not-found.removal-not-found` draft |

### pt:tools/operations/member-selection-and-hiring

File: `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/member-selection-and-hiring.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| member-selection-and-hiring/check-selection-readiness | query | no | - | - |
| member-selection-and-hiring/list-candidates | query | yes | - | - |
| member-selection-and-hiring/read-fitting-recruiting-partners | query | yes | G14 part proposed | - |
| member-selection-and-hiring/request-partner-search | command | yes | G14 part proposed | - |
| member-selection-and-hiring/request-partner-engagement-help | command | yes | G14 part proposed | - |
| member-selection-and-hiring/record-team-selection | command | yes | - | - |
| member-selection-and-hiring/hand-over-selected-hire | command | yes | - | - |
| member-selection-and-hiring/request-screening | command | no | - | - |
| member-selection-and-hiring/request-training | command | no | - | - |
| member-selection-and-hiring/record-hire-outcome | command | no | - | - |
| member-selection-and-hiring/record-hiring-ended | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/member-selection-and-hiring/selected-hire-handed-over | emits | The selected person's identity and the published role the person was selected for | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | mgmt:subdomain/talent-acquisition | - |
| pt:event/member-selection-and-hiring/partner-search-requested | emits | Request to find recruiting partners | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | bss:subdomain/recruiting-partner-sourcing | - |
| pt:event/member-selection-and-hiring/partner-engagement-help-requested | emits | Request for help engaging a partner, with the chosen partner | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | bss:subdomain/recruiting-partner-sourcing | - |
| bss:event/recruiting-partner-search/partner-recommendation-approved | consumes | Fitting recruiting partners, with the sourcing advice and the check results | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | bss:subdomain/recruiting-partner-sourcing | - |
| bss:event/recruiting-partner-engagement-support/partner-contract-signed | consumes | Signed partner contract | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | bss:subdomain/recruiting-partner-sourcing | - |
| pt:event/member-selection-and-hiring/screening-requested | emits | Screening request | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | bss:subdomain/candidate-screening-support | - |
| pt:event/member-selection-and-hiring/training-requested | emits | Request for training | bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training | bss:subdomain/people-practice-training-materials | - |
| pt:event/member-selection-and-hiring/hiring-ended | emits | End of the hiring, for the vacancy only, with its reason (taken on, vacancy withdrawn, or given up with nobody selected) | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | bss:subdomain/candidate-screening-support | - |
| bss:event/preliminary-candidate-screening/screened-candidates | consumes | Screened candidates | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | bss:subdomain/candidate-screening-support | - |
| mgmt:event/new-hire-intake/hire-approved | consumes | The hire approval | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/new-hire-intake/hire-declined-on-condition | consumes | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/new-hire-intake/selected-person-withdrew | consumes | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/new-hire-intake/employee-handed-back | consumes | The employee, handed back to the team | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | mgmt:subdomain/talent-acquisition | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| pt:event/responsibility-allocation/emergency-access-requested | consumes | The request to use emergency access | mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access | ontologies/management/tools/operations/break-glass-access-custody.yaml | mgmt-shared-operations |
| mgmt:event/break-glass-access-custody/emergency-access-used | emits | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access | ontologies/management/tools/operations/break-glass-access-custody.yaml | mgmt-shared-operations |
| mgmt:event/code-of-conduct-stewardship/code-in-force-for-product-teams | emits | The code of conduct in force | mgmt:catalog/contract/governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/management/tools/operations/code-of-conduct-stewardship.yaml | mgmt-strategy-governance |
| mgmt:event/conditions-of-employment-publication/conditions-published | emits | The published conditions of employment, each with its source | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/management/tools/operations/conditions-of-employment-publication.yaml | mgmt-human-resources |
| mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-product-teams | emits | The conflict-of-interest rule in force | mgmt:catalog/contract/governance-to-pt-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule | ontologies/management/tools/operations/conflict-of-interest-rule-setting.yaml | mgmt-strategy-governance |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-product-team | emits | That the referred incident is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml | mgmt-risk-compliance |
| mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team | emits | That the emergency the Product Team referred is closed in Enterprise risk, so its binding decisions no longer prevail | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml | mgmt-risk-compliance |
| pt:event/emergency-referral-and-response/emergency-referred | consumes | That a Product Team has a situation that crosses teams or cannot wait for consensus, and what is known of it | mgmt:catalog/contract/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination | ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml | mgmt-risk-compliance |
| mgmt:event/escalated-deadlock-resolution/management-decision-returned | emits | The Management Team's decision on a team's escalated matter, and whether it binds or, on a hiring decision, is input only | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/board-answer-returned | emits | The board's answer on a team's matter the Management Team could not agree, and whether it binds or, on a hiring decision, is input only | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/escalated-deadlock-resolution/escalation-stalled | emits | Only that a team's escalated matter has stalled and which step it is at | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| pt:event/deadlock-escalation/issue-escalated | consumes | That a Product Team has an issue it cannot resolve by consensus, what the issue is and which steps have been taken | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| pt:event/deadlock-escalation/escalation-withdrawn | consumes | That the Product Team reached consensus itself after escalating, and when; nothing else | pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations | ontologies/management/tools/operations/escalated-deadlock-resolution.yaml | mgmt-strategy-governance |
| mgmt:event/hiring-procedures/hiring-procedures-published | emits | The published hiring procedures | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/management/tools/operations/hiring-procedures.yaml | mgmt-human-resources |
| mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published | emits | The declared mandatory change and its fixed date | mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates | ontologies/management/tools/operations/mandatory-cross-team-change-coordination.yaml | mgmt-shared-operations |
| pt:event/mandatory-change-planning/progress-reported | consumes | A team's progress | mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates | ontologies/management/tools/operations/mandatory-cross-team-change-coordination.yaml | mgmt-shared-operations |
| pt:event/member-selection-and-hiring/selected-hire-handed-over | consumes | The selected hire and the published role the person was selected for | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/hire-approved | emits | The hire approval | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/hire-declined-on-condition | emits | The decline and the condition it rests on | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/employee-handed-back | emits | The employee, handed back to the team | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| mgmt:event/new-hire-intake/selected-person-withdrew | emits | That the selected person withdrew | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/management/tools/operations/new-hire-intake.yaml | mgmt-human-resources |
| pt:event/member-departure-handling/team-members-resignation | consumes | A team member's resignation, passed on for the employment side | pt:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation | ontologies/management/tools/operations/offboarding.yaml | mgmt-human-resources |
| mgmt:event/risk-insight-sharing/risk-insight-issued | emits | The risk insight that concerns the receiving team, for the quarter or the follow-up; no personal data | mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report | ontologies/management/tools/operations/risk-insight-sharing.yaml | mgmt-risk-compliance |
| mgmt:event/role-and-pay-frameworks/roles-and-rates-published | emits | The published roles and their base pay rates | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | ontologies/management/tools/operations/role-and-pay-frameworks.yaml | mgmt-human-resources |
| mgmt:event/termination-decision/case-start-notified | emits | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-pt-responsibilities-tmlus-case-start-notice | ontologies/management/tools/operations/termination-decision.yaml | mgmt-human-resources |
| pt:event/tmlu-record-keeping/tmlu-original-handed-over | consumes | The member's original TMLU record, with the fact and date of the hand-over, for a termination case | pt:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu | ontologies/management/tools/operations/tmlu-procedure-stewardship.yaml | mgmt-strategy-governance |
| bss:event/consensus-facilitation/help-ended | emits | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation | ontologies/business-support/tools/operations/consensus-facilitation.yaml | bss-coaching-advice |
| bss:event/disagreement-mediation/help-ended | emits | That the help has ended | bss:catalog/contract/mediation-conflict-resolution-to-consensus-decisions-escalation-conflict-coaching | ontologies/business-support/tools/operations/disagreement-mediation.yaml | bss-coaching-advice |
| pt:event/member-selection-and-hiring/training-requested | consumes | Request for training | bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/hiring-and-interviewing-training/current-materials | emits | Current hiring and interviewing materials | bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| bss:event/hiring-and-interviewing-training/training-delivered | emits | Training delivered | bss:catalog/contract/people-practice-training-materials-to-membership-hiring-training | ontologies/business-support/tools/operations/hiring-and-interviewing-training.yaml | bss-people-enablement |
| pt:event/member-selection-and-hiring/hiring-ended | consumes | End of the hiring | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/non-hire-record-disposal.yaml | bss-people-enablement |
| pt:event/member-selection-and-hiring/screening-requested | consumes | Screening request | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/preliminary-candidate-screening.yaml | bss-people-enablement |
| bss:event/preliminary-candidate-screening/screened-candidates | emits | Screened candidates | bss:catalog/contract/candidate-screening-support-to-membership-hiring-screened-candidates | ontologies/business-support/tools/operations/preliminary-candidate-screening.yaml | bss-people-enablement |
| pt:event/member-selection-and-hiring/partner-engagement-help-requested | consumes | Request for help engaging a partner, with the chosen partner | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | ontologies/business-support/tools/operations/recruiting-partner-engagement-support.yaml | bss-people-enablement |
| bss:event/recruiting-partner-engagement-support/partner-contract-signed | emits | Signed partner contract | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | ontologies/business-support/tools/operations/recruiting-partner-engagement-support.yaml | bss-people-enablement |
| bss:event/recruiting-partner-search/partner-recommendation-approved | emits | Fitting recruiting partners, with the sourcing advice | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | ontologies/business-support/tools/operations/recruiting-partner-search.yaml | bss-people-enablement |
| pt:event/member-selection-and-hiring/partner-search-requested | consumes | Request to find recruiting partners | bss:catalog/contract/recruiting-partner-sourcing-to-membership-hiring-fitting-partners | ontologies/business-support/tools/operations/recruiting-partner-search.yaml | bss-people-enablement |
| bss:event/tmlu-commitment-negotiation-support/facilitation-ended | emits | That the facilitation has ended | bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews | ontologies/business-support/tools/operations/tmlu-commitment-negotiation-support.yaml | bss-coaching-advice |
| tech:event/member-transfer-handover/hand-over-made-to-receiving-team | emits | The hand-over to the receiving team | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over | ontologies/technical/tools/operations/member-transfer-handover.yaml | tech-talent-development |
| tech:event/member-transfer-handover/member-declined-move | emits | That the member has declined the move | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over | ontologies/technical/tools/operations/member-transfer-handover.yaml | tech-talent-development |
| tech:event/transfer-candidate-availability/members-available-for-selection | emits | Members available for selection | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection | ontologies/technical/tools/operations/transfer-candidate-availability.yaml | tech-talent-development |
| pt:event/bonus-structure-design/bonus-structure-agreed | emits | The team's bonus structure: the structure the team agreed by consensus | pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure | ontologies/product-team/tools/operations/bonus-structure-design.yaml | pt-finance |
| pt:event/work-planning/planned-work | consumes | The work the team has planned for itself, from an approved plan | pt:catalog/contract/project-management-to-product-engineering-planned-work | ontologies/product-team/tools/operations/feature-implementation.yaml | pt-product-development |
| pt:event/roadmap-item-handoff/roadmap-items-handed-off | emits | Roadmap items: agreed improvements, defined and confirmed, to be planned into work | pt:catalog/contract/product-roadmap-improvement-to-project-management-roadmap-items | ontologies/product-team/tools/operations/roadmap-item-handoff.yaml | pt-product-evolution |
