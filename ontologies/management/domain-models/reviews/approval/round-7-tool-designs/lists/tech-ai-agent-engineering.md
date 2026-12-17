# Round 7 review list: tech-ai-agent-engineering

20 tool designs of your own (95 operations); 16 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### tech:tools/operations/agent-action-trail-tooling

File: `ontologies/technical/tools/operations/agent-action-trail-tooling.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-action-trail-tooling.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-action-trail-tooling/propose-agent-action-trail-tooling | command | yes | - | `tech.undecided.agent-log-retention-rules-not-received` draft; `tech.undecided.agent-tooling-for-corporate-systems` draft |
| agent-action-trail-tooling/approve-agent-action-trail-tooling | command | yes | - | `tech.not-found.agent-action-trail-tooling-not-found` draft; `tech.undecided.trail-completeness-not-defined` draft; `tech.undecided.agent-action-trail-tooling-route-to-teams` draft |
| agent-action-trail-tooling/hand-over-trail-tooling-for-monitoring | command | yes | - | `tech.not-found.agent-action-trail-tooling-not-found` draft |
| agent-action-trail-tooling/withdraw-agent-action-trail-tooling-approval | command | no | - | `tech.not-found.agent-action-trail-tooling-not-found` draft |
| agent-action-trail-tooling/decline-agent-action-trail-tooling | command | no | - | `tech.not-found.agent-action-trail-tooling-not-found` draft |
| agent-action-trail-tooling/read-agent-action-trail-tooling | query | yes | - | `tech.not-found.agent-action-trail-tooling-not-found` draft |

### tech:tools/operations/agent-conducted-practitioner-interviews

File: `ontologies/technical/tools/operations/agent-conducted-practitioner-interviews.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-conducted-practitioner-interviews.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-conducted-practitioner-interviews/propose-agent-interview-method | command | yes | P2 proposed; G1 part proposed; G3 proposed | `tech.not-found.research-safeguards-not-found` draft; `tech.undecided.unattended-agent-session-not-decided` draft; `tech.undecided.consent-recording-not-defined` draft; `bss.undecided.privacy-jurisdictions-in-scope` draft |
| agent-conducted-practitioner-interviews/check-agent-interview-method-against-safeguards | query | no | P2 proposed; G1 part proposed | `tech.not-found.agent-interview-method-not-found` draft; `tech.not-found.research-safeguards-not-found` draft |
| agent-conducted-practitioner-interviews/publish-agent-interview-method | command | yes | P2 proposed; G1 part proposed; G3 proposed | `tech.not-found.agent-interview-method-not-found` draft; `tech.not-found.research-safeguards-not-found` draft |
| agent-conducted-practitioner-interviews/read-agent-interview-method | query | no | G1 part proposed | `tech.not-found.agent-interview-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/agent-conducted-practitioner-interviews/agent-interview-method-published | emits | The agent-conducted interview method | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | pt:subdomain/knowledge-acquisition-practitioner-research | - |
| tech:event/ai-assisted-interview-method/interview-method-set-for-agents | consumes | The AI-assisted interview method | tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents | tech:subdomain/practitioner-research-methods | - |
| tech:event/practitioner-observation-method/observation-method-approved-for-agents | consumes | The approved observation method | tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents | tech:subdomain/practitioner-research-methods | - |

### tech:tools/operations/agent-confirmation-and-halt-controls

File: `ontologies/technical/tools/operations/agent-confirmation-and-halt-controls.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-confirmation-and-halt-controls.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-confirmation-and-halt-controls/propose-agent-controls | command | yes | P2 proposed | `tech.undecided.autonomy-levels-not-defined` draft; `tech.undecided.automatic-halt-rules-not-written` draft |
| agent-confirmation-and-halt-controls/approve-agent-controls | command | yes | - | `tech.not-found.agent-controls-not-found` draft; `tech.undecided.agent-controls-route-to-teams` draft |
| agent-confirmation-and-halt-controls/decline-agent-controls | command | no | - | `tech.not-found.agent-controls-not-found` draft |
| agent-confirmation-and-halt-controls/read-agent-controls | query | yes | - | `tech.not-found.agent-controls-not-found` draft |

