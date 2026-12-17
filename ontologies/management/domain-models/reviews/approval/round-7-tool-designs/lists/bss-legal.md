# Round 7 review list: bss-legal

21 tool designs of your own (101 operations); 21 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/compliant-path-design

File: `ontologies/business-support/tools/operations/compliant-path-design.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/compliant-path-design.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| compliant-path-design/hand-over-path-question | command | yes | - | `bss.undecided.personal-data-to-legal-expert-service` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| compliant-path-design/record-path-advice | command | yes | G6 proposed | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| compliant-path-design/propose-compliant-alternatives | command | no | G4 proposed; G6 proposed | - |
| compliant-path-design/read-compliant-alternatives | query | yes | G6 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/compliant-path-design/compliant-alternatives-given | emits | The compliant alternatives designed with a Product Team whose preferred path is blocked | bss:catalog/contract/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design | pt:subdomain/product-roadmap-improvement | - |

### bss:tools/operations/contract-drafting

File: `ontologies/business-support/tools/operations/contract-drafting.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/contract-drafting.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| contract-drafting/hand-over-drafting-instruction | command | yes | - | `bss.not-ready.contract-deal-facts-not-given` draft; `bss.undecided.personal-data-to-legal-expert-service` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-drafting/record-service-draft | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-drafting/propose-contract-draft | command | no | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-drafting/approve-contract-draft | command | yes | - | `bss.declined.contract-draft-not-accepted` draft; `bss.undecided.contract-support-handover-message` draft |
| contract-drafting/read-contract-draft | query | yes | - | - |
| contract-drafting/notify-deal-request-count | event | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/opportunity-management/contract-request-and-deal-facts | consumes | The contract request and the deal facts | bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals | pt:subdomain/sales-customer-contracts | - |
| bss:event/contract-drafting/contract-draft-for-deal | emits | The approved draft contract | bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals | pt:subdomain/sales-customer-contracts | - |
| bss:event/contract-drafting/shared-vendor-contract-draft | emits | The approved draft contract | bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors | mgmt:subdomain/procurement | - |
| bss:event/purchase-requirements-definition/vendor-contract-facts | consumes | What the purchase requirements establish about the purchase, for the drafting of a vendor contract | bss:catalog/contract/sourcing-purchasing-to-contract-support-vendor-contracts | bss:subdomain/sourcing-purchasing | - |
| tech:event/research-partnership-coordination/research-agreement-requested | consumes | A research agreement request and its facts | tech:catalog/contract/technology-research-experiments-to-contract-support-research-agreement | tech:subdomain/technology-research-experiments | - |

### bss:tools/operations/contract-ending-and-transfer-support

File: `ontologies/business-support/tools/operations/contract-ending-and-transfer-support.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/contract-ending-and-transfer-support.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| contract-ending-and-transfer-support/hand-over-contract-ending-instruction | command | yes | G6 proposed | `bss.undecided.contract-support-handover-message` draft; `bss.undecided.personal-data-to-legal-expert-service` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-ending-and-transfer-support/record-service-ending-documents | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-ending-and-transfer-support/propose-contract-ending-documents | command | no | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-ending-and-transfer-support/approve-contract-ending-documents | command | yes | - | `bss.declined.contract-ending-document-not-accepted` draft; `bss.undecided.delegated-limit-values` draft; `bss.undecided.contract-support-handover-message` draft |
| contract-ending-and-transfer-support/read-contract-ending-documents | query | yes | - | - |

### bss:tools/operations/contract-negotiation-support

File: `ontologies/business-support/tools/operations/contract-negotiation-support.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/contract-negotiation-support.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| contract-negotiation-support/hand-over-negotiation-question | command | yes | - | `bss.not-ready.negotiation-terms-not-stated` draft; `bss.undecided.contract-support-handover-message` draft; `bss.undecided.personal-data-to-legal-expert-service` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-negotiation-support/record-service-position | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-negotiation-support/issue-negotiation-position | command | yes | - | `bss.undecided.negotiation-support-ending` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-negotiation-support/read-negotiation-positions | query | yes | - | `bss.not-ready.negotiation-terms-not-stated` draft |

### bss:tools/operations/contract-obligation-advice

