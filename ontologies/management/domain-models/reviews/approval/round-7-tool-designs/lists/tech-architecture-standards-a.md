# Round 7 review list: tech-architecture-standards-a

15 tool designs of your own (63 operations); 23 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### tech:tools/operations/accessibility-practice-guidance

File: `ontologies/technical/tools/operations/accessibility-practice-guidance.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/accessibility-practice-guidance.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| accessibility-practice-guidance/propose-accessibility-practice | command | yes | G2 proposed | `tech.undecided.accessibility-rules-and-jurisdictions` draft; `tech.undecided.accessibility-practice-involving-users-privacy` draft |
| accessibility-practice-guidance/approve-accessibility-practice | command | yes | - | `tech.not-found.accessibility-practice-draft-not-found` draft; `tech.undecided.accessibility-rules-and-jurisdictions` draft |
| accessibility-practice-guidance/decline-accessibility-practice | command | no | G2 proposed | `tech.not-found.accessibility-practice-draft-not-found` draft; `tech.declined.accessibility-practice-not-approved` draft |
| accessibility-practice-guidance/hand-over-accessibility-requirement | command | yes | - | `tech.undecided.accessibility-rules-and-jurisdictions` draft |
| accessibility-practice-guidance/list-accessibility-practice | query | no | G2 proposed | `tech.not-found.no-accessibility-practice-offered` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/accessibility-practice-guidance/accessibility-practice-offered | emits | Offered accessibility practice | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | pt:subdomain/product-design-ux | - |

### tech:tools/operations/adr-method-and-templates

File: `ontologies/technical/tools/operations/adr-method-and-templates.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/adr-method-and-templates.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| adr-method-and-templates/propose-adr-method | command | no | G2 part proposed; G3 proposed | - |
| adr-method-and-templates/approve-adr-method | command | yes | P2 proposed; G2 part proposed; G3 proposed | `tech.not-found.adr-method-draft-not-found` draft; `tech.undecided.adr-method-route-to-teams-not-agreed` draft; `tech.undecided.adr-method-change-notice-not-defined` draft |
| adr-method-and-templates/decline-adr-method | command | no | P2 proposed; G2 part proposed; G3 proposed | `tech.not-found.adr-method-draft-not-found` draft; `tech.declined.adr-method-draft-not-accepted` draft |
| adr-method-and-templates/read-adr-method | query | yes | P4 proposed | `tech.not-found.adr-method-not-found` draft; `tech.undecided.adr-method-route-to-teams-not-agreed` draft |

### tech:tools/operations/ai-agent-standards-proposal

File: `ontologies/technical/tools/operations/ai-agent-standards-proposal.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ai-agent-standards-proposal.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ai-agent-standards-proposal/propose-agent-requirements-draft | command | no | P3 proposed | - |
| ai-agent-standards-proposal/approve-agent-requirements-proposal | command | yes | P3 proposed | `tech.undecided.standard-proposal-content-not-defined` draft |
| ai-agent-standards-proposal/decline-agent-requirements-draft | command | no | G3 proposed | `tech.declined.standard-proposal-draft-not-accepted` draft |
| ai-agent-standards-proposal/read-agent-requirements-proposal | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ai-agent-standards-proposal/ai-agent-requirements-proposed | emits | Proposed AI agent requirements | tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements | mgmt:subdomain/standards | - |

### tech:tools/operations/architecture-demonstration

File: `ontologies/technical/tools/operations/architecture-demonstration.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/architecture-demonstration.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| architecture-demonstration/record-demonstration-aim | command | yes | G1 proposed | `tech.not-found.packaged-innovation-not-found` draft |
| architecture-demonstration/propose-demonstration | command | yes | P2 proposed; G1 proposed | `tech.not-ready.demonstration-aim-not-set` draft; `tech.not-ready.demonstration-sandbox-not-ready` draft |
| architecture-demonstration/approve-demonstration | command | yes | P2 proposed | `tech.not-found.demonstration-not-found` draft |
| architecture-demonstration/decline-demonstration | command | yes | P2 proposed | `tech.not-found.demonstration-not-found` draft |
| architecture-demonstration/list-demonstrations | query | yes | - | `tech.not-found.demonstration-not-found` draft |

