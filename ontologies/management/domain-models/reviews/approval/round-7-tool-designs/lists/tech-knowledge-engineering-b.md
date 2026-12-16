# Round 7 review list: tech-knowledge-engineering-b

13 tool designs of your own (58 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### tech:tools/operations/ontology-rule-correction-method

File: `ontologies/technical/tools/operations/ontology-rule-correction-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/ontology-rule-correction-method.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ontology-rule-correction-method/propose-method-revision | command | yes | P4 proposed | `tech.undecided.correction-case-sharing-not-defined` draft; `tech.undecided.wrong-answer-customer-notice-not-decided` draft; `tech.undecided.product-graph-schema-not-agreed` draft |
| ontology-rule-correction-method/approve-method-revision | command | yes | G2 proposed | `tech.not-found.rule-correction-method-revision-not-found` draft |
| ontology-rule-correction-method/decline-method-revision | command | no | - | `tech.not-found.rule-correction-method-revision-not-found` draft |
| ontology-rule-correction-method/read-method | query | no | G2 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ontology-rule-correction-method/method-version-approved | emits | The approved correction method | tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method | pt:subdomain/catalog-stewardship-change-control | - |

### tech:tools/operations/pipeline-ontology-checks

File: `ontologies/technical/tools/operations/pipeline-ontology-checks.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/pipeline-ontology-checks.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| pipeline-ontology-checks/publish-pipeline-ontology-checks | command | yes | - | - |
| pipeline-ontology-checks/check-ontology | query | no | G5 proposed | - |
| pipeline-ontology-checks/list-pipeline-ontology-checks | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/pipeline-ontology-checks/ontology-checks-released | emits | That a release of the pipeline ontology checks is available, with what each check tests | tech:catalog/contract/ontology-quality-validation-tooling-to-ci-cd-practices-pipeline-tooling-ontology-checks | tech:subdomain/ci-cd-practices-pipeline-tooling | - |

### tech:tools/operations/practitioner-observation-method

File: `ontologies/technical/tools/operations/practitioner-observation-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/practitioner-observation-method.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| practitioner-observation-method/propose-observation-method-revision | command | yes | - | `tech.undecided.consent-recording-not-defined` draft; `tech.undecided.observation-evidence-attribution-not-defined` draft; `bss.undecided.privacy-jurisdictions-in-scope` draft |
| practitioner-observation-method/approve-observation-method-revision | command | yes | P3 part proposed | `tech.not-found.observation-method-revision-not-found` draft; `tech.undecided.research-method-change-notice-not-defined` draft |
| practitioner-observation-method/decline-observation-method-revision | command | no | - | `tech.not-found.observation-method-revision-not-found` draft |
| practitioner-observation-method/read-observation-method | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/practitioner-observation-method/observation-method-approved | emits | The interview and observation methods | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | pt:subdomain/knowledge-acquisition-practitioner-research | - |
| tech:event/practitioner-observation-method/observation-method-approved-for-agents | emits | The approved observation method | tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents | tech:subdomain/domain-agent-methods | - |

### tech:tools/operations/practitioner-research-safeguards

File: `ontologies/technical/tools/operations/practitioner-research-safeguards.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/practitioner-research-safeguards.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| practitioner-research-safeguards/check-safeguards-against-requirements | query | yes | - | `bss.undecided.privacy-jurisdictions-in-scope` draft; `tech.undecided.privacy-rule-change-route-not-agreed` draft |
| practitioner-research-safeguards/propose-research-safeguards | command | yes | - | `bss.undecided.privacy-jurisdictions-in-scope` draft; `tech.undecided.consent-recording-not-defined` draft |
| practitioner-research-safeguards/publish-research-safeguards | command | yes | - | `tech.undecided.safeguard-change-notice-not-defined` draft |
| practitioner-research-safeguards/read-research-safeguards | query | no | - | `tech.not-found.research-safeguards-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/practitioner-research-safeguards/research-safeguards-set | emits | The practitioner research safeguards | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | pt:subdomain/knowledge-acquisition-practitioner-research | - |

### tech:tools/operations/product-ontology-guideline-drafting

File: `ontologies/technical/tools/operations/product-ontology-guideline-drafting.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/product-ontology-guideline-drafting.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| product-ontology-guideline-drafting/propose-guideline-change | command | yes | - | - |
| product-ontology-guideline-drafting/approve-guideline-change | command | no | - | `tech.not-found.guideline-change-not-found` draft |
| product-ontology-guideline-drafting/decline-guideline-change | command | no | - | `tech.not-found.guideline-change-not-found` draft |
| product-ontology-guideline-drafting/hand-over-guideline-change | command | no | - | `tech.not-found.guideline-change-not-found` draft |
| product-ontology-guideline-drafting/read-guideline-change | query | yes | - | `tech.not-found.guideline-change-not-found` draft |

### tech:tools/operations/registry-and-data-catalog-alignment

File: `ontologies/technical/tools/operations/registry-and-data-catalog-alignment.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/registry-and-data-catalog-alignment.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| registry-and-data-catalog-alignment/check-registry-and-catalog-entries | query | no | - | `tech.not-ready.alignment-fields-not-exposed` draft |
| registry-and-data-catalog-alignment/propose-registry-alignment | command | no | - | `tech.not-ready.alignment-fields-not-exposed` draft |
| registry-and-data-catalog-alignment/approve-registry-alignment | command | no | - | `tech.not-found.registry-alignment-proposal-not-found` draft |
| registry-and-data-catalog-alignment/decline-registry-alignment | command | no | G3 proposed | `tech.not-found.registry-alignment-proposal-not-found` draft; `tech.declined.registry-alignment-not-accepted` draft |
| registry-and-data-catalog-alignment/list-alignment-differences | query | no | G3 proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/data-catalog-maintenance/data-asset-retired | consumes | That an asset the data catalog recorded has been retired; it triggers a comparison for the models registered for it | tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship | bss:subdomain/data-governance-stewardship | - |
| tech:event/registry-and-data-catalog-alignment/alignment-difference-listed | emits | That a comparison found a difference between a registry entry and a data catalog entry, with the side it lies on | tech:catalog/contract/data-governance-stewardship-to-shared-semantic-model-registry-data-catalog-stewardship | bss:subdomain/data-governance-stewardship | - |

### tech:tools/operations/research-method-piloting

File: `ontologies/technical/tools/operations/research-method-piloting.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/research-method-piloting.md`. Mode ai-assisted, provider in-house, realization manual (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| research-method-piloting/check-pilot-readiness | query | no | - | - |
| research-method-piloting/request-pilot-host | command | no | - | - |
| research-method-piloting/record-pilot-observations | command | yes | P3 part proposed | `tech.undecided.consent-recording-not-defined` draft; `bss.undecided.privacy-jurisdictions-in-scope` draft; `tech.undecided.pilot-participation-shortfall-or-withdrawal` draft |
| research-method-piloting/propose-pilot-assessment | command | no | - | - |
| research-method-piloting/record-pilot-result | command | yes | - | `tech.undecided.pilot-participation-shortfall-or-withdrawal` draft; `tech.undecided.pilot-results-handover-not-agreed` draft |
| research-method-piloting/read-pilot-result | query | no | - | - |

### tech:tools/operations/reverse-engineer-existing-product

File: `ontologies/technical/tools/operations/reverse-engineer-existing-product.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/reverse-engineer-existing-product.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| reverse-engineer-existing-product/propose-method-revision | command | no | - | - |
| reverse-engineer-existing-product/approve-method-revision | command | no | - | `tech.not-found.reverse-engineering-revision-not-found` draft |
| reverse-engineer-existing-product/read-method | query | no | - | - |
| reverse-engineer-existing-product/propose-ontology-drafts | command | yes | G3 proposed | - |
| reverse-engineer-existing-product/approve-ontology-drafts | command | yes | - | `tech.not-found.ontology-drafts-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/reverse-engineer-existing-product/method-version-approved | emits | The approved method and tooling | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | pt:subdomain/domain-modeling-context-mapping | - |

### tech:tools/operations/rule-correctness-review-method

File: `ontologies/technical/tools/operations/rule-correctness-review-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/rule-correctness-review-method.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| rule-correctness-review-method/propose-method | command | yes | - | `tech.undecided.correctness-case-sharing-not-defined` draft |
| rule-correctness-review-method/publish-method | command | yes | - | `tech.not-found.rule-correctness-review-method-draft-not-found` draft; `tech.undecided.rule-correctness-method-change-notice-not-defined` draft |
| rule-correctness-review-method/decline-method | command | no | - | `tech.not-found.rule-correctness-review-method-draft-not-found` draft |
| rule-correctness-review-method/read-method | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/rule-correctness-review-method/method-set | emits | A version of the method for checking that a rule is right | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right | pt:subdomain/catalog-stewardship-change-control | - |

### tech:tools/operations/semantic-model-registration

File: `ontologies/technical/tools/operations/semantic-model-registration.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/semantic-model-registration.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| semantic-model-registration/record-model-registration | command | yes | P3 proposed; G2 proposed | `tech.undecided.model-registration-criteria-not-defined` draft; `tech.undecided.registered-model-versioning-not-defined` draft; `tech.undecided.registration-without-a-model-offer` draft |
| semantic-model-registration/record-building-team-referral | command | yes | - | `tech.undecided.registration-without-a-model-offer` draft |
| semantic-model-registration/request-entry-check | command | yes | - | `tech.undecided.unclear-registry-entry-check-not-defined` draft |
| semantic-model-registration/record-prefix-entry | command | no | - | - |
| semantic-model-registration/read-registry-entry | query | no | - | `tech.undecided.registered-model-status-not-defined` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/semantic-model-registration/model-registered | emits | That a model is in the registry with its governing team and scope of meaning | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | pt:subdomain/domain-modeling-context-mapping | - |

### tech:tools/operations/shared-model-adoption-support

File: `ontologies/technical/tools/operations/shared-model-adoption-support.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/shared-model-adoption-support.md`. Mode ai-autonomous, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| shared-model-adoption-support/record-candidate-models | command | yes | G1 proposed; G6 proposed | `tech.undecided.registered-model-status-not-defined` draft; `tech.undecided.adoption-support-for-a-team-without-a-row` draft |
| shared-model-adoption-support/record-adoption-help | command | no | G3 proposed; G6 proposed | - |
| shared-model-adoption-support/record-governing-team-referral | command | no | G6 proposed | - |
| shared-model-adoption-support/request-curator-help | command | yes | G6 proposed | `tech.undecided.difficult-model-adoption-not-defined` draft |
| shared-model-adoption-support/list-adoption-help | query | no | G6 proposed | `tech.not-found.adoption-help-not-found` draft; `tech.undecided.shared-model-help-found-wrong-at-review` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/shared-model-adoption-support/candidate-models-found | emits | Which registered models may fit a part of a team's domain, each with its governing team | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | pt:subdomain/domain-modeling-context-mapping | - |
| tech:event/shared-model-adoption-support/adoption-help-given | emits | That a team adopting a registered model has been given help | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | pt:subdomain/domain-modeling-context-mapping | - |

### tech:tools/operations/shared-model-fault-notification

File: `ontologies/technical/tools/operations/shared-model-fault-notification.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/shared-model-fault-notification.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| shared-model-fault-notification/issue-fault-warning | command | yes | G1 part proposed; G5 proposed | `tech.undecided.registered-model-status-not-defined` draft; `tech.undecided.shared-model-warning-recipient-not-defined` draft |
| shared-model-fault-notification/issue-proposed-version-notice | command | yes | - | `tech.undecided.shared-model-warning-recipient-not-defined` draft |
| shared-model-fault-notification/list-fault-warnings | query | no | G1 part proposed; G5 proposed | `tech.not-found.shared-model-warning-not-found` draft |
| shared-model-fault-notification/read-fault-warning | query | no | G1 part proposed | `tech.not-found.shared-model-warning-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/shared-model-fault-notification/shared-model-fault-warning | emits | That a model the team adopted has been found faulty or withdrawn by its governing team | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | pt:subdomain/domain-modeling-context-mapping | - |
| tech:event/shared-model-fault-notification/proposed-version-notice | emits | That the governing team of a model the team adopted proposes a new version, before publishing it; comments are advice and nothing waits on them | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | pt:subdomain/domain-modeling-context-mapping | - |

### tech:tools/operations/story-to-capability-decomposition-method

File: `ontologies/technical/tools/operations/story-to-capability-decomposition-method.yaml`. Contract: `ontologies/technical/knowledge-catalog/contracts/story-to-capability-decomposition-method.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| story-to-capability-decomposition-method/propose-method-revision | command | yes | G3 proposed | `tech.undecided.existing-story-handling-not-defined` draft |
| story-to-capability-decomposition-method/approve-method-revision | command | no | G3 proposed | `tech.not-found.decomposition-method-revision-not-found` draft |
| story-to-capability-decomposition-method/decline-method-revision | command | no | G2 proposed | `tech.not-found.decomposition-method-revision-not-found` draft; `tech.declined.decomposition-method-revision-not-accepted` draft |
| story-to-capability-decomposition-method/read-approved-method | query | yes | - | `tech.not-found.decomposition-method-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/story-to-capability-decomposition-method/method-revision-offered | emits | That an approved revision of the method and templates for turning user stories into capabilities is available | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | pt:subdomain/catalog-stewardship-change-control | - |