File: `ontologies/business-support/tools/operations/contract-obligation-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/contract-obligation-advice.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| contract-obligation-advice/hand-over-contract-question | command | yes | G5 proposed | `bss.not-ready.contract-question-not-stated` draft; `bss.undecided.contract-support-handover-message` draft; `bss.undecided.personal-data-to-legal-expert-service` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-obligation-advice/record-service-contract-reading | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-obligation-advice/propose-obligation-advice | command | no | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-obligation-advice/approve-obligation-advice | command | yes | - | `bss.declined.obligation-advice-not-accepted` draft; `bss.undecided.contract-support-handover-message` draft |
| contract-obligation-advice/read-obligation-advice | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/contract-obligation-advice/approved-obligation-advice | emits | The approved written advice on what the customer contract obliges, when a service credit or refund is considered | bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges | pt:subdomain/customer-success-accounts | - |
| tech:event/practical-experimentation/unclear-licence-terms-referred | consumes | The team's question | tech:catalog/contract/technology-research-experiments-to-contract-support-unclear-licence-terms | tech:subdomain/technology-research-experiments | - |

### bss:tools/operations/contract-template-maintenance

File: `ontologies/business-support/tools/operations/contract-template-maintenance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/contract-template-maintenance.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| contract-template-maintenance/read-standard-template | query | yes | - | `bss.undecided.standard-template-publication` draft |
| contract-template-maintenance/hand-over-template-drafting-instruction | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-template-maintenance/record-service-template-wording | command | no | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-template-maintenance/propose-template-change | command | no | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| contract-template-maintenance/approve-template-change | command | yes | - | `bss.declined.template-change-not-accepted` draft; `bss.undecided.standard-template-publication` draft |

### bss:tools/operations/delegated-contract-signing

File: `ontologies/business-support/tools/operations/delegated-contract-signing.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/delegated-contract-signing.md`. Mode human-only, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| delegated-contract-signing/record-within-limit-signature | command | yes | - | `bss.not-found.no-signature-routing-result` draft; `bss.undecided.delegated-limit-values` draft |
| delegated-contract-signing/hand-over-to-another-signatory | command | yes | - | `bss.not-found.no-signature-routing-result` draft |
| delegated-contract-signing/decline-within-limit-signature | command | yes | - | `bss.undecided.contract-support-handover-message` draft |
| delegated-contract-signing/hand-over-signed-contract | command | yes | - | `bss.not-found.no-signature-routing-result` draft; `bss.undecided.contract-support-handover-message` draft |
| delegated-contract-signing/read-signing-record | query | yes | - | `bss.not-found.no-signature-routing-result` draft |

### bss:tools/operations/dispute-case-support

File: `ontologies/business-support/tools/operations/dispute-case-support.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/dispute-case-support.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| dispute-case-support/record-case-history | command | yes | P2 proposed; G5 proposed | `bss.not-ready.case-need-not-stated` draft; `bss.not-found.contract-history-not-found` draft; `bss.undecided.record-of-earlier-legal-advice` draft; `bss.undecided.case-support-handover-message` draft |
| dispute-case-support/hand-over-case-question | command | yes | P2 proposed; G6 proposed | `bss.not-ready.case-need-not-stated` draft; `bss.not-permitted.case-support-without-role-holder` draft; `bss.undecided.personal-data-to-legal-expert-service` draft; `bss.undecided.case-support-protection-from-disclosure` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| dispute-case-support/record-case-analysis | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| dispute-case-support/hand-over-case-support | command | yes | P2 proposed; G5 proposed; G6 proposed | `bss.not-permitted.case-support-without-role-holder` draft; `bss.undecided.case-support-handover-message` draft; `bss.undecided.case-support-protection-from-disclosure` draft |
| dispute-case-support/read-case-support | query | yes | G7 proposed | `bss.not-found.no-case-support-recorded` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/dispute-case-support/case-support-handed-over | emits | The legal analysis, contract history and earlier advice found for a dispute or claim Disputes & claims runs | bss:catalog/contract/regulatory-compliance-advisory-to-disputes-claims-legal-advice-and-case-support | mgmt:subdomain/disputes-claims | - |

### bss:tools/operations/ip-assignment-preparation

File: `ontologies/business-support/tools/operations/ip-assignment-preparation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/ip-assignment-preparation.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ip-assignment-preparation/hand-over-ip-assignment-instruction | command | yes | - | `bss.not-ready.ip-to-assign-not-stated` draft; `mgmt.undecided.ip-record-holder` retired; `bss.undecided.ip-assignment-need-message` draft; `bss.undecided.personal-data-to-legal-expert-service` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| ip-assignment-preparation/record-drafted-ip-assignment | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| ip-assignment-preparation/propose-prepared-ip-assignment | command | no | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| ip-assignment-preparation/approve-prepared-ip-assignment | command | yes | - | `bss.declined.ip-assignment-draft-not-accepted` draft |
| ip-assignment-preparation/read-prepared-ip-assignment | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval | emits | The prepared IP assignment | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided | consumes | The decision on the assignment: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | mgmt:subdomain/product-portfolio-management | - |