### tech:tools/operations/backup-and-recovery-requirements-proposal

File: `ontologies/technical/tools/operations/backup-and-recovery-requirements-proposal.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/backup-and-recovery-requirements-proposal.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| backup-and-recovery-requirements-proposal/approve-backup-requirements-proposal | command | yes | P3 proposed | `tech.undecided.backup-requirements-testability-not-defined` draft; `tech.undecided.standard-proposal-content-not-defined` draft |
| backup-and-recovery-requirements-proposal/decline-backup-requirements-draft | command | no | G3 proposed | `tech.declined.standard-proposal-draft-not-accepted` draft |
| backup-and-recovery-requirements-proposal/read-backup-requirements-proposal | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/backup-and-recovery-requirements-proposal/backup-and-recovery-requirements-proposed | emits | Proposed backup and recovery requirements | tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements | mgmt:subdomain/standards | - |

### tech:tools/operations/billing-service-sourcing

File: `ontologies/technical/tools/operations/billing-service-sourcing.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/billing-service-sourcing.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| billing-service-sourcing/check-billing-service-candidates | query | yes | - | `tech.provider-unavailable.billing-provider-material-not-obtained` draft; `tech.undecided.billing-sales-tax-coverage-not-defined` draft |
| billing-service-sourcing/record-billing-sourcing-result | command | yes | G6 proposed | `tech.undecided.billing-sourcing-and-selection-split` draft; `tech.undecided.billing-sourcing-agreement-not-defined` draft |
| billing-service-sourcing/hand-over-standard-billing-service | command | yes | P4 proposed | `tech.not-found.no-billing-service-sourced` draft; `tech.undecided.standard-billing-service-hand-back-not-defined` draft |
| billing-service-sourcing/read-billing-sourcing-result | query | no | - | `tech.not-found.no-billing-service-sourced` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/billing-service-sourcing/standard-billing-service-sourced | emits | The standard billing service, made known as sourced | tech:catalog/contract/component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service | mgmt:subdomain/revenue-collection-billing-operations | - |

### tech:tools/operations/build-or-buy-evaluation

File: `ontologies/technical/tools/operations/build-or-buy-evaluation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/build-or-buy-evaluation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| build-or-buy-evaluation/check-build-or-buy-options | query | yes | - | `tech.not-ready.component-need-not-stated` draft; `tech.undecided.build-or-buy-criteria-not-defined` draft |
| build-or-buy-evaluation/record-build-or-buy-outcome | command | yes | - | `tech.not-ready.component-need-not-stated` draft; `tech.undecided.build-or-buy-outcome-standing` draft |
| build-or-buy-evaluation/read-build-or-buy-outcome | query | yes | - | `tech.not-found.no-build-or-buy-outcome` draft |
| build-or-buy-evaluation/withdraw-build-or-buy-outcome | command | no | - | `tech.not-found.no-build-or-buy-outcome` draft |

### tech:tools/operations/business-decision-traceability

File: `ontologies/technical/tools/operations/business-decision-traceability.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/business-decision-traceability.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| business-decision-traceability/record-decision-link | command | yes | G4 proposed; G5 part proposed | - |
| business-decision-traceability/check-decision-links | query | yes | G4 proposed | `tech.undecided.decision-link-found-wrong-at-review` draft |
| business-decision-traceability/read-decision-link | query | no | - | `tech.not-found.decision-link-not-found` draft |

### tech:tools/operations/component-adoption-support