### tech:tools/operations/agent-evaluation-tooling

File: `ontologies/technical/tools/operations/agent-evaluation-tooling.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-evaluation-tooling.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-evaluation-tooling/propose-agent-evaluation-tooling | command | yes | - | `tech.undecided.evaluation-tooling-for-replacement-model` draft |
| agent-evaluation-tooling/approve-agent-evaluation-tooling | command | yes | - | `tech.not-found.agent-evaluation-tooling-not-found` draft; `tech.undecided.agent-evaluation-tooling-route-to-teams` draft |
| agent-evaluation-tooling/withdraw-agent-evaluation-tooling-approval | command | no | - | `tech.not-found.agent-evaluation-tooling-not-found` draft |
| agent-evaluation-tooling/decline-agent-evaluation-tooling | command | no | - | `tech.not-found.agent-evaluation-tooling-not-found` draft |
| agent-evaluation-tooling/read-agent-evaluation-tooling | query | yes | - | `tech.not-found.agent-evaluation-tooling-not-found` draft |

### tech:tools/operations/agent-framework-evaluation

File: `ontologies/technical/tools/operations/agent-framework-evaluation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-framework-evaluation.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-framework-evaluation/record-framework-trial-results | command | yes | G2 proposed | - |
| agent-framework-evaluation/record-framework-evaluation | command | yes | P3 proposed; G2 proposed | `tech.not-ready.framework-evaluation-not-judged` draft; `tech.undecided.framework-evaluation-criteria-not-defined` draft; `tech.undecided.unrecommended-candidate-reasons-publication` draft |
| agent-framework-evaluation/record-framework-recommendation | command | yes | P3 proposed | `tech.not-ready.framework-evaluation-not-judged` draft |
| agent-framework-evaluation/read-framework-evaluation | query | yes | P3 proposed; G2 proposed | `tech.not-found.framework-evaluation-not-found` draft; `tech.not-ready.framework-evaluation-not-judged` draft |

### tech:tools/operations/agent-led-domain-research

File: `ontologies/technical/tools/operations/agent-led-domain-research.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-led-domain-research.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-led-domain-research/propose-domain-research-method | command | yes | - | `tech.undecided.domain-research-method-trial-domain-not-defined` draft |
| agent-led-domain-research/approve-domain-research-method | command | yes | - | `tech.not-found.domain-research-method-not-found` draft |
| agent-led-domain-research/decline-domain-research-method | command | no | - | `tech.not-found.domain-research-method-not-found` draft |
| agent-led-domain-research/read-domain-research-method | query | no | - | `tech.not-found.domain-research-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/agent-led-domain-research/domain-research-method-approved | emits | That an approved version of the research method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | pt:subdomain/knowledge-acquisition-practitioner-research | - |

### tech:tools/operations/agent-requirements-drafting

