# Round 7 review list: tech-delivery-practices-tooling

19 tool designs of your own (90 operations); 21 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### tech:tools/operations/agent-action-observability

File: `ontologies/technical/tools/operations/agent-action-observability.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-action-observability.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-action-observability/propose-agent-observability-tooling | command | yes | G2 proposed | `tech.undecided.agent-observability-on-proposed-requirements` draft; `tech.undecided.agent-observability-need-from-product-team-no-link` draft; `tech.undecided.telemetry-personal-data-handling` draft |
| agent-action-observability/approve-agent-observability-tooling | command | yes | P2 proposed; G1 proposed | `tech.not-found.agent-observability-tooling-not-found` draft; `tech.not-ready.agent-observability-tooling-not-approved` draft |
| agent-action-observability/decline-agent-observability-tooling | command | no | P2 proposed; G2 proposed | `tech.not-found.agent-observability-tooling-not-found` draft; `tech.declined.agent-observability-tooling-not-accepted` draft |
| agent-action-observability/list-agent-observability-tooling | query | no | P3 proposed; G1 proposed; G2 proposed | `tech.not-found.no-agent-observability-tooling-offered` draft |
| agent-action-observability/hand-over-security-relevant-finding | command | no | P3 proposed | `tech.not-found.agent-observability-tooling-not-found` draft |
| agent-action-observability/record-agent-log-legal-hold | command | yes | - | - |
| agent-action-observability/propose-agent-log-disposal | command | yes | G10 proposed | - |
| agent-action-observability/approve-agent-log-disposal | command | no | G10 proposed; G12 part proposed | `tech.not-ready.agent-log-disposal-not-approved` draft |
| agent-action-observability/list-agent-log-disposals | query | yes | G12 part proposed | `tech.not-found.no-agent-log-disposal-recorded` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/agent-action-observability/agent-observability-tooling-offered | emits | Offered agent observability tooling | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | pt:subdomain/sre | - |

### tech:tools/operations/api-documentation-standards

File: `ontologies/technical/tools/operations/api-documentation-standards.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/api-documentation-standards.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| api-documentation-standards/propose-api-documentation-standards-revision | command | yes | G2 proposed | `tech.undecided.api-documentation-standards-route-to-teams` draft |
| api-documentation-standards/approve-api-documentation-standards-revision | command | yes | P1 proposed; P2 proposed; G1 proposed; G2 proposed | `tech.not-found.api-documentation-standards-revision-not-found` draft; `tech.not-ready.api-documentation-standards-revision-not-approved` draft; `tech.undecided.api-documentation-standards-ownership` draft |
| api-documentation-standards/decline-api-documentation-standards-revision | command | no | P1 proposed; G2 proposed | `tech.not-found.api-documentation-standards-revision-not-found` draft; `tech.declined.api-documentation-standards-revision-not-accepted` draft |
| api-documentation-standards/read-api-documentation-standards | query | yes | - | `tech.not-found.api-documentation-standards-not-found` draft; `tech.undecided.api-documentation-standards-route-to-teams` draft; `mgmt.undecided.standard-version-and-transition-rules` draft |

### tech:tools/operations/backup-and-recovery-practice