File: `ontologies/technical/tools/operations/component-adoption-support.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/component-adoption-support.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| component-adoption-support/publish-component-documentation | command | yes | P1 part proposed; G1 proposed | `tech.undecided.component-help-outside-maintained-set` draft |
| component-adoption-support/read-upgrade-answer | query | yes | P1 part proposed; P3 part proposed | `tech.undecided.routine-adoption-questions-not-defined` draft; `tech.undecided.component-help-outside-maintained-set` draft; `tech.undecided.component-release-notice-and-uptake` draft |
| component-adoption-support/record-upgrade-help | command | yes | P1 part proposed; P3 part proposed; G5 proposed | `tech.undecided.component-help-outside-maintained-set` draft |
| component-adoption-support/list-component-documentation | query | yes | G1 proposed; G5 proposed | `tech.not-found.component-documentation-not-found` draft; `tech.undecided.component-documentation-found-wrong-at-review` draft |

### tech:tools/operations/component-advisory-and-withdrawal

File: `ontologies/technical/tools/operations/component-advisory-and-withdrawal.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/component-advisory-and-withdrawal.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| component-advisory-and-withdrawal/propose-component-advisory | command | yes | P2 part proposed; G1 part proposed | `tech.not-ready.component-fault-not-confirmed` draft; `tech.undecided.component-advisory-handover-not-agreed` draft |
| component-advisory-and-withdrawal/approve-component-advisory | command | yes | P2 part proposed; G1 part proposed | `tech.not-found.component-advisory-draft-not-found` draft; `tech.undecided.standard-billing-integration-withdrawal` draft |
| component-advisory-and-withdrawal/decline-component-advisory | command | no | G1 part proposed | `tech.not-found.component-advisory-draft-not-found` draft; `tech.declined.component-advisory-not-accepted` draft; `tech.undecided.component-advisory-found-wrong` draft |
| component-advisory-and-withdrawal/issue-component-advisory | command | yes | P2 part proposed; G1 part proposed | `tech.undecided.component-advisory-handover-not-agreed` draft; `tech.undecided.advisory-action-required-of-adopters` draft |
| component-advisory-and-withdrawal/withdraw-component-release | command | yes | P2 part proposed | `tech.undecided.standard-billing-integration-withdrawal` draft |
| component-advisory-and-withdrawal/read-component-advisory | query | yes | G1 part proposed | `tech.undecided.component-advisory-handover-not-agreed` draft |

### tech:tools/operations/component-intake

File: `ontologies/technical/tools/operations/component-intake.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/component-intake.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| component-intake/propose-component-intake | command | yes | - | `tech.undecided.intake-criteria-not-defined` draft |
| component-intake/approve-component-intake | command | yes | - | `tech.not-found.intake-check-not-found` draft; `tech.undecided.intake-criteria-not-defined` draft |
| component-intake/decline-component-intake | command | yes | - | `tech.not-found.intake-check-not-found` draft; `tech.declined.component-intake-not-accepted` draft |
| component-intake/withdraw-pending-intake | command | no | - | `tech.not-found.intake-check-not-found` draft |
| component-intake/check-component-intake | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/innovation-packaging/packaged-innovation-handed-over | consumes | A packaged innovation the Innovation disseminator has approved | tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components | tech:subdomain/packaging-dissemination | - |

### tech:tools/operations/component-maintenance-and-release

File: `ontologies/technical/tools/operations/component-maintenance-and-release.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/component-maintenance-and-release.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| component-maintenance-and-release/propose-component-release | command | yes | - | `tech.undecided.component-versioning-scheme` draft |
| component-maintenance-and-release/approve-component-release | command | yes | - | `tech.not-found.component-release-draft-not-found` draft; `tech.undecided.component-release-checks` draft |
| component-maintenance-and-release/decline-component-release | command | no | - | `tech.not-found.component-release-draft-not-found` draft |
| component-maintenance-and-release/publish-component-release | command | yes | - | `tech.undecided.component-release-notice-and-uptake` draft; `tech.undecided.billing-integration-checks-before-release` draft; `tech.undecided.billing-integration-release-uptake` draft |
| component-maintenance-and-release/read-component-release | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/component-maintenance-and-release/component-release-published | emits | A release of the shared component | tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration | pt:subdomain/product-engineering | - |
| tech:event/component-maintenance-and-release/design-system-released | emits | A released design system version | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | pt:subdomain/product-design-ux | - |
| tech:event/component-maintenance-and-release/billing-integration-released | emits | A release of the standard billing integration | tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration | pt:subdomain/product-engineering | - |

