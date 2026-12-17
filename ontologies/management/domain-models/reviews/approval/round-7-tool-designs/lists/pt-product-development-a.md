# Round 7 review list: pt-product-development-a

17 tool designs of your own (80 operations); 43 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/accessibility-design

File: `ontologies/product-team/tools/operations/accessibility-design.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/accessibility-design.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| accessibility-design/check-design-accessibility | query | yes | G4 proposed | `pt.undecided.binding-accessibility-requirements` draft |
| accessibility-design/record-accessibility-review | command | yes | G4 proposed | `pt.undecided.binding-accessibility-requirements` draft |
| accessibility-design/read-accessibility-review | query | no | - | `pt.not-found.accessibility-review-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/accessibility-practice-guidance/accessibility-practice-offered | consumes | Offered accessibility practice | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | tech:subdomain/design-systems-ux-practices | - |

### pt:tools/operations/architecture-and-framework-selection

File: `ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| architecture-and-framework-selection/propose-architecture-decision | command | yes | G5 proposed | `pt.undecided.approved-standards-not-written` draft |
| architecture-and-framework-selection/record-architecture-decision | command | yes | G5 proposed | `pt.undecided.approved-standards-not-written` draft |
| architecture-and-framework-selection/request-standards-exception | command | yes | - | - |
| architecture-and-framework-selection/request-standard-change | command | no | - | - |
| architecture-and-framework-selection/record-exception-decision | command | yes | - | `pt.not-found.architecture-decision-not-found` draft |
| architecture-and-framework-selection/read-architecture-decisions | query | no | - | `pt.not-found.architecture-decision-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/standards-publication-and-versioning/approved-standard-published | consumes | The published standard | mgmt:catalog/contract/standards-to-product-engineering-approved-standards | mgmt:subdomain/standards | - |
| mgmt:event/standards-publication-and-versioning/standard-retired | consumes | A retirement | mgmt:catalog/contract/standards-to-product-engineering-approved-standards | mgmt:subdomain/standards | - |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-granted | consumes | The decision on the request | mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions | mgmt:subdomain/standards | - |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-refused | consumes | The decision on the request | mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions | mgmt:subdomain/standards | - |
| tech:event/reference-architecture-publication/reference-architecture-published | consumes | A published reference architecture | tech:catalog/contract/reference-architectures-patterns-to-product-engineering-reference-architectures | tech:subdomain/reference-architectures-patterns | - |
| tech:event/standards-publication-and-guidance/standard-guidance-published | consumes | Guidance to meet an approved standard | tech:catalog/contract/technical-standards-to-product-engineering-technical-standards | tech:subdomain/technical-standards | - |
| tech:event/standards-publication-and-guidance/proposal-shown-as-advice | consumes | A proposal marked as advice | tech:catalog/contract/technical-standards-to-product-engineering-technical-standards | tech:subdomain/technical-standards | - |

### pt:tools/operations/automated-testing

File: `ontologies/product-team/tools/operations/automated-testing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/automated-testing.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| automated-testing/record-test-run | command | yes | - | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| automated-testing/propose-test | command | no | G3 proposed | - |
| automated-testing/approve-test | command | no | P3 proposed; G3 proposed | `pt.not-found.test-not-found` draft; `pt.not-ready.test-not-approved` draft |
| automated-testing/decline-test | command | no | G3 proposed | `pt.declined.test-not-accepted` draft; `pt.not-found.test-not-found` draft |
| automated-testing/read-test-results | query | no | - | `pt.not-found.test-result-not-found` draft |

### pt:tools/operations/backup-and-restore-operation

File: `ontologies/product-team/tools/operations/backup-and-restore-operation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/backup-and-restore-operation.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| backup-and-restore-operation/record-backup | command | yes | - | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| backup-and-restore-operation/propose-restore | command | yes | G2 proposed | `pt.undecided.restore-approver-in-incident` draft |
| backup-and-restore-operation/approve-restore | command | no | P3 proposed; G2 proposed | `pt.not-ready.restore-not-approved` draft; `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| backup-and-restore-operation/decline-restore | command | no | G2 proposed | `pt.declined.restore-not-accepted` draft |
| backup-and-restore-operation/dispose-backup | command | yes | - | `pt.undecided.backup-retention-period` draft |
| backup-and-restore-operation/dispose-product-held-records | command | yes | - | `pt.undecided.product-records-retention-period` draft |
| backup-and-restore-operation/read-backups | query | no | - | - |

### pt:tools/operations/billing-integration-operation

File: `ontologies/product-team/tools/operations/billing-integration-operation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/billing-integration-operation.md`. Mode deterministic, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| billing-integration-operation/record-service-stop-or-resumption | command | no | - | `pt.provider-unavailable.standard-billing-service-not-reachable` draft |
| billing-integration-operation/check-integration-status | query | no | - | - |
| billing-integration-operation/propose-integration-change | command | yes | G4 proposed | - |
| billing-integration-operation/approve-integration-change | command | no | P3 proposed; G4 proposed | `pt.not-found.billing-integration-change-not-found` draft; `pt.not-ready.billing-integration-change-not-approved` draft |
| billing-integration-operation/decline-integration-change | command | no | G4 proposed | `pt.declined.billing-integration-change-not-accepted` draft; `pt.not-found.billing-integration-change-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/component-maintenance-and-release/billing-integration-released | consumes | A release of the standard billing integration | tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration | tech:subdomain/reusable-frameworks-components | - |

