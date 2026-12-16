# Round 7 review list: pt-product-ontology-a

16 tool designs of your own (74 operations); 33 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/actor-role-and-journey-modeling

File: `ontologies/product-team/tools/operations/actor-role-and-journey-modeling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/actor-role-and-journey-modeling.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| actor-role-and-journey-modeling/propose-description | command | yes | - | - |
| actor-role-and-journey-modeling/approve-description | command | yes | P2 part proposed | `pt.not-found.actor-role-journey-description-not-found` draft |
| actor-role-and-journey-modeling/decline-description | command | no | - | - |
| actor-role-and-journey-modeling/read-description | query | no | - | `pt.not-found.actor-role-journey-description-not-found` draft |

### pt:tools/operations/agent-tool-exposure

File: `ontologies/product-team/tools/operations/agent-tool-exposure.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/agent-tool-exposure.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| agent-tool-exposure/list-candidate-tools | query | yes | - | - |
| agent-tool-exposure/record-exposure-decision | command | yes | - | - |
| agent-tool-exposure/decline-exposure-request | command | no | - | - |
| agent-tool-exposure/request-standards-exception | command | yes | - | - |
| agent-tool-exposure/read-exposure-decision | query | yes | - | `pt.not-found.exposure-decision-not-found` draft |

### pt:tools/operations/api-documentation

File: `ontologies/product-team/tools/operations/api-documentation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/api-documentation.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| api-documentation/publish-api-documentation | command | yes | - | `pt.provider-unavailable.api-documentation-tooling-unavailable` draft |
| api-documentation/check-api-documentation | query | no | - | `pt.not-found.api-operation-not-found` draft |
| api-documentation/record-explanatory-text | command | yes | G4 proposed | - |

### pt:tools/operations/approved-knowledge-publishing

File: `ontologies/product-team/tools/operations/approved-knowledge-publishing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/approved-knowledge-publishing.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| approved-knowledge-publishing/publish-approved-catalog | command | no | G4 proposed | - |
| approved-knowledge-publishing/read-published-language | query | yes | - | - |
| approved-knowledge-publishing/check-published-language | query | no | G4 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/approved-knowledge-publishing/published-language-for-grounded-answers | emits | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers | pt:subdomain/customer-support | - |
| pt:event/approved-knowledge-publishing/published-language-for-accurate-positioning | emits | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning | pt:subdomain/marketing | - |
| pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge | emits | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge | pt:subdomain/customer-onboarding-education | - |

### pt:tools/operations/bounded-context-mapping

