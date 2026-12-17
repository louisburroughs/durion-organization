# Round 7 review list: bss-data-management-security-b

16 tool designs of your own (65 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/privacy-requirements-publication

File: `ontologies/business-support/tools/operations/privacy-requirements-publication.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/privacy-requirements-publication.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| privacy-requirements-publication/propose-privacy-requirements | command | yes | G2 part proposed | `bss.undecided.privacy-jurisdictions-in-scope` draft |
| privacy-requirements-publication/approve-privacy-requirements | command | yes | G2 part proposed | `bss.declined.privacy-requirements-draft-not-accepted` draft; `bss.undecided.privacy-jurisdictions-in-scope` draft; `bss.undecided.privacy-requirements-handover-message` draft |
| privacy-requirements-publication/propose-requirement-explanation | command | yes | G2 part proposed | `bss.undecided.candidate-privacy-requirements` draft; `bss.undecided.privacy-requirement-exception` draft |
| privacy-requirements-publication/approve-requirement-explanation | command | yes | G2 part proposed | `bss.declined.privacy-requirements-draft-not-accepted` draft; `bss.undecided.privacy-requirements-handover-message` draft |
| privacy-requirements-publication/read-privacy-requirements | query | yes | G2 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/privacy-requirements-publication/privacy-requirements-published | emits | That new or changed privacy requirements have been approved and published | bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements | pt:subdomain/knowledge-acquisition-practitioner-research | - |

### bss:tools/operations/privileged-access-register

File: `ontologies/business-support/tools/operations/privileged-access-register.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/privileged-access-register.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| privileged-access-register/record-privileged-access | command | yes | P2 proposed; G6 proposed | `bss.undecided.privileged-access-not-defined` draft; `bss.not-ready.privileged-accounts-not-declared` draft |
| privileged-access-register/read-privileged-access | query | yes | - | `bss.not-found.no-privileged-access-recorded` draft |
| privileged-access-register/list-single-holder-access | query | yes | P2 proposed | `bss.not-found.no-privileged-access-recorded` draft |

### bss:tools/operations/records-disposal

File: `ontologies/business-support/tools/operations/records-disposal.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/records-disposal.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| records-disposal/check-disposal-allowed | query | yes | - | `bss.not-found.record-holder-not-identified` draft; `bss.undecided.kept-records-of-a-retired-system` draft; `bss.undecided.records-disposal-handover-message` draft |
| records-disposal/approve-disposal-method | command | yes | - | `bss.declined.disposal-method-not-accepted` draft; `bss.undecided.disposal-exception` draft; `bss.undecided.records-disposal-handover-message` draft |
| records-disposal/dispose-records-held | command | yes | - | - |
| records-disposal/record-disposal-evidence | command | yes | - | `bss.undecided.disposal-evidence-from-holder` draft; `bss.undecided.records-disposal-handover-message` draft |
| records-disposal/read-disposal-evidence | query | no | - | `bss.not-found.no-disposal-evidence-recorded` draft; `bss.undecided.records-disposal-handover-message` draft |

### bss:tools/operations/records-production

File: `ontologies/business-support/tools/operations/records-production.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/records-production.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| records-production/propose-records-hand-over | command | yes | G1 proposed; G6 proposed | `bss.not-found.no-records-found-for-production-request` draft; `bss.undecided.records-collection-from-other-holders` draft; `bss.undecided.records-production-requester` draft |
| records-production/approve-records-hand-over | command | yes | P3 proposed; G1 proposed | `bss.declined.records-hand-over-not-accepted` draft; `bss.undecided.records-production-handover-message` draft; `bss.undecided.review-before-records-hand-over` draft |
| records-production/read-hand-over-record | query | yes | - | `bss.not-ready.records-hand-over-not-approved` draft |

### bss:tools/operations/restricted-repository-management

File: `ontologies/business-support/tools/operations/restricted-repository-management.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/restricted-repository-management.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| restricted-repository-management/check-repository-for-record-kind | query | yes | G6 proposed | `bss.not-found.no-restricted-repository-for-record-kind` draft; `bss.undecided.sensitive-record-kinds-not-defined` draft; `bss.undecided.restricted-repository-handover-message` draft |
| restricted-repository-management/record-repository-rules | command | yes | G5 proposed; G6 proposed | `bss.undecided.sensitive-record-kinds-not-defined` draft; `bss.undecided.access-policy-not-defined` draft |
| restricted-repository-management/record-deposit | command | yes | P2 proposed; G5 proposed | `bss.not-ready.repository-case-awaits-records-manager` draft; `bss.undecided.sensitive-record-kinds-not-defined` draft; `bss.undecided.restricted-repository-handover-message` draft |
| restricted-repository-management/read-deposit-record | query | yes | G6 proposed | `bss.not-found.no-restricted-repository-for-record-kind` draft; `bss.undecided.restricted-repository-handover-message` draft |

### bss:tools/operations/retention-schedule-management

File: `ontologies/business-support/tools/operations/retention-schedule-management.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/retention-schedule-management.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| retention-schedule-management/propose-retention-period | command | yes | G6 proposed | `bss.undecided.employee-record-retention-period` draft; `bss.undecided.retention-jurisdictions-in-scope` draft; `bss.undecided.retention-rule-against-legal-minimum` draft |
| retention-schedule-management/approve-retention-period | command | yes | G1 proposed; G6 proposed | `bss.declined.retention-period-not-accepted` draft; `bss.undecided.retention-schedule-handover-message` draft |
| retention-schedule-management/read-retention-period | query | yes | G6 proposed; G7 proposed | `bss.not-ready.retention-period-not-approved` draft; `bss.undecided.employee-record-retention-period` draft |

### bss:tools/operations/security-awareness-guidance

File: `ontologies/business-support/tools/operations/security-awareness-guidance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/security-awareness-guidance.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| security-awareness-guidance/issue-security-guidance | command | yes | P3 proposed; G2 proposed; G5 proposed | `bss.not-ready.awareness-material-not-approved` draft; `bss.undecided.joiner-security-guidance-content` draft; `bss.undecided.security-guidance-handover-message` draft; `bss.undecided.security-guidance-record-of-person` draft |
| security-awareness-guidance/read-awareness-material | query | yes | P3 proposed; G2 proposed | `bss.not-ready.awareness-material-not-approved` draft |
| security-awareness-guidance/list-guidance-given | query | yes | G6 proposed | `bss.undecided.security-guidance-record-of-person` draft |

### bss:tools/operations/security-incident-escalation

File: `ontologies/business-support/tools/operations/security-incident-escalation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/security-incident-escalation.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| security-incident-escalation/check-escalation-criteria | query | yes | G2 proposed | `bss.undecided.security-incident-escalation-criteria` draft |
| security-incident-escalation/record-emergency-referral | command | yes | G2 proposed | `bss.not-permitted.emergency-referral-only-by-a-person` draft; `bss.undecided.security-incident-escalation-criteria` draft |
| security-incident-escalation/record-emergency-coordination | command | yes | P3 proposed | `bss.not-found.no-emergency-referral-recorded` draft; `bss.undecided.security-response-under-declared-emergency` draft |
| security-incident-escalation/read-emergency-referral | query | yes | P5 proposed | `bss.not-found.no-emergency-referral-recorded` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/security-incident-escalation/emergency-referral | emits | That a security incident crosses teams or cannot wait for consensus, and what is known of it | mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination | mgmt:subdomain/enterprise-risk | - |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-security-operations | consumes | That the referred incident is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination | mgmt:subdomain/enterprise-risk | - |

### bss:tools/operations/security-incident-response

File: `ontologies/business-support/tools/operations/security-incident-response.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/security-incident-response.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| security-incident-response/record-security-incident | command | yes | - | `bss.undecided.security-incident-classification` draft; `bss.undecided.vendor-incident-report-route` draft; `bss.undecided.security-incident-escalation-criteria` draft |
| security-incident-response/record-containment-and-recovery | command | yes | - | `bss.undecided.outside-incident-responder-engagement` draft |
| security-incident-response/hand-over-breach-notification-triggers | command | no | - | - |
| security-incident-response/read-security-incident | query | yes | P5 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/security-incident-response/joint-incident-handling | emits | Coordination of a security incident affecting the product, with the containment and recovery decisions | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | pt:subdomain/sre | - |
| pt:event/incident-response/suspected-security-incident-reported | consumes | The report of a suspected security incident, and the product's incident facts | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | pt:subdomain/sre | - |

### bss:tools/operations/security-monitoring

File: `ontologies/business-support/tools/operations/security-monitoring.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/security-monitoring.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| security-monitoring/record-security-alert | command | yes | P1 proposed; G2 proposed | `bss.undecided.security-incident-classification` draft; `bss.undecided.personal-data-in-security-monitoring` draft |
| security-monitoring/notify-security-alert | event | yes | - | `bss.not-found.no-security-alert-recorded` draft |
| security-monitoring/list-triage-outcomes | query | yes | P3 proposed; G2 proposed | `bss.not-found.no-security-alert-recorded` draft |

### bss:tools/operations/security-policy-and-standards

File: `ontologies/business-support/tools/operations/security-policy-and-standards.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/security-policy-and-standards.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| security-policy-and-standards/propose-security-policy | command | yes | - | `bss.undecided.security-policy-consultation` draft |
| security-policy-and-standards/approve-security-policy | command | no | - | `bss.declined.security-policy-draft-not-accepted` draft |
| security-policy-and-standards/publish-security-policy | command | yes | - | `bss.undecided.security-policy-handover-message` draft |
| security-policy-and-standards/withdraw-security-policy | command | no | - | - |
| security-policy-and-standards/read-security-policy | query | yes | - | `bss.undecided.security-policy-handover-message` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/security-policy-and-standards/security-policy-published | emits | That a security policy, or its revision, has been published | bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies | pt:subdomain/product-engineering | - |
| bss:event/security-policy-and-standards/security-policy-published-to-technical-standards | emits | That a security policy, or its revision, has been published | bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies | tech:subdomain/technical-standards | - |
| bss:event/security-policy-and-standards/security-policy-retired | emits | That a published security policy has been retired | bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies | pt:subdomain/product-engineering | - |

### bss:tools/operations/security-risk-assessment

File: `ontologies/business-support/tools/operations/security-risk-assessment.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/security-risk-assessment.md`. Mode ai-led-human-approved, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| security-risk-assessment/propose-security-risk-assessment | command | yes | P3 proposed; G2 proposed | `bss.undecided.security-risk-rating-scale` draft |
| security-risk-assessment/approve-security-risk-assessment | command | yes | G2 proposed; G3 part proposed | `bss.declined.security-risk-assessment-not-accepted` draft; `mgmt.undecided.risk-appetite-not-set` draft; `bss.undecided.security-risk-assessment-handover-message` draft |
| security-risk-assessment/read-security-risk-assessment | query | yes | G2 proposed | `bss.not-found.no-security-risk-assessment-recorded` draft; `bss.undecided.security-risk-assessment-required-before-contract` draft; `bss.undecided.security-risk-assessment-handover-message` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/security-risk-assessment/security-risk-rated | emits | That a security risk has been rated and its assessment approved | bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk | mgmt:subdomain/enterprise-risk | - |

### bss:tools/operations/security-testing

File: `ontologies/business-support/tools/operations/security-testing.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/security-testing.md`. Mode ai-led-human-approved, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| security-testing/propose-test-scope | command | yes | G1 proposed | `bss.undecided.certification-readiness-test-criteria` draft; `bss.undecided.security-test-findings-handover-message` draft |
| security-testing/approve-test-scope | command | no | G1 proposed | `bss.declined.security-test-scope-not-accepted` draft |
| security-testing/hand-over-test-scope | command | yes | P2 proposed; G1 proposed | `bss.not-ready.security-test-scope-not-approved` draft; `bss.not-ready.no-outside-security-tester-engaged` draft; `bss.undecided.security-test-buyer` draft; `bss.undecided.outside-security-tester-link` draft |
| security-testing/record-test-findings | command | yes | P2 proposed; P3 proposed; G3 proposed | `bss.provider-unavailable.outside-security-tester-not-delivered` draft; `bss.undecided.security-risk-rating-scale` draft; `bss.undecided.outside-security-tester-link` draft |
| security-testing/approve-rated-findings | command | yes | P3 proposed; G3 proposed | `bss.declined.security-test-findings-not-accepted` draft; `bss.undecided.security-test-findings-handover-message` draft |
| security-testing/read-rated-findings | query | yes | G3 proposed | `bss.not-ready.security-test-findings-not-approved` draft; `bss.not-found.no-security-test-recorded` draft; `bss.undecided.security-test-findings-handover-message` draft |

### bss:tools/operations/subscription-end-data-handling

File: `ontologies/business-support/tools/operations/subscription-end-data-handling.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/subscription-end-data-handling.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| subscription-end-data-handling/read-data-rules | query | yes | P3 proposed; G1 proposed; G2 proposed; G7 proposed | `bss.undecided.customer-data-on-succession-or-transfer` draft; `bss.undecided.off-boarding-data-rules-handover-message` draft |
| subscription-end-data-handling/propose-data-rules | command | yes | P2 proposed; G1 proposed; G6 proposed | `bss.not-found.customer-data-in-scope-not-identified` draft; `bss.undecided.data-rule-against-contract-term` draft; `bss.undecided.customer-data-on-succession-or-transfer` draft; `bss.undecided.kept-records-of-a-retired-system` draft; `bss.undecided.off-boarding-data-rules-handover-message` draft |
| subscription-end-data-handling/approve-data-rules | command | yes | P2 proposed; P3 proposed; G1 proposed; G2 proposed; G7 proposed | `bss.declined.off-boarding-data-rules-not-accepted` draft; `bss.undecided.off-boarding-data-rules-handover-message` draft; `bss.undecided.off-boarding-data-evidence` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding | emits | The approved data rules: what customer data is returned, kept as a company record or deleted | bss:catalog/contract/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding | pt:subdomain/customer-success-accounts | - |

### bss:tools/operations/vendor-security-requirements

File: `ontologies/business-support/tools/operations/vendor-security-requirements.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/vendor-security-requirements.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vendor-security-requirements/propose-vendor-security-requirements | command | yes | P1 proposed; G2 part proposed | - |
| vendor-security-requirements/approve-vendor-security-requirements | command | yes | P1 proposed; G1 proposed; G2 part proposed | `bss.declined.vendor-security-requirements-draft-not-accepted` draft; `bss.undecided.vendor-security-requirements-handover-message` draft |
| vendor-security-requirements/propose-vendor-assessment-result | command | yes | G2 part proposed | `bss.not-found.no-vendor-security-requirement-published` draft; `bss.undecided.vendor-evidence-acceptable` draft |
| vendor-security-requirements/approve-vendor-assessment-result | command | yes | G2 part proposed | `bss.declined.vendor-assessment-result-not-accepted` draft; `bss.undecided.vendor-security-requirements-handover-message` draft |
| vendor-security-requirements/read-vendor-security-requirements | query | yes | G2 part proposed | `bss.not-found.no-vendor-security-requirement-published` draft; `bss.undecided.vendor-security-requirements-handover-message` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/vendor-security-requirements/vendor-security-requirements-published | emits | That new or changed vendor security requirements have been approved and published | bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements | bss:subdomain/vendor-management | - |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | emits | That a vendor security check result has been signed off: which published requirements the vendor's evidence meets and what is missing (passed, not passed or not yet done) | bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check | pt:subdomain/purchasing-outside-services | - |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | emits | The same signed-off result, read-only, for Vendor management advice to explain (C-27; bss3-024: no second contract) | bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements | bss:subdomain/vendor-management | - |
| pt:event/outside-service-contracting/vendor-check-requested | consumes | The team's request for a vendor security check: which vendor, for what purchase or renewal, with the vendor's evidence | bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check | pt:subdomain/purchasing-outside-services | - |

### bss:tools/operations/vulnerability-tracking

File: `ontologies/business-support/tools/operations/vulnerability-tracking.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/vulnerability-tracking.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| vulnerability-tracking/record-advisory | command | yes | G1 proposed | - |
| vulnerability-tracking/check-affected | query | yes | G1 proposed; G5 proposed; G6 proposed | `bss.not-found.vulnerability-not-tracked` draft |
| vulnerability-tracking/issue-fix-notice | command | yes | P3 proposed | `bss.undecided.vulnerability-severity-rules` draft |
| vulnerability-tracking/record-closure | command | yes | - | `mgmt.undecided.risk-appetite-not-set` draft; `bss.not-found.vulnerability-not-tracked` draft |
| vulnerability-tracking/hand-over-exploited | command | no | - | `bss.not-found.vulnerability-not-tracked` draft |
| vulnerability-tracking/read-vulnerability | query | yes | - | `bss.not-found.vulnerability-not-tracked` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/agent-tooling-fault-notification/security-relevant-finding-referred | consumes | That a confirmed fault in recommended agent tooling has a security effect, what it is and which tooling and version it affects; no personal data | tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding | tech:subdomain/automation-agent-tooling | - |
| tech:event/generator-fault-notification/security-relevant-finding-referred | consumes | That a confirmed fault in a released MCP generator has a security effect (P-14), what it is and which generator version it affects; an over-granting mapping among them; no personal data | tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault | tech:subdomain/mcp-tool-generation | - |
| tech:event/contract-compatibility-checking/security-relevant-finding-referred | consumes | That a confirmed fault in, or finding about, a released version of the contract compatibility check has a security effect (P-14), what it is and which version it affects; no personal data | tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding | tech:subdomain/api-documentation-contract-tooling | - |
| tech:event/openapi-specification-generation/security-relevant-finding-referred | consumes | That a confirmed fault in, or finding about, a released version of the OpenAPI generation tooling has a security effect (P-14), what it is and which version it affects; no personal data | tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding | tech:subdomain/api-documentation-contract-tooling | - |