### pt:tools/operations/capacity-and-cost-planning

File: `ontologies/product-team/tools/operations/capacity-and-cost-planning.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/capacity-and-cost-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| capacity-and-cost-planning/propose-capacity-plan | command | yes | G2 part proposed | `pt.undecided.capacity-plan-periods-undefined` draft |
| capacity-and-cost-planning/approve-capacity-plan | command | yes | G2 part proposed | `pt.not-found.capacity-plan-not-found` draft |
| capacity-and-cost-planning/decline-capacity-plan | command | no | G2 part proposed | `pt.declined.capacity-plan-not-accepted` draft; `pt.not-found.capacity-plan-not-found` draft |
| capacity-and-cost-planning/read-capacity-plan | query | yes | G2 part proposed | `pt.not-found.capacity-plan-not-found` draft; `pt.undecided.capacity-plan-periods-undefined` draft |

### pt:tools/operations/customer-data-loss-handling

File: `ontologies/product-team/tools/operations/customer-data-loss-handling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-data-loss-handling.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-data-loss-handling/record-data-loss | command | no | - | - |
| customer-data-loss-handling/propose-data-loss-findings | command | yes | G5 proposed | `pt.not-found.customer-data-loss-not-found` draft; `pt.undecided.data-loss-report-content` draft |
| customer-data-loss-handling/approve-data-loss-findings | command | no | P2 proposed; G5 proposed | `pt.undecided.restore-approver-in-incident` draft |
| customer-data-loss-handling/decline-data-loss-draft | command | no | G5 proposed | `pt.declined.data-loss-draft-not-accepted` draft |
| customer-data-loss-handling/issue-data-loss-report | command | yes | P2 proposed; G5 proposed; G6 proposed | `pt.undecided.data-loss-report-content` draft |
| customer-data-loss-handling/read-data-losses | query | no | - | `pt.not-found.customer-data-loss-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/customer-data-loss-handling/report-of-actions-taken | emits | The report of the actions taken | pt:catalog/contract/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss | mgmt:subdomain/enterprise-risk | - |

### pt:tools/operations/customer-environment-and-data-migration

File: `ontologies/product-team/tools/operations/customer-environment-and-data-migration.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-environment-and-data-migration.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-environment-and-data-migration/propose-migration-result | command | yes | - | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft; `pt.undecided.migrated-customer-data-handling-rules` draft |
| customer-environment-and-data-migration/approve-migration-result | command | yes | - | - |
| customer-environment-and-data-migration/decline-migration-result | command | no | - | - |
| customer-environment-and-data-migration/dispose-unaccepted-environment | command | no | - | - |
| customer-environment-and-data-migration/read-customer-environment-setup | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/customer-onboarding/setup-request | consumes | The setup request | pt:catalog/contract/customer-onboarding-education-to-devops-data-migration-and-environment | pt:subdomain/customer-onboarding-education | - |

### pt:tools/operations/customer-environment-closure