File: `ontologies/technical/tools/operations/agent-requirements-drafting.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-requirements-drafting.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-requirements-drafting/record-agent-requirements-draft | command | yes | G1 proposed | `tech.undecided.policy-route-to-agent-requirements-drafting` draft |
| agent-requirements-drafting/approve-agent-requirements-draft | command | no | P3 proposed; G1 proposed | `tech.not-found.agent-requirements-draft-not-found` draft |
| agent-requirements-drafting/propose-agent-requirements | command | no | P3 proposed | `tech.not-ready.agent-requirements-draft-not-confirmed` draft; `tech.not-found.agent-requirements-draft-not-found` draft |
| agent-requirements-drafting/read-agent-requirements | query | no | G1 proposed | `tech.not-ready.agent-requirements-draft-not-confirmed` draft; `tech.not-found.agent-requirements-draft-not-found` draft |

### tech:tools/operations/agent-tooling-fault-notification

File: `ontologies/technical/tools/operations/agent-tooling-fault-notification.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-tooling-fault-notification.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-tooling-fault-notification/propose-agent-tooling-fault-notice | command | yes | G1 proposed | `tech.undecided.agent-incident-findings-route` draft; `tech.undecided.agent-tooling-notice-without-corrected-version` draft |
| agent-tooling-fault-notification/approve-agent-tooling-fault-notice | command | yes | P5 proposed; G1 proposed | `tech.not-found.agent-tooling-fault-notice-not-found` draft; `tech.undecided.agent-tooling-adopters-beyond-register` draft; `tech.undecided.agent-tooling-notice-without-corrected-version` draft; `tech.undecided.agent-tooling-fault-notice-route` draft |
| agent-tooling-fault-notification/decline-agent-tooling-fault-notice | command | no | - | `tech.not-found.agent-tooling-fault-notice-not-found` draft |
| agent-tooling-fault-notification/list-agent-tooling-adopters | query | yes | - | `tech.undecided.agent-tooling-adopters-beyond-register` draft; `tech.undecided.agent-tooling-fault-notice-route` draft |
| agent-tooling-fault-notification/read-agent-tooling-fault-notice | query | no | G1 proposed | `tech.not-ready.agent-tooling-fault-notice-not-approved` draft; `tech.not-found.agent-tooling-fault-notice-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/agent-tooling-fault-notification/security-relevant-finding-referred | emits | That a confirmed fault in recommended agent tooling has a security effect, what it is and which tooling and version it affects; no personal data | tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding | bss:subdomain/security-operations-incident-response | - |

### tech:tools/operations/agent-tooling-from-methods

File: `ontologies/technical/tools/operations/agent-tooling-from-methods.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/agent-tooling-from-methods.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-tooling-from-methods/record-method-selection | command | yes | - | - |
| agent-tooling-from-methods/propose-method-tooling | command | yes | - | - |
| agent-tooling-from-methods/approve-method-tooling | command | yes | - | `tech.not-found.method-tooling-not-found` draft; `tech.undecided.method-tooling-handover-not-agreed` draft |
| agent-tooling-from-methods/decline-method-tooling | command | no | - | `tech.not-found.method-tooling-not-found` draft |
| agent-tooling-from-methods/withdraw-method-tooling-approval | command | no | - | `tech.not-found.method-tooling-not-found` draft |
| agent-tooling-from-methods/read-method-tooling | query | yes | - | `tech.not-found.method-tooling-not-found` draft; `tech.undecided.method-revision-after-tooling` draft |

### tech:tools/operations/ambiguity-detection

File: `ontologies/technical/tools/operations/ambiguity-detection.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ambiguity-detection.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ambiguity-detection/propose-ambiguity-detection-method | command | yes | - | - |
| ambiguity-detection/approve-ambiguity-detection-method | command | yes | - | `tech.not-found.ambiguity-detection-method-not-found` draft |
| ambiguity-detection/decline-ambiguity-detection-method | command | no | - | `tech.not-found.ambiguity-detection-method-not-found` draft |
| ambiguity-detection/read-ambiguity-detection-method | query | no | - | `tech.not-found.ambiguity-detection-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ambiguity-detection/ambiguity-detection-method-approved | emits | That an approved version of the ambiguity-detection method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | pt:subdomain/knowledge-acquisition-practitioner-research | - |

### tech:tools/operations/customer-off-boarding-automation-tooling

