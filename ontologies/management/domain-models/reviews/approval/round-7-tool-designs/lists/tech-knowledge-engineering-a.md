# Round 7 review list: tech-knowledge-engineering-a

14 tool designs of your own (54 operations); 26 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### tech:tools/operations/adr-and-ddr-practice

File: `ontologies/technical/tools/operations/adr-and-ddr-practice.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/adr-and-ddr-practice.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| adr-and-ddr-practice/propose-decision-record-practice | command | no | G2 part proposed; G3 proposed | - |
| adr-and-ddr-practice/approve-decision-record-practice | command | yes | P1 proposed; P2 proposed; G2 part proposed; G3 proposed | `tech.not-found.specification-method-draft-not-found` draft; `tech.undecided.specification-method-change-notice-not-defined` draft |
| adr-and-ddr-practice/decline-decision-record-practice | command | no | P2 proposed; G3 proposed | `tech.not-found.specification-method-draft-not-found` draft; `tech.declined.specification-method-not-accepted` draft |
| adr-and-ddr-practice/read-decision-record-practice | query | no | G2 part proposed; G3 proposed | `tech.not-found.specification-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/adr-and-ddr-practice/decision-record-practice-approved | emits | The decision record practice | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | pt:subdomain/catalog-stewardship-change-control | - |

### tech:tools/operations/ai-assisted-interview-method

File: `ontologies/technical/tools/operations/ai-assisted-interview-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ai-assisted-interview-method.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ai-assisted-interview-method/propose-interview-method | command | yes | G4 proposed | `tech.not-found.research-safeguards-not-found` draft; `tech.undecided.consent-recording-not-defined` draft; `bss.undecided.privacy-jurisdictions-in-scope` draft |
| ai-assisted-interview-method/publish-interview-method | command | yes | P2 proposed; G4 proposed | `tech.not-found.research-safeguards-not-found` draft; `tech.undecided.interview-method-change-notice-not-defined` draft |
| ai-assisted-interview-method/read-interview-method | query | no | G4 proposed | `tech.not-found.interview-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ai-assisted-interview-method/interview-method-set | emits | The interview and observation methods | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | pt:subdomain/knowledge-acquisition-practitioner-research | - |
| tech:event/ai-assisted-interview-method/interview-method-set-for-agents | emits | The AI-assisted interview method | tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents | tech:subdomain/domain-agent-methods | - |

### tech:tools/operations/ambiguity-criteria-writing