File: `ontologies/product-team/tools/operations/customer-environment-closure.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-environment-closure.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-environment-closure/propose-environment-closure | command | yes | G2 proposed | `pt.withdrawn.closure-call-withdrawn` draft; `pt.undecided.off-boarding-handover-not-agreed` draft; `pt.undecided.customer-data-return-terms` draft |
| customer-environment-closure/approve-environment-closure | command | yes | P3 proposed; G2 proposed | `pt.not-found.environment-closure-not-found` draft; `pt.not-ready.environment-closure-not-approved` draft; `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft; `pt.withdrawn.closure-call-withdrawn` draft |
| customer-environment-closure/decline-environment-closure | command | no | G2 proposed | `pt.declined.environment-closure-not-accepted` draft; `pt.not-found.environment-closure-not-found` draft |
| customer-environment-closure/record-closure-confirmation | command | yes | P3 proposed | `pt.not-found.environment-closure-not-found` draft; `pt.not-ready.environment-closure-not-approved` draft; `pt.undecided.off-boarding-handover-not-agreed` draft |
| customer-environment-closure/read-environment-closure | query | no | G2 proposed | `pt.not-found.environment-closure-not-found` draft |

### pt:tools/operations/customer-integration-building

File: `ontologies/product-team/tools/operations/customer-integration-building.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/customer-integration-building.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-integration-building/propose-customer-integration | command | yes | - | `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft; `pt.provider-unavailable.customer-system-not-reachable` draft; `pt.undecided.integration-customer-data-handling-rules` draft; `pt.undecided.approved-standards-not-written` draft |
| customer-integration-building/approve-customer-integration | command | yes | - | `pt.not-found.customer-integration-not-found` draft |
| customer-integration-building/decline-customer-integration | command | no | - | `pt.not-found.customer-integration-not-found` draft |
| customer-integration-building/read-customer-integrations | query | no | - | `pt.not-found.customer-integration-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/customer-onboarding/integration-request | consumes | The integration request | pt:catalog/contract/customer-onboarding-education-to-product-engineering-integration-work | pt:subdomain/customer-onboarding-education | - |

### pt:tools/operations/delivery-pipeline-operation

File: `ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/delivery-pipeline-operation.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| delivery-pipeline-operation/record-pipeline-run | command | yes | - | `pt.undecided.mandatory-change-progress-handover` draft; `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| delivery-pipeline-operation/propose-pipeline-change | command | yes | G2 proposed; G9 part proposed | `mgmt.undecided.mandatory-change-method-and-tooling-route` draft |
| delivery-pipeline-operation/approve-pipeline-change | command | no | P2 proposed; G2 proposed | `pt.not-found.pipeline-change-not-found` draft; `pt.not-ready.pipeline-change-not-approved` draft |
| delivery-pipeline-operation/decline-pipeline-change | command | no | G2 proposed | `pt.declined.pipeline-change-not-accepted` draft; `pt.not-found.pipeline-change-not-found` draft |
| delivery-pipeline-operation/read-pipeline-runs | query | no | - | `pt.not-found.pipeline-change-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/pipeline-tooling-provision/pipeline-tooling-released | consumes | The release of pipeline tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | tech:subdomain/ci-cd-practices-pipeline-tooling | - |
| tech:event/component-inventory-tooling/inventory-tooling-available | consumes | The component inventory tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | tech:subdomain/ci-cd-practices-pipeline-tooling | - |
| tech:event/dependency-watch-tooling/watch-tooling-available | consumes | The dependency watch tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | tech:subdomain/ci-cd-practices-pipeline-tooling | - |
| tech:event/documentation-and-permissions-checks/checks-available | consumes | A release of the documentation and permissions checks | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | tech:subdomain/ci-cd-practices-pipeline-tooling | - |
| tech:event/mcp-catalog-refresh/catalog-refresh-step-offered | consumes | That a catalog refresh step is offered as pipeline tooling, with the released generator version it runs | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | tech:subdomain/ci-cd-practices-pipeline-tooling | - |
| tech:event/ontology-check-integration/pipeline-steps-available | consumes | Approved pipeline steps | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | tech:subdomain/ci-cd-practices-pipeline-tooling | - |
| tech:event/release-and-roll-back-practice/release-and-roll-back-tooling-available | consumes | The release and roll-back tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | tech:subdomain/ci-cd-practices-pipeline-tooling | - |

