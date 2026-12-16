# Round 7 review list: mgmt-shared-operations-a

14 tool designs of your own (71 operations); 35 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### mgmt:tools/operations/ai-agent-standards-approval

File: `ontologies/management/tools/operations/ai-agent-standards-approval.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/ai-agent-standards-approval.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ai-agent-standards-approval/propose-review | command | no | - | - |
| ai-agent-standards-approval/check-requirements | query | yes | - | `mgmt.not-found.no-approved-ai-agent-requirements` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ai-agent-standards-proposal/ai-agent-requirements-proposed | consumes | The proposed AI agent requirements | tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements | tech:subdomain/technical-standards | - |

### mgmt:tools/operations/backup-and-recovery-requirements-approval

File: `ontologies/management/tools/operations/backup-and-recovery-requirements-approval.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/backup-and-recovery-requirements-approval.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| backup-and-recovery-requirements-approval/propose-assessment | command | no | - | - |
| backup-and-recovery-requirements-approval/check-requirements | query | yes | - | `mgmt.undecided.requirements-route-to-product-reliability` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/backup-and-recovery-requirements-proposal/backup-and-recovery-requirements-proposed | consumes | The proposed backup and recovery requirements | tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements | tech:subdomain/technical-standards | - |

### mgmt:tools/operations/break-glass-access-custody

File: `ontologies/management/tools/operations/break-glass-access-custody.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/break-glass-access-custody.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| break-glass-access-custody/record-critical-account-registration | command | yes | G6 proposed | `mgmt.undecided.critical-account-not-defined` draft; `mgmt.undecided.security-and-access-policies-not-defined` draft; `mgmt.not-permitted.emergency-access-only-by-accountable-person` draft |
| break-glass-access-custody/request-emergency-access-use | command | yes | G6 proposed | `mgmt.undecided.emergency-access-for-a-departing-holder` draft; `mgmt.not-permitted.emergency-access-only-by-accountable-person` draft |
| break-glass-access-custody/approve-emergency-access-use | command | yes | G6 proposed | `mgmt.not-permitted.emergency-access-only-by-accountable-person` draft |
| break-glass-access-custody/record-emergency-access-use | command | yes | G6 proposed | `mgmt.undecided.emergency-access-for-a-departing-holder` draft; `mgmt.not-ready.authorised-holder-not-named` draft; `mgmt.not-permitted.emergency-access-only-by-accountable-person` draft |
| break-glass-access-custody/record-emergency-access-reset | command | yes | G6 proposed | `mgmt.not-permitted.emergency-access-only-by-accountable-person` draft |
| break-glass-access-custody/hand-over-emergency-access-custody | command | yes | G6 proposed | `mgmt.not-permitted.emergency-access-only-by-accountable-person` draft |
| break-glass-access-custody/check-emergency-access-custody | query | no | - | - |
| break-glass-access-custody/list-held-critical-accounts | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/responsibility-allocation/emergency-access-requested | consumes | The request to use emergency access | mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access | pt:subdomain/responsibilities-tmlus | - |
| bss:event/responsibility-allocation/emergency-access-requested | consumes | The request to use emergency access | mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access | bss:subdomain/responsibilities-tmlus | - |
| tech:event/responsibility-cover-planning/emergency-access-requested | consumes | The request to use emergency access | mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access | tech:subdomain/responsibilities-tmlus | - |
| mgmt:event/break-glass-access-custody/emergency-access-used | emits | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access | pt:subdomain/responsibilities-tmlus | - |
| mgmt:event/break-glass-access-custody/emergency-access-used | emits | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access | bss:subdomain/responsibilities-tmlus | - |
| mgmt:event/break-glass-access-custody/emergency-access-used | emits | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access | tech:subdomain/responsibilities-tmlus | - |

### mgmt:tools/operations/certification-and-external-audits

File: `ontologies/management/tools/operations/certification-and-external-audits.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/certification-and-external-audits.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| certification-and-external-audits/propose-audit-evidence | command | yes | G1 proposed | `mgmt.undecided.certification-evidence-link-not-agreed` draft |
| certification-and-external-audits/approve-audit-evidence | command | no | G1 proposed | `mgmt.not-ready.audit-evidence-not-reviewed` draft |
| certification-and-external-audits/hand-over-audit | command | yes | P3 proposed; G1 proposed; G2 proposed | `mgmt.not-ready.audit-evidence-not-reviewed` draft; `mgmt.undecided.purchase-contract-and-signature` draft; `mgmt.provider-unavailable.certification-body-not-delivering` draft |
| certification-and-external-audits/record-audit-outcome | command | yes | - | `mgmt.provider-unavailable.certification-body-not-delivering` draft |
| certification-and-external-audits/read-certification-status | query | yes | - | `mgmt.not-found.certification-not-found` draft |

