# Round 7 review list: bss-team-management-b

12 tool designs of your own (51 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/responsibility-cover-planning

File: `ontologies/business-support/tools/operations/responsibility-cover-planning.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/responsibility-cover-planning.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| responsibility-cover-planning/list-single-member-dependencies | query | no | - | - |
| responsibility-cover-planning/propose-cover-arrangement | command | yes | G2 proposed; G3 proposed | `bss.undecided.own-long-absence-not-defined` draft; `bss.undecided.departure-or-absence-notice-to-team` draft; `bss.undecided.own-cover-and-departure-handover-split` draft |
| responsibility-cover-planning/approve-cover-arrangement | command | yes | G2 proposed; G3 proposed | `bss.not-ready.own-cover-member-not-agreed` draft; `bss.not-ready.own-cover-not-approved` draft; `bss.undecided.return-from-long-absence` draft |
| responsibility-cover-planning/record-dependency-without-cover | command | no | G3 proposed; G5 proposed | `bss.not-ready.own-cover-not-approved` draft |

### bss:tools/operations/staffing-needs-identification

File: `ontologies/business-support/tools/operations/staffing-needs-identification.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/staffing-needs-identification.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| staffing-needs-identification/check-staffing-need-inputs | query | no | - | `bss.not-ready.staffing-need-inputs-missing` draft |
| staffing-needs-identification/propose-staffing-need | command | yes | - | `bss.not-ready.staffing-need-inputs-missing` draft; `bss.undecided.staffing-need-measure` draft |
| staffing-needs-identification/approve-staffing-need | command | no | - | - |
| staffing-needs-identification/decline-staffing-need | command | yes | - | - |

### bss:tools/operations/team-capacity-planning

File: `ontologies/business-support/tools/operations/team-capacity-planning.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/team-capacity-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-capacity-planning/propose-capacity-balance | command | yes | - | `bss.not-ready.demand-view-missing` draft; `bss.not-ready.team-capacity-not-set-out` draft; `bss.undecided.capacity-shortfall-measure` draft |
| team-capacity-planning/approve-capacity-balance | command | yes | - | `bss.undecided.capacity-shortfall-measure` draft |
| team-capacity-planning/read-capacity-balance | query | no | - | - |

### bss:tools/operations/team-decision-log

File: `ontologies/business-support/tools/operations/team-decision-log.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/team-decision-log.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-decision-log/propose-decision-entry | command | yes | - | - |
| team-decision-log/approve-decision-entry | command | yes | - | `bss.declined.decision-entry-wording-not-accepted` draft; `bss.undecided.decision-status-and-revisiting` draft |
| team-decision-log/read-team-decision | query | no | - | `bss.not-found.team-decision-not-recorded` draft |
| team-decision-log/dispose-decision-record | command | yes | - | `bss.undecided.decision-record-retention-period` draft |

### bss:tools/operations/team-process-improvement

File: `ontologies/business-support/tools/operations/team-process-improvement.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/team-process-improvement.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-process-improvement/read-process-measures | query | yes | - | `bss.undecided.own-process-measure-names-member` draft |
| team-process-improvement/propose-process-change | command | yes | - | `bss.undecided.own-service-review-handover` draft |
| team-process-improvement/record-process-change | command | no | - | - |
| team-process-improvement/list-process-changes | query | yes | - | `bss.not-found.own-process-change-not-found` draft; `bss.undecided.own-service-review-handover` draft |

### bss:tools/operations/team-risk-reporting

File: `ontologies/business-support/tools/operations/team-risk-reporting.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/team-risk-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-risk-reporting/list-team-risks | query | yes | - | - |
| team-risk-reporting/propose-team-risk-report | command | yes | G1 part proposed | `bss.undecided.own-key-person-dependency-risk-reporting` draft |
| team-risk-reporting/approve-team-risk-report | command | yes | G1 part proposed | `bss.declined.own-team-risk-report-not-accepted` draft; `bss.undecided.own-team-risk-treatment-before-reporting` draft |
| team-risk-reporting/read-team-risk-report | query | no | G1 part proposed | `bss.not-found.own-team-risk-report-not-found` draft |
| team-risk-reporting/record-risk-insight | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/team-risk-reporting/team-risk-report-approved | emits | The approved report of the team's delivery and budget risks for the quarter, or 'no risk', in the team's own terms | mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/risk-insight-sharing/risk-insight-issued | consumes | Insight from Enterprise risk that concerns the risks a team reported; no personal data | mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report | mgmt:subdomain/enterprise-risk | - |

### bss:tools/operations/team-work-planning

File: `ontologies/business-support/tools/operations/team-work-planning.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/team-work-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-work-planning/read-work-plan | query | no | G5 part proposed | - |
| team-work-planning/propose-work-plan | command | yes | G5 part proposed | `bss.not-ready.team-capacity-not-set-out` draft; `bss.undecided.departure-or-absence-notice-to-team` draft |
| team-work-planning/approve-work-plan | command | no | - | - |

### bss:tools/operations/tmlu-negotiation

File: `ontologies/business-support/tools/operations/tmlu-negotiation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/tmlu-negotiation.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-negotiation/read-negotiation-status | query | no | G2 part proposed | - |
| tmlu-negotiation/record-negotiation-opened | command | yes | G4 proposed | `bss.not-permitted.own-tmlu-negotiation-by-ai-agent` draft; `bss.undecided.transferred-member-earlier-tmlu` draft; `bss.undecided.own-tmlu-procedures-not-available` draft |
| tmlu-negotiation/record-negotiation-concluded | command | yes | G2 part proposed; G4 proposed | `bss.not-permitted.own-tmlu-negotiation-by-ai-agent` draft |
| tmlu-negotiation/record-first-tmlu-pending | command | yes | G2 part proposed; G4 proposed | `bss.not-permitted.own-tmlu-negotiation-by-ai-agent` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force | consumes | The TMLU procedures in force and their changes | mgmt:catalog/contract/governance-to-bss-responsibilities-tmlus-tmlu-procedures | mgmt:subdomain/governance | - |

### bss:tools/operations/tmlu-record-keeping

File: `ontologies/business-support/tools/operations/tmlu-record-keeping.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/tmlu-record-keeping.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-record-keeping/record-negotiated-tmlu | command | yes | G2 proposed | - |
| tmlu-record-keeping/read-tmlu-record | query | yes | G2 proposed | `bss.undecided.own-tmlu-record-access-within-the-team` draft |
| tmlu-record-keeping/check-tmlu-record | query | no | G2 proposed | - |
| tmlu-record-keeping/read-commitment-facts | query | yes | G2 proposed | - |
| tmlu-record-keeping/record-delivered-work-evidence | command | yes | G2 proposed | - |
| tmlu-record-keeping/record-tmlu-record-closed | command | yes | G2 proposed | `bss.undecided.own-tmlu-record-closing` draft |
| tmlu-record-keeping/hand-over-tmlu-original | command | yes | G2 proposed | - |
| tmlu-record-keeping/record-legal-hold | command | yes | - | - |
| tmlu-record-keeping/dispose-tmlu-record | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/termination-decision/case-start-notified | consumes | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-bss-responsibilities-tmlus-case-start-notice | mgmt:subdomain/employment-separation | - |

### bss:tools/operations/tmlu-review

File: `ontologies/business-support/tools/operations/tmlu-review.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/tmlu-review.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-review/read-review-status | query | no | G4 proposed | `bss.not-found.own-tmlu-review-not-found` draft |
| tmlu-review/record-review-opened | command | yes | - | `bss.undecided.own-tmlu-review-interval-not-set` draft; `bss.undecided.own-tmlu-review-conduct-not-defined` draft |
| tmlu-review/propose-commitment-flag | command | yes | G2 proposed; G4 proposed | `bss.not-found.own-tmlu-review-not-found` draft; `bss.undecided.own-tmlu-read-by-ai-for-review` draft; `bss.undecided.own-tmlu-record-access-within-the-team` draft |
| tmlu-review/record-review-result | command | yes | P3 proposed; G1 proposed; G2 proposed; G4 proposed; G7 proposed | `bss.not-found.own-tmlu-review-not-found` draft; `bss.undecided.own-tmlu-review-conduct-not-defined` draft; `bss.undecided.own-tmlu-procedures-not-available` draft; `bss.undecided.own-personal-stake-in-decision` draft; `bss.undecided.tmlu-commitment-coaching-for-team-without-link` draft; `bss.undecided.process-history-source-and-matching` draft; `bss.declined.outside-own-tmlu-review` draft |

### bss:tools/operations/vacancy-definition

File: `ontologies/business-support/tools/operations/vacancy-definition.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/vacancy-definition.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vacancy-definition/propose-role-description | command | yes | - | `mgmt.undecided.hiring-procedures-not-defined` draft |
| vacancy-definition/approve-role-description | command | no | - | `bss.declined.role-description-not-accepted` draft |
| vacancy-definition/request-vacancy-opening | command | yes | - | `mgmt.undecided.hiring-procedures-not-defined` draft; `bss.undecided.own-vacancy-opening-step` draft |
| vacancy-definition/read-vacancy | query | yes | - | `bss.undecided.own-vacancy-withdrawn-or-changed` draft |

### bss:tools/operations/work-to-commitment-matching

File: `ontologies/business-support/tools/operations/work-to-commitment-matching.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/work-to-commitment-matching.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| work-to-commitment-matching/list-unmatched-work | query | no | G5 part proposed | `bss.undecided.own-unmatched-work-next-step` draft |
| work-to-commitment-matching/propose-work-match | command | no | G5 part proposed | - |
| work-to-commitment-matching/approve-work-match | command | yes | - | `bss.not-ready.own-matching-member-not-confirmed` draft |