### pt:tools/operations/feature-implementation

File: `ontologies/product-team/tools/operations/feature-implementation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/feature-implementation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| feature-implementation/propose-feature-change | command | yes | - | `pt.undecided.approved-standards-not-written` draft; `mgmt.undecided.mandatory-change-method-and-tooling-route` draft |
| feature-implementation/approve-feature-change | command | no | - | `pt.not-found.feature-change-not-found` draft |
| feature-implementation/decline-feature-change | command | no | - | `pt.not-found.feature-change-not-found` draft |
| feature-implementation/read-feature-changes | query | yes | - | `pt.not-found.feature-change-not-found` draft; `pt.undecided.progress-from-product-engineering-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/work-planning/planned-work | consumes | The work the team has planned for itself, from an approved plan | pt:catalog/contract/project-management-to-product-engineering-planned-work | pt:subdomain/project-management | - |
| pt:event/contract-definition/contract-approved | consumes | The approved contract, and that a contract has changed | pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog | pt:subdomain/contracts-mcp-tool-catalog | - |
| pt:event/mcp-catalog-generation/mcp-tool-catalog-generated | consumes | That the MCP tool catalog has been generated, and whether it is complete | pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog | pt:subdomain/contracts-mcp-tool-catalog | - |
| tech:event/adoption-support/adoption-help-given | consumes | That a team adopting a packaged reusable asset has been given help | tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets | tech:subdomain/packaging-dissemination | - |

### pt:tools/operations/go-live-readiness-check

File: `ontologies/product-team/tools/operations/go-live-readiness-check.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/go-live-readiness-check.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| go-live-readiness-check/propose-go-live | command | no | - | - |
| go-live-readiness-check/approve-go-live | command | no | - | `pt.not-found.go-live-check-not-found` draft |
| go-live-readiness-check/decline-go-live | command | no | - | `pt.not-found.go-live-check-not-found` draft |
| go-live-readiness-check/read-go-live-check | query | no | - | `pt.not-found.go-live-check-not-found` draft |

### pt:tools/operations/imposed-change-assessment

File: `ontologies/product-team/tools/operations/imposed-change-assessment.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/imposed-change-assessment.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| imposed-change-assessment/propose-imposed-change-assessment | command | no | - | - |
| imposed-change-assessment/record-imposed-change-assessment | command | yes | - | - |
| imposed-change-assessment/read-imposed-change-assessment | query | no | - | `pt.not-found.imposed-change-assessment-not-found` draft |

### pt:tools/operations/incident-response

File: `ontologies/product-team/tools/operations/incident-response.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/incident-response.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| incident-response/record-incident | command | yes | - | `pt.undecided.incident-classification` draft; `pt.undecided.personal-data-in-incident-record` draft |
| incident-response/record-incident-handling | command | no | P2 proposed; G5 proposed | `pt.not-found.product-incident-not-found` draft; `pt.not-ready.runbook-not-approved` draft; `pt.not-permitted.incident-command-only-by-a-person` draft; `pt.provider-unavailable.cloud-or-technology-provider-unavailable` draft |
| incident-response/request-security-incident-handling | command | yes | - | `bss.undecided.security-incident-classification` draft |
| incident-response/hand-over-incident-for-referral | command | yes | G5 proposed | `mgmt.undecided.emergency-declaration-criteria` draft; `pt.not-permitted.incident-command-only-by-a-person` draft |
| incident-response/read-incidents | query | no | - | `pt.not-found.product-incident-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/incident-response/suspected-security-incident-reported | emits | The report of a suspected security incident, and the product's incident facts | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | bss:subdomain/security-operations-incident-response | - |
| pt:event/incident-intake-and-reporting/reported-incident | consumes | The reported incident | pt:catalog/contract/customer-support-to-sre-reported-incidents | pt:subdomain/customer-support | - |
| bss:event/security-incident-response/joint-incident-handling | consumes | Coordination of a security incident affecting the product, with the containment and recovery decisions | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | bss:subdomain/security-operations-incident-response | - |
| bss:event/out-of-hours-security-response/product-team-reached | consumes | Coordination of a security incident affecting the product, started outside working hours | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | bss:subdomain/security-operations-incident-response | - |