File: `ontologies/product-team/tools/operations/bounded-context-mapping.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/bounded-context-mapping.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| bounded-context-mapping/propose-context-map-draft | command | no | - | - |
| bounded-context-mapping/check-context-map | query | yes | G3 proposed | `pt.not-found.context-map-not-found` draft; `pt.not-ready.design-rule-departure-reason-not-recorded` draft |
| bounded-context-mapping/record-context-map-agreed | command | yes | P3 proposed | `pt.not-found.context-map-not-found` draft; `pt.not-ready.design-rule-departure-reason-not-recorded` draft |
| bounded-context-mapping/read-context-map | query | no | - | `pt.not-found.context-map-not-found` draft |

### pt:tools/operations/bundle-indexing-and-competency-testing

File: `ontologies/product-team/tools/operations/bundle-indexing-and-competency-testing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/bundle-indexing-and-competency-testing.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| bundle-indexing-and-competency-testing/publish-indexes | command | no | P1 part proposed | `pt.undecided.scheduled-check-period-not-set` draft |
| bundle-indexing-and-competency-testing/check-bundle | query | yes | P1 part proposed | `pt.not-found.bundle-check-result-not-found` draft; `pt.undecided.scheduled-check-period-not-set` draft |
| bundle-indexing-and-competency-testing/propose-competency-question | command | yes | P1 part proposed; G4 proposed | `pt.undecided.customer-details-in-competency-questions` draft |
| bundle-indexing-and-competency-testing/approve-competency-question | command | yes | P1 part proposed; G4 proposed | `pt.not-found.competency-question-not-found` draft |
| bundle-indexing-and-competency-testing/decline-competency-question | command | no | P1 part proposed; G4 proposed | `pt.declined.competency-question-not-accepted` draft |
| bundle-indexing-and-competency-testing/record-competency-test-result | command | yes | P3 proposed | `pt.not-found.competency-question-not-found` draft; `pt.not-ready.competency-question-not-approved` draft |
| bundle-indexing-and-competency-testing/hand-over-quality-results | command | no | - | `pt.not-found.competency-question-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ontology-coverage-measurement/coverage-tooling-offered | consumes | That a validated version of the coverage tooling is offered | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | tech:subdomain/ontology-quality-validation-tooling | - |
| tech:event/ontology-freshness-measurement/freshness-tooling-offered | consumes | That a validated version of the freshness tooling is offered | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | tech:subdomain/ontology-quality-validation-tooling | - |

### pt:tools/operations/capability-and-specification-writing

File: `ontologies/product-team/tools/operations/capability-and-specification-writing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/capability-and-specification-writing.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| capability-and-specification-writing/propose-capability-record | command | yes | P1 part proposed; G6 proposed | - |
| capability-and-specification-writing/propose-specification | command | yes | G6 proposed | `pt.not-found.capability-record-not-found` draft |
| capability-and-specification-writing/approve-acceptance-criteria | command | yes | G6 proposed | - |
| capability-and-specification-writing/decline-acceptance-criteria | command | no | G6 proposed | - |
| capability-and-specification-writing/read-capability-record | query | no | - | `pt.not-found.capability-record-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/gherkin-acceptance-criteria-method/gherkin-practice-approved | consumes | The Gherkin acceptance criteria practice and templates | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | tech:subdomain/specification-contract-methods | - |
| tech:event/story-to-capability-decomposition-method/method-revision-offered | consumes | That an approved revision of the method and templates for turning user stories into capabilities is available | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | tech:subdomain/specification-contract-methods | - |

### pt:tools/operations/catalog-change-control

File: `ontologies/product-team/tools/operations/catalog-change-control.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/catalog-change-control.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| catalog-change-control/propose-catalog-update | command | no | - | - |
| catalog-change-control/check-ontology | query | no | - | `pt.not-found.catalog-update-not-found` draft |
| catalog-change-control/approve-catalog-update | command | no | - | - |
| catalog-change-control/decline-catalog-update | command | no | - | - |
| catalog-change-control/check-catalog-readiness | query | yes | - | - |
| catalog-change-control/issue-pre-release-report | command | no | - | `pt.not-found.release-plan-not-found` draft |
| catalog-change-control/record-rollback | command | no | - | `pt.not-found.release-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ontology-consistency-checking/consistency-checks-available | consumes | A release of the consistency checks | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | tech:subdomain/ontology-quality-validation-tooling | - |

### pt:tools/operations/catalog-error-correction

File: `ontologies/product-team/tools/operations/catalog-error-correction.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/catalog-error-correction.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| catalog-error-correction/propose-entry-correction | command | yes | P2 part proposed | - |
| catalog-error-correction/approve-entry-correction | command | no | P2 part proposed | `pt.not-found.entry-correction-not-found` draft |
| catalog-error-correction/decline-entry-correction | command | no | - | `pt.not-found.entry-correction-not-found` draft |
| catalog-error-correction/issue-correction-notice | command | yes | - | - |
| catalog-error-correction/read-correction-notice | query | no | - | `pt.not-found.entry-correction-not-found` draft |
| catalog-error-correction/hand-over-scope-change | command | no | - | `pt.not-found.entry-correction-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ontology-rule-correction-method/method-version-approved | consumes | That the method was revised or withdrawn | tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method | tech:subdomain/ontology-engineering-methods | - |

### pt:tools/operations/catalog-version-history

File: `ontologies/product-team/tools/operations/catalog-version-history.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/catalog-version-history.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| catalog-version-history/record-approved-version | command | no | - | - |
| catalog-version-history/record-source-withdrawal-note | command | no | - | `pt.not-found.evidence-package-not-found` draft |
| catalog-version-history/read-version-in-force | query | yes | - | `pt.not-found.catalog-version-not-found` draft |
| catalog-version-history/record-generated-version-tie | command | yes | - | - |
| catalog-version-history/check-history-completeness | query | yes | - | - |
| catalog-version-history/record-legal-hold | command | yes | - | `pt.not-found.catalog-version-not-found` draft |
| catalog-version-history/dispose-catalog-history | command | yes | P3 part proposed | `pt.undecided.catalog-history-retention-period` draft; `pt.not-found.catalog-version-not-found` draft |

