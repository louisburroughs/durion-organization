# Round 7 review list: tech-experimentation-innovation

23 tool designs of your own (95 operations); 10 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### tech:tools/operations/adopter-fault-notification

File: `ontologies/technical/tools/operations/adopter-fault-notification.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/adopter-fault-notification.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| adopter-fault-notification/propose-adopter-fault-warning | command | yes | - | `tech.not-found.packaged-innovation-not-found` draft; `tech.not-ready.innovation-fault-not-stated` draft; `tech.undecided.adopter-action-on-fault-warning` draft |
| adopter-fault-notification/approve-adopter-fault-warning | command | yes | P5 proposed; G1 proposed | `tech.not-found.adopter-fault-warning-not-found` draft; `tech.undecided.innovation-adopters-beyond-register` draft; `tech.undecided.adopter-fault-warning-route` draft |
| adopter-fault-notification/decline-adopter-fault-warning | command | no | P5 proposed; G1 proposed | `tech.not-found.adopter-fault-warning-not-found` draft; `tech.declined.adopter-fault-warning-not-accepted` draft |
| adopter-fault-notification/list-innovation-adopters | query | yes | - | `tech.undecided.what-counts-as-a-recommendation` draft; `tech.undecided.innovation-adopters-beyond-register` draft; `tech.undecided.adopter-fault-warning-route` draft |
| adopter-fault-notification/read-adopter-fault-warning | query | no | G1 proposed | `tech.not-ready.adopter-fault-warning-not-approved` draft; `tech.not-found.adopter-fault-warning-not-found` draft |

### tech:tools/operations/adoption-documentation

File: `ontologies/technical/tools/operations/adoption-documentation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/adoption-documentation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| adoption-documentation/propose-adoption-documentation | command | yes | G2 proposed | `tech.not-ready.nothing-to-document` draft; `tech.undecided.off-boarding-tools-release-and-fault-route` draft |
| adoption-documentation/approve-adoption-documentation | command | yes | P3 part proposed; G2 proposed | `tech.not-ready.adoption-documentation-not-drafted` draft; `tech.not-ready.nothing-to-document` draft; `tech.undecided.adoption-documentation-route-to-team` draft |
| adoption-documentation/decline-adoption-documentation | command | no | G2 proposed | `tech.not-ready.adoption-documentation-not-drafted` draft; `tech.declined.adoption-documentation-not-accepted` draft |
| adoption-documentation/read-adoption-documentation | query | yes | P3 part proposed; G2 proposed | `tech.not-found.adoption-documentation-not-found` draft |

### tech:tools/operations/adoption-support

File: `ontologies/technical/tools/operations/adoption-support.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/adoption-support.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| adoption-support/record-demonstration | command | yes | G1 proposed | `tech.undecided.adoption-support-for-a-team-without-a-row` draft |
| adoption-support/record-adoption-help | command | yes | G3 proposed | `tech.undecided.adoption-support-for-a-team-without-a-row` draft |
| adoption-support/read-routine-adoption-answer | query | yes | - | `tech.undecided.routine-adoption-questions-not-defined` draft |
| adoption-support/list-adoption-help | query | no | P4 proposed | `tech.not-found.adoption-help-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/adoption-support/adoption-help-given | emits | That a team adopting a packaged reusable asset has been given help | tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets | pt:subdomain/product-engineering | - |

### tech:tools/operations/cross-context-validation

File: `ontologies/technical/tools/operations/cross-context-validation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/cross-context-validation.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| cross-context-validation/propose-validation-result | command | yes | G2 proposed | `tech.not-ready.nothing-to-validate` draft; `tech.not-ready.validation-sandbox-not-ready` draft; `tech.undecided.agent-tooling-to-validation-route` draft |
| cross-context-validation/approve-validation-result | command | yes | P5 proposed; G2 proposed | `tech.not-ready.validation-result-not-prepared` draft |
| cross-context-validation/decline-validation-result | command | no | G2 proposed | `tech.not-ready.validation-result-not-prepared` draft; `tech.declined.validation-result-not-accepted` draft |
| cross-context-validation/read-validation-result | query | yes | P5 proposed; G2 proposed | `tech.not-found.validation-result-not-found` draft |

### tech:tools/operations/cross-team-migration-method

File: `ontologies/technical/tools/operations/cross-team-migration-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/cross-team-migration-method.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| cross-team-migration-method/propose-migration-method | command | yes | G3 proposed | - |
| cross-team-migration-method/issue-migration-method | command | yes | G3 proposed | `mgmt.undecided.mandatory-change-team-scope` draft |
| cross-team-migration-method/read-migration-method | query | no | P3 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/cross-team-migration-method/method-for-mandatory-change-supplied | emits | The method for a declared mandatory change, as decided by the Portability method steward | tech:catalog/contract/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change | mgmt:subdomain/shared-services-management | - |