### tech:tools/operations/decision-input-to-standards

File: `ontologies/technical/tools/operations/decision-input-to-standards.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/decision-input-to-standards.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| decision-input-to-standards/issue-decision-input | command | yes | P2 proposed; G3 proposed | `tech.undecided.decision-input-criteria-not-defined` draft |
| decision-input-to-standards/list-decision-input | query | no | G3 proposed | `tech.not-found.decision-input-not-found` draft |
| decision-input-to-standards/read-decision-input | query | no | - | `tech.not-found.decision-input-not-found` draft |

### tech:tools/operations/design-method-guidance

File: `ontologies/technical/tools/operations/design-method-guidance.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/design-method-guidance.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| design-method-guidance/propose-design-method | command | yes | G2 proposed | `tech.undecided.design-method-involving-users-privacy` draft |
| design-method-guidance/publish-design-method | command | yes | P2 proposed; G1 proposed | `tech.not-found.design-method-draft-not-found` draft; `tech.not-ready.design-method-not-accepted` draft |
| design-method-guidance/decline-design-method | command | no | G2 proposed | `tech.not-found.design-method-draft-not-found` draft; `tech.declined.design-method-not-accepted` draft |
| design-method-guidance/list-design-methods | query | yes | G1 proposed; G2 proposed | `tech.not-found.no-design-method-offered` draft; `tech.undecided.design-method-demonstration-route` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/design-method-guidance/design-method-offered | emits | An offered design method | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | pt:subdomain/product-design-ux | - |

### tech:tools/operations/design-system-maintenance