### bss:tools/operations/ip-recording

File: `ontologies/business-support/tools/operations/ip-recording.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/ip-recording.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ip-recording/record-ip-asset | command | yes | P2 proposed; G2 proposed | `bss.not-ready.ip-asset-or-origin-not-stated` draft; `bss.undecided.ip-asset-notice-route` draft; `bss.undecided.ip-asset-origin-names-a-person` draft |
| ip-recording/check-ip-asset-origin | query | yes | P2 proposed; G7 proposed | `bss.not-ready.ip-asset-or-origin-not-stated` draft |
| ip-recording/read-ip-record-entry | query | yes | G7 proposed | - |
| ip-recording/list-ip-record-entries-for-review | query | yes | P4 proposed; G2 proposed | `bss.undecided.ip-record-entry-found-wrong` draft |
| ip-recording/read-ip-record-for-product-portfolio-management | query | yes | G7 proposed | - |

### bss:tools/operations/ip-registration-preparation

File: `ontologies/business-support/tools/operations/ip-registration-preparation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/ip-registration-preparation.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ip-registration-preparation/hand-over-ip-registration-instruction | command | yes | - | `bss.not-ready.ip-to-register-not-stated` draft; `bss.undecided.ip-registration-scope` draft; `bss.undecided.personal-data-to-legal-expert-service` draft |
| ip-registration-preparation/record-prepared-ip-registration-application | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| ip-registration-preparation/approve-prepared-ip-registration-application | command | yes | - | `bss.declined.ip-registration-application-not-accepted` draft |
| ip-registration-preparation/hand-over-ip-registration-filing | command | yes | - | `bss.undecided.ip-registration-fee-payment-route` draft; `bss.undecided.personal-data-to-legal-expert-service` draft |
| ip-registration-preparation/record-ip-registration-outcome | command | yes | - | `bss.undecided.ip-registration-office-action-handling` draft |
| ip-registration-preparation/read-prepared-ip-registration-application | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/ip-registration-preparation/prepared-ip-registration-for-approval | emits | The prepared IP registration application | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | mgmt:subdomain/product-portfolio-management | - |
| mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided | consumes | The decision on the registration: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | mgmt:subdomain/product-portfolio-management | - |

### bss:tools/operations/legal-awareness-training

File: `ontologies/business-support/tools/operations/legal-awareness-training.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/legal-awareness-training.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| legal-awareness-training/hand-over-training-content | command | yes | - | `bss.undecided.jurisdictions-involved-not-listed` draft; `bss.undecided.legal-awareness-training-handover-message` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| legal-awareness-training/record-service-training-content | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| legal-awareness-training/propose-training-release | command | yes | G1 part proposed | `bss.undecided.jurisdictions-involved-not-listed` draft |
| legal-awareness-training/approve-training-release | command | yes | G1 part proposed | `bss.declined.legal-awareness-training-release-not-accepted` draft; `bss.undecided.legal-awareness-training-handover-message` draft |
| legal-awareness-training/read-approved-training | query | yes | - | `bss.not-found.no-legal-awareness-training-published` draft |
| legal-awareness-training/record-training-delivered | command | yes | G1 part proposed | `bss.undecided.legal-awareness-training-handover-message` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/obligations-register-publication/register-version-published | consumes | That a new version of the obligations register has been published | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | mgmt:subdomain/compliance | - |

### bss:tools/operations/legal-constraint-explanation

File: `ontologies/business-support/tools/operations/legal-constraint-explanation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/legal-constraint-explanation.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| legal-constraint-explanation/hand-over-legal-question | command | yes | - | `bss.not-ready.legal-question-not-stated` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| legal-constraint-explanation/record-service-advice | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| legal-constraint-explanation/propose-legal-explanation | command | no | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| legal-constraint-explanation/approve-legal-explanation | command | yes | - | `bss.declined.legal-explanation-not-accepted` draft; `bss.undecided.legal-explanation-handover-message` draft |
| legal-constraint-explanation/read-legal-explanation | query | yes | - | - |