File: `ontologies/technical/tools/operations/ambiguity-criteria-writing.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ambiguity-criteria-writing.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ambiguity-criteria-writing/propose-ambiguity-criteria | command | no | G1 part proposed | - |
| ambiguity-criteria-writing/approve-ambiguity-criteria | command | no | G1 part proposed | `tech.not-found.ambiguity-criteria-not-found` draft; `tech.not-ready.ambiguity-criteria-not-approved` draft |
| ambiguity-criteria-writing/decline-ambiguity-criteria | command | no | G1 part proposed | `tech.not-found.ambiguity-criteria-not-found` draft; `tech.declined.ambiguity-criteria-draft-not-accepted` draft |
| ambiguity-criteria-writing/read-ambiguity-criteria | query | no | G1 part proposed | `tech.not-found.ambiguity-criteria-not-found` draft; `tech.not-ready.ambiguity-criteria-not-approved` draft |

### tech:tools/operations/capability-and-cross-domain-contract-method

File: `ontologies/technical/tools/operations/capability-and-cross-domain-contract-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/capability-and-cross-domain-contract-method.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| capability-and-cross-domain-contract-method/propose-contract-method | command | yes | G3 part proposed; G4 proposed | - |
| capability-and-cross-domain-contract-method/approve-contract-method | command | yes | P1 proposed; P2 proposed; G3 part proposed; G4 proposed | `tech.not-found.specification-method-draft-not-found` draft; `tech.undecided.specification-method-change-notice-not-defined` draft |
| capability-and-cross-domain-contract-method/decline-contract-method | command | no | P2 proposed; G4 proposed | `tech.not-found.specification-method-draft-not-found` draft; `tech.declined.specification-method-not-accepted` draft |
| capability-and-cross-domain-contract-method/read-contract-method | query | yes | G3 part proposed; G4 proposed | `tech.not-found.specification-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/capability-and-cross-domain-contract-method/contract-method-approved | emits | The contract method and templates | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | pt:subdomain/catalog-stewardship-change-control | - |
| tech:event/capability-and-cross-domain-contract-method/contract-method-approved-for-tooling | emits | The contract method and templates | tech:catalog/contract/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts | tech:subdomain/api-documentation-contract-tooling | - |

### tech:tools/operations/domain-modeling-and-context-mapping-method

File: `ontologies/technical/tools/operations/domain-modeling-and-context-mapping-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/domain-modeling-and-context-mapping-method.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| domain-modeling-and-context-mapping-method/propose-method-revision | command | no | G2 proposed | - |
| domain-modeling-and-context-mapping-method/publish-method | command | no | G2 proposed | `tech.not-ready.ontology-method-not-set` draft |
| domain-modeling-and-context-mapping-method/read-method | query | no | G2 proposed | `tech.not-found.ontology-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/domain-modeling-and-context-mapping-method/ontology-method-set | emits | The domain modeling and context mapping method | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | pt:subdomain/domain-modeling-context-mapping | - |

### tech:tools/operations/gherkin-acceptance-criteria-method

File: `ontologies/technical/tools/operations/gherkin-acceptance-criteria-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/gherkin-acceptance-criteria-method.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| gherkin-acceptance-criteria-method/propose-gherkin-practice | command | yes | G2 proposed | - |
| gherkin-acceptance-criteria-method/approve-gherkin-practice | command | yes | P1 proposed; P2 proposed; G2 proposed | `tech.not-found.specification-method-draft-not-found` draft; `tech.undecided.specification-method-change-notice-not-defined` draft |
| gherkin-acceptance-criteria-method/decline-gherkin-practice | command | no | P2 proposed; G3 proposed | `tech.not-found.specification-method-draft-not-found` draft; `tech.declined.specification-method-not-accepted` draft |
| gherkin-acceptance-criteria-method/read-gherkin-practice | query | no | G2 proposed; G3 proposed | `tech.not-found.specification-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/gherkin-acceptance-criteria-method/gherkin-practice-approved | emits | The Gherkin acceptance criteria practice and templates | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | pt:subdomain/catalog-stewardship-change-control | - |

### tech:tools/operations/knowledge-graph-and-catalog-method

File: `ontologies/technical/tools/operations/knowledge-graph-and-catalog-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/knowledge-graph-and-catalog-method.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| knowledge-graph-and-catalog-method/propose-method-revision | command | yes | P3 proposed; P4 proposed; G1 part proposed | `tech.undecided.product-graph-schema-not-agreed` draft; `tech.undecided.consistency-criteria-not-defined` draft |
| knowledge-graph-and-catalog-method/approve-method-revision | command | no | G1 part proposed; G4 proposed | `tech.not-found.graph-and-catalog-method-revision-not-found` draft |
| knowledge-graph-and-catalog-method/decline-method-revision | command | no | G1 part proposed | `tech.not-found.graph-and-catalog-method-revision-not-found` draft; `tech.declined.graph-and-catalog-method-revision-not-accepted` draft |
| knowledge-graph-and-catalog-method/read-method | query | no | G1 part proposed; G4 proposed | `tech.not-ready.graph-and-catalog-method-not-approved` draft; `tech.undecided.consistency-criteria-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/knowledge-graph-and-catalog-method/method-version-approved | emits | The approved method | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | pt:subdomain/domain-modeling-context-mapping | - |

### tech:tools/operations/model-adoption-record

File: `ontologies/technical/tools/operations/model-adoption-record.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/model-adoption-record.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| model-adoption-record/record-adoption | command | yes | G1 part proposed | `tech.undecided.registered-model-versioning-not-defined` draft |
| model-adoption-record/record-shared-non-adoption | command | no | - | - |
| model-adoption-record/list-recorded-adopters | query | yes | - | - |
| model-adoption-record/read-adoption | query | yes | G1 part proposed | `tech.not-found.model-adoption-not-found` draft |

### tech:tools/operations/model-reuse-compatibility-assessment