File: `ontologies/technical/tools/operations/backup-and-recovery-practice.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/backup-and-recovery-practice.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| backup-and-recovery-practice/propose-backup-recovery-practice | command | yes | P1 proposed; G2 proposed | `tech.undecided.backup-recovery-practice-before-approved-requirements` draft; `pt.undecided.recovery-rehearsal-against-production` draft |
| backup-and-recovery-practice/propose-backup-recovery-requirements | command | yes | - | `tech.undecided.backup-requirements-input-route` draft |
| backup-and-recovery-practice/record-recovery-demonstration | command | yes | P1 proposed | `tech.not-found.backup-recovery-practice-draft-not-found` draft; `tech.undecided.backup-recovery-practice-checks-before-acceptance` draft |
| backup-and-recovery-practice/publish-backup-recovery-practice | command | yes | P1 proposed; P2 proposed; G1 proposed | `tech.not-found.backup-recovery-practice-draft-not-found` draft; `tech.not-ready.backup-recovery-practice-not-accepted` draft; `tech.undecided.backup-recovery-practice-checks-before-acceptance` draft |
| backup-and-recovery-practice/decline-backup-recovery-practice | command | no | P1 proposed; G2 proposed | `tech.not-found.backup-recovery-practice-draft-not-found` draft; `tech.declined.backup-recovery-practice-not-accepted` draft |
| backup-and-recovery-practice/list-backup-recovery-practices | query | no | G1 proposed; G2 proposed | `tech.not-found.no-backup-recovery-practice-offered` draft |

### tech:tools/operations/capacity-planning-practice

File: `ontologies/technical/tools/operations/capacity-planning-practice.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/capacity-planning-practice.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| capacity-planning-practice/propose-capacity-planning-practice | command | yes | P1 proposed; G2 proposed | `pt.undecided.capacity-plan-periods-undefined` draft |
| capacity-planning-practice/approve-capacity-planning-practice | command | yes | P1 proposed; P2 proposed; G1 proposed | `tech.not-found.capacity-planning-practice-draft-not-found` draft; `tech.not-ready.capacity-planning-practice-not-approved` draft; `tech.undecided.capacity-planning-practice-checks-before-approval` draft |
| capacity-planning-practice/decline-capacity-planning-practice | command | no | P1 proposed; G2 proposed | `tech.not-found.capacity-planning-practice-draft-not-found` draft; `tech.declined.capacity-planning-practice-not-accepted` draft |
| capacity-planning-practice/list-capacity-planning-practices | query | no | G1 proposed; G2 proposed | `tech.not-found.no-capacity-planning-practice-offered` draft |

### tech:tools/operations/component-inventory-tooling

File: `ontologies/technical/tools/operations/component-inventory-tooling.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/component-inventory-tooling.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| component-inventory-tooling/publish-inventory-tooling | command | yes | - | - |
| component-inventory-tooling/list-shipped-components | query | yes | P3 proposed; G1 proposed | `tech.undecided.component-inventory-sources-not-set` draft; `tech.not-ready.component-inventory-manifest-not-readable` draft |
| component-inventory-tooling/check-inventory-tooling-release | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/component-inventory-tooling/inventory-tooling-available | emits | The component inventory tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | pt:subdomain/devops | - |

### tech:tools/operations/contract-compatibility-checking

File: `ontologies/technical/tools/operations/contract-compatibility-checking.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/contract-compatibility-checking.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| contract-compatibility-checking/publish-compatibility-check | command | yes | - | `tech.undecided.incompatible-change-rules-not-defined` draft; `tech.undecided.breaking-change-versioning-not-defined` draft |
| contract-compatibility-checking/check-contract-versions | query | yes | G4 proposed | - |
| contract-compatibility-checking/issue-fault-warning | command | no | - | - |
| contract-compatibility-checking/list-compatibility-check-releases | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/capability-and-cross-domain-contract-method/contract-method-approved-for-tooling | consumes | The contract method and templates | tech:catalog/contract/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts | tech:subdomain/specification-contract-methods | - |
| tech:event/contract-compatibility-checking/security-relevant-finding-referred | emits | That a confirmed fault in, or finding about, a released version of the contract compatibility check has a security effect (P-14), what it is and which version it affects; no personal data | tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding | bss:subdomain/security-operations-incident-response | - |
| tech:event/contract-compatibility-checking/fault-warning-issued | emits | A warning of a fault in a released version of the contract compatibility check: what is affected and what teams can do; advice only, no team is required to move | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | pt:subdomain/devops | - |

### tech:tools/operations/dependency-watch-tooling

