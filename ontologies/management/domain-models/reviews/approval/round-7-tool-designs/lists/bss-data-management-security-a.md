# Round 7 review list: bss-data-management-security-a

17 tool designs of your own (75 operations); 29 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### bss:tools/operations/access-provisioning

File: `ontologies/business-support/tools/operations/access-provisioning.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/access-provisioning.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| access-provisioning/check-standard-access | query | yes | - | `bss.undecided.access-policy-not-defined` draft |
| access-provisioning/request-access | command | yes | P3 proposed | `bss.not-ready.new-employee-not-confirmed` draft; `bss.not-ready.identity-not-created` draft |
| access-provisioning/issue-access | command | yes | P3 proposed; G3 proposed | `bss.not-ready.new-employee-not-confirmed` draft; `bss.not-ready.identity-not-created` draft; `bss.undecided.access-policy-not-defined` draft |
| access-provisioning/approve-access-exception | command | yes | P3 proposed; G3 proposed | `bss.undecided.access-policy-not-defined` draft |
| access-provisioning/decline-access-request | command | yes | - | - |

### bss:tools/operations/access-review

File: `ontologies/business-support/tools/operations/access-review.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/access-review.md`. Mode ai-led-human-approved, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| access-review/list-access-held | query | yes | - | `bss.not-found.no-access-held-on-system` draft; `bss.undecided.access-review-handover-message` draft |
| access-review/propose-access-review-result | command | yes | G3 proposed | `bss.undecided.access-policy-not-defined` draft; `bss.undecided.access-need-confirmer` draft |
| access-review/approve-access-review-result | command | yes | G3 proposed | `bss.declined.access-review-result-not-accepted` draft; `bss.undecided.access-need-confirmer` draft; `bss.undecided.access-review-handover-message` draft |
| access-review/read-access-review-result | query | yes | G6 proposed | `bss.not-ready.access-review-not-confirmed` draft; `bss.not-found.no-access-review-recorded` draft; `bss.undecided.access-review-period` draft; `bss.undecided.access-review-handover-message` draft |

### bss:tools/operations/access-revocation

File: `ontologies/business-support/tools/operations/access-revocation.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/access-revocation.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| access-revocation/check-access-to-remove | query | yes | - | `bss.undecided.access-policy-not-defined` draft; `bss.not-found.no-access-held-for-person` draft |
| access-revocation/withdraw-access | command | yes | G3 proposed | `bss.undecided.access-policy-not-defined` draft; `bss.undecided.access-on-member-exchange` draft; `bss.not-found.no-access-held-for-person` draft |
| access-revocation/read-access-removal | query | yes | G6 proposed | `bss.not-found.no-access-held-for-person` draft |

### bss:tools/operations/breach-notification