File: `ontologies/technical/tools/operations/customer-off-boarding-automation-tooling.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/customer-off-boarding-automation-tooling.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| customer-off-boarding-automation-tooling/propose-off-boarding-tools | command | yes | - | `tech.not-ready.off-boarding-process-not-supplied` draft; `tech.undecided.off-boarding-steps-to-automate` draft |
| customer-off-boarding-automation-tooling/approve-off-boarding-tools | command | yes | - | `tech.not-ready.off-boarding-process-not-supplied` draft; `tech.undecided.off-boarding-tools-release-and-fault-route` draft |
| customer-off-boarding-automation-tooling/decline-off-boarding-tools | command | no | - | `tech.declined.off-boarding-tools-not-accepted` draft |
| customer-off-boarding-automation-tooling/withdraw-off-boarding-tools-approval | command | no | - | `tech.not-found.no-off-boarding-tools-available` draft |
| customer-off-boarding-automation-tooling/read-approved-off-boarding-tools | query | yes | - | `tech.not-ready.off-boarding-tools-not-approved` draft; `tech.not-found.no-off-boarding-tools-available` draft; `tech.undecided.technical-role-in-live-data-return` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/customer-off-boarding-automation-tooling/off-boarding-tools-approved | emits | That approved off-boarding tools are available, and which process they were built to | tech:catalog/contract/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding | pt:subdomain/customer-success-accounts | - |
| bss:event/off-boarding-process-development/off-boarding-process-for-automation | consumes | The customer off-boarding process the tools automate, as currently published | bss:catalog/contract/contract-support-to-automation-agent-tooling-customer-off-boarding-process | bss:subdomain/contract-support | - |

### tech:tools/operations/generator-fault-notification

File: `ontologies/technical/tools/operations/generator-fault-notification.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/generator-fault-notification.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| generator-fault-notification/propose-generator-fault-warning | command | yes | G1 part proposed | `tech.not-found.generator-version-not-found` draft; `tech.undecided.generator-fault-report-route` draft |
| generator-fault-notification/approve-generator-fault-warning | command | yes | P5 part proposed; G1 part proposed | `tech.not-found.generator-fault-warning-not-found` draft; `tech.undecided.generator-adopters-beyond-register` draft; `tech.undecided.generator-fault-warning-route` draft; `tech.undecided.catalog-refresh-step-withdrawal-not-defined` draft |
| generator-fault-notification/decline-generator-fault-warning | command | no | - | `tech.not-found.generator-fault-warning-not-found` draft |
| generator-fault-notification/list-generator-adopters | query | yes | - | `tech.undecided.generator-adopters-beyond-register` draft; `tech.undecided.generator-fault-warning-route` draft |
| generator-fault-notification/read-generator-fault-warning | query | no | G1 part proposed | `tech.not-ready.generator-fault-warning-not-approved` draft; `tech.not-found.generator-fault-warning-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/generator-fault-notification/security-relevant-finding-referred | emits | That a confirmed fault in a released MCP generator has a security effect (P-14), what it is and which generator version it affects; an over-granting mapping among them; no personal data | tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault | bss:subdomain/security-operations-incident-response | - |

### tech:tools/operations/generator-validation-for-other-languages

File: `ontologies/technical/tools/operations/generator-validation-for-other-languages.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/generator-validation-for-other-languages.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| generator-validation-for-other-languages/check-catalog-equivalence | query | yes | P3 proposed | `tech.not-found.other-language-generator-not-found` draft; `tech.undecided.generator-reference-inputs-not-agreed` draft |
| generator-validation-for-other-languages/propose-equivalence-test-suite | command | yes | G2 proposed | `tech.not-found.other-language-generator-not-found` draft; `tech.undecided.generator-equivalence-criterion-not-defined` draft |
| generator-validation-for-other-languages/approve-equivalence-test-suite | command | no | P5 proposed; G2 proposed | `tech.not-ready.equivalence-test-suite-not-approved` draft |
| generator-validation-for-other-languages/approve-difference-finding | command | yes | P6 proposed; G2 proposed | `tech.not-ready.unexplained-difference-not-approved` draft; `tech.undecided.generator-equivalence-criterion-not-defined` draft |
| generator-validation-for-other-languages/record-equivalence-finding | command | yes | P5 proposed; P6 proposed; G2 proposed | `tech.not-found.other-language-generator-not-found` draft; `tech.not-ready.equivalence-test-suite-not-approved` draft; `tech.not-ready.unexplained-difference-not-approved` draft; `tech.undecided.generator-equivalence-criterion-not-defined` draft; `tech.undecided.equivalence-finding-handover-not-agreed` draft |
| generator-validation-for-other-languages/read-equivalence-finding | query | yes | - | `tech.not-found.other-language-generator-not-found` draft |

### tech:tools/operations/mcp-specification-tracking

