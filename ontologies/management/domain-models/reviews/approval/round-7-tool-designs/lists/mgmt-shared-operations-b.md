# Round 7 review list: mgmt-shared-operations-b

14 tool designs of your own (73 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/service-agreement-management

File: `ontologies/management/tools/operations/service-agreement-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/service-agreement-management.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-agreement-management/propose-agreement-change | command | yes | - | `mgmt.undecided.service-withdrawal-moves-responsibility` draft; `mgmt.undecided.service-standards-check-on-change` draft |
| service-agreement-management/record-agreed-change | command | no | - | `mgmt.undecided.service-withdrawal-moves-responsibility` draft |
| service-agreement-management/read-agreement-in-force | query | no | - | - |
| service-agreement-management/propose-service-agreement | command | yes | - | - |
| service-agreement-management/record-service-agreement | command | yes | - | - |
| service-agreement-management/record-agreement-renewal | command | yes | - | - |
| service-agreement-management/record-agreement-realignment | command | yes | G14 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/service-agreement-management/service-agreement-changed | emits | The changed or withdrawn service agreement | mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements | bss:subdomain/service-catalog-service-levels | - |
| mgmt:event/service-agreement-management/service-agreement-made | emits | The service agreement in force | mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements | bss:subdomain/service-catalog-service-levels | - |
| mgmt:event/service-agreement-management/agreement-realigned | emits | The realigned service agreement: the agreement id, its version and the service standard that caused the realignment | mgmt:catalog/contract/service-agreement-management | mgmt:subdomain/shared-services-management | - |

### mgmt:tools/operations/service-performance-review

File: `ontologies/management/tools/operations/service-performance-review.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/service-performance-review.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-performance-review/check-performance-against-agreement | query | yes | P3 proposed | `bss.undecided.service-level-performance-report-readers` draft; `mgmt.undecided.service-review-timing` draft; `mgmt.undecided.technical-service-performance-measure` draft |
| service-performance-review/propose-review | command | yes | P3 proposed; G3 proposed | `mgmt.undecided.technical-service-performance-measure` draft; `mgmt.undecided.service-review-without-satisfaction-result` draft |
| service-performance-review/approve-review | command | yes | G3 proposed | `mgmt.undecided.service-review-without-satisfaction-result` draft; `mgmt.undecided.service-review-publication-to-product-teams` draft |
| service-performance-review/decline-review | command | no | G3 proposed | `mgmt.declined.service-performance-review-declined` draft |
| service-performance-review/read-review-result | query | yes | G3 proposed | `mgmt.not-found.service-performance-review-not-found` draft; `mgmt.undecided.service-review-publication-to-product-teams` draft |

### mgmt:tools/operations/service-standards-alignment

File: `ontologies/management/tools/operations/service-standards-alignment.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/service-standards-alignment.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| service-standards-alignment/check-agreement-against-standards | query | yes | - | `mgmt.undecided.service-standard-cannot-be-met` draft |
| service-standards-alignment/propose-alignment-amendment | command | yes | G4 part proposed | `mgmt.undecided.service-standard-cannot-be-met` draft |
| service-standards-alignment/approve-alignment-amendment | command | yes | G4 part proposed | `mgmt.not-ready.alignment-amendment-not-approved` draft; `mgmt.undecided.service-standard-cannot-be-met` draft |
| service-standards-alignment/decline-alignment-amendment | command | yes | G4 part proposed | `mgmt.declined.alignment-amendment-declined` draft; `mgmt.undecided.service-standard-cannot-be-met` draft |
| service-standards-alignment/check-realigned-agreement | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/service-agreement-management/agreement-realigned | consumes | The realigned service agreement: the agreement id, its version and the service standard that caused the realignment | mgmt:catalog/contract/service-agreement-management | mgmt:subdomain/shared-services-management | - |

### mgmt:tools/operations/shared-vendor-contract-ownership

File: `ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/shared-vendor-contract-ownership.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| shared-vendor-contract-ownership/record-shared-vendor-contract | command | yes | G3 proposed | `mgmt.not-permitted.contract-ownership-does-not-select-draft-or-run` draft; `mgmt.undecided.shared-vendor-not-defined` draft; `mgmt.undecided.shared-vendor-contract-register` draft; `mgmt.undecided.purchase-contract-and-signature` draft |
| shared-vendor-contract-ownership/publish-shared-vendor-contract | command | yes | - | `mgmt.undecided.shared-vendor-contract-content-for-teams` draft |
| shared-vendor-contract-ownership/record-shared-vendor-listing | command | yes | - | - |
| shared-vendor-contract-ownership/record-shared-vendor-contract-end | command | yes | - | `mgmt.undecided.vendor-exit-data-return` draft |
| shared-vendor-contract-ownership/read-shared-vendor-contract | query | no | - | `mgmt.undecided.shared-vendor-not-defined` draft; `mgmt.undecided.vendor-exit-data-return` draft |
| shared-vendor-contract-ownership/hand-over-contract-facts | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/shared-vendor-contract-ownership/contract-facts-handed-over | emits | Contract facts for a vendor claim | mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim | mgmt:subdomain/disputes-claims | - |
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held | emits | The contract with a vendor every product depends on | mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors | pt:subdomain/purchasing-outside-services | - |
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed | emits | The list of shared vendors | mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors | pt:subdomain/purchasing-outside-services | - |
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed | emits | The list of shared vendors | mgmt:catalog/contract/shared-vendor-contract-ownership | bss:subdomain/sourcing-purchasing | - |
| tech:event/shared-vendor-selection/shared-vendor-selected | consumes | The selection of the vendor | tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on | tech:subdomain/component-sourcing-build-or-buy | - |
| bss:event/contract-drafting/shared-vendor-contract-draft | consumes | The approved draft contract | bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors | bss:subdomain/contract-support | - |

### mgmt:tools/operations/sourcing-strategy-and-spend-overview

File: `ontologies/management/tools/operations/sourcing-strategy-and-spend-overview.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/sourcing-strategy-and-spend-overview.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| sourcing-strategy-and-spend-overview/read-spend-overview | query | yes | G1 part proposed | `mgmt.undecided.spend-overview-period-and-readers` draft; `mgmt.undecided.person-as-payee-in-spend-overview` draft |
| sourcing-strategy-and-spend-overview/propose-category-approach | command | yes | G3 proposed | `mgmt.undecided.buying-categories-not-defined` draft |
| sourcing-strategy-and-spend-overview/approve-category-approach | command | yes | G2 proposed; G3 proposed | `mgmt.not-found.category-approach-not-found` draft; `mgmt.undecided.spend-overview-sharing-not-agreed` draft |
| sourcing-strategy-and-spend-overview/decline-category-approach | command | yes | G3 proposed | `mgmt.declined.category-approach-declined` draft; `mgmt.not-found.category-approach-not-found` draft |
| sourcing-strategy-and-spend-overview/read-category-approach | query | yes | G2 proposed; G3 proposed | `mgmt.not-found.category-approach-not-found` draft; `mgmt.not-ready.category-approach-not-approved` draft; `mgmt.undecided.category-approach-in-sourcing` draft; `mgmt.undecided.buying-categories-not-defined` draft |

### mgmt:tools/operations/standards-exception-and-non-conformance-handling

File: `ontologies/management/tools/operations/standards-exception-and-non-conformance-handling.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/standards-exception-and-non-conformance-handling.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| standards-exception-and-non-conformance-handling/record-exception-request | command | yes | - | `mgmt.undecided.exception-request-route-for-team` draft |
| standards-exception-and-non-conformance-handling/record-shortfall-report | command | yes | - | `mgmt.undecided.shortfall-report-link-not-agreed` draft |
| standards-exception-and-non-conformance-handling/propose-assessment | command | no | - | - |
| standards-exception-and-non-conformance-handling/approve-exception | command | yes | - | `mgmt.undecided.exception-register-and-review` draft |
| standards-exception-and-non-conformance-handling/record-exception-lapse-review | command | yes | - | `mgmt.undecided.exception-register-and-review` draft |
| standards-exception-and-non-conformance-handling/decline-exception | command | no | - | - |
| standards-exception-and-non-conformance-handling/read-decision | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/standards-exception-and-non-conformance-handling/exception-granted | emits | The decision on the request | mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions | pt:subdomain/product-engineering | - |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-refused | emits | The decision on the request | mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions | pt:subdomain/product-engineering | - |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-risk-reported | emits | The risk of an accepted exception or an open shortfall | mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-lapse-reviewed | emits | The outcome of the review at lapse | mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk | mgmt:subdomain/enterprise-risk | - |
| tech:event/standards-exception-advice/exception-advice-given | consumes | The Technical Team's advice | tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice | tech:subdomain/technical-standards | - |

### mgmt:tools/operations/standards-publication-and-versioning

File: `ontologies/management/tools/operations/standards-publication-and-versioning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/standards-publication-and-versioning.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| standards-publication-and-versioning/publish-standard | command | yes | - | `mgmt.undecided.standard-version-and-transition-rules` draft; `mgmt.undecided.standards-route-to-business-support` draft |
| standards-publication-and-versioning/publish-retirement | command | no | - | - |
| standards-publication-and-versioning/hand-over-service-standard | command | no | - | - |
| standards-publication-and-versioning/list-standards-in-force | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/standards-publication-and-versioning/approved-standard-published | emits | The published standard | mgmt:catalog/contract/standards-to-product-engineering-approved-standards | pt:subdomain/product-engineering | - |
| mgmt:event/standards-publication-and-versioning/standard-retired | emits | A retirement | mgmt:catalog/contract/standards-to-product-engineering-approved-standards | pt:subdomain/product-engineering | - |

### mgmt:tools/operations/supplier-risk-and-exit-planning

File: `ontologies/management/tools/operations/supplier-risk-and-exit-planning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/supplier-risk-and-exit-planning.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| supplier-risk-and-exit-planning/propose-supplier-risk-assessment | command | yes | G3 proposed | `mgmt.undecided.shared-vendor-not-defined` draft; `mgmt.undecided.supplier-risk-criteria-not-defined` draft; `mgmt.undecided.shared-vendor-work-division` draft |
| supplier-risk-and-exit-planning/propose-exit-plan | command | yes | G3 proposed | `mgmt.undecided.supplier-risk-criteria-not-defined` draft; `mgmt.undecided.replacement-vendor-request-not-agreed` draft; `mgmt.undecided.vendor-exit-data-return` draft |
| supplier-risk-and-exit-planning/approve-assessment-or-plan | command | yes | G3 proposed | `mgmt.not-found.supplier-risk-position-not-found` draft |
| supplier-risk-and-exit-planning/decline-assessment-or-plan | command | no | G3 proposed | `mgmt.declined.supplier-risk-assessment-declined` draft; `mgmt.declined.exit-plan-declined` draft; `mgmt.not-found.supplier-risk-position-not-found` draft |
| supplier-risk-and-exit-planning/record-vendor-return | command | no | - | - |
| supplier-risk-and-exit-planning/read-supplier-risk-position | query | no | G3 proposed | `mgmt.not-found.supplier-risk-position-not-found` draft; `mgmt.not-ready.exit-plan-not-accepted` draft |

### mgmt:tools/operations/technical-standards-approval

File: `ontologies/management/tools/operations/technical-standards-approval.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/technical-standards-approval.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| technical-standards-approval/propose-decision | command | yes | - | `bss.undecided.security-policy-handover-message` draft; `mgmt.undecided.security-standard-binding-route` draft; `tech.undecided.standard-proposal-content-not-defined` draft; `mgmt.undecided.working-standard-drafting-route` draft |
| technical-standards-approval/approve-standard | command | yes | G7 part proposed | `mgmt.undecided.security-standard-binding-route` draft; `mgmt.undecided.working-standard-drafting-route` draft |
| technical-standards-approval/decline-proposal | command | yes | G7 part proposed | `mgmt.undecided.retirement-decision-link-not-agreed` draft |
| technical-standards-approval/read-decision | query | no | G7 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/technical-standards-approval/proposal-approved | emits | Standards' decision on the proposal | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | tech:subdomain/technical-standards | - |
| mgmt:event/technical-standards-approval/proposal-returned | emits | Standards' decision on the proposal | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | tech:subdomain/technical-standards | - |
| tech:event/standards-proposal-drafting/standard-proposed | consumes | A proposed standard or revision | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | tech:subdomain/technical-standards | - |
| tech:event/standards-proposal-drafting/retirement-proposed | consumes | A proposal to retire a standard | tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice | tech:subdomain/technical-standards | - |

### mgmt:tools/operations/vendor-sourcing-and-selection

File: `ontologies/management/tools/operations/vendor-sourcing-and-selection.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/vendor-sourcing-and-selection.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vendor-sourcing-and-selection/request-supplier-offers | command | yes | - | `mgmt.undecided.purchase-need-handover-not-agreed` draft; `mgmt.undecided.purchase-without-confirmed-budget` draft; `mgmt.provider-unavailable.no-supplier-offer` draft |
| vendor-sourcing-and-selection/propose-supplier-choice | command | yes | G2 proposed | `mgmt.undecided.supplier-selection-criteria` draft; `mgmt.withdrawn.purchase-need-withdrawn` draft |
| vendor-sourcing-and-selection/approve-supplier-choice | command | yes | G2 proposed | `mgmt.not-found.supplier-choice-not-found` draft; `mgmt.withdrawn.purchase-need-withdrawn` draft |
| vendor-sourcing-and-selection/decline-supplier-choice | command | no | G2 proposed | `mgmt.declined.supplier-choice-not-accepted` draft; `mgmt.not-found.supplier-choice-not-found` draft |
| vendor-sourcing-and-selection/check-supplier-choice | query | no | G2 proposed | `mgmt.not-found.supplier-choice-not-found` draft |

### mgmt:tools/operations/workplace-asset-register

File: `ontologies/management/tools/operations/workplace-asset-register.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/workplace-asset-register.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| workplace-asset-register/read-leaver-holdings | query | yes | - | `mgmt.undecided.leaver-signal-not-defined` draft |
| workplace-asset-register/record-device-recovered | command | yes | - | `mgmt.undecided.asset-states-not-defined` draft |
| workplace-asset-register/record-device-asset-status | command | yes | - | - |
| workplace-asset-register/request-overdue-device-decision | command | yes | - | - |
| workplace-asset-register/record-software-released | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/workplace-asset-register/overdue-device-decision-requested | emits | The renewed request for a decision on an overdue device | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | mgmt:subdomain/employment-separation | - |
| mgmt:event/offboarding/device-asset-status-decided | consumes | The asset status of a device not returned | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | mgmt:subdomain/employment-separation | - |

### mgmt:tools/operations/workplace-service-management

File: `ontologies/management/tools/operations/workplace-service-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/workplace-service-management.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| workplace-service-management/read-support-performance | query | yes | P2 proposed; P3 proposed; G3 proposed | `mgmt.not-found.support-offering-not-stated` draft; `mgmt.not-ready.support-offering-not-approved` draft; `mgmt.undecided.support-performance-measures-not-defined` draft; `mgmt.undecided.support-cost-source-not-defined` draft; `mgmt.not-found.support-requests-not-found-for-period` draft |
| workplace-service-management/propose-support-offering | command | yes | G3 proposed | `mgmt.undecided.security-and-access-policies-not-defined` draft; `mgmt.undecided.support-limits-not-set` draft; `mgmt.undecided.support-performance-shortfall-follow-up` draft |
| workplace-service-management/approve-support-offering | command | yes | G3 proposed | `mgmt.not-found.support-offering-not-stated` draft; `mgmt.undecided.security-and-access-policies-not-defined` draft |
| workplace-service-management/decline-support-offering | command | yes | G3 proposed | `mgmt.declined.support-offering-not-accepted` draft; `mgmt.not-found.support-offering-not-stated` draft |
| workplace-service-management/read-support-offering | query | no | P2 proposed; G3 proposed | `mgmt.not-found.support-offering-not-stated` draft; `mgmt.not-ready.support-offering-not-approved` draft |

### mgmt:tools/operations/workplace-technology-planning

File: `ontologies/management/tools/operations/workplace-technology-planning.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/workplace-technology-planning.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| workplace-technology-planning/propose-system-requirements | command | yes | G3 proposed | `mgmt.not-ready.system-not-called-for-in-workplace-technology-plan` draft; `mgmt.not-ready.owning-function-needs-not-stated` draft; `mgmt.undecided.owning-function-of-internal-system-not-defined` draft; `mgmt.undecided.security-and-access-policies-not-defined` draft; `mgmt.undecided.system-needs-in-conflict` draft; `mgmt.undecided.system-requirements-beyond-plan-funding` draft |
| workplace-technology-planning/approve-system-requirements | command | yes | G3 proposed | - |
| workplace-technology-planning/decline-system-requirements | command | yes | G3 proposed | `mgmt.declined.system-requirements-not-accepted` draft |
| workplace-technology-planning/read-system-requirements | query | no | G3 proposed | `mgmt.not-ready.system-requirements-not-approved` draft |

### mgmt:tools/operations/workplace-user-support

File: `ontologies/management/tools/operations/workplace-user-support.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/workplace-user-support.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| workplace-user-support/record-support-request | command | yes | - | - |
| workplace-user-support/record-support-resolution | command | yes | P3 part proposed; G5 proposed | `mgmt.not-found.support-request-not-found` draft; `mgmt.undecided.support-limits-not-set` draft; `mgmt.undecided.security-and-access-policies-not-defined` draft; `mgmt.undecided.support-request-not-confirmed` draft; `mgmt.withdrawn.support-request-withdrawn` draft |
| workplace-user-support/approve-irreversible-or-outward-effect | command | no | P3 part proposed | `mgmt.not-found.support-request-not-found` draft |
| workplace-user-support/hand-over-support-request | command | yes | G3 proposed; G4 proposed | `mgmt.not-found.support-request-not-found` draft; `mgmt.not-ready.administrative-access-needed` draft; `mgmt.undecided.support-limits-not-set` draft; `mgmt.undecided.suspected-security-incident-handover` draft |
| workplace-user-support/check-support-request | query | no | - | `mgmt.not-found.support-request-not-found` draft |