### pt:tools/operations/change-impact-tracing

File: `ontologies/product-team/tools/operations/change-impact-tracing.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/change-impact-tracing.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| change-impact-tracing/record-impact-report | command | yes | - | `pt.provider-unavailable.trace-source-not-readable` draft |
| change-impact-tracing/publish-impact-report | command | yes | - | `pt.not-found.impact-report-not-found` draft |
| change-impact-tracing/read-impact-report | query | yes | - | `pt.not-found.impact-report-not-found` draft; `pt.undecided.missed-link-follow-up` draft |

### pt:tools/operations/contract-definition

File: `ontologies/product-team/tools/operations/contract-definition.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/contract-definition.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| contract-definition/propose-contract | command | yes | P3 proposed; G5 proposed | `pt.undecided.cross-domain-link-not-in-context-map` draft |
| contract-definition/approve-contract | command | yes | P3 proposed | `pt.undecided.incompatible-contract-change` draft |
| contract-definition/decline-contract | command | no | - | - |
| contract-definition/read-contract | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/contract-definition/contract-approved | emits | The approved contract, and that a contract has changed | pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog | pt:subdomain/product-engineering | - |
| tech:event/capability-and-cross-domain-contract-method/contract-method-approved | consumes | The contract method and templates | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | tech:subdomain/specification-contract-methods | - |

### pt:tools/operations/domain-agent-scoping

File: `ontologies/product-team/tools/operations/domain-agent-scoping.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/domain-agent-scoping.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| domain-agent-scoping/propose-agent-contract | command | yes | - | - |
| domain-agent-scoping/approve-agent-contract | command | no | - | `pt.not-found.domain-agent-contract-not-found` draft |
| domain-agent-scoping/decline-agent-contract | command | no | - | - |
| domain-agent-scoping/read-agent-contract | query | no | - | `pt.not-found.domain-agent-contract-not-found` draft |

### pt:tools/operations/evidence-handoff

File: `ontologies/product-team/tools/operations/evidence-handoff.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/evidence-handoff.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| evidence-handoff/record-evidence-package | command | no | G2 part proposed | - |
| evidence-handoff/hand-over-evidence-package | command | yes | G5 proposed | `pt.not-found.evidence-package-not-found` draft |
| evidence-handoff/read-evidence-package | query | no | - | `pt.not-found.evidence-package-not-found` draft; `pt.undecided.catalog-entries-on-withdrawn-source` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ambiguity-detection/ambiguity-detection-method-approved | consumes | That an approved version of the ambiguity-detection method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | tech:subdomain/domain-agent-methods | - |

### pt:tools/operations/existing-knowledge-inventory

File: `ontologies/product-team/tools/operations/existing-knowledge-inventory.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/existing-knowledge-inventory.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| existing-knowledge-inventory/propose-inventory | command | yes | G6 proposed; G10 proposed | `pt.provider-unavailable.existing-artifact-not-readable` draft; `pt.undecided.existing-artifacts-source-link` draft; `pt.not-ready.draft-proposal-masking-not-stated` draft |
| existing-knowledge-inventory/record-artifact-judgement | command | no | - | `pt.not-found.inventory-not-found` draft |
| existing-knowledge-inventory/approve-inventory | command | no | G6 proposed | - |
| existing-knowledge-inventory/decline-inventory | command | no | G6 proposed | `pt.declined.inventory-not-accepted` draft |
| existing-knowledge-inventory/read-inventory | query | no | - | `pt.not-found.inventory-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/reverse-engineer-existing-product/method-version-approved | consumes | The approved method and tooling | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | tech:subdomain/ontology-engineering-methods | - |