### tech:tools/operations/innovation-adoption-register

File: `ontologies/technical/tools/operations/innovation-adoption-register.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/innovation-adoption-register.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| innovation-adoption-register/hand-over-recommendation | command | yes | - | `tech.provider-unavailable.adoption-register-unavailable` draft; `tech.undecided.what-counts-as-a-recommendation` draft; `tech.undecided.innovation-recommendation-decision-not-defined` draft |
| innovation-adoption-register/hand-over-adoption | command | yes | - | `tech.provider-unavailable.adoption-register-unavailable` draft |
| innovation-adoption-register/check-report-status | query | no | - | - |

### tech:tools/operations/innovation-generalization

File: `ontologies/technical/tools/operations/innovation-generalization.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/innovation-generalization.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| innovation-generalization/propose-generalization | command | yes | G2 proposed | `tech.not-found.received-innovation-not-found` draft; `tech.not-ready.innovation-not-put-forward-for-generalization` draft; `tech.undecided.promising-result-criterion-not-defined` draft; `tech.undecided.ip-recording-before-generalization` draft; `tech.undecided.innovation-material-data-rules-not-stated` draft; `tech.withdrawn.innovation-withdrawn-by-origin-team` draft |
| innovation-generalization/approve-generalization | command | no | P4 proposed; G2 proposed | `tech.not-ready.generalization-not-drafted` draft |
| innovation-generalization/decline-generalization | command | no | G2 proposed | `tech.not-ready.generalization-not-drafted` draft; `tech.declined.generalization-not-accepted` draft |
| innovation-generalization/read-generalized-innovation | query | no | P4 proposed; G2 proposed | - |

### tech:tools/operations/innovation-packaging

File: `ontologies/technical/tools/operations/innovation-packaging.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/innovation-packaging.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| innovation-packaging/propose-package | command | yes | G2 proposed | `tech.undecided.package-contents-not-defined` draft; `tech.undecided.reuse-readiness-before-packaging` draft |
| innovation-packaging/approve-package | command | yes | P3 part proposed; G2 proposed | `tech.not-ready.package-not-assembled` draft; `tech.undecided.package-contents-not-defined` draft; `tech.undecided.what-counts-as-a-recommendation` draft |
| innovation-packaging/decline-package | command | no | G2 proposed | `tech.not-ready.package-not-assembled` draft; `tech.declined.package-not-accepted` draft |
| innovation-packaging/propose-package-correction | command | no | P3 part proposed; G9 proposed | `tech.not-found.packaged-innovation-not-found` draft; `tech.declined.package-change-not-accepted` draft |
| innovation-packaging/withdraw-package | command | no | P3 part proposed; G9 proposed | `tech.not-found.packaged-innovation-not-found` draft; `tech.declined.package-change-not-accepted` draft |
| innovation-packaging/read-package | query | no | P3 part proposed; G2 proposed | `tech.not-found.packaged-innovation-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/innovation-packaging/packaged-innovation-handed-over | emits | A packaged innovation the Innovation disseminator has approved | tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components | tech:subdomain/reusable-frameworks-components | - |

### tech:tools/operations/migration-method-development