File: `ontologies/technical/tools/operations/model-reuse-compatibility-assessment.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/model-reuse-compatibility-assessment.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| model-reuse-compatibility-assessment/check-meaning-differences | query | yes | P2 part proposed; P3 proposed | `tech.not-ready.product-terms-not-drawn` draft; `tech.undecided.compatibility-criteria-not-defined` draft |
| model-reuse-compatibility-assessment/record-compatibility-judgement | command | yes | P2 part proposed | `tech.not-ready.product-terms-not-drawn` draft; `tech.undecided.compatibility-criteria-not-defined` draft; `tech.undecided.model-reuse-authorization-not-defined` draft |
| model-reuse-compatibility-assessment/read-compatibility-judgement | query | yes | - | `tech.not-found.compatibility-judgement-not-found` draft |
| model-reuse-compatibility-assessment/publish-compatibility-method | command | yes | P3 proposed | `tech.undecided.compatibility-criteria-not-defined` draft |

### tech:tools/operations/ontology-consistency-checking

File: `ontologies/technical/tools/operations/ontology-consistency-checking.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ontology-consistency-checking.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ontology-consistency-checking/publish-consistency-checks | command | yes | P3 proposed | `tech.not-ready.consistency-checks-not-validated` draft; `tech.undecided.consistency-criteria-not-defined` draft |
| ontology-consistency-checking/read-consistency-checks | query | no | - | `tech.not-ready.consistency-checks-not-published` draft |
| ontology-consistency-checking/check-ontology-consistency | query | yes | P4 proposed | `tech.not-ready.consistency-checks-not-published` draft; `tech.not-found.ontology-to-check-not-found` draft; `tech.provider-unavailable.ontology-layer-not-readable` draft; `tech.undecided.consistency-criteria-not-defined` draft; `tech.undecided.product-graph-schema-not-agreed` draft; `tech.undecided.migration-method-input-not-agreed` draft |
| ontology-consistency-checking/check-meaning-contradictions | query | yes | - | `tech.not-ready.consistency-checks-not-published` draft; `tech.not-found.ontology-to-check-not-found` draft; `tech.provider-unavailable.ontology-layer-not-readable` draft; `tech.undecided.contradiction-flagging-limits-not-set` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ontology-consistency-checking/consistency-checks-available | emits | A release of the consistency checks | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | pt:subdomain/catalog-stewardship-change-control | - |

### tech:tools/operations/ontology-coverage-measurement

File: `ontologies/technical/tools/operations/ontology-coverage-measurement.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ontology-coverage-measurement.md`. Mode ai-autonomous, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ontology-coverage-measurement/record-coverage-measurement | command | yes | G3 proposed | `tech.not-ready.coverage-definition-not-available` draft; `tech.undecided.coverage-comparison-limits-not-set` draft; `tech.undecided.coverage-measurement-route-not-agreed` draft |
| ontology-coverage-measurement/read-coverage-measurement | query | yes | G3 proposed | `tech.not-found.coverage-measurement-not-found` draft; `tech.undecided.coverage-measurement-found-wrong-at-review` draft; `tech.undecided.coverage-measurement-route-not-agreed` draft |
| ontology-coverage-measurement/publish-coverage-tooling | command | yes | - | `tech.not-ready.coverage-tooling-not-validated` draft |
| ontology-coverage-measurement/list-offered-coverage-tooling | query | no | - | `tech.not-found.ontology-validation-tooling-not-offered` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ontology-coverage-measurement/coverage-tooling-offered | emits | That a validated version of the coverage tooling is offered | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | pt:subdomain/catalog-stewardship-change-control | - |

### tech:tools/operations/ontology-freshness-measurement