### mgmt:tools/operations/company-software-administration

File: `ontologies/management/tools/operations/company-software-administration.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/company-software-administration.md`. Mode deterministic, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| company-software-administration/propose-software-setup | command | yes | - | `mgmt.undecided.company-software-for-a-new-employee-not-defined` draft; `mgmt.undecided.security-and-access-policies-not-defined` draft |
| company-software-administration/approve-software-setup | command | yes | - | - |
| company-software-administration/decline-software-setup | command | yes | - | `mgmt.declined.software-setup-not-accepted` draft |
| company-software-administration/record-software-setup | command | yes | - | `mgmt.not-ready.software-setup-not-approved` draft |
| company-software-administration/check-software-setup | query | no | - | `mgmt.not-ready.software-setup-not-approved` draft |

### mgmt:tools/operations/corporate-purchasing

File: `ontologies/management/tools/operations/corporate-purchasing.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-purchasing.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-purchasing/propose-purchase-order | command | yes | - | `mgmt.undecided.purchase-need-handover-not-agreed` draft; `mgmt.undecided.purchase-contract-and-signature` draft |
| corporate-purchasing/approve-purchase-order | command | no | - | `mgmt.withdrawn.purchase-need-withdrawn` draft |
| corporate-purchasing/decline-purchase-order | command | no | - | `mgmt.declined.purchase-order-not-accepted` draft |
| corporate-purchasing/issue-purchase-order | command | yes | - | `mgmt.provider-unavailable.supplier-order-not-confirmed` draft; `mgmt.withdrawn.purchase-need-withdrawn` draft |
| corporate-purchasing/check-purchase-order | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/corporate-purchasing/purchase-passed-for-payment | emits | The purchase for payment | mgmt:catalog/contract/procurement-to-payables-purchases-for-payment | mgmt:subdomain/payables | - |

### mgmt:tools/operations/corporate-vendor-management

File: `ontologies/management/tools/operations/corporate-vendor-management.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/corporate-vendor-management.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| corporate-vendor-management/record-vendor-relationship | command | yes | - | `mgmt.undecided.outside-provider-relationship-owner` draft; `mgmt.undecided.shared-vendor-work-division` draft |
| corporate-vendor-management/record-vendor-experience | command | yes | - | `mgmt.undecided.vendor-matter-about-a-person` draft |
| corporate-vendor-management/record-vendor-review | command | yes | P3 proposed; G2 proposed | `mgmt.not-ready.vendor-experience-not-reported` draft; `mgmt.undecided.vendor-performance-measures` draft; `mgmt.provider-unavailable.vendor-does-not-respond` draft |
| corporate-vendor-management/read-vendor-record | query | no | - | `mgmt.undecided.vendor-exit-data-return` draft |
| corporate-vendor-management/record-vendor-escalation | command | yes | - | `mgmt.undecided.vendor-performance-measures` draft; `mgmt.provider-unavailable.vendor-does-not-respond` draft |
| corporate-vendor-management/propose-vendor-exit | command | yes | - | `mgmt.undecided.vendor-exit-data-return` draft |
| corporate-vendor-management/record-vendor-exit | command | yes | - | `mgmt.undecided.vendor-exit-data-return` draft |
| corporate-vendor-management/hand-over-contract-facts | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/corporate-vendor-management/contract-facts-handed-over | emits | Contract facts for a vendor claim | mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim | mgmt:subdomain/disputes-claims | - |