File: `ontologies/technical/tools/operations/mcp-specification-tracking.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/mcp-specification-tracking.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mcp-specification-tracking/check-mcp-specification | query | yes | G3 proposed; G6 proposed | `tech.provider-unavailable.mcp-specification-not-readable` draft; `tech.undecided.mcp-watch-limits-not-set` draft |
| mcp-specification-tracking/propose-generator-update | command | yes | G3 proposed; G6 proposed | `tech.undecided.mcp-watch-limits-not-set` draft; `tech.undecided.mcp-change-handover-not-agreed` draft; `tech.provider-unavailable.mcp-specification-not-readable` draft |
| mcp-specification-tracking/approve-generator-update | command | yes | - | `tech.not-found.mcp-specification-change-not-found` draft |
| mcp-specification-tracking/decline-generator-update | command | yes | - | `tech.not-found.mcp-specification-change-not-found` draft; `tech.declined.generator-update-declined` draft |
| mcp-specification-tracking/list-specification-changes | query | no | - | `tech.not-found.mcp-specification-change-not-found` draft |

### tech:tools/operations/mcp-tool-catalog-generation

File: `ontologies/technical/tools/operations/mcp-tool-catalog-generation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/mcp-tool-catalog-generation.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mcp-tool-catalog-generation/propose-generator-version | command | no | - | - |
| mcp-tool-catalog-generation/approve-generator-release | command | no | - | `tech.not-found.generator-version-not-found` draft |
| mcp-tool-catalog-generation/check-generator-permission-mapping | query | yes | - | `tech.not-found.generator-version-not-found` draft |
| mcp-tool-catalog-generation/withdraw-generator-approval | command | no | - | `tech.not-found.generator-version-not-found` draft |
| mcp-tool-catalog-generation/decline-generator-release | command | no | - | `tech.not-found.generator-version-not-found` draft |
| mcp-tool-catalog-generation/read-released-generator | query | no | - | `tech.not-found.generator-version-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/mcp-tool-catalog-generation/generator-version-released | emits | That a generator version has been released and Product Teams may run it | tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators | pt:subdomain/contracts-mcp-tool-catalog | - |
| tech:event/openapi-specification-generation/openapi-generation-tooling-released | consumes | That a release of the OpenAPI generation tooling is available, with what the OpenAPI document holds | tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml | tech:subdomain/api-documentation-contract-tooling | - |
| tech:event/permissions-file-tooling/permissions-file-tooling-released | consumes | That a release of the permissions file tooling is available, with what it checks and the file format it expects | tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml | tech:subdomain/api-documentation-contract-tooling | - |

### tech:tools/operations/model-integration

File: `ontologies/technical/tools/operations/model-integration.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/model-integration.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| model-integration/request-provider-sandbox-access | command | no | P2 part proposed | - |
| model-integration/propose-model-integration | command | yes | P2 part proposed | `tech.undecided.data-classes-for-model-provider-not-stated` draft; `tech.undecided.model-need-from-product-team-no-link` draft; `tech.provider-unavailable.model-provider-api-not-reachable` draft |
| model-integration/approve-model-integration | command | yes | - | `tech.not-found.model-integration-draft-not-found` draft |
| model-integration/withdraw-model-integration-approval | command | no | - | `tech.not-found.model-integration-draft-not-found` draft |
| model-integration/decline-model-integration | command | no | - | `tech.not-found.model-integration-draft-not-found` draft |
| model-integration/read-model-integration | query | yes | - | `tech.not-found.model-integration-draft-not-found` draft |

### tech:tools/operations/model-provider-watch

File: `ontologies/technical/tools/operations/model-provider-watch.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/model-provider-watch.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| model-provider-watch/record-provider-announcement | command | yes | G2 proposed | `tech.provider-unavailable.model-provider-announcements-not-readable` draft; `tech.undecided.model-watch-limits-not-set` draft |
| model-provider-watch/list-teams-known-to-depend-on-model | query | yes | - | `tech.not-found.no-provider-announcement` draft; `tech.not-found.no-team-known-to-depend-on-model` draft |
| model-provider-watch/issue-model-change-notice | command | yes | G2 proposed | `tech.not-found.no-provider-announcement` draft; `tech.not-found.no-team-known-to-depend-on-model` draft; `tech.undecided.model-watch-limits-not-set` draft; `tech.undecided.model-notice-handover-not-agreed` draft; `tech.undecided.model-notice-timing-and-guidance` draft |
| model-provider-watch/list-model-change-notices | query | yes | G2 proposed | `tech.not-found.no-provider-announcement` draft; `tech.undecided.model-notice-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/model-provider-watch/model-change-notice | emits | Which model is affected and what the provider announced | tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice | pt:subdomain/product-engineering | - |

