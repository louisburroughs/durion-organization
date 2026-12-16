# Round 7 review list: pt-management-b

13 tool designs of your own (55 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/new-member-onboarding

File: `ontologies/product-team/tools/operations/new-member-onboarding.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/new-member-onboarding.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| new-member-onboarding/record-member-arrival | command | yes | - | - |
| new-member-onboarding/read-onboarding-progress | query | yes | - | - |
| new-member-onboarding/record-member-introduction | command | yes | - | `pt.undecided.member-joined-without-working-access` draft; `pt.undecided.onboarding-end-not-defined` draft |
| new-member-onboarding/hand-over-new-member | command | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/new-hire-intake/employee-handed-back | consumes | The employee, handed back to the team | mgmt:catalog/contract/talent-acquisition-to-membership-hiring-procedures-and-hires | mgmt:subdomain/talent-acquisition | - |

### pt:tools/operations/progress-tracking

File: `ontologies/product-team/tools/operations/progress-tracking.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/progress-tracking.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| progress-tracking/record-work-status | command | yes | P2 proposed; G2 proposed; G3 proposed | `pt.provider-unavailable.work-status-not-readable` draft; `pt.undecided.work-systems-for-tracking-not-defined` draft |
| progress-tracking/publish-team-progress | command | yes | P2 proposed; G1 proposed; G2 proposed; G3 proposed | `pt.undecided.member-progress-visibility-not-defined` draft |
| progress-tracking/list-team-progress | query | no | G1 proposed; G2 proposed | `pt.undecided.member-progress-visibility-not-defined` draft |

### pt:tools/operations/responsibility-allocation

File: `ontologies/product-team/tools/operations/responsibility-allocation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/responsibility-allocation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| responsibility-allocation/read-allocation | query | yes | - | - |
| responsibility-allocation/check-allocation-coverage | query | yes | - | - |
| responsibility-allocation/record-allocation | command | yes | - | - |
| responsibility-allocation/hand-over-allocation-finding | command | yes | - | - |
| responsibility-allocation/request-emergency-access | command | yes | - | - |
| responsibility-allocation/record-emergency-access-use | command | yes | G8 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/responsibility-allocation/emergency-access-requested | emits | A request to use emergency (break-glass) access to a registered critical account whose holder is absent or has left, with who asks | mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access | mgmt:subdomain/workplace-technology-support | - |
| mgmt:event/break-glass-access-custody/emergency-access-used | consumes | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access | mgmt:subdomain/workplace-technology-support | - |

### pt:tools/operations/team-decision-record

File: `ontologies/product-team/tools/operations/team-decision-record.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/team-decision-record.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-decision-record/propose-decision-entry | command | yes | G2 proposed | - |
| team-decision-record/approve-decision-entry | command | yes | G2 proposed | `pt.declined.decision-entry-wording-not-accepted` draft |
| team-decision-record/read-team-decision | query | yes | G2 proposed | `pt.not-ready.decision-entry-not-confirmed` draft |
| team-decision-record/dispose-decision-record | command | yes | - | `pt.undecided.decision-record-retention-period` draft |

### pt:tools/operations/team-process-improvement

File: `ontologies/product-team/tools/operations/team-process-improvement.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/team-process-improvement.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-process-improvement/list-process-changes | query | no | - | - |
| team-process-improvement/propose-process-change | command | yes | - | `pt.undecided.process-review-names-member` draft |
| team-process-improvement/record-agreed-process-change | command | no | - | - |
| team-process-improvement/hand-over-agreed-change-for-sharing | command | no | - | - |

### pt:tools/operations/team-rebuild-cooperation

File: `ontologies/product-team/tools/operations/team-rebuild-cooperation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/team-rebuild-cooperation.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-rebuild-cooperation/check-formation-or-rebuild | query | yes | - | `pt.undecided.membership-return-point` draft |
| team-rebuild-cooperation/record-team-account | command | yes | - | `pt.undecided.team-side-without-members` draft |
| team-rebuild-cooperation/hand-over-formed-member | command | yes | - | - |
| team-rebuild-cooperation/record-membership-return | command | yes | - | `pt.undecided.membership-return-point` draft; `pt.undecided.team-side-without-members` draft |

### pt:tools/operations/team-risk-reporting

File: `ontologies/product-team/tools/operations/team-risk-reporting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/team-risk-reporting.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| team-risk-reporting/list-team-risk-inputs | query | no | - | - |
| team-risk-reporting/propose-team-risk-report | command | yes | - | - |
| team-risk-reporting/approve-team-risk-report | command | no | - | - |
| team-risk-reporting/hand-over-team-risk-report | command | yes | - | - |
| team-risk-reporting/read-team-risk-report | query | yes | - | - |
| team-risk-reporting/record-risk-insight | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/team-risk-reporting/team-risk-report-handed-over | emits | The team's agreed risk report for the quarter, or 'no risk', in the team's own terms; key-person risk in aggregate only | mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/risk-insight-sharing/risk-insight-issued | consumes | Insight from Enterprise risk that concerns the risks a team reported; no personal data | mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report | mgmt:subdomain/enterprise-risk | - |

### pt:tools/operations/technical-team-member-selection

File: `ontologies/product-team/tools/operations/technical-team-member-selection.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/technical-team-member-selection.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| technical-team-member-selection/list-members-available | query | yes | G6 proposed | - |
| technical-team-member-selection/record-team-selection | command | yes | G6 proposed | `pt.undecided.transfer-selection-procedure` draft |
| technical-team-member-selection/hand-over-team-selection | command | yes | - | `pt.undecided.transfer-selection-procedure` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/transfer-candidate-availability/members-available-for-selection | consumes | Members available for selection | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-members-available-for-selection | tech:subdomain/advancement-transfer-pathways | - |
| tech:event/member-transfer-handover/member-declined-move | consumes | That the member has declined the move; no reasons | tech:catalog/contract/advancement-transfer-pathways-to-membership-hiring-member-hand-over | tech:subdomain/advancement-transfer-pathways | - |

### pt:tools/operations/tmlu-negotiation

File: `ontologies/product-team/tools/operations/tmlu-negotiation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/tmlu-negotiation.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-negotiation/check-negotiation-due | query | no | - | - |
| tmlu-negotiation/record-negotiation-opened | command | yes | - | `pt.undecided.team-side-without-members` draft |
| tmlu-negotiation/request-facilitation | command | yes | - | - |
| tmlu-negotiation/record-negotiated-commitments | command | yes | - | `pt.undecided.tmlu-procedures-undefined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/bonus-structure-design/bonus-structure-agreed | consumes | The team's bonus structure: the structure the team agreed by consensus | pt:catalog/contract/profit-participation-allocation-to-responsibilities-tmlus-bonus-structure | pt:subdomain/profit-participation-allocation | - |
| bss:event/tmlu-commitment-negotiation-support/facilitation-ended | consumes | That the facilitation has ended | bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews | bss:subdomain/tmlu-facilitation | - |
| pt:event/tmlu-negotiation/facilitation-requested | emits | That the team asks for facilitation of a TMLU negotiation | bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews | bss:subdomain/tmlu-facilitation | - |

### pt:tools/operations/tmlu-record-keeping

File: `ontologies/product-team/tools/operations/tmlu-record-keeping.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/tmlu-record-keeping.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-record-keeping/record-negotiated-tmlu | command | yes | G2 part proposed | `pt.undecided.tmlu-procedures-undefined` draft |
| tmlu-record-keeping/read-tmlu-record | query | yes | G2 part proposed | `pt.undecided.tmlu-record-access-within-the-team` draft |
| tmlu-record-keeping/check-tmlu-record | query | no | G2 part proposed | - |
| tmlu-record-keeping/record-legal-hold | command | yes | - | - |
| tmlu-record-keeping/dispose-tmlu-record | command | yes | - | `pt.undecided.tmlu-record-retention-period` draft; `pt.undecided.tmlu-record-on-member-leaving` draft |
| tmlu-record-keeping/hand-over-tmlu-original | command | yes | G2 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/termination-decision/case-start-notified | consumes | Notice that a case under the TMLU procedures concerning a member has started and that the original TMLU is to be handed to Governance; no grounds | mgmt:catalog/contract/employment-separation-to-pt-responsibilities-tmlus-case-start-notice | mgmt:subdomain/employment-separation | - |
| pt:event/tmlu-record-keeping/tmlu-original-handed-over | emits | The member's original TMLU record, with the fact and date of the hand-over, for a termination case | pt:catalog/contract/responsibilities-tmlus-to-governance-original-tmlu | mgmt:subdomain/governance | - |

### pt:tools/operations/tmlu-review

File: `ontologies/product-team/tools/operations/tmlu-review.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/tmlu-review.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tmlu-review/read-review-status | query | no | G4 part proposed | - |
| tmlu-review/record-review-opened | command | yes | - | `pt.undecided.tmlu-review-interval-not-set` draft; `pt.undecided.tmlu-review-conduct-not-defined` draft |
| tmlu-review/propose-commitment-comparison | command | yes | G2 proposed; G4 part proposed | `pt.undecided.tmlu-record-access-within-the-team` draft |
| tmlu-review/request-review-facilitation | command | yes | G4 part proposed | - |
| tmlu-review/record-review-result | command | yes | P3 proposed; G2 proposed; G4 part proposed | `pt.undecided.tmlu-review-conduct-not-defined` draft; `pt.undecided.tmlu-procedures-undefined` draft |

### pt:tools/operations/trade-off-reporting

File: `ontologies/product-team/tools/operations/trade-off-reporting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/trade-off-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| trade-off-reporting/propose-trade-off-report | command | yes | G2 proposed | `pt.undecided.trade-off-budget-effect-handover` draft; `pt.undecided.member-capacity-not-defined` draft; `pt.undecided.trade-off-report-content` draft |
| trade-off-reporting/approve-trade-off-report | command | yes | P2 proposed; G1 proposed; G2 proposed | `pt.declined.trade-off-report-not-accepted` draft; `pt.undecided.trade-off-report-content` draft |
| trade-off-reporting/read-trade-off-report | query | no | G1 proposed; G2 proposed | `pt.not-ready.trade-off-report-not-approved` draft |

### pt:tools/operations/work-planning

File: `ontologies/product-team/tools/operations/work-planning.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/work-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| work-planning/read-planned-work | query | yes | G2 proposed | `pt.undecided.planned-work-handover-not-agreed` draft |
| work-planning/propose-work-plan | command | yes | G2 proposed | `pt.undecided.retirement-work-against-roadmap` draft; `pt.undecided.retirement-decision-changed` draft |
| work-planning/approve-work-plan | command | yes | P3 proposed; G1 proposed; G2 proposed; G3 proposed | `pt.not-found.work-plan-draft-not-found` draft; `pt.declined.work-plan-not-accepted` draft; `pt.undecided.work-plan-approval-by-members` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/work-planning/planned-work | emits | The work the team has planned for itself, from an approved plan | pt:catalog/contract/project-management-to-product-engineering-planned-work | pt:subdomain/product-engineering | - |
| pt:event/roadmap-item-handoff/roadmap-items-handed-off | consumes | Roadmap items: agreed improvements, defined and confirmed, to be planned into work | pt:catalog/contract/product-roadmap-improvement-to-project-management-roadmap-items | pt:subdomain/product-roadmap-improvement | - |

