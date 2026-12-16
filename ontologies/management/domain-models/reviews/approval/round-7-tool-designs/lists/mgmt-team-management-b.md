# Round 7 review list: mgmt-team-management-b

12 tool designs of your own (50 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/own-deadlock-handling

File: `ontologies/management/tools/operations/own-deadlock-handling.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/own-deadlock-handling.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| own-deadlock-handling/record-deadlock | command | no | G8 proposed | - |
| own-deadlock-handling/request-deadlock-coaching | command | yes | G8 proposed | - |
| own-deadlock-handling/record-coaching-outcome | command | no | G8 proposed | - |
| own-deadlock-handling/request-steps-already-taken | command | yes | G8 proposed | - |
| own-deadlock-handling/request-executive-decision | command | yes | G8 proposed | `mgmt.undecided.deadlock-decider-party-to-matter` draft |
| own-deadlock-handling/record-executive-decision | command | yes | G8 proposed; G15 proposed | `mgmt.undecided.reserved-matter-executives-disagree` draft; `mgmt.undecided.deadlock-decider-party-to-matter` draft; `mgmt.undecided.no-consensus-after-direction` draft |
| own-deadlock-handling/hand-over-matter-to-board | command | yes | G8 proposed | - |
| own-deadlock-handling/record-board-answer | command | yes | G8 proposed | `mgmt.undecided.no-consensus-after-direction` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/own-deadlock-handling/steps-already-taken-requested | emits | The request for the steps already taken | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | bss:subdomain/consensus-facilitation-escalation-support | - |
| bss:event/consensus-facilitation/help-ended | consumes | That the help has ended | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | bss:subdomain/consensus-facilitation-escalation-support | - |
| bss:event/escalation-process-history/steps-already-taken | consumes | The steps already taken | bss:catalog/contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching | bss:subdomain/consensus-facilitation-escalation-support | - |

### mgmt:tools/operations/profit-share-allocation

File: `ontologies/management/tools/operations/profit-share-allocation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/profit-share-allocation.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| profit-share-allocation/read-allocation-status | query | no | - | - |
| profit-share-allocation/record-allocation-decision | command | yes | - | `mgmt.undecided.management-profit-share-not-set` draft; `mgmt.undecided.personal-stake-in-decision` draft; `mgmt.undecided.profit-share-allocation-route-to-board` draft |
| profit-share-allocation/record-board-decision | command | yes | - | `mgmt.declined.board-approval-not-given` draft; `mgmt.undecided.profit-share-allocation-route-to-board` draft |
| profit-share-allocation/hand-over-approved-allocation | command | yes | - | `mgmt.undecided.profit-share-use-other-than-payments` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/profit-participation-calculation/profit-participation-issued | consumes | The Management Team's own share of company-wide distributable profit for the period | bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-participation | bss:subdomain/product-economics-profit-participation | - |

### mgmt:tools/operations/progress-tracking

File: `ontologies/management/tools/operations/progress-tracking.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/progress-tracking.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| progress-tracking/record-work-status | command | yes | P2 proposed; G1 proposed; G3 proposed | `mgmt.provider-unavailable.team-work-status-not-readable` draft; `mgmt.undecided.team-work-status-sources-not-defined` draft |
| progress-tracking/publish-team-progress | command | yes | P2 proposed; G1 proposed; G3 proposed | `mgmt.undecided.member-progress-visibility-not-defined` draft; `mgmt.undecided.team-work-slippage-not-defined` draft; `mgmt.undecided.team-progress-review-not-defined` draft |
| progress-tracking/list-team-progress | query | no | G1 proposed | `mgmt.undecided.member-progress-visibility-not-defined` draft |

### mgmt:tools/operations/responsibility-allocation

File: `ontologies/management/tools/operations/responsibility-allocation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/responsibility-allocation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| responsibility-allocation/propose-allocation | command | yes | G2 proposed | `mgmt.undecided.allocation-touching-named-authority` draft; `mgmt.undecided.handing-back-after-long-absence` draft |
| responsibility-allocation/record-allocation | command | yes | G2 proposed | `mgmt.undecided.allocation-touching-named-authority` draft |
| responsibility-allocation/read-allocation | query | no | G2 proposed | - |

### mgmt:tools/operations/responsibility-coverage-review

File: `ontologies/management/tools/operations/responsibility-coverage-review.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/responsibility-coverage-review.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| responsibility-coverage-review/propose-coverage-findings | command | yes | - | `mgmt.undecided.overcommitment-measure` draft |
| responsibility-coverage-review/approve-coverage-findings | command | yes | - | `mgmt.declined.coverage-finding-not-accepted` draft |
| responsibility-coverage-review/read-coverage-findings | query | no | - | `mgmt.not-found.coverage-review-not-made` draft |

### mgmt:tools/operations/responsibility-deputy-cover

File: `ontologies/management/tools/operations/responsibility-deputy-cover.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/responsibility-deputy-cover.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| responsibility-deputy-cover/check-deputy-cover | query | yes | - | `mgmt.undecided.stale-deputy-cover` draft |
| responsibility-deputy-cover/record-deputy | command | yes | - | `mgmt.undecided.no-deputy-available` draft |
| responsibility-deputy-cover/read-deputy-cover | query | yes | - | `mgmt.not-found.deputy-not-named` draft; `mgmt.undecided.long-absence-not-defined` draft |
| responsibility-deputy-cover/record-deputy-activation | command | yes | - | `mgmt.not-found.deputy-not-named` draft; `mgmt.undecided.no-deputy-available` draft; `mgmt.undecided.deputy-cover-and-reallocation-in-long-absence` draft |

### mgmt:tools/operations/team-decision-recording

File: `ontologies/management/tools/operations/team-decision-recording.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-decision-recording.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-decision-recording/record-received-decision | command | yes | - | `mgmt.undecided.executive-outcome-recording` draft; `mgmt.undecided.decision-record-naming-a-person` draft |
| team-decision-recording/record-decision-correction | command | yes | - | - |
| team-decision-recording/propose-decision-reopening | command | yes | - | - |
| team-decision-recording/read-team-decision | query | yes | - | - |
| team-decision-recording/dispose-decision-record | command | yes | - | `mgmt.undecided.decision-record-retention-period` draft |

### mgmt:tools/operations/team-hiring-within-procedures

File: `ontologies/management/tools/operations/team-hiring-within-procedures.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-hiring-within-procedures.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-hiring-within-procedures/request-partner-search | command | yes | - | - |
| team-hiring-within-procedures/request-partner-engagement-help | command | yes | - | - |
| team-hiring-within-procedures/check-hire-readiness | query | yes | - | `mgmt.undecided.hiring-procedures-not-defined` draft; `mgmt.undecided.hire-outside-procedures-budget-or-rate` draft |
| team-hiring-within-procedures/hand-over-selected-member | command | yes | - | `mgmt.undecided.own-hire-conflict-of-interest` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/new-hire-intake/hire-approved | consumes | That the hire was approved against the published conditions of employment | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/new-hire-intake/hire-declined-on-condition | consumes | That the hire was declined, and the published condition it rests on | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | mgmt:subdomain/talent-acquisition | - |
| mgmt:event/new-hire-intake/selected-person-withdrew | consumes | That the selected person withdrew (the fact only, no reason) | mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes | mgmt:subdomain/talent-acquisition | - |

### mgmt:tools/operations/team-process-improvement

File: `ontologies/management/tools/operations/team-process-improvement.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-process-improvement.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-process-improvement/read-process-measures | query | yes | P4 proposed | `mgmt.undecided.own-process-measures-not-defined` draft; `mgmt.undecided.process-measure-names-member` draft |
| team-process-improvement/propose-process-change | command | no | - | - |
| team-process-improvement/record-process-change | command | yes | - | `mgmt.undecided.executive-outcome-carrying-out` draft |
| team-process-improvement/list-process-changes | query | no | - | `mgmt.not-found.process-change-not-found` draft |

### mgmt:tools/operations/team-risk-reporting

File: `ontologies/management/tools/operations/team-risk-reporting.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-risk-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-risk-reporting/list-team-risk-inputs | query | no | - | - |
| team-risk-reporting/propose-team-risk-report | command | yes | - | - |
| team-risk-reporting/record-team-agreement | command | no | - | - |
| team-risk-reporting/hand-over-team-risk-report | command | yes | - | `mgmt.not-found.team-risk-report-not-found` draft |
| team-risk-reporting/read-team-risk-report | query | no | - | `mgmt.not-found.team-risk-report-not-found` draft |
| team-risk-reporting/record-risk-insight | command | yes | - | - |

### mgmt:tools/operations/team-spending-decisions

File: `ontologies/management/tools/operations/team-spending-decisions.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-spending-decisions.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-spending-decisions/read-spending-decision | query | no | - | - |
| team-spending-decisions/propose-spending-case | command | yes | - | `mgmt.undecided.spending-beyond-operating-budget` draft |
| team-spending-decisions/record-spending-decision | command | yes | - | `mgmt.undecided.spending-beyond-operating-budget` draft |

### mgmt:tools/operations/team-work-planning

File: `ontologies/management/tools/operations/team-work-planning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/team-work-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-work-planning/propose-work-plan | command | yes | - | `mgmt.undecided.no-consensus-after-direction` draft; `mgmt.undecided.executive-outcome-carrying-out` draft; `mgmt.undecided.executive-outcome-recording` draft; `mgmt.undecided.outcome-work-in-another-domain` draft |
| team-work-planning/approve-work-plan | command | no | - | - |
| team-work-planning/read-work-plan | query | no | - | - |