File: `ontologies/technical/tools/operations/dependency-watch-tooling.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/dependency-watch-tooling.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| dependency-watch-tooling/publish-watch-tooling | command | yes | - | - |
| dependency-watch-tooling/check-shipped-components | query | yes | P3 proposed; G1 proposed; G6 proposed | `tech.undecided.dependency-watch-rules-not-set` draft; `tech.provider-unavailable.dependency-watch-data-not-readable` draft |
| dependency-watch-tooling/notify-component-finding | event | yes | G2 proposed | `tech.not-found.dependency-watch-finding-not-found` draft |
| dependency-watch-tooling/propose-upgrade | command | no | - | `tech.not-found.dependency-watch-finding-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/dependency-watch-tooling/watch-tooling-available | emits | The dependency watch tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | pt:subdomain/devops | - |

### tech:tools/operations/documentation-and-permissions-checks

File: `ontologies/technical/tools/operations/documentation-and-permissions-checks.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/documentation-and-permissions-checks.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| documentation-and-permissions-checks/propose-check-rules | command | yes | G4 proposed | `tech.undecided.staleness-meaning-not-defined` draft |
| documentation-and-permissions-checks/approve-check-rules | command | no | G4 proposed | `tech.not-found.documentation-check-rules-draft-not-found` draft; `tech.declined.documentation-check-rules-not-accepted` draft |
| documentation-and-permissions-checks/publish-checks | command | yes | P2 proposed; G4 proposed | `tech.not-ready.documentation-check-rules-not-approved` draft; `tech.undecided.standards-check-mandatory-or-offered` draft |
| documentation-and-permissions-checks/check-documentation-and-permissions | query | yes | P5 proposed; G2 proposed | `tech.undecided.staleness-meaning-not-defined` draft; `mgmt.undecided.shortfall-report-link-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/documentation-and-permissions-checks/checks-available | emits | A release of the documentation and permissions checks | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | pt:subdomain/devops | - |
| tech:event/standards-check-definition/standards-check-definition-confirmed | consumes | A confirmed standards check definition | tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks | tech:subdomain/technical-standards | - |

### tech:tools/operations/incident-practice-guidance