### mgmt:tools/operations/device-provisioning-and-lifecycle

File: `ontologies/management/tools/operations/device-provisioning-and-lifecycle.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/device-provisioning-and-lifecycle.md`. Mode deterministic, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| device-provisioning-and-lifecycle/issue-device | command | yes | - | `mgmt.undecided.security-and-access-policies-not-defined` draft; `mgmt.undecided.device-delivery-location` draft |
| device-provisioning-and-lifecycle/request-device-purchase | command | no | - | - |
| device-provisioning-and-lifecycle/record-device-issued | command | yes | G4 proposed | `mgmt.undecided.not-equipped-by-first-day` draft |
| device-provisioning-and-lifecycle/check-device-issue | query | no | G4 proposed | - |
| device-provisioning-and-lifecycle/record-device-recovery | command | yes | - | - |
| device-provisioning-and-lifecycle/record-device-not-returned | command | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/device-provisioning-and-lifecycle/device-not-returned | emits | That a leaver's device is not returned | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | mgmt:subdomain/employment-separation | - |

### mgmt:tools/operations/equipment-disposal

File: `ontologies/management/tools/operations/equipment-disposal.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/equipment-disposal.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| equipment-disposal/check-legal-hold | query | no | P2 proposed | - |
| equipment-disposal/propose-disposal | command | yes | P2 proposed | `mgmt.undecided.security-and-access-policies-not-defined` draft; `mgmt.undecided.retention-of-data-on-equipment` draft; `mgmt.undecided.equipment-disposal-rules-by-state` draft |
| equipment-disposal/approve-data-removal | command | yes | G2 proposed | `mgmt.declined.data-removal-not-accepted` draft |
| equipment-disposal/dispose-equipment | command | yes | P2 proposed; G2 proposed | `mgmt.not-ready.data-removal-not-confirmed` draft; `mgmt.provider-unavailable.disposal-vendor-not-delivering` draft; `mgmt.undecided.asset-report-handover-not-agreed` draft; `mgmt.undecided.asset-states-not-defined` draft |
| equipment-disposal/read-disposal-record | query | yes | - | `bss.undecided.disposal-evidence-from-holder` draft |

### mgmt:tools/operations/joiner-and-leaver-setup

File: `ontologies/management/tools/operations/joiner-and-leaver-setup.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/joiner-and-leaver-setup.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| joiner-and-leaver-setup/record-joiner-signal | command | yes | - | `mgmt.undecided.joiner-signal-not-defined` draft |
| joiner-and-leaver-setup/request-joiner-access | command | yes | - | `mgmt.undecided.security-and-access-policies-not-defined` draft |
| joiner-and-leaver-setup/record-joiner-equipped | command | yes | - | `mgmt.not-ready.access-not-granted` draft; `mgmt.undecided.not-equipped-by-first-day` draft |
| joiner-and-leaver-setup/request-missing-licence | command | yes | - | - |
| joiner-and-leaver-setup/request-leaver-access-revocation | command | yes | - | - |
| joiner-and-leaver-setup/record-leaver-account-closure | command | yes | - | - |
| joiner-and-leaver-setup/check-joiner-setup | query | no | - | `mgmt.not-ready.access-not-granted` draft |

### mgmt:tools/operations/mandatory-cross-team-change-coordination