### bss:tools/operations/legal-hold-requests

File: `ontologies/business-support/tools/operations/legal-hold-requests.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/legal-hold-requests.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| legal-hold-requests/hand-over-hold-scope-question | command | yes | - | `bss.undecided.hold-scoping-inventory-handover` draft; `bss.undecided.personal-data-to-legal-expert-service` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| legal-hold-requests/record-hold-scope-advice | command | yes | G7 proposed | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| legal-hold-requests/propose-hold-request | command | yes | - | `bss.undecided.legal-hold-request-content` draft |
| legal-hold-requests/approve-hold-request | command | yes | G7 proposed | `bss.declined.hold-request-not-approved` draft |
| legal-hold-requests/request-hold-lifting | command | yes | G7 proposed | `bss.not-found.no-legal-hold-recorded` draft; `bss.declined.hold-request-not-approved` draft |
| legal-hold-requests/list-hold-requests | query | yes | G7 proposed | `bss.not-found.no-legal-hold-recorded` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/legal-hold-requests/legal-hold-request-made | emits | The Legal domain's approved legal hold request | bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests | bss:subdomain/records-management-retention | - |
| bss:event/legal-hold-requests/hold-lifting-requested | emits | The Legal domain's approved request to lift a hold it requested | bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests | bss:subdomain/records-management-retention | - |

### bss:tools/operations/legal-obligation-tracking

File: `ontologies/business-support/tools/operations/legal-obligation-tracking.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/legal-obligation-tracking.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| legal-obligation-tracking/hand-over-obligation-change | command | yes | - | `bss.not-ready.obligation-change-not-identified` draft; `bss.undecided.jurisdictions-involved-not-listed` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| legal-obligation-tracking/record-service-obligation-assessment | command | no | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| legal-obligation-tracking/propose-obligation-view-change | command | no | G1 proposed | `bss.provider-unavailable.legal-expert-service-not-delivered` draft; `bss.undecided.jurisdictions-involved-not-listed` draft |
| legal-obligation-tracking/approve-obligation-view-change | command | no | G1 proposed | `bss.declined.obligation-view-change-not-accepted` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/legal-obligation-tracking/new-or-changed-obligation | emits | A new or changed obligation Business Support has come to know of, and where it comes from | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | mgmt:subdomain/compliance | - |

### bss:tools/operations/licence-clearance-recording

File: `ontologies/business-support/tools/operations/licence-clearance-recording.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/licence-clearance-recording.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| licence-clearance-recording/record-licence-clearance | command | yes | - | `bss.not-ready.licence-clearance-question-not-known` draft; `bss.undecided.team-decision-in-licence-clearance-record` draft |
| licence-clearance-recording/read-licence-clearance | query | yes | - | `bss.not-found.licence-clearance-record-not-found` draft; `bss.undecided.licence-clearance-record-access` draft; `bss.undecided.licence-advice-handover-message` draft |
| licence-clearance-recording/dispose-licence-clearance-record | command | yes | - | `bss.not-found.licence-clearance-record-not-found` draft; `bss.undecided.licence-clearance-record-retention-period` draft |

### bss:tools/operations/off-boarding-process-development

File: `ontologies/business-support/tools/operations/off-boarding-process-development.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/off-boarding-process-development.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| off-boarding-process-development/propose-off-boarding-process | command | yes | - | `bss.undecided.data-rule-against-contract-term` draft; `bss.undecided.off-boarding-process-scope` draft; `bss.undecided.contract-support-handover-message` draft |
| off-boarding-process-development/publish-off-boarding-process | command | yes | G6 part proposed | `bss.not-permitted.off-boarding-process-published-without-role-holder` draft; `bss.undecided.off-boarding-under-way-on-revision` draft; `bss.undecided.contract-support-handover-message` draft |
| off-boarding-process-development/record-off-boarding-feedback | command | yes | - | `bss.undecided.contract-support-handover-message` draft |
| off-boarding-process-development/read-off-boarding-process | query | no | G7 proposed | `bss.not-found.no-off-boarding-process-published` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/off-boarding-process-development/published-off-boarding-process | emits | The customer off-boarding process the team carries out, as currently published | bss:catalog/contract/contract-support-to-customer-success-accounts-customer-off-boarding-process | pt:subdomain/customer-success-accounts | - |
| bss:event/off-boarding-process-development/off-boarding-process-for-automation | emits | The customer off-boarding process the tools automate, as currently published | bss:catalog/contract/contract-support-to-automation-agent-tooling-customer-off-boarding-process | tech:subdomain/automation-agent-tooling | - |