File: `ontologies/technical/tools/operations/migration-method-development.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/migration-method-development.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| migration-method-development/propose-migration-method | command | yes | G2 proposed | `tech.not-ready.portability-need-not-stated` draft; `tech.undecided.migration-method-input-not-agreed` draft |
| migration-method-development/record-migration-method | command | no | P2 proposed; G2 proposed | `tech.not-ready.migration-method-draft-not-decided` draft |
| migration-method-development/record-method-trial | command | no | P4 proposed | `tech.not-found.drafted-migration-method-not-found` draft |
| migration-method-development/read-migration-method | query | no | P4 proposed | `tech.not-found.drafted-migration-method-not-found` draft |

### tech:tools/operations/non-production-isolation

File: `ontologies/technical/tools/operations/non-production-isolation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/non-production-isolation.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| non-production-isolation/record-sandbox-isolated | command | yes | - | `tech.not-found.sandbox-not-found` draft; `tech.not-found.isolation-rules-not-available` draft |
| non-production-isolation/record-isolation-breach | command | yes | - | `tech.not-found.sandbox-not-found` draft; `tech.undecided.isolation-breach-reporting-path` draft |
| non-production-isolation/check-sandbox-isolation | query | no | - | `tech.not-found.sandbox-not-found` draft |

### tech:tools/operations/portability-pattern-capture

File: `ontologies/technical/tools/operations/portability-pattern-capture.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/portability-pattern-capture.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| portability-pattern-capture/propose-portability-pattern | command | yes | G2 proposed | `tech.undecided.migration-method-input-not-agreed` draft |
| portability-pattern-capture/approve-portability-pattern | command | yes | P2 proposed; G1 proposed; G2 proposed | - |
| portability-pattern-capture/decline-portability-pattern | command | no | G2 proposed | `tech.declined.portability-pattern-not-accepted` draft |
| portability-pattern-capture/read-portability-pattern | query | no | P3 proposed; G1 proposed; G2 proposed | `tech.not-found.portability-pattern-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/portability-pattern-capture/portability-pattern-approved | emits | An approved portability pattern, with the transfer records it draws on | tech:catalog/contract/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns | tech:subdomain/reference-architectures-patterns | - |

### tech:tools/operations/practical-experimentation

File: `ontologies/technical/tools/operations/practical-experimentation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/practical-experimentation.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| practical-experimentation/propose-experiment | command | yes | P2 proposed; G2 proposed | `tech.not-ready.experiment-purpose-not-stated` draft |
| practical-experimentation/record-experiment-findings | command | no | P4 proposed; G2 proposed | - |
| practical-experimentation/read-experiment-findings | query | no | P5 proposed | - |
| practical-experimentation/list-experiments | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/practical-experimentation/unclear-licence-terms-referred | emits | Unclear licence terms for an evaluation trial | tech:catalog/contract/technology-research-experiments-to-contract-support-unclear-licence-terms | bss:subdomain/contract-support | - |

### tech:tools/operations/product-team-innovation-intake

File: `ontologies/technical/tools/operations/product-team-innovation-intake.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/product-team-innovation-intake.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-team-innovation-intake/record-innovation-received | command | yes | G2 proposed | `tech.not-ready.innovation-not-shared` draft; `tech.undecided.innovation-source-not-a-product-team` draft; `tech.undecided.harvest-of-knowledge-other-than-innovations` draft; `tech.undecided.innovation-material-data-rules-not-stated` draft |
| product-team-innovation-intake/record-early-generalization-view | command | yes | P3 proposed | `tech.not-found.received-innovation-not-found` draft; `tech.not-ready.innovation-receipt-not-confirmed` draft; `tech.undecided.origin-team-after-retirement-not-defined` draft; `tech.withdrawn.innovation-withdrawn-by-origin-team` draft |
| product-team-innovation-intake/hand-over-outcome-and-credit | command | no | P3 proposed | `tech.not-found.received-innovation-not-found` draft; `tech.withdrawn.innovation-withdrawn-by-origin-team` draft |
| product-team-innovation-intake/hand-over-experiment-findings | command | no | P3 proposed | `tech.not-found.received-innovation-not-found` draft; `tech.withdrawn.innovation-withdrawn-by-origin-team` draft |
| product-team-innovation-intake/hand-over-meaning-query | command | no | P3 proposed | `tech.not-found.received-innovation-not-found` draft; `tech.withdrawn.innovation-withdrawn-by-origin-team` draft |
| product-team-innovation-intake/record-origin-team-advice | command | yes | P3 proposed | `tech.not-found.received-innovation-not-found` draft |
| product-team-innovation-intake/read-received-innovation | query | no | P3 proposed | `tech.not-found.received-innovation-not-found` draft |
| product-team-innovation-intake/list-received-innovations | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/innovation-sharing/innovation-shared | consumes | The shared innovation: the approved write-up of an innovation discovered in the team, in the team's own terms | pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally | pt:subdomain/local-innovation | - |