File: `ontologies/management/tools/operations/mandatory-cross-team-change-coordination.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mandatory-cross-team-change-coordination/propose-mandatory-change | command | yes | - | `mgmt.undecided.mandatory-change-team-scope` draft; `mgmt.undecided.fixed-date-choice-and-change` draft |
| mandatory-cross-team-change-coordination/publish-mandatory-change | command | yes | - | `mgmt.undecided.mandatory-change-method-and-tooling-route` draft; `mgmt.undecided.mandatory-change-team-scope` draft |
| mandatory-cross-team-change-coordination/record-team-progress | command | yes | - | - |
| mandatory-cross-team-change-coordination/record-method-and-tooling | command | yes | - | `mgmt.undecided.mandatory-change-method-and-tooling-route` draft |
| mandatory-cross-team-change-coordination/record-readiness-notice | command | yes | - | - |
| mandatory-cross-team-change-coordination/record-what-gives-way | command | yes | - | - |
| mandatory-cross-team-change-coordination/read-change-progress | query | yes | - | `mgmt.undecided.missed-fixed-date-handling` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published | emits | The declared mandatory change and its fixed date | mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates | pt:subdomain/project-management | - |
| pt:event/mandatory-change-planning/progress-reported | consumes | A team's progress | mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates | pt:subdomain/project-management | - |
| tech:event/cross-team-migration-method/method-for-mandatory-change-supplied | consumes | The method for the change | tech:catalog/contract/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change | tech:subdomain/technology-portability-migration-methods | - |
| tech:event/mandatory-change-tooling/change-tooling-published | consumes | The tooling for the change | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change | tech:subdomain/ci-cd-practices-pipeline-tooling | - |

### mgmt:tools/operations/product-ontology-guideline-approval

File: `ontologies/management/tools/operations/product-ontology-guideline-approval.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/product-ontology-guideline-approval.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-ontology-guideline-approval/check-guideline-proposal | query | no | - | `mgmt.not-found.guideline-proposal-not-found` draft; `mgmt.undecided.guideline-proposal-route` draft |
| product-ontology-guideline-approval/propose-guideline-decision | command | no | - | - |
| product-ontology-guideline-approval/approve-guideline | command | yes | - | `mgmt.not-found.guideline-proposal-not-found` draft; `mgmt.undecided.guideline-decision-recording-handoff` draft |
| product-ontology-guideline-approval/decline-guideline | command | yes | - | `mgmt.undecided.guideline-proposal-route` draft |

### mgmt:tools/operations/regulatory-requirements-translation

File: `ontologies/management/tools/operations/regulatory-requirements-translation.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/regulatory-requirements-translation.md`. Mode ai-led-human-approved, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| regulatory-requirements-translation/propose-working-standard | command | yes | - | `mgmt.undecided.working-standard-drafting-route` draft; `mgmt.undecided.requirement-route-from-business-support` draft; `mgmt.undecided.jurisdictions-not-listed` draft; `mgmt.undecided.standard-version-and-transition-rules` draft |
| regulatory-requirements-translation/approve-working-standard | command | yes | - | `mgmt.declined.working-standard-draft-not-accepted` draft; `mgmt.undecided.working-standard-drafting-route` draft |
| regulatory-requirements-translation/check-requirement-coverage | query | no | - | `mgmt.not-found.requirement-translation-not-recorded` draft |

### mgmt:tools/operations/renewal-and-licence-tracking