### tech:tools/operations/pipeline-automation

File: `ontologies/technical/tools/operations/pipeline-automation.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/pipeline-automation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| pipeline-automation/propose-pipeline-automation | command | yes | - | - |
| pipeline-automation/approve-pipeline-automation | command | no | - | `tech.not-found.pipeline-automation-not-found` draft |
| pipeline-automation/decline-pipeline-automation | command | no | - | `tech.not-found.pipeline-automation-not-found` draft |
| pipeline-automation/hand-over-pipeline-automation | command | yes | - | `tech.not-found.pipeline-automation-not-found` draft |
| pipeline-automation/read-pipeline-automation | query | no | - | `tech.not-found.pipeline-automation-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/pipeline-automation/pipeline-automation-released | emits | An approved release of the automation | tech:catalog/contract/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation | tech:subdomain/ci-cd-practices-pipeline-tooling | - |

### tech:tools/operations/rule-proposal-for-stewards

File: `ontologies/technical/tools/operations/rule-proposal-for-stewards.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/rule-proposal-for-stewards.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| rule-proposal-for-stewards/propose-rule-proposal-method | command | yes | - | - |
| rule-proposal-for-stewards/approve-rule-proposal-method | command | yes | - | `tech.not-found.rule-proposal-method-not-found` draft |
| rule-proposal-for-stewards/decline-rule-proposal-method | command | no | - | `tech.not-found.rule-proposal-method-not-found` draft |
| rule-proposal-for-stewards/read-rule-proposal-method | query | no | - | `tech.not-found.rule-proposal-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/rule-proposal-for-stewards/rule-proposal-method-approved | emits | That an approved version of the rule-proposal method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | pt:subdomain/knowledge-acquisition-practitioner-research | - |

### tech:tools/operations/tool-catalog-refresh-in-pipelines

