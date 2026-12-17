# Round 7 review list: tech-architecture-standards-b

15 tool designs of your own (64 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### tech:tools/operations/licence-clearance-record-keeping

File: `ontologies/technical/tools/operations/licence-clearance-record-keeping.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/licence-clearance-record-keeping.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| licence-clearance-record-keeping/record-licence-clearance | command | yes | G2 proposed | `tech.not-ready.vendor-assessment-not-approved` draft; `tech.not-found.vendor-assessment-not-found` draft; `tech.undecided.licence-record-scope-not-defined` draft; `tech.undecided.licence-record-on-reassessment` draft; `tech.undecided.licence-advice-hand-over-not-defined` draft |
| licence-clearance-record-keeping/read-licence-record | query | no | - | - |
| licence-clearance-record-keeping/check-licence-record | query | yes | - | - |
| licence-clearance-record-keeping/dispose-licence-record | command | yes | P3 part proposed | `tech.undecided.licence-record-retention-period` draft |

### tech:tools/operations/observability-pattern-design

File: `ontologies/technical/tools/operations/observability-pattern-design.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/observability-pattern-design.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| observability-pattern-design/propose-observability-pattern | command | yes | - | `tech.undecided.observability-pattern-content-not-defined` draft; `tech.undecided.telemetry-personal-data-handling` draft |
| observability-pattern-design/approve-observability-pattern | command | yes | P3 part proposed | `tech.not-found.observability-pattern-draft-not-found` draft; `tech.undecided.observability-pattern-workability-criteria` draft |
| observability-pattern-design/decline-observability-pattern | command | no | - | `tech.not-found.observability-pattern-draft-not-found` draft |
| observability-pattern-design/withdraw-observability-pattern | command | yes | - | - |
| observability-pattern-design/read-observability-pattern | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/observability-pattern-design/observability-pattern-made-available | emits | An observability pattern | tech:catalog/contract/reference-architectures-patterns-to-reliability-observability-practices-observability-patterns | tech:subdomain/reliability-observability-practices | - |

### tech:tools/operations/pattern-catalog-curation

File: `ontologies/technical/tools/operations/pattern-catalog-curation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/pattern-catalog-curation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| pattern-catalog-curation/propose-catalog-pattern | command | yes | - | `tech.not-found.portability-pattern-not-found` draft; `tech.undecided.pattern-evidence-source-not-defined` draft |
| pattern-catalog-curation/approve-catalog-pattern | command | yes | P2 part proposed | `tech.not-found.catalog-pattern-draft-not-found` draft; `tech.undecided.proven-in-use-not-defined` draft |
| pattern-catalog-curation/decline-catalog-pattern | command | no | G3 proposed | `tech.not-found.catalog-pattern-draft-not-found` draft; `tech.declined.catalog-pattern-not-accepted` draft |
| pattern-catalog-curation/list-catalog-patterns | query | yes | - | `tech.not-found.catalog-pattern-not-found` draft |
| pattern-catalog-curation/withdraw-catalog-pattern | command | yes | - | `tech.not-found.catalog-pattern-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/portability-pattern-capture/portability-pattern-approved | consumes | An approved portability pattern, with the transfer records it draws on | tech:catalog/contract/technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns | tech:subdomain/technology-portability-migration-methods | - |

### tech:tools/operations/recommendation-and-adoption-register

File: `ontologies/technical/tools/operations/recommendation-and-adoption-register.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/recommendation-and-adoption-register.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| recommendation-and-adoption-register/record-recommendation | command | yes | - | `tech.undecided.what-counts-as-a-recommendation` draft |
| recommendation-and-adoption-register/record-adoption | command | yes | - | - |
| recommendation-and-adoption-register/list-adopting-teams | query | yes | - | `tech.undecided.register-reconciliation` draft; `tech.undecided.register-access-from-other-teams` draft |
| recommendation-and-adoption-register/read-register-entry | query | yes | - | `tech.undecided.register-access-from-other-teams` draft |
| recommendation-and-adoption-register/dispose-register-entry | command | yes | - | `tech.undecided.register-retention-period` draft |

### tech:tools/operations/recommended-component-watch

File: `ontologies/technical/tools/operations/recommended-component-watch.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/recommended-component-watch.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| recommended-component-watch/record-outside-change | command | yes | G1 proposed; G6 proposed | `tech.undecided.what-counts-as-a-recommendation` draft; `tech.provider-unavailable.outside-change-sources-not-readable` draft; `tech.undecided.component-watch-limits-not-set` draft |
| recommended-component-watch/propose-recommendation-review | command | yes | - | `tech.not-found.no-outside-change-recorded` draft; `tech.undecided.component-watch-limits-not-set` draft; `tech.undecided.component-watch-handover-not-agreed` draft |
| recommended-component-watch/hand-over-recommendation-change | command | no | - | - |
| recommended-component-watch/list-outside-changes | query | yes | G1 proposed | `tech.not-found.no-outside-change-recorded` draft; `tech.undecided.component-watch-finding-found-wrong-at-review` draft |

### tech:tools/operations/reference-architecture-publication

File: `ontologies/technical/tools/operations/reference-architecture-publication.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/reference-architecture-publication.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| reference-architecture-publication/propose-reference-architecture | command | yes | G2 proposed | - |
| reference-architecture-publication/approve-reference-architecture | command | yes | - | `tech.not-ready.reference-architecture-not-vouched` draft; `tech.undecided.proven-in-use-not-defined` draft; `tech.undecided.what-counts-as-a-recommendation` draft |
| reference-architecture-publication/decline-reference-architecture | command | no | G2 proposed | `tech.declined.reference-architecture-not-accepted` draft |
| reference-architecture-publication/withdraw-reference-architecture | command | yes | - | - |
| reference-architecture-publication/list-reference-architectures | query | no | - | `tech.not-found.no-reference-architecture-published` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/reference-architecture-publication/reference-architecture-published | emits | A published reference architecture | tech:catalog/contract/reference-architectures-patterns-to-product-engineering-reference-architectures | pt:subdomain/product-engineering | - |

### tech:tools/operations/security-policy-incorporation

File: `ontologies/technical/tools/operations/security-policy-incorporation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/security-policy-incorporation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| security-policy-incorporation/propose-security-policy-incorporation | command | yes | G2 proposed | `tech.undecided.privacy-requirements-route-to-technical-standards` draft |
| security-policy-incorporation/approve-security-policy-incorporation | command | yes | - | `tech.not-ready.security-policy-incorporation-not-confirmed` draft; `tech.undecided.incorporation-after-policy-revision` draft |
| security-policy-incorporation/decline-security-policy-incorporation | command | no | G2 proposed | `tech.declined.security-policy-incorporation-not-accepted` draft |
| security-policy-incorporation/read-security-policy-incorporation | query | yes | - | `tech.not-ready.security-policy-incorporation-not-confirmed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/security-policy-and-standards/security-policy-published-to-technical-standards | consumes | That a security policy, or its revision, has been published | bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies | bss:subdomain/security-policy-risk | - |

### tech:tools/operations/shared-vendor-selection

File: `ontologies/technical/tools/operations/shared-vendor-selection.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/shared-vendor-selection.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| shared-vendor-selection/check-vendor-candidates | query | yes | G1 proposed | `tech.undecided.shared-vendor-not-defined` draft |
| shared-vendor-selection/record-vendor-selection | command | yes | G1 proposed | `tech.undecided.shared-vendor-not-defined` draft; `tech.undecided.vendor-selection-agreement-not-defined` draft |
| shared-vendor-selection/hand-over-vendor-selection | command | yes | - | - |
| shared-vendor-selection/read-vendor-selection | query | yes | G1 proposed | `tech.undecided.selection-notice-to-product-teams` draft |
| shared-vendor-selection/withdraw-vendor-selection | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/shared-vendor-selection/shared-vendor-selected | emits | The selection, handed over for contracting | tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on | mgmt:subdomain/procurement | - |

### tech:tools/operations/standard-billing-integration

File: `ontologies/technical/tools/operations/standard-billing-integration.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/standard-billing-integration.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| standard-billing-integration/propose-integration-change | command | yes | - | `tech.undecided.integration-before-contract-signed` draft; `tech.undecided.billing-integration-data-handling` draft |
| standard-billing-integration/decline-integration-change | command | no | - | - |
| standard-billing-integration/read-integration-release | query | no | - | `tech.not-found.no-billing-integration-released` draft |

### tech:tools/operations/standards-check-definition

File: `ontologies/technical/tools/operations/standards-check-definition.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/standards-check-definition.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| standards-check-definition/propose-standards-check-definition | command | yes | G2 proposed | `mgmt.undecided.standard-version-and-transition-rules` draft |
| standards-check-definition/approve-standards-check-definition | command | yes | - | `tech.undecided.standards-check-confirmation-by-standards` draft; `tech.undecided.standards-check-mandatory-or-offered` draft |
| standards-check-definition/decline-standards-check-definition | command | no | G2 proposed | `tech.declined.standards-check-definition-not-accepted` draft |
| standards-check-definition/read-standards-check-definition | query | yes | G2 proposed | `mgmt.undecided.shortfall-report-link-not-agreed` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/standards-check-definition/standards-check-definition-confirmed | emits | A confirmed standards check definition | tech:catalog/contract/technical-standards-to-ci-cd-practices-pipeline-tooling-standards-checks | tech:subdomain/ci-cd-practices-pipeline-tooling | - |

### tech:tools/operations/standards-exception-advice

File: `ontologies/technical/tools/operations/standards-exception-advice.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/standards-exception-advice.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| standards-exception-advice/check-exception-effect | query | yes | G4 proposed | `tech.undecided.exception-advice-before-request` draft; `tech.undecided.exception-advice-on-shortfall` draft; `tech.undecided.exception-to-imposed-change-not-a-standard` draft |
| standards-exception-advice/issue-exception-advice | command | yes | G4 proposed | `tech.undecided.exception-advice-before-request` draft; `tech.undecided.exception-advice-on-shortfall` draft; `mgmt.undecided.exception-request-route-for-team` draft; `tech.undecided.exception-to-imposed-change-not-a-standard` draft |
| standards-exception-advice/read-exception-advice | query | yes | G4 proposed | `tech.not-ready.exception-advice-not-given` draft; `tech.not-found.no-exception-advice` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/standards-exception-advice/exception-advice-given | emits | The exception advice | tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice | mgmt:subdomain/standards | - |

### tech:tools/operations/standards-proposal-drafting

File: `ontologies/technical/tools/operations/standards-proposal-drafting.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/standards-proposal-drafting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| standards-proposal-drafting/record-standard-request | command | no | - | - |
| standards-proposal-drafting/propose-standard-draft | command | yes | G2 proposed | `mgmt.undecided.working-standard-drafting-route` draft |
| standards-proposal-drafting/approve-standard-proposal | command | yes | P1 proposed; G2 proposed | `tech.undecided.standard-proposal-content-not-defined` draft |
| standards-proposal-drafting/decline-standard-draft | command | no | P1 proposed; G3 proposed | `tech.declined.standard-proposal-draft-not-accepted` draft |
| standards-proposal-drafting/read-standard-proposal | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/standards-proposal-drafting/standard-proposed | emits | A proposed standard or revision | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | mgmt:subdomain/standards | - |
| tech:event/standards-proposal-drafting/retirement-proposed | emits | A proposal to retire a standard | tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice | mgmt:subdomain/standards | - |
| mgmt:event/technical-standards-approval/proposal-approved | consumes | Standards' decision on the proposal | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | mgmt:subdomain/standards | - |
| mgmt:event/technical-standards-approval/proposal-returned | consumes | Standards' decision on the proposal | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | mgmt:subdomain/standards | - |

### tech:tools/operations/standards-publication-and-guidance

File: `ontologies/technical/tools/operations/standards-publication-and-guidance.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/standards-publication-and-guidance.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| standards-publication-and-guidance/publish-standard-guidance | command | yes | G5 proposed | `mgmt.undecided.standard-version-and-transition-rules` draft |
| standards-publication-and-guidance/publish-proposal-as-advice | command | no | G5 proposed | - |
| standards-publication-and-guidance/issue-guidance-answer | command | yes | P3 proposed; G5 proposed | `tech.undecided.standards-question-route-not-defined` draft |
| standards-publication-and-guidance/list-standards-guidance | query | no | G5 proposed | `tech.not-found.standard-guidance-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/standards-publication-and-guidance/standard-guidance-published | emits | Guidance to meet an approved standard | tech:catalog/contract/technical-standards-to-product-engineering-technical-standards | pt:subdomain/product-engineering | - |
| tech:event/standards-publication-and-guidance/proposal-shown-as-advice | emits | A proposal marked as advice | tech:catalog/contract/technical-standards-to-product-engineering-technical-standards | pt:subdomain/product-engineering | - |

### tech:tools/operations/technical-risk-reporting

File: `ontologies/technical/tools/operations/technical-risk-reporting.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/technical-risk-reporting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| technical-risk-reporting/list-risks-found-in-decisions | query | yes | - | `tech.not-found.no-technical-risk-to-report` draft; `tech.undecided.technical-risk-not-defined` draft; `tech.undecided.risk-in-product-team-decisions` draft |
| technical-risk-reporting/propose-technical-risk-report | command | yes | G1 proposed | `tech.not-found.no-technical-risk-to-report` draft; `tech.undecided.risk-in-product-team-decisions` draft; `tech.undecided.technical-risk-not-defined` draft; `tech.undecided.technical-risk-reporting-point-not-defined` draft; `tech.undecided.technical-risk-scope-not-defined` draft |
| technical-risk-reporting/approve-technical-risk-report | command | yes | G1 proposed | `tech.declined.technical-risk-report-not-accepted` draft |
| technical-risk-reporting/read-technical-risk-report | query | yes | G1 proposed | `tech.not-found.no-technical-risk-report` draft; `tech.undecided.technical-risk-to-security-assessment` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/technical-risk-reporting/technical-risk-reported | emits | The technical risk, reported | tech:catalog/contract/architecture-decision-practice-adrs-to-enterprise-risk-technical-risk | mgmt:subdomain/enterprise-risk | - |

### tech:tools/operations/vendor-and-licence-assessment

File: `ontologies/technical/tools/operations/vendor-and-licence-assessment.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/vendor-and-licence-assessment.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vendor-and-licence-assessment/propose-vendor-assessment | command | yes | G2 proposed; G4 proposed | `tech.declined.assessment-is-technical-fit-only` draft; `tech.provider-unavailable.vendor-material-not-obtained` draft; `tech.undecided.vendor-assessment-criteria-not-defined` draft |
| vendor-and-licence-assessment/approve-vendor-assessment | command | yes | G4 proposed | `tech.not-found.vendor-assessment-not-found` draft; `tech.declined.assessment-is-technical-fit-only` draft; `tech.undecided.licence-doubt-referral-not-defined` draft |
| vendor-and-licence-assessment/decline-vendor-assessment | command | no | G2 proposed; G3 proposed | `tech.not-found.vendor-assessment-not-found` draft; `tech.declined.vendor-assessment-not-accepted` draft |
| vendor-and-licence-assessment/read-vendor-assessment | query | yes | G2 proposed | `tech.not-found.vendor-assessment-not-found` draft; `tech.not-ready.vendor-assessment-not-approved` draft; `tech.undecided.vendor-assessment-validity-not-defined` draft |