File: `ontologies/technical/tools/operations/incident-practice-guidance.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/incident-practice-guidance.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| incident-practice-guidance/propose-incident-practice | command | yes | G2 proposed | `pt.undecided.incident-classification` draft; `tech.undecided.incident-practice-security-and-data-loss-scope` draft |
| incident-practice-guidance/publish-incident-practice | command | yes | P2 proposed; G1 proposed | `tech.not-found.incident-practice-draft-not-found` draft; `tech.not-ready.incident-practice-not-accepted` draft |
| incident-practice-guidance/decline-incident-practice | command | no | G2 proposed | `tech.not-found.incident-practice-draft-not-found` draft; `tech.declined.incident-practice-not-accepted` draft |
| incident-practice-guidance/list-incident-practices | query | yes | P3 proposed; G1 proposed; G2 proposed | `tech.not-found.no-incident-practice-offered` draft; `tech.undecided.incident-practice-help-during-an-incident` draft |

### tech:tools/operations/mandatory-change-tooling

File: `ontologies/technical/tools/operations/mandatory-change-tooling.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/mandatory-change-tooling.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mandatory-change-tooling/propose-change-tooling | command | no | G2 proposed | - |
| mandatory-change-tooling/approve-change-tooling | command | no | G2 proposed | `tech.not-found.mandatory-change-tooling-not-found` draft |
| mandatory-change-tooling/decline-change-tooling | command | no | G6 proposed | `tech.not-found.mandatory-change-tooling-not-found` draft; `tech.declined.mandatory-change-tooling-not-accepted` draft |
| mandatory-change-tooling/publish-change-tooling | command | yes | - | `tech.undecided.mandatory-change-tooling-recipients` draft |
| mandatory-change-tooling/issue-late-tooling-notice | command | no | G2 proposed | - |
| mandatory-change-tooling/issue-fault-warning | command | no | - | `tech.not-found.mandatory-change-tooling-not-found` draft |
| mandatory-change-tooling/read-tooling-check-result | query | no | - | `tech.not-found.mandatory-change-tooling-not-found` draft |
| mandatory-change-tooling/read-change-tooling | query | no | - | `tech.not-found.mandatory-change-tooling-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/mandatory-change-tooling/change-tooling-published | emits | The tooling for the mandatory change | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change | mgmt:subdomain/shared-services-management | - |

### tech:tools/operations/mcp-catalog-refresh

File: `ontologies/technical/tools/operations/mcp-catalog-refresh.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/mcp-catalog-refresh.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mcp-catalog-refresh/publish-refresh-step | command | yes | P2 proposed | `tech.not-found.catalog-refresh-step-not-found` draft; `tech.undecided.catalog-refresh-packaging-line-not-drawn` draft; `tech.undecided.catalog-refresh-api-version-not-defined` draft |
| mcp-catalog-refresh/list-refresh-steps | query | no | - | `tech.not-found.catalog-refresh-step-not-found` draft |
| mcp-catalog-refresh/withdraw-refresh-step | command | yes | - | `tech.not-found.catalog-refresh-step-not-found` draft; `tech.undecided.catalog-refresh-step-withdrawal-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/mcp-catalog-refresh/catalog-refresh-step-offered | emits | That a catalog refresh step is offered as pipeline tooling, with the released generator version it runs | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | pt:subdomain/devops | - |
| tech:event/tool-catalog-refresh-in-pipelines/catalog-refresh-step-released | consumes | That a catalog refresh step is available, with the released generator version it runs | tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh | tech:subdomain/mcp-tool-generation | - |

### tech:tools/operations/monitoring-tooling-provision

File: `ontologies/technical/tools/operations/monitoring-tooling-provision.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/monitoring-tooling-provision.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| monitoring-tooling-provision/propose-monitoring-tooling-version | command | yes | G2 proposed | `tech.undecided.monitoring-need-from-product-team-no-link` draft; `tech.undecided.telemetry-personal-data-handling` draft |
| monitoring-tooling-provision/approve-monitoring-tooling-version | command | yes | P2 part proposed; G1 proposed | `tech.not-found.monitoring-tooling-version-not-found` draft; `tech.not-ready.monitoring-tooling-version-not-approved` draft; `tech.undecided.monitoring-tooling-approval-checks` draft |
| monitoring-tooling-provision/decline-monitoring-tooling-version | command | no | P2 part proposed; G2 proposed | `tech.not-found.monitoring-tooling-version-not-found` draft; `tech.declined.monitoring-tooling-version-not-accepted` draft |
| monitoring-tooling-provision/issue-fault-warning | command | no | - | `tech.not-found.monitoring-tooling-version-not-found` draft |
| monitoring-tooling-provision/list-monitoring-tooling | query | no | P3 proposed; G1 proposed; G2 proposed | `tech.not-found.no-monitoring-tooling-offered` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/monitoring-tooling-provision/monitoring-tooling-version-offered | emits | An offered version of the monitoring tooling | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | pt:subdomain/sre | - |

### tech:tools/operations/observability-pattern-adoption