### tech:tools/operations/research-agenda-setting

File: `ontologies/technical/tools/operations/research-agenda-setting.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/research-agenda-setting.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| research-agenda-setting/list-candidate-topics | query | yes | G2 proposed | `tech.not-ready.no-candidate-topics` draft; `tech.undecided.candidate-topic-ranking-not-defined` draft; `tech.undecided.scouting-candidate-handover-not-agreed` draft |
| research-agenda-setting/propose-agenda-topic | command | yes | P2 proposed; G1 proposed; G2 proposed | `tech.not-found.candidate-topic-not-found` draft; `tech.not-ready.agenda-topic-not-chosen` draft; `tech.undecided.unchosen-candidate-handling-not-defined` draft; `tech.undecided.research-agenda-link-not-agreed` draft |
| research-agenda-setting/record-agreed-research-agenda | command | yes | - | `tech.undecided.research-agenda-link-not-agreed` draft |
| research-agenda-setting/hand-over-topic-to-experiment | command | yes | - | `tech.not-found.candidate-topic-not-found` draft |
| research-agenda-setting/read-research-agenda | query | no | - | `tech.not-found.no-agreed-research-agenda` draft |

### tech:tools/operations/research-partnership-coordination

File: `ontologies/technical/tools/operations/research-partnership-coordination.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/research-partnership-coordination.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| research-partnership-coordination/record-research-partnership | command | yes | - | - |
| research-partnership-coordination/record-partner-exchange | command | yes | G4 proposed | `tech.not-found.research-partnership-not-found` draft; `tech.withdrawn.research-partner-withdrew` draft |
| research-partnership-coordination/record-shared-results | command | yes | - | `tech.not-found.research-partnership-not-found` draft; `tech.undecided.shared-results-publication-not-defined` draft; `tech.withdrawn.research-partner-withdrew` draft |
| research-partnership-coordination/request-partnership-agreement | command | no | - | `tech.not-found.research-partnership-not-found` draft |
| research-partnership-coordination/request-research-agreement | command | yes | - | `tech.not-found.research-partnership-not-found` draft |
| research-partnership-coordination/list-research-partnerships | query | no | - | `tech.not-found.research-partnership-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/research-partnership-coordination/partnership-agreement-requested | emits | Request for the Management Team's agreement to a research partnership | tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement | mgmt:subdomain/strategy | - |
| mgmt:event/strategic-partnership-planning/research-partnership-decided | consumes | The Management Team's agreement to the partnership | tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement | mgmt:subdomain/strategy | - |
| tech:event/research-partnership-coordination/research-agreement-requested | emits | Request for a research agreement with a named partner | tech:catalog/contract/technology-research-experiments-to-contract-support-research-agreement | bss:subdomain/contract-support | - |

### tech:tools/operations/reuse-readiness-assessment

File: `ontologies/technical/tools/operations/reuse-readiness-assessment.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/reuse-readiness-assessment.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| reuse-readiness-assessment/check-validation-evidence | query | yes | G2 proposed | - |
| reuse-readiness-assessment/record-readiness-judgement | command | yes | G2 proposed | `tech.undecided.readiness-evidence-not-defined` draft; `tech.undecided.not-ready-innovation-outcome-not-defined` draft; `tech.undecided.reuse-readiness-before-packaging` draft |
| reuse-readiness-assessment/read-readiness-judgement | query | no | G2 proposed | `tech.not-found.readiness-judgement-not-found` draft |

### tech:tools/operations/sandbox-provisioning