File: `ontologies/business-support/tools/operations/breach-notification.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/breach-notification.md`. Mode ai-assisted, provider third-party, realization provider_handover (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| breach-notification/hand-over-notification-assessment | command | yes | G5 proposed | `bss.undecided.breach-notification-jurisdictions` draft; `bss.undecided.breach-expert-service-route` draft |
| breach-notification/record-outside-assessment | command | yes | G2 proposed; G5 proposed | `bss.provider-unavailable.breach-expert-assessment-not-delivered` draft |
| breach-notification/record-notification-decision | command | yes | P2 part proposed; G2 proposed | `bss.undecided.notifying-party-under-contract` draft; `bss.undecided.breach-notification-jurisdictions` draft |
| breach-notification/propose-breach-notices | command | yes | - | `bss.undecided.notifying-party-under-contract` draft |
| breach-notification/approve-breach-notice | command | yes | - | `bss.undecided.breach-notification-jurisdictions` draft |
| breach-notification/notify-breach-decision-to-team | event | yes | - | - |
| breach-notification/record-notice-delivery | command | yes | - | `bss.not-found.no-notification-decision-recorded` draft |
| breach-notification/read-notification-decision | query | yes | - | `bss.not-found.no-notification-decision-recorded` draft |

### bss:tools/operations/business-data-ownership-assignment

File: `ontologies/business-support/tools/operations/business-data-ownership-assignment.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/business-data-ownership-assignment.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| business-data-ownership-assignment/propose-ownership | command | yes | G1 proposed; G2 part proposed | - |
| business-data-ownership-assignment/record-ownership | command | yes | G1 proposed; G2 part proposed | `bss.declined.data-ownership-not-agreed` draft; `bss.undecided.data-owner-and-steward-kind` draft |
| business-data-ownership-assignment/read-ownership | query | yes | - | - |

### bss:tools/operations/data-catalog-maintenance

File: `ontologies/business-support/tools/operations/data-catalog-maintenance.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/data-catalog-maintenance.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| data-catalog-maintenance/record-catalog-entry | command | yes | P1 part proposed | `bss.undecided.data-catalog-format` draft; `bss.undecided.data-catalog-coverage-of-other-holders` draft |
| data-catalog-maintenance/approve-catalog-change | command | no | P1 part proposed | - |
| data-catalog-maintenance/record-personal-data-marking | command | yes | - | - |
| data-catalog-maintenance/check-records-location | query | yes | G4 part proposed; G5 proposed | `bss.undecided.data-catalog-coverage-of-other-holders` draft; `bss.declined.data-catalog-collects-and-grants-nothing` draft; `bss.undecided.records-collection-from-other-holders` draft |
| data-catalog-maintenance/list-entries-for-review | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/data-catalog-maintenance/data-asset-retired | emits | That an asset the data catalog recorded has been retired | tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship | tech:subdomain/shared-semantic-model-registry | - |
| tech:event/registry-and-data-catalog-alignment/alignment-difference-listed | consumes | That a comparison found a difference between a registry entry and a data catalog entry, with the side it lies on | tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship | tech:subdomain/shared-semantic-model-registry | - |

### bss:tools/operations/data-classification

File: `ontologies/business-support/tools/operations/data-classification.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/data-classification.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| data-classification/propose-classification | command | yes | G1 proposed | `bss.undecided.classification-scheme-not-defined` draft; `bss.not-ready.data-to-classify-not-described` draft; `bss.undecided.data-classification-handover-message` draft |
| data-classification/approve-classification | command | yes | G1 proposed | `bss.declined.data-classification-not-accepted` draft |
| data-classification/read-classification | query | no | G1 proposed | `bss.not-ready.data-classification-not-approved` draft |

### bss:tools/operations/data-loss-recovery-support

File: `ontologies/business-support/tools/operations/data-loss-recovery-support.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/data-loss-recovery-support.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| data-loss-recovery-support/record-loss-establishment | command | yes | G1 part proposed | - |
| data-loss-recovery-support/hand-over-security-cause | command | no | - | - |
| data-loss-recovery-support/propose-actions-account | command | yes | - | `bss.undecided.data-loss-account-route` draft |
| data-loss-recovery-support/read-loss-record | query | yes | G1 part proposed | `bss.not-found.no-data-loss-recorded` draft |

### bss:tools/operations/data-protection-impact-checks

File: `ontologies/business-support/tools/operations/data-protection-impact-checks.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/data-protection-impact-checks.md`. Mode ai-led-human-approved, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| data-protection-impact-checks/propose-privacy-check-result | command | yes | G2 proposed | `bss.undecided.privacy-jurisdictions-in-scope` draft |
| data-protection-impact-checks/approve-privacy-check-result | command | yes | G2 proposed | `bss.declined.privacy-check-result-not-accepted` draft; `bss.undecided.no-compliant-path-found` draft; `bss.undecided.privacy-check-handover-message` draft |
| data-protection-impact-checks/read-privacy-check-result | query | yes | G2 proposed | `bss.not-ready.privacy-check-result-not-approved` draft; `bss.undecided.privacy-check-required` draft; `bss.undecided.privacy-check-handover-message` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/data-protection-impact-checks/privacy-check-result-approved | emits | That a privacy impact check on a recruiting partner has been approved: the partner (for a sole trader, the firm's trading name only), the result (passed or not passed) and the date | bss:catalog/contract/data-protection-impact-checks | bss:subdomain/recruiting-partner-sourcing | - |

### bss:tools/operations/data-quality-management

File: `ontologies/business-support/tools/operations/data-quality-management.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/data-quality-management.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| data-quality-management/propose-quality-expectation | command | yes | G1 proposed | - |
| data-quality-management/approve-quality-expectation | command | no | G1 proposed; G2 proposed | `bss.declined.quality-expectation-not-accepted` draft |
| data-quality-management/check-data-quality | query | yes | G2 proposed | `bss.not-ready.quality-expectation-not-approved` draft |
| data-quality-management/propose-quality-assessment | command | yes | G1 proposed | `bss.undecided.data-quality-problem-route` draft |
| data-quality-management/approve-quality-assessment | command | yes | G1 proposed | `bss.undecided.data-quality-problem-route` draft |
| data-quality-management/record-quality-follow-up | command | yes | G1 proposed | `bss.undecided.data-quality-notice-recipients` draft |

### bss:tools/operations/identity-lifecycle-management

File: `ontologies/business-support/tools/operations/identity-lifecycle-management.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/identity-lifecycle-management.md`. Mode deterministic, provider in-house, realization buy (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| identity-lifecycle-management/issue-identity | command | yes | G5 proposed | - |
| identity-lifecycle-management/withdraw-identity | command | yes | G5 proposed | `bss.not-found.no-identity-held-for-person` draft; `bss.undecided.retired-identity-record` draft |
| identity-lifecycle-management/record-agent-identity-suspension | command | no | - | `bss.not-found.no-identity-held-for-person` draft |
| identity-lifecycle-management/check-identity | query | yes | G7 proposed | `bss.not-found.no-identity-held-for-person` draft |

### bss:tools/operations/legal-hold-handling

File: `ontologies/business-support/tools/operations/legal-hold-handling.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/legal-hold-handling.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| legal-hold-handling/check-legal-hold | query | yes | G7 proposed | `bss.undecided.legal-hold-holder-confirmation` draft |
| legal-hold-handling/propose-hold-scope | command | yes | - | `bss.not-found.record-holder-not-identified` draft |
| legal-hold-handling/approve-hold-scope | command | yes | G8 proposed | `bss.declined.legal-hold-scope-not-accepted` draft; `bss.undecided.legal-hold-holder-confirmation` draft |
| legal-hold-handling/propose-hold-release | command | no | - | `bss.not-found.no-legal-hold-recorded` draft |
| legal-hold-handling/approve-hold-release | command | yes | G8 proposed | `bss.not-found.no-legal-hold-recorded` draft; `bss.declined.legal-hold-release-not-accepted` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named | consumes | Which records must be preserved under a legal hold on finance records that the Records manager places; never the hold notice and never who is implicated | mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve | mgmt:subdomain/compliance | - |
| bss:event/legal-hold-requests/legal-hold-request-made | consumes | The Legal domain's approved legal hold request | bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests | bss:subdomain/regulatory-compliance-advisory | - |
| bss:event/legal-hold-requests/hold-lifting-requested | consumes | The Legal domain's approved request to lift a hold it requested | bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests | bss:subdomain/regulatory-compliance-advisory | - |

### bss:tools/operations/out-of-hours-security-response

File: `ontologies/business-support/tools/operations/out-of-hours-security-response.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/out-of-hours-security-response.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| out-of-hours-security-response/check-out-of-hours-triage | query | yes | - | `bss.undecided.security-incident-classification` draft; `bss.undecided.out-of-hours-reachability` draft; `bss.not-found.no-security-alert-recorded` draft |
| out-of-hours-security-response/notify-out-of-hours-responder | event | yes | - | `bss.undecided.out-of-hours-reachability` draft |
| out-of-hours-security-response/record-out-of-hours-response-start | command | yes | G2 part proposed | `bss.not-permitted.out-of-hours-response-started-only-by-a-person` draft; `bss.undecided.out-of-hours-corporate-systems-route` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/out-of-hours-security-response/product-team-reached | emits | Coordination of a security incident affecting the product, started outside working hours | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | pt:subdomain/sre | - |

### bss:tools/operations/personal-data-inventory

File: `ontologies/business-support/tools/operations/personal-data-inventory.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/personal-data-inventory.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| personal-data-inventory/record-inventory-entry | command | yes | G4 proposed; G5 proposed | `bss.undecided.personal-data-declaration-route` draft; `bss.undecided.jurisdictions-involved-not-listed` draft |
| personal-data-inventory/check-personal-data-involved | query | no | G4 proposed | `bss.not-found.no-personal-data-inventory-entry` draft; `bss.undecided.jurisdictions-involved-not-listed` draft |
| personal-data-inventory/list-entries-for-review | query | yes | - | `bss.undecided.personal-data-inventory-found-wrong-at-review` draft |

### bss:tools/operations/policy-non-conformance-handling

File: `ontologies/business-support/tools/operations/policy-non-conformance-handling.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/policy-non-conformance-handling.md`. Mode ai-assisted, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| policy-non-conformance-handling/record-shortfall | command | yes | P2 proposed | `bss.not-ready.policy-shortfall-not-described` draft; `bss.undecided.policy-non-conformance-handover-message` draft; `bss.undecided.non-conformance-standards-referral` draft |
| policy-non-conformance-handling/propose-path | command | yes | P2 proposed; P3 part proposed | `bss.undecided.security-risk-rating-scale` draft; `mgmt.undecided.risk-appetite-not-set` draft; `bss.undecided.privacy-requirement-exception` draft |
| policy-non-conformance-handling/record-agreed-path | command | yes | P2 proposed; P3 part proposed | `mgmt.undecided.risk-appetite-not-set` draft; `bss.undecided.policy-non-conformance-handover-message` draft |
| policy-non-conformance-handling/record-policy-met | command | yes | - | `bss.not-found.no-policy-non-conformance-recorded` draft |
| policy-non-conformance-handling/record-risk-acceptance | command | yes | P3 part proposed | `mgmt.undecided.risk-appetite-not-set` draft |
| policy-non-conformance-handling/hand-over-unfollowed-path | command | yes | - | `bss.not-found.no-policy-non-conformance-recorded` draft; `bss.undecided.policy-non-conformance-handover-message` draft |
| policy-non-conformance-handling/read-non-conformance | query | yes | - | `bss.not-found.no-policy-non-conformance-recorded` draft; `bss.undecided.policy-non-conformance-handover-message` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/policy-non-conformance-handling/open-risk-reported | emits | The risk a team's shortfall against a security or privacy policy leaves open, as rated in an approved assessment | bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk | mgmt:subdomain/enterprise-risk | - |

### bss:tools/operations/post-incident-review

File: `ontologies/business-support/tools/operations/post-incident-review.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/post-incident-review.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| post-incident-review/propose-post-incident-findings | command | yes | G1 part proposed | `bss.undecided.declared-emergency-corporate-review` draft |
| post-incident-review/approve-post-incident-findings | command | yes | G1 part proposed; G5 proposed | `bss.declined.post-incident-findings-not-approved` draft |
| post-incident-review/hand-over-post-incident-lessons | command | yes | G5 proposed | `bss.not-ready.post-incident-findings-not-approved` draft; `bss.undecided.post-incident-lessons-to-enterprise-risk-route` draft |
| post-incident-review/read-post-incident-review | query | yes | P4 proposed; G1 part proposed; G5 proposed | `bss.not-found.no-post-incident-review-recorded` draft; `bss.not-ready.post-incident-findings-not-approved` draft |

### bss:tools/operations/privacy-request-handling

File: `ontologies/business-support/tools/operations/privacy-request-handling.yaml`. Contract: `ontologies/business-support/knowledge-catalog/contracts/privacy-request-handling.md`. Mode ai-led-human-approved, provider in-house, realization buy_and_extend (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| privacy-request-handling/propose-inquiry-facts | command | yes | G6 proposed | `bss.undecided.jurisdictions-involved-not-listed` draft |
| privacy-request-handling/approve-inquiry-facts | command | yes | G2 part proposed | `bss.declined.privacy-release-not-accepted` draft; `bss.undecided.privacy-inquiry-facts-handover` draft |
| privacy-request-handling/propose-request-response | command | yes | G6 proposed | `bss.undecided.privacy-request-routing` draft; `bss.undecided.jurisdictions-involved-not-listed` draft |
| privacy-request-handling/approve-request-response | command | yes | G2 part proposed | `bss.declined.privacy-release-not-accepted` draft; `bss.undecided.privacy-request-action-route` draft |
| privacy-request-handling/read-request-record | query | yes | - | `bss.not-found.no-privacy-request-recorded` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named | emits | Which records must be preserved under the legal hold Compliance requested and the Records manager places; never the hold notice and never who is implicated | mgmt:catalog/contract/compliance-to-records-management-retention-records-to-preserve | ontologies/management/tools/operations/controller-fraud-outside-investigation.yaml | mgmt-risk-compliance |
| mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-security-operations | emits | That the referred incident is declared an emergency, coordinated from Enterprise risk | mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination | ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml | mgmt-risk-compliance |
| bss:event/security-incident-escalation/emergency-referral | consumes | That a security incident crosses teams or cannot wait for consensus, and what is known of it | mgmt:catalog/contract/enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination | ontologies/management/tools/operations/emergency-declaration-and-coordination.yaml | mgmt-risk-compliance |
| bss:event/policy-non-conformance-handling/open-risk-reported | consumes | The risk a team's shortfall against a security or privacy policy leaves open, as rated in an approved assessment | bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| bss:event/security-risk-assessment/security-risk-rated | consumes | That a security risk has been rated and its assessment approved | bss:catalog/contract/security-policy-risk-to-enterprise-risk-security-risk | ontologies/management/tools/operations/enterprise-risk-register.yaml | mgmt-risk-compliance |
| bss:event/legal-hold-requests/legal-hold-request-made | emits | The Legal domain's approved legal hold request | bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests | ontologies/business-support/tools/operations/legal-hold-requests.yaml | bss-legal |
| bss:event/legal-hold-requests/hold-lifting-requested | emits | The Legal domain's approved request to lift a hold it requested | bss:catalog/contract/regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests | ontologies/business-support/tools/operations/legal-hold-requests.yaml | bss-legal |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | consumes | Vendor security check result | bss:catalog/contract/vendor-security-requirements | ontologies/business-support/tools/operations/recruiting-partner-engagement-support.yaml | bss-people-enablement |
| bss:event/data-protection-impact-checks/privacy-check-result-approved | consumes | Privacy impact check result | bss:catalog/contract/data-protection-impact-checks | ontologies/business-support/tools/operations/recruiting-partner-engagement-support.yaml | bss-people-enablement |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | consumes | Check results for a partner who will handle personal data | bss:catalog/contract/vendor-security-requirements | ontologies/business-support/tools/operations/recruiting-partner-search.yaml | bss-people-enablement |
| bss:event/data-protection-impact-checks/privacy-check-result-approved | consumes | Check results for a partner who will handle personal data | bss:catalog/contract/data-protection-impact-checks | ontologies/business-support/tools/operations/recruiting-partner-search.yaml | bss-people-enablement |
| bss:event/vendor-security-requirements/vendor-security-requirements-published | consumes | That new or changed vendor security requirements have been approved and published | bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements | ontologies/business-support/tools/operations/vendor-security-requirements-guidance.yaml | bss-procurement-advisory |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | consumes | That a vendor assessment result has been signed off in Security policy & risk; read-only here, to be explained, never changed | bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements | ontologies/business-support/tools/operations/vendor-security-requirements-guidance.yaml | bss-procurement-advisory |
| tech:event/agent-tooling-fault-notification/security-relevant-finding-referred | emits | That a confirmed fault in recommended agent tooling has a security effect, what it is and which tooling and version it affects; no personal data | tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding | ontologies/technical/tools/operations/agent-tooling-fault-notification.yaml | tech-ai-agent-engineering |
| tech:event/contract-compatibility-checking/security-relevant-finding-referred | emits | That a confirmed fault in, or finding about, a released version of the contract compatibility check has a security effect (P-14), what it is and which version it affects; no personal data | tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding | ontologies/technical/tools/operations/contract-compatibility-checking.yaml | tech-delivery-practices-tooling |
| tech:event/generator-fault-notification/security-relevant-finding-referred | emits | That a confirmed fault in a released MCP generator has a security effect (P-14), what it is and which generator version it affects; an over-granting mapping among them; no personal data | tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault | ontologies/technical/tools/operations/generator-fault-notification.yaml | tech-ai-agent-engineering |
| tech:event/openapi-specification-generation/security-relevant-finding-referred | emits | That a confirmed fault in, or finding about, a released version of the OpenAPI generation tooling has a security effect (P-14), what it is and which version it affects; no personal data | tech:catalog/contract/api-documentation-contract-tooling-to-security-operations-incident-response-security-relevant-finding | ontologies/technical/tools/operations/openapi-specification-generation.yaml | tech-delivery-practices-tooling |
| bss:event/data-catalog-maintenance/data-asset-retired | consumes | That an asset the data catalog recorded has been retired; it triggers a comparison for the models registered for it | tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship | ontologies/technical/tools/operations/registry-and-data-catalog-alignment.yaml | tech-knowledge-engineering |
| tech:event/registry-and-data-catalog-alignment/alignment-difference-listed | emits | That a comparison found a difference between a registry entry and a data catalog entry, with the side it lies on | tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship | ontologies/technical/tools/operations/registry-and-data-catalog-alignment.yaml | tech-knowledge-engineering |
| bss:event/security-policy-and-standards/security-policy-published-to-technical-standards | consumes | That a security policy, or its revision, has been published | bss:catalog/contract/security-policy-risk-to-technical-standards-security-policies | ontologies/technical/tools/operations/security-policy-incorporation.yaml | tech-architecture-standards |
| bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding | consumes | The data rules | bss:catalog/contract/records-management-retention-to-customer-success-accounts-data-rules-for-customer-off-boarding | ontologies/product-team/tools/operations/customer-off-boarding.yaml | pt-customer-experience |
| pt:event/incident-response/suspected-security-incident-reported | emits | The report of a suspected security incident, and the product's incident facts | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | ontologies/product-team/tools/operations/incident-response.yaml | pt-product-development |
| bss:event/security-incident-response/joint-incident-handling | consumes | Coordination of a security incident affecting the product, with the containment and recovery decisions | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | ontologies/product-team/tools/operations/incident-response.yaml | pt-product-development |
| bss:event/out-of-hours-security-response/product-team-reached | consumes | Coordination of a security incident affecting the product, started outside working hours | bss:catalog/contract/security-operations-incident-response-to-sre-incident-handling | ontologies/product-team/tools/operations/incident-response.yaml | pt-product-development |
| pt:event/outside-service-contracting/vendor-check-requested | emits | The team's request for a vendor security check: which vendor, for what purchase or renewal, with the vendor's evidence | bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check | ontologies/product-team/tools/operations/outside-service-contracting.yaml | pt-finance |
| bss:event/vendor-security-requirements/vendor-assessment-result-approved | consumes | The signed-off result of a vendor security check (passed, not passed), as advice before the team's choice; never an approval of the purchase | bss:catalog/contract/security-policy-risk-to-purchasing-outside-services-vendor-check | ontologies/product-team/tools/operations/outside-service-contracting.yaml | pt-finance |
| bss:event/privacy-requirements-publication/privacy-requirements-published | consumes | That new or changed privacy requirements have been approved and published | bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements | ontologies/product-team/tools/operations/research-privacy-safeguards.yaml | pt-product-ontology |
| bss:event/security-policy-and-standards/security-policy-published | consumes | That a security policy, or its revision, has been published | bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies | ontologies/product-team/tools/operations/secure-coding.yaml | pt-product-development |
| bss:event/security-policy-and-standards/security-policy-retired | consumes | That a published security policy has been retired | bss:catalog/contract/security-policy-risk-to-product-engineering-security-policies | ontologies/product-team/tools/operations/secure-coding.yaml | pt-product-development |