File: `ontologies/management/tools/operations/renewal-and-licence-tracking.yaml`. Contract: `ontologies/management/knowledge-catalog/contracts/renewal-and-licence-tracking.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| renewal-and-licence-tracking/check-licence-availability | query | no | - | - |
| renewal-and-licence-tracking/record-licence-use | command | yes | - | `mgmt.undecided.licence-use-source-not-defined` draft |
| renewal-and-licence-tracking/record-licence-release | command | yes | - | - |
| renewal-and-licence-tracking/record-licence-need | command | yes | - | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/standards-exception-and-non-conformance-handling/exception-risk-reported | consumes | The risk of an accepted exception or an open shortfall | mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-lapse-reviewed | consumes | The outcome of the review at lapse of an exception | mgmt:catalog/contract/standards-to-enterprise-risk-exception-and-shortfall-risk | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| mgmt:event/corporate-vendor-management/contract-facts-handed-over | consumes | Contract facts for a vendor claim | mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim | ontologies/management/tools/operations/lawsuit-and-claim-intake.yaml | mgmt-risk-compliance |
| mgmt:event/shared-vendor-contract-ownership/contract-facts-handed-over | consumes | Contract facts for a vendor claim | mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim | ontologies/management/tools/operations/lawsuit-and-claim-intake.yaml | mgmt-risk-compliance |
| mgmt:event/device-provisioning-and-lifecycle/device-not-returned | consumes | That a leaver's device is not returned | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | ontologies/management/tools/operations/offboarding.yaml | mgmt-human-resources |
| mgmt:event/offboarding/device-asset-status-decided | emits | The asset status of a device not returned (written off, recovered or still pending); the device id and the status only | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | ontologies/management/tools/operations/offboarding.yaml | mgmt-human-resources |
| mgmt:event/workplace-asset-register/overdue-device-decision-requested | consumes | The renewed request for a decision on an overdue device | mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned | ontologies/management/tools/operations/offboarding.yaml | mgmt-human-resources |
| mgmt:event/corporate-purchasing/purchase-passed-for-payment | consumes | The purchase for payment | mgmt:catalog/contract/procurement-to-payables-purchases-for-payment | ontologies/management/tools/operations/supplier-invoice-processing.yaml | mgmt-finance-investor-relations |
| bss:event/contract-drafting/shared-vendor-contract-draft | emits | The approved draft contract | bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors | ontologies/business-support/tools/operations/contract-drafting.yaml | bss-legal |
| bss:event/responsibility-allocation/emergency-access-requested | emits | A request to use emergency (break-glass) access to a registered critical account whose holder is absent or has left, with who asks | mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access | ontologies/business-support/tools/operations/responsibility-allocation.yaml | bss-team-management |
| mgmt:event/break-glass-access-custody/emergency-access-used | consumes | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access | ontologies/business-support/tools/operations/responsibility-allocation.yaml | bss-team-management |
| mgmt:event/service-agreement-management/service-agreement-changed | consumes | The changed or withdrawn service agreement | mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements | ontologies/business-support/tools/operations/service-level-definition.yaml | bss-service-management |
| mgmt:event/service-agreement-management/service-agreement-made | consumes | The service agreement in force | mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements | ontologies/business-support/tools/operations/service-level-definition.yaml | bss-service-management |
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed | consumes | That Procurement has listed a provider as used across teams: the vendor and the kind of service, no personal data | mgmt:catalog/contract/shared-vendor-contract-ownership | ontologies/business-support/tools/operations/sourcing-options-advice.yaml | bss-procurement-advisory |
| tech:event/ai-agent-standards-proposal/ai-agent-requirements-proposed | emits | Proposed AI agent requirements | tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements | ontologies/technical/tools/operations/ai-agent-standards-proposal.yaml | tech-architecture-standards |
| tech:event/backup-and-recovery-requirements-proposal/backup-and-recovery-requirements-proposed | emits | Proposed backup and recovery requirements | tech:catalog/contract/technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements | ontologies/technical/tools/operations/backup-and-recovery-requirements-proposal.yaml | tech-architecture-standards |
| tech:event/cross-team-migration-method/method-for-mandatory-change-supplied | emits | The method for a declared mandatory change, as decided by the Portability method steward | tech:catalog/contract/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change | ontologies/technical/tools/operations/cross-team-migration-method.yaml | tech-experimentation-innovation |
| tech:event/mandatory-change-tooling/change-tooling-published | emits | The tooling for the mandatory change | tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change | ontologies/technical/tools/operations/mandatory-change-tooling.yaml | tech-delivery-practices-tooling |
| tech:event/responsibility-cover-planning/emergency-access-requested | emits | The request to use emergency access | mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access | ontologies/technical/tools/operations/responsibility-cover-planning.yaml | tech-team-management |
| mgmt:event/break-glass-access-custody/emergency-access-used | consumes | That emergency access was used: the account, the date of the use and that the account was handed to an authorised holder | mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access | ontologies/technical/tools/operations/responsibility-cover-planning.yaml | tech-team-management |
| tech:event/shared-vendor-selection/shared-vendor-selected | emits | The selection, handed over for contracting | tech:catalog/contract/component-sourcing-build-or-buy-to-procurement-selection-of-vendors-every-product-depends-on | ontologies/technical/tools/operations/shared-vendor-selection.yaml | tech-architecture-standards |
| tech:event/standards-exception-advice/exception-advice-given | emits | The exception advice | tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice | ontologies/technical/tools/operations/standards-exception-advice.yaml | tech-architecture-standards |
| tech:event/standards-proposal-drafting/standard-proposed | emits | A proposed standard or revision | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | ontologies/technical/tools/operations/standards-proposal-drafting.yaml | tech-architecture-standards |
| tech:event/standards-proposal-drafting/retirement-proposed | emits | A proposal to retire a standard | tech:catalog/contract/technical-standards-to-standards-retirement-proposals-and-exception-advice | ontologies/technical/tools/operations/standards-proposal-drafting.yaml | tech-architecture-standards |
| mgmt:event/technical-standards-approval/proposal-approved | consumes | Standards' decision on the proposal | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | ontologies/technical/tools/operations/standards-proposal-drafting.yaml | tech-architecture-standards |
| mgmt:event/technical-standards-approval/proposal-returned | consumes | Standards' decision on the proposal | tech:catalog/contract/technical-standards-to-standards-proposed-and-approved-standards | ontologies/technical/tools/operations/standards-proposal-drafting.yaml | tech-architecture-standards |
| mgmt:event/standards-publication-and-versioning/approved-standard-published | consumes | The published standard | mgmt:catalog/contract/standards-to-product-engineering-approved-standards | ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml | pt-product-development |
| mgmt:event/standards-publication-and-versioning/standard-retired | consumes | A retirement | mgmt:catalog/contract/standards-to-product-engineering-approved-standards | ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml | pt-product-development |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-granted | consumes | The decision on the request | mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions | ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml | pt-product-development |
| mgmt:event/standards-exception-and-non-conformance-handling/exception-refused | consumes | The decision on the request | mgmt:catalog/contract/standards-to-product-engineering-exception-requests-and-decisions | ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml | pt-product-development |
| pt:event/mandatory-change-planning/progress-reported | emits | How far the team has come toward making and showing the change by the fixed date | mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates | ontologies/product-team/tools/operations/mandatory-change-planning.yaml | pt-management |
| mgmt:event/mandatory-cross-team-change-coordination/mandatory-change-published | consumes | The declared mandatory change and its fixed date | mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates | ontologies/product-team/tools/operations/mandatory-change-planning.yaml | pt-management |
| mgmt:event/shared-vendor-contract-ownership/shared-vendor-contract-held | consumes | The contract with a vendor every product depends on, and what it covers | mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors | ontologies/product-team/tools/operations/product-purchasing.yaml | pt-finance |
| pt:event/responsibility-allocation/emergency-access-requested | emits | A request to use emergency (break-glass) access to a registered critical account whose holder is absent or has left, with who asks | mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access | ontologies/product-team/tools/operations/responsibility-allocation.yaml | pt-management |
| mgmt:event/break-glass-access-custody/emergency-access-used | consumes | That emergency access was used | mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access | ontologies/product-team/tools/operations/responsibility-allocation.yaml | pt-management |