### bss:tools/operations/open-source-licence-advice

File: `ontologies/business-support/tools/operations/open-source-licence-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/open-source-licence-advice.md`. Mode ai-autonomous, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| open-source-licence-advice/hand-over-licence-question | command | yes | - | `bss.not-ready.licence-question-not-stated` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft; `bss.undecided.routine-licence-clearance-limits` draft; `bss.undecided.licence-advice-handover-message` draft; `bss.undecided.personal-data-to-legal-expert-service` draft |
| open-source-licence-advice/record-service-licence-advice | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| open-source-licence-advice/issue-licence-advice | command | yes | - | `bss.undecided.routine-licence-clearance-limits` draft; `bss.undecided.licence-advice-found-wrong-at-review` draft; `bss.undecided.licence-advice-handover-message` draft |
| open-source-licence-advice/read-licence-advice | query | yes | - | - |

### bss:tools/operations/outside-counsel-engagement

File: `ontologies/business-support/tools/operations/outside-counsel-engagement.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/outside-counsel-engagement.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| outside-counsel-engagement/hand-over-counsel-brief | command | yes | - | `bss.not-ready.specialist-need-not-stated` draft; `bss.undecided.delegated-limit-values` draft; `bss.undecided.personal-data-to-legal-expert-service` draft |
| outside-counsel-engagement/record-counsel-advice | command | yes | - | `bss.provider-unavailable.external-law-firm-not-delivered` draft |
| outside-counsel-engagement/issue-translated-advice | command | yes | - | `bss.provider-unavailable.external-law-firm-not-delivered` draft |
| outside-counsel-engagement/read-translated-advice | query | no | - | `bss.not-found.no-specialist-advice-recorded` draft |

### bss:tools/operations/signature-routing

File: `ontologies/business-support/tools/operations/signature-routing.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/signature-routing.md`. Mode deterministic, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| signature-routing/check-contract-against-signature-limit | query | yes | G5 proposed; G8 part proposed | `bss.undecided.delegated-limit-values` draft |
| signature-routing/record-routing-result | command | yes | - | `bss.undecided.delegated-limit-values` draft; `bss.undecided.contract-support-handover-message` draft |
| signature-routing/hand-over-contract-for-management-signature | command | no | - | `bss.not-found.no-signature-routing-result` draft; `bss.undecided.delegated-limit-values` draft |
| signature-routing/record-signature-outcome | command | yes | G6 proposed | `bss.not-found.no-signature-routing-result` draft; `bss.undecided.contract-support-handover-message` draft |
| signature-routing/read-routing-result | query | yes | - | `bss.not-found.no-signature-routing-result` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/signature-routing/contract-above-delegated-limit | emits | The contract for signature | bss:catalog/contract/contract-support-to-governance-contracts-above-delegated-limits | mgmt:subdomain/governance | - |

### bss:tools/operations/trade-compliance-advice

File: `ontologies/business-support/tools/operations/trade-compliance-advice.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/trade-compliance-advice.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| trade-compliance-advice/hand-over-trade-question | command | yes | - | `bss.not-ready.trade-question-not-stated` draft; `bss.undecided.personal-data-to-legal-expert-service` draft; `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| trade-compliance-advice/record-service-trade-advice | command | yes | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| trade-compliance-advice/propose-trade-advice | command | no | - | `bss.provider-unavailable.legal-expert-service-not-delivered` draft |
| trade-compliance-advice/approve-trade-advice | command | yes | - | `bss.declined.trade-advice-not-accepted` draft; `bss.undecided.trade-advice-handover-message` draft; `bss.undecided.trade-advice-against-a-deal` draft |
| trade-compliance-advice/read-trade-advice | query | yes | - | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| bss:event/signature-routing/contract-above-delegated-limit | consumes | The contract for signature | bss:catalog/contract/contract-support-to-governance-contracts-above-delegated-limits | ontologies/management/tools/operations/above-limit-contract-signature.yaml | mgmt-strategy-governance |
| bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval | consumes | The prepared IP assignment | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml | mgmt-strategy-governance |
| bss:event/ip-registration-preparation/prepared-ip-registration-for-approval | consumes | The prepared IP registration application | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml | mgmt-strategy-governance |
| mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided | emits | The decision on the assignment: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml | mgmt-strategy-governance |
| mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided | emits | The decision on the assignment: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml | mgmt-strategy-governance |
| mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided | emits | The decision on the registration: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml | mgmt-strategy-governance |
| mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided | emits | The decision on the registration: approved, or declined with its reason | bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval | ontologies/management/tools/operations/ip-ownership-and-assignment-approval.yaml | mgmt-strategy-governance |
| mgmt:event/obligations-register-publication/register-version-published | emits | That a new version of the obligations register has been published | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | ontologies/management/tools/operations/obligations-register-publication.yaml | mgmt-risk-compliance |
| bss:event/legal-obligation-tracking/new-or-changed-obligation | consumes | A new or changed obligation Business Support has come to know of, and where it comes from | mgmt:catalog/contract/compliance-to-regulatory-compliance-advisory-legal-obligations | ontologies/management/tools/operations/obligations-register-publication.yaml | mgmt-risk-compliance |
| bss:event/contract-drafting/shared-vendor-contract-draft | consumes | The approved draft contract | bss:catalog/contract/contract-support-to-procurement-contract-drafting-for-shared-vendors | ontologies/management/tools/operations/shared-vendor-contract-ownership.yaml | mgmt-shared-operations |
| bss:event/legal-hold-requests/legal-hold-request-made | consumes | The Legal domain's approved legal hold request | bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests | ontologies/business-support/tools/operations/legal-hold-handling.yaml | bss-data-management-security |
| bss:event/legal-hold-requests/hold-lifting-requested | consumes | The Legal domain's approved request to lift a hold it requested | bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests | ontologies/business-support/tools/operations/legal-hold-handling.yaml | bss-data-management-security |
| bss:event/purchase-requirements-definition/vendor-contract-facts | emits | What the purchase requirements establish about the purchase, for the drafting of a vendor contract | bss:catalog/contract/sourcing-purchasing-to-contract-support-vendor-contracts | ontologies/business-support/tools/operations/purchase-requirements-definition.yaml | bss-procurement-advisory |
| bss:event/off-boarding-process-development/off-boarding-process-for-automation | consumes | The customer off-boarding process the tools automate, as currently published | bss:catalog/contract/contract-support-to-automation-agent-tooling-customer-off-boarding-process | ontologies/technical/tools/operations/customer-off-boarding-automation-tooling.yaml | tech-ai-agent-engineering |
| tech:event/practical-experimentation/unclear-licence-terms-referred | emits | Unclear licence terms for an evaluation trial | tech:catalog/contract/technology-research-experiments-to-contract-support-unclear-licence-terms | ontologies/technical/tools/operations/practical-experimentation.yaml | tech-experimentation-innovation |
| tech:event/research-partnership-coordination/research-agreement-requested | emits | Request for a research agreement with a named partner | tech:catalog/contract/technology-research-experiments-to-contract-support-research-agreement | ontologies/technical/tools/operations/research-partnership-coordination.yaml | tech-experimentation-innovation |
| bss:event/off-boarding-process-development/published-off-boarding-process | consumes | The off-boarding process | bss:catalog/contract/contract-support-to-customer-success-accounts-customer-off-boarding-process | ontologies/product-team/tools/operations/customer-off-boarding.yaml | pt-customer-experience |
| bss:event/contract-drafting/contract-draft-for-deal | consumes | The approved draft contract | bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals | ontologies/product-team/tools/operations/customer-terms-negotiation.yaml | pt-go-to-market |
| pt:event/opportunity-management/contract-request-and-deal-facts | emits | The contract request and the deal facts | bss:catalog/contract/contract-support-to-sales-customer-contracts-contract-drafts-for-deals | ontologies/product-team/tools/operations/opportunity-management.yaml | pt-go-to-market |
| bss:event/compliant-path-design/compliant-alternatives-given | consumes | Compliant alternatives for a change the team asked Legal about; advice, never a gate | bss:catalog/contract/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design | ontologies/product-team/tools/operations/roadmap-prioritization.yaml | pt-product-evolution |
| bss:event/contract-obligation-advice/approved-obligation-advice | consumes | Advice on what the contract obliges | bss:catalog/contract/contract-support-to-customer-success-accounts-advice-on-what-a-contract-obliges | ontologies/product-team/tools/operations/service-credit-and-refund-decisions.yaml | pt-customer-experience |