File: `ontologies/technical/tools/operations/ontology-freshness-measurement.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ontology-freshness-measurement.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ontology-freshness-measurement/check-ontology-freshness | query | yes | P1 proposed; P2 proposed; G1 proposed | `tech.undecided.freshness-criteria-not-defined` draft; `tech.provider-unavailable.ontology-layer-not-readable` draft; `tech.provider-unavailable.freshness-source-not-readable` draft; `tech.undecided.tool-catalog-freshness-placement-not-agreed` draft |
| ontology-freshness-measurement/publish-freshness-tooling | command | yes | - | `tech.not-ready.freshness-tooling-not-validated` draft; `tech.undecided.freshness-criteria-not-defined` draft |
| ontology-freshness-measurement/list-offered-freshness-tooling | query | no | - | `tech.not-found.ontology-validation-tooling-not-offered` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ontology-freshness-measurement/freshness-tooling-offered | emits | That a validated version of the freshness tooling is offered | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | pt:subdomain/catalog-stewardship-change-control | - |

### tech:tools/operations/ontology-method-coaching

File: `ontologies/technical/tools/operations/ontology-method-coaching.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ontology-method-coaching.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ontology-method-coaching/record-coaching-engagement | command | yes | P1 part proposed | `tech.undecided.coaching-request-intake-not-defined` draft |
| ontology-method-coaching/read-method-guidance | query | yes | - | `tech.undecided.unattended-method-answer-limits-not-set` draft |
| ontology-method-coaching/record-method-lesson | command | yes | - | `tech.not-found.coaching-engagement-not-found` draft; `tech.undecided.coaching-lessons-content-not-agreed` draft |
| ontology-method-coaching/read-coaching-engagement | query | no | - | `tech.not-found.coaching-engagement-not-found` draft |

### tech:tools/operations/ontology-practice-assessment