File: `ontologies/technical/tools/operations/sandbox-provisioning.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/sandbox-provisioning.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sandbox-provisioning/issue-sandbox | command | yes | P2 proposed; P3 proposed | `tech.not-found.sandbox-definition-not-available` draft; `tech.not-ready.sandbox-infrastructure-not-available` draft; `tech.undecided.sandbox-infrastructure-sourcing` draft |
| sandbox-provisioning/record-lab-environment-ready | command | yes | - | `tech.not-found.sandbox-not-found` draft |
| sandbox-provisioning/check-sandbox-ready | query | no | - | `tech.not-found.sandbox-not-found` draft; `tech.not-ready.sandbox-infrastructure-not-available` draft |

### tech:tools/operations/sandbox-upkeep

File: `ontologies/technical/tools/operations/sandbox-upkeep.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/sandbox-upkeep.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sandbox-upkeep/issue-sandbox-update | command | yes | - | `tech.not-found.sandbox-not-found` draft; `tech.undecided.sandbox-upkeep-limits-not-set` draft |
| sandbox-upkeep/withdraw-sandbox | command | yes | - | `tech.not-found.sandbox-not-found` draft; `tech.undecided.sandbox-retirement-notice-path` draft; `tech.undecided.sandbox-upkeep-limits-not-set` draft |
| sandbox-upkeep/dispose-sandbox-records | command | yes | - | `tech.not-found.sandbox-not-found` draft; `tech.undecided.sandbox-record-retention-period` draft; `tech.undecided.sandbox-upkeep-limits-not-set` draft |
| sandbox-upkeep/list-upkeep-record | query | no | - | `tech.not-found.sandbox-not-found` draft |

### tech:tools/operations/technical-service-offering

File: `ontologies/technical/tools/operations/technical-service-offering.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/technical-service-offering.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| technical-service-offering/propose-offering-description | command | yes | G2 proposed | `tech.undecided.offering-description-contents-not-defined` draft; `tech.undecided.technical-service-levels-not-placed` draft |
| technical-service-offering/approve-offering-description | command | yes | - | `tech.not-ready.offering-description-not-approved` draft; `tech.undecided.offering-description-contents-not-defined` draft |
| technical-service-offering/decline-offering-description | command | yes | G2 proposed | `tech.declined.offering-description-declined` draft |
| technical-service-offering/read-offering-description | query | no | G2 proposed | `tech.not-found.offering-description-not-found` draft |

### tech:tools/operations/technology-scouting

File: `ontologies/technical/tools/operations/technology-scouting.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/technology-scouting.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| technology-scouting/record-watch-list-entry | command | yes | P1 proposed; G1 proposed; G2 proposed | `tech.undecided.scouting-scope-not-set` draft; `tech.provider-unavailable.scouting-source-not-readable` draft; `tech.undecided.scouting-candidate-handover-not-agreed` draft |
| technology-scouting/list-watch-list | query | no | G2 proposed | - |
| technology-scouting/read-watch-list-entry | query | yes | P2 proposed | `tech.not-found.watch-list-entry-not-found` draft; `tech.undecided.scouting-candidate-handover-not-agreed` draft |

### tech:tools/operations/technology-transfer-experiments