File: `ontologies/technical/tools/operations/design-system-maintenance.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/design-system-maintenance.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| design-system-maintenance/propose-design-system-change | command | yes | P3 proposed | `mgmt.undecided.corporate-and-technical-design-system-relation` draft |
| design-system-maintenance/record-design-quality-check | command | yes | G1 part proposed | `tech.not-found.design-system-change-draft-not-found` draft; `tech.undecided.what-counts-as-a-recommendation` draft |
| design-system-maintenance/decline-design-system-change | command | no | - | `tech.not-found.design-system-change-draft-not-found` draft |
| design-system-maintenance/read-design-system | query | no | G1 part proposed | `tech.not-found.no-design-system-released` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| tech:event/ai-agent-standards-proposal/ai-agent-requirements-proposed | consumes | The proposed AI agent requirements | tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements | ontologies/management/tools/operations/ai-agent-standards-approval.yaml | mgmt-shared-operations |
| tech:event/backup-and-recovery-requirements-proposal/backup-and-recovery-requirements-proposed | consumes | The proposed backup and recovery requirements | tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements | ontologies/management/tools/operations/backup-and-recovery-requirements-approval.yaml | mgmt-shared-operations |
| tech:event/billing-service-sourcing/standard-billing-service-sourced | consumes | The standard billing service, made known as sourced | tech:catalog/contract/component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service | ontologies/management/tools/operations/billing-service-configuration.yaml | mgmt-finance-investor-relations |
| tech:event/technical-risk-reporting/technical-risk-reported | consumes | The Technical Team's technical risk, reported | tech:catalog/contract/architecture-decision-practice-adrs-to-enterprise-risk-technical-risk | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| tech:event/shared-vendor-selection/shared-vendor-selected | consumes | The selection of the vendor | tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on | ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml | mgmt-shared-operations |
| tech:event/standards-exception-advice/exception-advice-given | consumes | The Technical Team's advice | tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice | ontologies/management/tools/operations/standards-exception-and-non-conformance-handling.yaml | mgmt-shared-operations |
| mgmt:event/technical-standards-approval/proposal-approved | emits | Standards' decision on the proposal | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | ontologies/management/tools/operations/technical-standards-approval.yaml | mgmt-shared-operations |
| mgmt:event/technical-standards-approval/proposal-returned | emits | Standards' decision on the proposal | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | ontologies/management/tools/operations/technical-standards-approval.yaml | mgmt-shared-operations |
| tech:event/standards-proposal-drafting/standard-proposed | consumes | A proposed standard or revision | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | ontologies/management/tools/operations/technical-standards-approval.yaml | mgmt-shared-operations |
| tech:event/standards-proposal-drafting/retirement-proposed | consumes | A proposal to retire a standard | tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice | ontologies/management/tools/operations/technical-standards-approval.yaml | mgmt-shared-operations |
| bss:event/security-policy-and-standards/security-policy-published-to-technical-standards | emits | That a security policy, or its revision, has been published | bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies | ontologies/business-support/tools/operations/security-policy-and-standards.yaml | bss-data-management-security |
| tech:event/standards-check-definition/standards-check-definition-confirmed | consumes | A confirmed standards check definition | tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks | ontologies/technical/tools/operations/documentation-and-permissions-checks.yaml | tech-delivery-practices-tooling |
| tech:event/innovation-packaging/packaged-innovation-handed-over | emits | A packaged innovation the Innovation disseminator has approved | tech:catalog/contract/packaging-dissemination-to-reusable-frameworks-components-reusable-components | ontologies/technical/tools/operations/innovation-packaging.yaml | tech-experimentation-innovation |
| tech:event/observability-pattern-design/observability-pattern-made-available | consumes | An observability pattern | tech:catalog/contract/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns | ontologies/technical/tools/operations/observability-pattern-adoption.yaml | tech-delivery-practices-tooling |
| tech:event/portability-pattern-capture/portability-pattern-approved | emits | An approved portability pattern, with the transfer records it draws on | tech:catalog/contract/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns | ontologies/technical/tools/operations/portability-pattern-capture.yaml | tech-experimentation-innovation |
| tech:event/accessibility-practice-guidance/accessibility-practice-offered | consumes | Offered accessibility practice | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | ontologies/product-team/tools/operations/accessibility-design.yaml | pt-product-development |
| tech:event/reference-architecture-publication/reference-architecture-published | consumes | A published reference architecture | tech:catalog/contract/reference-architectures-patterns-to-product-engineering-reference-architectures | ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml | pt-product-development |
| tech:event/standards-publication-and-guidance/standard-guidance-published | consumes | Guidance to meet an approved standard | tech:catalog/contract/technical-standards-to-product-engineering-technical-standards | ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml | pt-product-development |
| tech:event/standards-publication-and-guidance/proposal-shown-as-advice | consumes | A proposal marked as advice | tech:catalog/contract/technical-standards-to-product-engineering-technical-standards | ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml | pt-product-development |
| tech:event/component-maintenance-and-release/billing-integration-released | consumes | A release of the standard billing integration | tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration | ontologies/product-team/tools/operations/billing-integration-operation.yaml | pt-product-development |
| tech:event/component-maintenance-and-release/component-release-published | consumes | A release of the shared component | tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration | ontologies/product-team/tools/operations/live-product-maintenance.yaml | pt-product-development |
| tech:event/component-maintenance-and-release/design-system-released | consumes | A released design system version | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | ontologies/product-team/tools/operations/product-design-system-upkeep.yaml | pt-product-development |
| tech:event/design-method-guidance/design-method-offered | consumes | An offered design method | tech:catalog/contract/design-systems-ux-practices-to-product-design-ux-design-methods-systems | ontologies/product-team/tools/operations/user-experience-design.yaml | pt-product-development |