### pt:tools/operations/live-product-maintenance

File: `ontologies/product-team/tools/operations/live-product-maintenance.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/live-product-maintenance.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| live-product-maintenance/propose-live-product-change | command | no | - | `pt.undecided.vulnerability-notice-handover-not-agreed` draft |
| live-product-maintenance/approve-live-product-change | command | no | - | `pt.not-found.live-product-change-not-found` draft |
| live-product-maintenance/decline-live-product-change | command | no | - | `pt.not-found.live-product-change-not-found` draft |
| live-product-maintenance/read-live-product-changes | query | no | - | `pt.not-found.live-product-change-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/model-provider-watch/model-change-notice | consumes | Which model is affected and what the provider announced | tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice | tech:subdomain/automation-agent-tooling | - |
| tech:event/component-maintenance-and-release/component-release-published | consumes | A release of the shared component | tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration | tech:subdomain/reusable-frameworks-components | - |
| tech:event/technology-transfer-support/transfer-guidance-given | consumes | Transfer guidance given to a Product Team for its own transfer or for applying the method for a mandatory change | tech:catalog/contract/technology-portability-migration-methods-to-product-engineering-technology-transfer-support | tech:subdomain/technology-portability-migration-methods | - |

### pt:tools/operations/on-call-and-operating-procedures