File: `ontologies/technical/tools/operations/technology-transfer-experiments.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/technology-transfer-experiments.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| technology-transfer-experiments/propose-trial-result | command | yes | G2 proposed | - |
| technology-transfer-experiments/approve-trial-result | command | no | P3 proposed; G2 proposed; G3 proposed | `tech.not-ready.trial-transfer-not-judged` draft; `tech.not-found.trial-transfer-not-found` draft |
| technology-transfer-experiments/decline-trial-result | command | no | P3 proposed; G2 proposed | `tech.declined.trial-transfer-result-not-accepted` draft; `tech.not-found.trial-transfer-not-found` draft |
| technology-transfer-experiments/read-judged-trial | query | no | P4 proposed; G2 proposed; G3 proposed | `tech.not-found.trial-transfer-not-found` draft |

### tech:tools/operations/technology-transfer-support

File: `ontologies/technical/tools/operations/technology-transfer-support.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/technology-transfer-support.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| technology-transfer-support/issue-transfer-guidance | command | yes | P3 proposed; G1 part proposed; G3 proposed | `tech.not-ready.transfer-guidance-not-given` draft; `tech.undecided.transfer-support-for-a-team-without-a-row` draft; `mgmt.undecided.mandatory-change-team-scope` draft |
| technology-transfer-support/record-transfer-support | command | yes | P3 proposed; G2 proposed | `tech.not-ready.transfer-guidance-not-given` draft |
| technology-transfer-support/read-transfer-support | query | no | P4 proposed; G2 proposed | `tech.not-found.transfer-support-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/technology-transfer-support/transfer-guidance-given | emits | Transfer guidance given to a Product Team for its own transfer or for applying the method for a mandatory change | tech:catalog/contract/technology-portability-migration-methods-to-product-engineering-technology-transfer-support | pt:subdomain/product-engineering | - |

### tech:tools/operations/tooling-needs-gathering

File: `ontologies/technical/tools/operations/tooling-needs-gathering.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/tooling-needs-gathering.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tooling-needs-gathering/record-tooling-need | command | yes | P2 part proposed | `tech.not-ready.tooling-need-not-recorded` draft; `tech.undecided.tooling-needs-route-not-agreed` draft |
| tooling-needs-gathering/propose-tooling-need | command | yes | G2 proposed | `tech.undecided.usage-signals-scope-not-set` draft; `tech.not-ready.tooling-need-not-recorded` draft |
| tooling-needs-gathering/withdraw-tooling-need | command | no | - | `tech.not-found.tooling-need-not-found` draft |
| tooling-needs-gathering/list-tooling-needs | query | yes | G2 proposed | `tech.not-found.tooling-need-not-found` draft; `tech.undecided.tooling-needs-route-not-agreed` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| tech:event/cross-team-migration-method/method-for-mandatory-change-supplied | consumes | The method for the change | tech:catalog/contract/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change | ontologies/management/tools/operations/mandatory-cross-team-change-coordination.yaml | mgmt-shared-operations |
| tech:event/research-partnership-coordination/partnership-agreement-requested | consumes | Request for the Management Team's agreement to a research partnership | tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement | ontologies/management/tools/operations/strategic-partnership-planning.yaml | mgmt-strategy-governance |
| mgmt:event/strategic-partnership-planning/research-partnership-decided | emits | The Management Team's answer on a research partnership (agreed by consensus, or refused with the reason) | tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement | ontologies/management/tools/operations/strategic-partnership-planning.yaml | mgmt-strategy-governance |
| tech:event/research-partnership-coordination/research-agreement-requested | consumes | A research agreement request and its facts | tech:catalog/contract/technology-research-experiments-to-contract-support-research-agreement | ontologies/business-support/tools/operations/contract-drafting.yaml | bss-legal |
| tech:event/practical-experimentation/unclear-licence-terms-referred | consumes | The team's question | tech:catalog/contract/technology-research-experiments-to-contract-support-unclear-licence-terms | ontologies/business-support/tools/operations/contract-obligation-advice.yaml | bss-legal |
| tech:event/innovation-packaging/packaged-innovation-handed-over | consumes | A packaged innovation the Innovation disseminator has approved | tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components | ontologies/technical/tools/operations/component-intake.yaml | tech-architecture-standards |
| tech:event/portability-pattern-capture/portability-pattern-approved | consumes | An approved portability pattern, with the transfer records it draws on | tech:catalog/contract/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns | ontologies/technical/tools/operations/pattern-catalog-curation.yaml | tech-architecture-standards |
| tech:event/adoption-support/adoption-help-given | consumes | That a team adopting a packaged reusable asset has been given help | tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets | ontologies/product-team/tools/operations/feature-implementation.yaml | pt-product-development |
| pt:event/innovation-sharing/innovation-shared | emits | The shared innovation: the approved write-up of an innovation discovered in the team, in the team's own terms | pt:catalog/contract/local-innovation-to-technology-research-experiments-innovations-discovered-locally | ontologies/product-team/tools/operations/innovation-sharing.yaml | pt-product-evolution |
| tech:event/technology-transfer-support/transfer-guidance-given | consumes | Transfer guidance given to a Product Team for its own transfer or for applying the method for a mandatory change | tech:catalog/contract/technology-portability-migration-methods-to-product-engineering-technology-transfer-support | ontologies/product-team/tools/operations/live-product-maintenance.yaml | pt-product-development |