File: `ontologies/technical/tools/operations/observability-pattern-adoption.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/observability-pattern-adoption.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| observability-pattern-adoption/propose-observability-practice | command | yes | G2 proposed | `tech.undecided.telemetry-personal-data-handling` draft |
| observability-pattern-adoption/approve-observability-practice | command | yes | G1 proposed | `tech.not-found.observability-practice-draft-not-found` draft; `tech.not-ready.observability-practice-not-approved` draft; `tech.undecided.observability-practice-checks-before-approval` draft |
| observability-pattern-adoption/decline-observability-practice | command | no | G2 proposed | `tech.not-found.observability-practice-draft-not-found` draft; `tech.declined.observability-practice-not-accepted` draft |
| observability-pattern-adoption/list-observability-practices | query | yes | P3 proposed; G1 proposed; G2 proposed | `tech.not-found.no-observability-practice-offered` draft; `tech.undecided.observability-help-to-one-product` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/observability-pattern-adoption/observability-practice-offered | emits | An offered observability practice | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | pt:subdomain/sre | - |
| tech:event/observability-pattern-design/observability-pattern-made-available | consumes | An observability pattern | tech:catalog/contract/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns | tech:subdomain/reference-architectures-patterns | - |

### tech:tools/operations/ontology-check-integration

File: `ontologies/technical/tools/operations/ontology-check-integration.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ontology-check-integration.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ontology-check-integration/propose-pipeline-steps | command | yes | P2 proposed; G1 part proposed | - |
| ontology-check-integration/approve-pipeline-steps | command | yes | G1 part proposed | `tech.not-ready.pipeline-steps-not-prepared` draft |
| ontology-check-integration/decline-pipeline-steps | command | no | G1 part proposed | `tech.not-ready.pipeline-steps-not-prepared` draft; `tech.declined.pipeline-steps-not-accepted` draft |
| ontology-check-integration/publish-pipeline-steps | command | no | - | - |
| ontology-check-integration/issue-fault-warning | command | no | - | `tech.not-found.pipeline-steps-not-found` draft |
| ontology-check-integration/read-pipeline-steps | query | no | G1 part proposed | `tech.not-found.pipeline-steps-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ontology-check-integration/pipeline-steps-available | emits | Approved pipeline steps | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | pt:subdomain/devops | - |
| tech:event/pipeline-automation/pipeline-automation-released | consumes | An approved release of the automation | tech:catalog/contract/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation | tech:subdomain/automation-agent-tooling | - |
| tech:event/pipeline-ontology-checks/ontology-checks-released | consumes | That a release of the pipeline ontology checks is available, with what each check tests | tech:catalog/contract/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks | tech:subdomain/ontology-quality-validation-tooling | - |

### tech:tools/operations/openapi-specification-generation

File: `ontologies/technical/tools/operations/openapi-specification-generation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/openapi-specification-generation.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| openapi-specification-generation/publish-openapi-generation-tooling | command | yes | - | - |
| openapi-specification-generation/issue-openapi-document | command | yes | G4 proposed | `tech.not-found.api-source-not-found` draft; `tech.undecided.generation-on-incomplete-documentation` draft; `tech.undecided.generation-for-other-technologies` draft |
| openapi-specification-generation/issue-fault-warning | command | no | - | - |
| openapi-specification-generation/list-openapi-generation-tooling | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/openapi-specification-generation/openapi-generation-tooling-released | emits | That a release of the OpenAPI generation tooling is available, with what the OpenAPI document holds | tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml | tech:subdomain/mcp-tool-generation | - |
| tech:event/openapi-specification-generation/security-relevant-finding-referred | emits | That a confirmed fault in, or finding about, a released version of the OpenAPI generation tooling has a security effect (P-14), what it is and which version it affects; no personal data | tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding | bss:subdomain/security-operations-incident-response | - |

### tech:tools/operations/permissions-file-tooling