### pt:tools/operations/glossary-drafting

File: `ontologies/product-team/tools/operations/glossary-drafting.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/glossary-drafting.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| glossary-drafting/propose-term-entry | command | yes | - | `pt.undecided.product-languages-not-defined` draft; `pt.undecided.help-content-terms-handover-not-agreed` draft |
| glossary-drafting/approve-term-entry | command | no | P1 part proposed | `pt.not-found.term-entry-not-found` draft |
| glossary-drafting/decline-term-entry | command | no | - | `pt.not-found.term-entry-not-found` draft |
| glossary-drafting/list-term-entries | query | no | - | `pt.not-found.term-entry-not-found` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| bss:event/privacy-requirements-publication/privacy-requirements-published | emits | That new or changed privacy requirements have been approved and published | bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements | ontologies/business-support/tools/operations/privacy-requirements-publication.yaml | bss-data-management-security |
| tech:event/adr-and-ddr-practice/decision-record-practice-approved | emits | The decision record practice | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | ontologies/technical/tools/operations/adr-and-ddr-practice.yaml | tech-knowledge-engineering |
| tech:event/agent-conducted-practitioner-interviews/agent-interview-method-published | emits | The agent-conducted interview method | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | ontologies/technical/tools/operations/agent-conducted-practitioner-interviews.yaml | tech-ai-agent-engineering |
| tech:event/agent-led-domain-research/domain-research-method-approved | emits | That an approved version of the research method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | ontologies/technical/tools/operations/agent-led-domain-research.yaml | tech-ai-agent-engineering |
| tech:event/ai-assisted-interview-method/interview-method-set | emits | The interview and observation methods | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | ontologies/technical/tools/operations/ai-assisted-interview-method.yaml | tech-knowledge-engineering |
| tech:event/ambiguity-detection/ambiguity-detection-method-approved | emits | That an approved version of the ambiguity-detection method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | ontologies/technical/tools/operations/ambiguity-detection.yaml | tech-ai-agent-engineering |
| tech:event/capability-and-cross-domain-contract-method/contract-method-approved | emits | The contract method and templates | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | ontologies/technical/tools/operations/capability-and-cross-domain-contract-method.yaml | tech-knowledge-engineering |
| tech:event/domain-modeling-and-context-mapping-method/ontology-method-set | emits | The domain modeling and context mapping method | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | ontologies/technical/tools/operations/domain-modeling-and-context-mapping-method.yaml | tech-knowledge-engineering |
| tech:event/gherkin-acceptance-criteria-method/gherkin-practice-approved | emits | The Gherkin acceptance criteria practice and templates | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | ontologies/technical/tools/operations/gherkin-acceptance-criteria-method.yaml | tech-knowledge-engineering |
| tech:event/knowledge-graph-and-catalog-method/method-version-approved | emits | The approved method | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | ontologies/technical/tools/operations/knowledge-graph-and-catalog-method.yaml | tech-knowledge-engineering |
| tech:event/mcp-tool-catalog-generation/generator-version-released | emits | That a generator version has been released and Product Teams may run it | tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators | ontologies/technical/tools/operations/mcp-tool-catalog-generation.yaml | tech-ai-agent-engineering |
| tech:event/ontology-consistency-checking/consistency-checks-available | emits | A release of the consistency checks | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | ontologies/technical/tools/operations/ontology-consistency-checking.yaml | tech-knowledge-engineering |
| tech:event/ontology-coverage-measurement/coverage-tooling-offered | emits | That a validated version of the coverage tooling is offered | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | ontologies/technical/tools/operations/ontology-coverage-measurement.yaml | tech-knowledge-engineering |
| tech:event/ontology-freshness-measurement/freshness-tooling-offered | emits | That a validated version of the freshness tooling is offered | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | ontologies/technical/tools/operations/ontology-freshness-measurement.yaml | tech-knowledge-engineering |
| tech:event/ontology-rule-correction-method/method-version-approved | emits | The approved correction method | tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method | ontologies/technical/tools/operations/ontology-rule-correction-method.yaml | tech-knowledge-engineering |
| tech:event/practitioner-observation-method/observation-method-approved | emits | The interview and observation methods | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | ontologies/technical/tools/operations/practitioner-observation-method.yaml | tech-knowledge-engineering |
| tech:event/practitioner-research-safeguards/research-safeguards-set | emits | The practitioner research safeguards | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | ontologies/technical/tools/operations/practitioner-research-safeguards.yaml | tech-knowledge-engineering |
| tech:event/reverse-engineer-existing-product/method-version-approved | emits | The approved method and tooling | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | ontologies/technical/tools/operations/reverse-engineer-existing-product.yaml | tech-knowledge-engineering |
| tech:event/rule-correctness-review-method/method-set | emits | A version of the method for checking that a rule is right | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right | ontologies/technical/tools/operations/rule-correctness-review-method.yaml | tech-knowledge-engineering |
| tech:event/rule-proposal-for-stewards/rule-proposal-method-approved | emits | That an approved version of the rule-proposal method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | ontologies/technical/tools/operations/rule-proposal-for-stewards.yaml | tech-ai-agent-engineering |
| tech:event/semantic-model-registration/model-registered | emits | That a model is in the registry with its governing team and scope of meaning | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/technical/tools/operations/semantic-model-registration.yaml | tech-knowledge-engineering |
| tech:event/shared-model-adoption-support/candidate-models-found | emits | Which registered models may fit a part of a team's domain, each with its governing team | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/technical/tools/operations/shared-model-adoption-support.yaml | tech-knowledge-engineering |
| tech:event/shared-model-adoption-support/adoption-help-given | emits | That a team adopting a registered model has been given help | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/technical/tools/operations/shared-model-adoption-support.yaml | tech-knowledge-engineering |
| tech:event/shared-model-fault-notification/shared-model-fault-warning | emits | That a model the team adopted has been found faulty or withdrawn by its governing team | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/technical/tools/operations/shared-model-fault-notification.yaml | tech-knowledge-engineering |
| tech:event/shared-model-fault-notification/proposed-version-notice | emits | That the governing team of a model the team adopted proposes a new version, before publishing it; comments are advice and nothing waits on them | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/technical/tools/operations/shared-model-fault-notification.yaml | tech-knowledge-engineering |
| tech:event/story-to-capability-decomposition-method/method-revision-offered | emits | That an approved revision of the method and templates for turning user stories into capabilities is available | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | ontologies/technical/tools/operations/story-to-capability-decomposition-method.yaml | tech-knowledge-engineering |
| pt:event/contract-definition/contract-approved | consumes | The approved contract, and that a contract has changed | pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog | ontologies/product-team/tools/operations/feature-implementation.yaml | pt-product-development |
| pt:event/mcp-catalog-generation/mcp-tool-catalog-generated | consumes | That the MCP tool catalog has been generated, and whether it is complete | pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog | ontologies/product-team/tools/operations/feature-implementation.yaml | pt-product-development |
| pt:event/approved-knowledge-publishing/published-language-for-grounded-answers | consumes | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-customer-support-grounded-answers | ontologies/product-team/tools/operations/ontology-grounded-answering.yaml | pt-customer-experience |
| pt:event/approved-knowledge-publishing/published-language-for-accurate-positioning | consumes | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning | ontologies/product-team/tools/operations/product-positioning.yaml | pt-go-to-market |
| pt:event/proposed-ontology-drafting/proposed-ontology-approved | emits | The proposed ontology: the approved outline of the ontology a new product would start from | pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology | ontologies/product-team/tools/operations/proposed-ontology-drafting.yaml | pt-product-evolution |
| pt:event/scope-change-initiation/scope-change-handed-over | emits | The confirmed scope change, to be modelled | pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes | ontologies/product-team/tools/operations/scope-change-initiation.yaml | pt-product-evolution |
| pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge | consumes | The published language, and that it has changed | pt:catalog/contract/catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge | ontologies/product-team/tools/operations/user-guide-and-help-content-authoring.yaml | pt-customer-experience |