File: `ontologies/technical/tools/operations/ontology-practice-assessment.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ontology-practice-assessment.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ontology-practice-assessment/list-assessment-inputs | query | yes | P5 proposed | `tech.undecided.coaching-lessons-content-not-agreed` draft; `tech.undecided.practice-assessment-route-not-agreed` draft |
| ontology-practice-assessment/propose-assessment | command | yes | P4 part proposed; G1 proposed; G4 proposed | `tech.undecided.consistency-criteria-not-defined` draft |
| ontology-practice-assessment/approve-assessment | command | no | P1 proposed; G1 proposed; G4 proposed | `tech.not-found.practice-assessment-not-found` draft |
| ontology-practice-assessment/decline-assessment | command | no | G1 proposed | `tech.not-found.practice-assessment-not-found` draft; `tech.declined.practice-assessment-not-accepted` draft |
| ontology-practice-assessment/read-assessment | query | no | P1 proposed; G1 proposed; G4 proposed | `tech.not-ready.practice-assessment-not-approved` draft; `tech.not-found.practice-assessment-not-found` draft; `tech.undecided.practice-assessment-route-not-agreed` draft |

## Other side (flag only what misstates your side)

| Event | Direction (for the home file) | Fact | Contract between domains | Home file | Home agent |
|---|---|---|---|---|---|
| bss:event/data-catalog-maintenance/data-asset-retired | emits | That an asset the data catalog recorded has been retired | tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship | ontologies/business-support/tools/operations/data-catalog-maintenance.yaml | bss-data-management-security |
| tech:event/registry-and-data-catalog-alignment/alignment-difference-listed | consumes | That a comparison found a difference between a registry entry and a data catalog entry, with the side it lies on | tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship | ontologies/business-support/tools/operations/data-catalog-maintenance.yaml | bss-data-management-security |
| tech:event/ai-assisted-interview-method/interview-method-set-for-agents | consumes | The AI-assisted interview method | tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents | ontologies/technical/tools/operations/agent-conducted-practitioner-interviews.yaml | tech-ai-agent-engineering |
| tech:event/practitioner-observation-method/observation-method-approved-for-agents | consumes | The approved observation method | tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents | ontologies/technical/tools/operations/agent-conducted-practitioner-interviews.yaml | tech-ai-agent-engineering |
| tech:event/capability-and-cross-domain-contract-method/contract-method-approved-for-tooling | consumes | The contract method and templates | tech:catalog/contract/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts | ontologies/technical/tools/operations/contract-compatibility-checking.yaml | tech-delivery-practices-tooling |
| tech:event/pipeline-ontology-checks/ontology-checks-released | consumes | That a release of the pipeline ontology checks is available, with what each check tests | tech:catalog/contract/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks | ontologies/technical/tools/operations/ontology-check-integration.yaml | tech-delivery-practices-tooling |
| tech:event/ontology-coverage-measurement/coverage-tooling-offered | consumes | That a validated version of the coverage tooling is offered | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | ontologies/product-team/tools/operations/bundle-indexing-and-competency-testing.yaml | pt-product-ontology |
| tech:event/ontology-freshness-measurement/freshness-tooling-offered | consumes | That a validated version of the freshness tooling is offered | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | ontologies/product-team/tools/operations/bundle-indexing-and-competency-testing.yaml | pt-product-ontology |
| tech:event/gherkin-acceptance-criteria-method/gherkin-practice-approved | consumes | The Gherkin acceptance criteria practice and templates | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | ontologies/product-team/tools/operations/capability-and-specification-writing.yaml | pt-product-ontology |
| tech:event/story-to-capability-decomposition-method/method-revision-offered | consumes | That an approved revision of the method and templates for turning user stories into capabilities is available | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | ontologies/product-team/tools/operations/capability-and-specification-writing.yaml | pt-product-ontology |
| tech:event/ontology-consistency-checking/consistency-checks-available | consumes | A release of the consistency checks | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling | ontologies/product-team/tools/operations/catalog-change-control.yaml | pt-product-ontology |
| tech:event/ontology-rule-correction-method/method-version-approved | consumes | That the method was revised or withdrawn | tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method | ontologies/product-team/tools/operations/catalog-error-correction.yaml | pt-product-ontology |
| tech:event/capability-and-cross-domain-contract-method/contract-method-approved | consumes | The contract method and templates | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | ontologies/product-team/tools/operations/contract-definition.yaml | pt-product-ontology |
| tech:event/reverse-engineer-existing-product/method-version-approved | consumes | The approved method and tooling | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | ontologies/product-team/tools/operations/existing-knowledge-inventory.yaml | pt-product-ontology |
| tech:event/knowledge-graph-and-catalog-method/method-version-approved | consumes | The approved method | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | ontologies/product-team/tools/operations/knowledge-graph-authoring.yaml | pt-product-ontology |
| tech:event/adr-and-ddr-practice/decision-record-practice-approved | consumes | The decision record practice | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | ontologies/product-team/tools/operations/model-decision-record.yaml | pt-product-ontology |
| tech:event/ai-assisted-interview-method/interview-method-set | consumes | The interview and observation methods | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | ontologies/product-team/tools/operations/practitioner-interviews-and-observation.yaml | pt-product-ontology |
| tech:event/practitioner-observation-method/observation-method-approved | consumes | The interview and observation methods | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | ontologies/product-team/tools/operations/practitioner-interviews-and-observation.yaml | pt-product-ontology |
| tech:event/practitioner-research-safeguards/research-safeguards-set | consumes | The practitioner research safeguards | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | ontologies/product-team/tools/operations/research-privacy-safeguards.yaml | pt-product-ontology |
| tech:event/rule-correctness-review-method/method-set | consumes | A version of the method for checking that a rule is right | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right | ontologies/product-team/tools/operations/rule-correctness-review.yaml | pt-product-ontology |
| tech:event/shared-model-fault-notification/shared-model-fault-warning | consumes | That a model the team adopted has been found faulty or withdrawn by its governing team | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/product-team/tools/operations/shared-asset-dependency-tracking.yaml | pt-product-ontology |
| tech:event/semantic-model-registration/model-registered | consumes | That a model is in the registry with its governing team and scope of meaning | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/product-team/tools/operations/shared-model-registration.yaml | pt-product-ontology |
| tech:event/shared-model-adoption-support/candidate-models-found | consumes | Which registered models may fit a part of a team's domain, each with its governing team | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/product-team/tools/operations/shared-model-registration.yaml | pt-product-ontology |
| tech:event/shared-model-adoption-support/adoption-help-given | consumes | That a team adopting a registered model has been given help | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/product-team/tools/operations/shared-model-registration.yaml | pt-product-ontology |
| tech:event/shared-model-fault-notification/proposed-version-notice | consumes | That the governing team of a model the team adopted proposes a new version, before publishing it; comments are advice and nothing waits on them | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | ontologies/product-team/tools/operations/shared-model-registration.yaml | pt-product-ontology |
| tech:event/domain-modeling-and-context-mapping-method/ontology-method-set | consumes | The domain modeling and context mapping method | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | ontologies/product-team/tools/operations/strategic-domain-modeling.yaml | pt-product-ontology |