File: `ontologies/technical/tools/operations/permissions-file-tooling.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/permissions-file-tooling.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| permissions-file-tooling/publish-permissions-file-tooling | command | yes | - | `tech.undecided.permissions-file-format-not-agreed` draft |
| permissions-file-tooling/check-permissions-file | query | yes | G5 proposed | `tech.undecided.out-of-step-permissions-file-rejection` draft |
| permissions-file-tooling/propose-permissions-file-entries | command | yes | - | `tech.undecided.proposed-permission-entry-content` draft |
| permissions-file-tooling/list-permissions-file-tooling | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/permissions-file-tooling/permissions-file-tooling-released | emits | That a release of the permissions file tooling is available, with what it checks and the file format it expects | tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml | tech:subdomain/mcp-tool-generation | - |

### tech:tools/operations/pipeline-tooling-provision

File: `ontologies/technical/tools/operations/pipeline-tooling-provision.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/pipeline-tooling-provision.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| pipeline-tooling-provision/propose-release | command | yes | P1 part proposed; G2 proposed | `tech.undecided.pipeline-tooling-route-not-agreed` draft |
| pipeline-tooling-provision/approve-release | command | no | G2 proposed | `tech.not-found.pipeline-tooling-release-not-found` draft |
| pipeline-tooling-provision/decline-release | command | no | G2 proposed | `tech.not-found.pipeline-tooling-release-not-found` draft; `tech.declined.pipeline-tooling-release-not-accepted` draft |
| pipeline-tooling-provision/publish-release | command | no | - | - |
| pipeline-tooling-provision/issue-fault-warning | command | no | - | `tech.not-found.pipeline-tooling-release-not-found` draft |
| pipeline-tooling-provision/read-release | query | no | - | `tech.not-found.pipeline-tooling-release-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/pipeline-tooling-provision/pipeline-tooling-released | emits | The release of pipeline tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | pt:subdomain/devops | - |

### tech:tools/operations/release-and-roll-back-practice

File: `ontologies/technical/tools/operations/release-and-roll-back-practice.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/release-and-roll-back-practice.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| release-and-roll-back-practice/propose-release-practice | command | no | - | `pt.undecided.release-approval-not-defined` draft |
| release-and-roll-back-practice/publish-release-practice | command | no | - | `tech.not-found.release-practice-draft-not-found` draft |
| release-and-roll-back-practice/decline-release-practice | command | no | - | `tech.not-found.release-practice-draft-not-found` draft |
| release-and-roll-back-practice/list-release-practices | query | no | P4 proposed | `tech.not-found.no-release-practice-offered` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/release-and-roll-back-practice/release-and-roll-back-tooling-available | emits | The release and roll-back tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | pt:subdomain/devops | - |

### tech:tools/operations/reliability-practice-guidance