File: `ontologies/product-team/tools/operations/on-call-and-operating-procedures.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/on-call-and-operating-procedures.md`. Mode ai-assisted, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| on-call-and-operating-procedures/record-on-call-duty | command | yes | P1 proposed; G1 proposed; G2 proposed | `pt.not-permitted.on-call-duty-without-members-agreement` draft; `pt.undecided.nobody-takes-on-call-duty` draft; `pt.undecided.on-call-terms-not-defined` draft |
| on-call-and-operating-procedures/propose-runbook | command | no | G3 proposed | - |
| on-call-and-operating-procedures/approve-runbook | command | yes | P2 proposed; G3 proposed | `pt.not-found.on-call-arrangement-or-runbook-not-found` draft |
| on-call-and-operating-procedures/decline-runbook | command | no | G3 proposed | `pt.declined.runbook-not-accepted` draft; `pt.not-found.on-call-arrangement-or-runbook-not-found` draft |
| on-call-and-operating-procedures/read-on-call-and-runbooks | query | yes | P3 proposed; G3 proposed | `pt.not-found.on-call-arrangement-or-runbook-not-found` draft; `pt.not-ready.runbook-not-approved` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| pt:event/recovery-exercising/recovery-results-reported | consumes | A Product Team's recovery results, reported from SRE; a report, never a gate on the team | pt:catalog/contract/sre-to-enterprise-risk-recovery-results | ontologies/management/tools/operations/corporate-continuity-planning.yaml | mgmt-risk-compliance |
| pt:event/customer-data-loss-handling/report-of-actions-taken | consumes | The report of the actions taken after customer data was lost or corrupted without a security breach | pt:catalog/contract/sre-to-enterprise-risk-report-of-actions-after-customer-data-loss | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| pt:event/production-ai-agent-oversight/ai-agent-risk-reported | consumes | A Product Team's report of its own AI agent's risk | pt:catalog/contract/sre-to-enterprise-risk-risk-from-own-ai-agents | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-granted | emits | The decision on the request | mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions | ontologies/management/tools/operations/standards-exception-and-non-conformance-handling.yaml | mgmt-shared-operations |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-refused | emits | The decision on the request | mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions | ontologies/management/tools/operations/standards-exception-and-non-conformance-handling.yaml | mgmt-shared-operations |
| mgmt:event/standards-publication-and-versioning/approved-standard-published | emits | The published standard | mgmt:catalog/contract/standards-to-product-engineering-approved-standards | ontologies/management/tools/operations/standards-publication-and-versioning.yaml | mgmt-shared-operations |
| mgmt:event/standards-publication-and-versioning/standard-retired | emits | A retirement | mgmt:catalog/contract/standards-to-product-engineering-approved-standards | ontologies/management/tools/operations/standards-publication-and-versioning.yaml | mgmt-shared-operations |
| mgmt:event/trade-compliance-programme/programme-version-published | emits | That a new or changed version of the trade-compliance programme and its classification guidance has been published | mgmt:catalog/contract/compliance-to-product-engineering-trade-compliance-programme-and-classification | ontologies/management/tools/operations/trade-compliance-programme.yaml | mgmt-risk-compliance |
| bss:event/out-of-hours-security-response/product-team-reached | emits | Coordination of a security incident affecting the product, started outside working hours | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | ontologies/business-support/tools/operations/out-of-hours-security-response.yaml | bss-data-management-security |
| bss:event/security-incident-response/joint-incident-handling | emits | Coordination of a security incident affecting the product, with the containment and recovery decisions | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | ontologies/business-support/tools/operations/security-incident-response.yaml | bss-data-management-security |
| pt:event/incident-response/suspected-security-incident-reported | consumes | The report of a suspected security incident, and the product's incident facts | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | ontologies/business-support/tools/operations/security-incident-response.yaml | bss-data-management-security |
| bss:event/security-policy-and-standards/security-policy-published | emits | That a security policy, or its revision, has been published | bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies | ontologies/business-support/tools/operations/security-policy-and-standards.yaml | bss-data-management-security |
| bss:event/security-policy-and-standards/security-policy-retired | emits | That a published security policy has been retired | bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies | ontologies/business-support/tools/operations/security-policy-and-standards.yaml | bss-data-management-security |
| tech:event/accessibility-practice-guidance/accessibility-practice-offered | emits | Offered accessibility practice | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | ontologies/technical/tools/operations/accessibility-practice-guidance.yaml | tech-architecture-standards |
| tech:event/adoption-support/adoption-help-given | emits | That a team adopting a packaged reusable asset has been given help | tech:catalog/contract/packaging-dissemination-to-product-engineering-packaged-reusable-assets | ontologies/technical/tools/operations/adoption-support.yaml | tech-experimentation-innovation |
| tech:event/agent-action-observability/agent-observability-tooling-offered | emits | Offered agent observability tooling | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | ontologies/technical/tools/operations/agent-action-observability.yaml | tech-delivery-practices-tooling |
| tech:event/component-inventory-tooling/inventory-tooling-available | emits | The component inventory tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/technical/tools/operations/component-inventory-tooling.yaml | tech-delivery-practices-tooling |
| tech:event/component-maintenance-and-release/component-release-published | emits | A release of the shared component | tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration | ontologies/technical/tools/operations/component-maintenance-and-release.yaml | tech-architecture-standards |
| tech:event/component-maintenance-and-release/design-system-released | emits | A released design system version | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | ontologies/technical/tools/operations/component-maintenance-and-release.yaml | tech-architecture-standards |
| tech:event/component-maintenance-and-release/billing-integration-released | emits | A release of the standard billing integration | tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration | ontologies/technical/tools/operations/component-maintenance-and-release.yaml | tech-architecture-standards |
| tech:event/contract-compatibility-checking/fault-warning-issued | emits | A warning of a fault in a released version of the contract compatibility check: what is affected and what teams can do; advice only, no team is required to move | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/technical/tools/operations/contract-compatibility-checking.yaml | tech-delivery-practices-tooling |
| tech:event/dependency-watch-tooling/watch-tooling-available | emits | The dependency watch tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/technical/tools/operations/dependency-watch-tooling.yaml | tech-delivery-practices-tooling |
| tech:event/design-method-guidance/design-method-offered | emits | An offered design method | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | ontologies/technical/tools/operations/design-method-guidance.yaml | tech-architecture-standards |
| tech:event/documentation-and-permissions-checks/checks-available | emits | A release of the documentation and permissions checks | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/technical/tools/operations/documentation-and-permissions-checks.yaml | tech-delivery-practices-tooling |
| tech:event/mcp-catalog-refresh/catalog-refresh-step-offered | emits | That a catalog refresh step is offered as pipeline tooling, with the released generator version it runs | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/technical/tools/operations/mcp-catalog-refresh.yaml | tech-delivery-practices-tooling |
| tech:event/model-provider-watch/model-change-notice | emits | Which model is affected and what the provider announced | tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice | ontologies/technical/tools/operations/model-provider-watch.yaml | tech-ai-agent-engineering |
| tech:event/monitoring-tooling-provision/monitoring-tooling-version-offered | emits | An offered version of the monitoring tooling | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | ontologies/technical/tools/operations/monitoring-tooling-provision.yaml | tech-delivery-practices-tooling |
| tech:event/observability-pattern-adoption/observability-practice-offered | emits | An offered observability practice | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | ontologies/technical/tools/operations/observability-pattern-adoption.yaml | tech-delivery-practices-tooling |
| tech:event/ontology-check-integration/pipeline-steps-available | emits | Approved pipeline steps | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/technical/tools/operations/ontology-check-integration.yaml | tech-delivery-practices-tooling |
| tech:event/pipeline-tooling-provision/pipeline-tooling-released | emits | The release of pipeline tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/technical/tools/operations/pipeline-tooling-provision.yaml | tech-delivery-practices-tooling |
| tech:event/reference-architecture-publication/reference-architecture-published | emits | A published reference architecture | tech:catalog/contract/reference-architectures-patterns-to-product-engineering-reference-architectures | ontologies/technical/tools/operations/reference-architecture-publication.yaml | tech-architecture-standards |
| tech:event/release-and-roll-back-practice/release-and-roll-back-tooling-available | emits | The release and roll-back tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/technical/tools/operations/release-and-roll-back-practice.yaml | tech-delivery-practices-tooling |
| tech:event/standards-publication-and-guidance/standard-guidance-published | emits | Guidance to meet an approved standard | tech:catalog/contract/technical-standards-to-product-engineering-technical-standards | ontologies/technical/tools/operations/standards-publication-and-guidance.yaml | tech-architecture-standards |
| tech:event/standards-publication-and-guidance/proposal-shown-as-advice | emits | A proposal marked as advice | tech:catalog/contract/technical-standards-to-product-engineering-technical-standards | ontologies/technical/tools/operations/standards-publication-and-guidance.yaml | tech-architecture-standards |
| tech:event/technology-transfer-support/transfer-guidance-given | emits | Transfer guidance given to a Product Team for its own transfer or for applying the method for a mandatory change | tech:catalog/contract/technology-portability-migration-methods-to-product-engineering-technology-transfer-support | ontologies/technical/tools/operations/technology-transfer-support.yaml | tech-experimentation-innovation |
| pt:event/contract-definition/contract-approved | emits | The approved contract, and that a contract has changed | pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog | ontologies/product-team/tools/operations/contract-definition.yaml | pt-product-ontology |
| pt:event/customer-contract-register/promised-service-levels | emits | The service levels promised to each customer | pt:catalog/contract/sales-customer-contracts-to-sre-service-levels-promised-to-each-customer | ontologies/product-team/tools/operations/customer-contract-register.yaml | pt-go-to-market |
| pt:event/customer-onboarding/setup-request | emits | The setup request | pt:catalog/contract/customer-onboarding-education-to-devops-data-migration-and-environment | ontologies/product-team/tools/operations/customer-onboarding.yaml | pt-customer-experience |
| pt:event/customer-onboarding/integration-request | emits | The integration request | pt:catalog/contract/customer-onboarding-education-to-product-engineering-integration-work | ontologies/product-team/tools/operations/customer-onboarding.yaml | pt-customer-experience |
| pt:event/incident-intake-and-reporting/reported-incident | emits | The reported incident | pt:catalog/contract/customer-support-to-sre-reported-incidents | ontologies/product-team/tools/operations/incident-intake-and-reporting.yaml | pt-customer-experience |
| pt:event/mcp-catalog-generation/mcp-tool-catalog-generated | emits | That the MCP tool catalog has been generated, and whether it is complete | pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog | ontologies/product-team/tools/operations/mcp-catalog-generation.yaml | pt-product-ontology |
| pt:event/team-vendor-exit-planning/vendor-exit-plan-approved | emits | The decision to leave the vendor: the team vendor and the exit plan the Product Team agreed by consensus | pt:catalog/contract/purchasing-outside-services-to-devops-vendor-exit-plan | ontologies/product-team/tools/operations/team-vendor-exit-planning.yaml | pt-finance |
| pt:event/work-planning/planned-work | emits | The work the team has planned for itself, from an approved plan | pt:catalog/contract/project-management-to-product-engineering-planned-work | ontologies/product-team/tools/operations/work-planning.yaml | pt-management |