File: `ontologies/technical/tools/operations/tool-catalog-refresh-in-pipelines.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/tool-catalog-refresh-in-pipelines.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| tool-catalog-refresh-in-pipelines/record-refresh-step | command | yes | G1 part proposed | `tech.not-found.generator-version-not-found` draft; `tech.undecided.catalog-refresh-packaging-line-not-drawn` draft; `tech.undecided.catalog-refresh-api-version-not-defined` draft |
| tool-catalog-refresh-in-pipelines/publish-refresh-step | command | yes | P4 proposed | `tech.not-found.catalog-refresh-step-not-found` draft; `tech.undecided.catalog-refresh-packaging-line-not-drawn` draft; `tech.undecided.catalog-refresh-step-route-to-teams` draft |
| tool-catalog-refresh-in-pipelines/list-refresh-steps | query | no | G1 part proposed | `tech.not-found.catalog-refresh-step-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/tool-catalog-refresh-in-pipelines/catalog-refresh-step-released | emits | That a catalog refresh step is available, with the released generator version it runs | tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh | tech:subdomain/ci-cd-practices-pipeline-tooling | - |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| bss:event/off-boarding-process-development/off-boarding-process-for-automation | emits | The customer off-boarding process the tools automate, as currently published | bss:catalog/contract/contract-support-to-automation-agent-tooling-customer-off-boarding-process | ontologies/business-support/tools/operations/off-boarding-process-development.yaml | bss-legal |
| tech:event/agent-tooling-fault-notification/security-relevant-finding-referred | consumes | That a confirmed fault in recommended agent tooling has a security effect, what it is and which tooling and version it affects; no personal data | tech:catalog/contract/automation-agent-tooling-to-security-operations-incident-response-security-relevant-finding | ontologies/business-support/tools/operations/vulnerability-tracking.yaml | bss-data-management-security |
| tech:event/generator-fault-notification/security-relevant-finding-referred | consumes | That a confirmed fault in a released MCP generator has a security effect (P-14), what it is and which generator version it affects; an over-granting mapping among them; no personal data | tech:catalog/contract/mcp-tool-generation-to-security-operations-incident-response-security-relevant-generator-fault | ontologies/business-support/tools/operations/vulnerability-tracking.yaml | bss-data-management-security |
| tech:event/ai-assisted-interview-method/interview-method-set-for-agents | emits | The AI-assisted interview method | tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents | ontologies/technical/tools/operations/ai-assisted-interview-method.yaml | tech-knowledge-engineering |
| tech:event/tool-catalog-refresh-in-pipelines/catalog-refresh-step-released | consumes | That a catalog refresh step is available, with the released generator version it runs | tech:catalog/contract/mcp-tool-generation-to-ci-cd-practices-pipeline-tooling-tool-catalog-refresh | ontologies/technical/tools/operations/mcp-catalog-refresh.yaml | tech-delivery-practices-tooling |
| tech:event/pipeline-automation/pipeline-automation-released | consumes | An approved release of the automation | tech:catalog/contract/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation | ontologies/technical/tools/operations/ontology-check-integration.yaml | tech-delivery-practices-tooling |
| tech:event/openapi-specification-generation/openapi-generation-tooling-released | emits | That a release of the OpenAPI generation tooling is available, with what the OpenAPI document holds | tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml | ontologies/technical/tools/operations/openapi-specification-generation.yaml | tech-delivery-practices-tooling |
| tech:event/permissions-file-tooling/permissions-file-tooling-released | emits | That a release of the permissions file tooling is available, with what it checks and the file format it expects | tech:catalog/contract/api-documentation-contract-tooling-to-mcp-tool-generation-openapi-yaml-permissions-yaml | ontologies/technical/tools/operations/permissions-file-tooling.yaml | tech-delivery-practices-tooling |
| tech:event/practitioner-observation-method/observation-method-approved-for-agents | emits | The approved observation method | tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents | ontologies/technical/tools/operations/practitioner-observation-method.yaml | tech-knowledge-engineering |
| tech:event/customer-off-boarding-automation-tooling/off-boarding-tools-approved | consumes | That approved off-boarding tools are available, and which process they were built to | tech:catalog/contract/automation-agent-tooling-to-customer-success-accounts-tools-that-automate-customer-off-boarding | ontologies/product-team/tools/operations/customer-off-boarding.yaml | pt-customer-experience |
| tech:event/ambiguity-detection/ambiguity-detection-method-approved | consumes | That an approved version of the ambiguity-detection method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | ontologies/product-team/tools/operations/evidence-handoff.yaml | pt-product-ontology |
| tech:event/model-provider-watch/model-change-notice | consumes | Which model is affected and what the provider announced | tech:catalog/contract/automation-agent-tooling-to-product-engineering-model-change-notice | ontologies/product-team/tools/operations/live-product-maintenance.yaml | pt-product-development |
| tech:event/mcp-tool-catalog-generation/generator-version-released | consumes | That a generator version has been released and Product Teams may run it | tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators | ontologies/product-team/tools/operations/mcp-catalog-generation.yaml | pt-product-ontology |
| tech:event/agent-conducted-practitioner-interviews/agent-interview-method-published | consumes | The agent-conducted interview method | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | ontologies/product-team/tools/operations/practitioner-interviews-and-observation.yaml | pt-product-ontology |
| tech:event/agent-led-domain-research/domain-research-method-approved | consumes | That an approved version of the research method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | ontologies/product-team/tools/operations/rag-source-curation.yaml | pt-product-ontology |
| tech:event/rule-proposal-for-stewards/rule-proposal-method-approved | consumes | That an approved version of the rule-proposal method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | ontologies/product-team/tools/operations/rule-classification-and-state-modeling.yaml | pt-product-ontology |