File: `ontologies/technical/tools/operations/reliability-practice-guidance.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/reliability-practice-guidance.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| reliability-practice-guidance/propose-reliability-practice | command | yes | G2 proposed | `tech.undecided.reliability-targets-and-customer-commitments` draft |
| reliability-practice-guidance/publish-reliability-practice | command | yes | P2 proposed; G1 proposed | `tech.not-found.reliability-practice-draft-not-found` draft; `tech.not-ready.reliability-practice-not-accepted` draft; `tech.undecided.reliability-practice-checks-before-acceptance` draft |
| reliability-practice-guidance/decline-reliability-practice | command | no | G2 proposed | `tech.not-found.reliability-practice-draft-not-found` draft; `tech.declined.reliability-practice-not-accepted` draft |
| reliability-practice-guidance/list-reliability-practices | query | no | P3 proposed; G1 proposed; G2 proposed | `tech.not-found.no-reliability-practice-offered` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| tech:event/mandatory-change-tooling/change-tooling-published | consumes | The tooling for the change | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change | ontologies/management/tools/operations/mandatory-cross-team-change-coordination.yaml | mgmt-shared-operations |
| tech:event/contract-compatibility-checking/security-relevant-finding-referred | consumes | That a confirmed fault in, or finding about, a released version of the contract compatibility check has a security effect (P-14), what it is and which version it affects; no personal data | tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding | ontologies/business-support/tools/operations/vulnerability-tracking.yaml | bss-data-management-security |
| tech:event/openapi-specification-generation/security-relevant-finding-referred | consumes | That a confirmed fault in, or finding about, a released version of the OpenAPI generation tooling has a security effect (P-14), what it is and which version it affects; no personal data | tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding | ontologies/business-support/tools/operations/vulnerability-tracking.yaml | bss-data-management-security |
| tech:event/capability-and-cross-domain-contract-method/contract-method-approved-for-tooling | emits | The contract method and templates | tech:catalog/contract/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts | ontologies/technical/tools/operations/capability-and-cross-domain-contract-method.yaml | tech-knowledge-engineering |
| tech:event/openapi-specification-generation/openapi-generation-tooling-released | consumes | That a release of the OpenAPI generation tooling is available, with what the OpenAPI document holds | tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml | ontologies/technical/tools/operations/mcp-tool-catalog-generation.yaml | tech-ai-agent-engineering |
| tech:event/permissions-file-tooling/permissions-file-tooling-released | consumes | That a release of the permissions file tooling is available, with what it checks and the file format it expects | tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml | ontologies/technical/tools/operations/mcp-tool-catalog-generation.yaml | tech-ai-agent-engineering |
| tech:event/observability-pattern-design/observability-pattern-made-available | emits | An observability pattern | tech:catalog/contract/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns | ontologies/technical/tools/operations/observability-pattern-design.yaml | tech-architecture-standards |
| tech:event/pipeline-automation/pipeline-automation-released | emits | An approved release of the automation | tech:catalog/contract/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation | ontologies/technical/tools/operations/pipeline-automation.yaml | tech-ai-agent-engineering |
| tech:event/pipeline-ontology-checks/ontology-checks-released | emits | That a release of the pipeline ontology checks is available, with what each check tests | tech:catalog/contract/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks | ontologies/technical/tools/operations/pipeline-ontology-checks.yaml | tech-knowledge-engineering |
| tech:event/standards-check-definition/standards-check-definition-confirmed | emits | A confirmed standards check definition | tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks | ontologies/technical/tools/operations/standards-check-definition.yaml | tech-architecture-standards |
| tech:event/tool-catalog-refresh-in-pipelines/catalog-refresh-step-released | emits | That a catalog refresh step is available, with the released generator version it runs | tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh | ontologies/technical/tools/operations/tool-catalog-refresh-in-pipelines.yaml | tech-ai-agent-engineering |
| tech:event/pipeline-tooling-provision/pipeline-tooling-released | consumes | The release of pipeline tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml | pt-product-development |
| tech:event/component-inventory-tooling/inventory-tooling-available | consumes | The component inventory tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml | pt-product-development |
| tech:event/dependency-watch-tooling/watch-tooling-available | consumes | The dependency watch tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml | pt-product-development |
| tech:event/documentation-and-permissions-checks/checks-available | consumes | A release of the documentation and permissions checks | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml | pt-product-development |
| tech:event/mcp-catalog-refresh/catalog-refresh-step-offered | consumes | That a catalog refresh step is offered as pipeline tooling, with the released generator version it runs | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml | pt-product-development |
| tech:event/ontology-check-integration/pipeline-steps-available | consumes | Approved pipeline steps | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml | pt-product-development |
| tech:event/release-and-roll-back-practice/release-and-roll-back-tooling-available | consumes | The release and roll-back tooling | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks | ontologies/product-team/tools/operations/delivery-pipeline-operation.yaml | pt-product-development |
| tech:event/agent-action-observability/agent-observability-tooling-offered | consumes | Offered agent observability tooling | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | ontologies/product-team/tools/operations/production-ai-agent-oversight.yaml | pt-product-development |
| tech:event/monitoring-tooling-provision/monitoring-tooling-version-offered | consumes | An offered version of the monitoring tooling | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | ontologies/product-team/tools/operations/reliability-monitoring.yaml | pt-product-development |
| tech:event/observability-pattern-adoption/observability-practice-offered | consumes | An offered observability practice | tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling | ontologies/product-team/tools/operations/reliability-monitoring.yaml | pt-product-development |
