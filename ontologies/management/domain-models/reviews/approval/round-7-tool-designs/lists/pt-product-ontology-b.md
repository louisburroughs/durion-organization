# Round 7 review list: pt-product-ontology-b

15 tool designs of your own (79 operations); 0 events where you are the other side.

The pre-check columns were computed by script from the accepted contracts and error vocabularies: "Terms cited that are not decided" lists each precondition (P) or guarantee (G) number the operation cites that the contract marks *Proposed* (whole or in part) or no longer has; "Codes not accepted" lists each error code whose status is draft or retired, or that no vocabulary defines. "-" means none.

## Your own

### pt:tools/operations/knowledge-graph-authoring

File: `ontologies/product-team/tools/operations/knowledge-graph-authoring.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/knowledge-graph-authoring.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| knowledge-graph-authoring/propose-graph-change | command | yes | - | `pt.undecided.product-graph-types-not-agreed` draft |
| knowledge-graph-authoring/check-graph-change | query | no | - | `pt.not-found.graph-change-not-found` draft; `pt.provider-unavailable.graph-validation-tooling-unavailable` draft |
| knowledge-graph-authoring/approve-graph-change | command | no | - | `pt.not-found.graph-change-not-found` draft |
| knowledge-graph-authoring/decline-graph-change | command | no | - | `pt.not-found.graph-change-not-found` draft |
| knowledge-graph-authoring/read-knowledge-graph | query | no | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/knowledge-graph-and-catalog-method/method-version-approved | consumes | The approved method | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | tech:subdomain/ontology-engineering-methods | - |

### pt:tools/operations/mcp-catalog-generation

File: `ontologies/product-team/tools/operations/mcp-catalog-generation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/mcp-catalog-generation.md`. Mode deterministic, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| mcp-catalog-generation/publish-mcp-tool-catalog | command | yes | G5 part proposed | `pt.provider-unavailable.mcp-generators-unavailable` draft |
| mcp-catalog-generation/check-mcp-catalog-inputs | query | no | - | - |
| mcp-catalog-generation/read-mcp-tool-catalog | query | no | - | `pt.not-found.mcp-tool-catalog-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/mcp-catalog-generation/mcp-tool-catalog-generated | emits | That the MCP tool catalog has been generated, and whether it is complete | pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog | pt:subdomain/product-engineering | - |
| tech:event/mcp-tool-catalog-generation/generator-version-released | consumes | That a generator version has been released and Product Teams may run it | tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators | tech:subdomain/mcp-tool-generation | - |

### pt:tools/operations/meaning-approval

File: `ontologies/product-team/tools/operations/meaning-approval.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/meaning-approval.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| meaning-approval/list-proposed-entries | query | no | - | `pt.not-found.proposed-entry-not-found` draft |
| meaning-approval/check-proposed-entry | query | yes | - | `pt.not-found.proposed-entry-not-found` draft; `pt.provider-unavailable.consistency-checks-unavailable` draft |
| meaning-approval/approve-proposed-entry | command | no | - | `pt.not-found.proposed-entry-not-found` draft |
| meaning-approval/decline-proposed-entry | command | no | - | `pt.not-found.proposed-entry-not-found` draft |

### pt:tools/operations/model-decision-record

File: `ontologies/product-team/tools/operations/model-decision-record.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/model-decision-record.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| model-decision-record/propose-record | command | no | G4 proposed | - |
| model-decision-record/approve-record | command | yes | - | `pt.not-found.model-decision-record-not-found` draft |
| model-decision-record/decline-record | command | no | - | `pt.not-found.model-decision-record-not-found` draft |
| model-decision-record/read-record | query | no | - | `pt.not-found.model-decision-record-not-found` draft |
| model-decision-record/list-records | query | yes | - | `pt.undecided.model-decision-record-superseding` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/adr-and-ddr-practice/decision-record-practice-approved | consumes | The decision record practice | tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates | tech:subdomain/specification-contract-methods | - |

### pt:tools/operations/ontology-bundle-setup

File: `ontologies/product-team/tools/operations/ontology-bundle-setup.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/ontology-bundle-setup.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| ontology-bundle-setup/check-setup-readiness | query | yes | - | - |
| ontology-bundle-setup/record-bundle-setup | command | yes | G6 proposed | - |
| ontology-bundle-setup/record-layer-status | command | no | G6 proposed | `pt.not-found.ontology-bundle-not-found` draft |
| ontology-bundle-setup/read-bundle | query | no | - | `pt.not-found.ontology-bundle-not-found` draft |

### pt:tools/operations/permissions-catalog-maintenance

File: `ontologies/product-team/tools/operations/permissions-catalog-maintenance.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/permissions-catalog-maintenance.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| permissions-catalog-maintenance/propose-permissions-change | command | yes | - | `pt.not-found.api-operation-not-found` draft |
| permissions-catalog-maintenance/approve-permissions-change | command | no | - | - |
| permissions-catalog-maintenance/decline-permissions-change | command | no | - | - |
| permissions-catalog-maintenance/record-access-capability | command | no | - | - |
| permissions-catalog-maintenance/check-permission-entries | query | no | - | `pt.not-found.api-operation-not-found` draft |
| permissions-catalog-maintenance/read-permissions | query | no | - | `pt.not-found.api-operation-not-found` draft |

### pt:tools/operations/practitioner-interviews-and-observation

File: `ontologies/product-team/tools/operations/practitioner-interviews-and-observation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/practitioner-interviews-and-observation.md`. Mode ai-assisted, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| practitioner-interviews-and-observation/check-research-readiness | query | yes | - | `bss.undecided.privacy-jurisdictions-in-scope` draft |
| practitioner-interviews-and-observation/record-practitioner-recruitment | command | yes | - | - |
| practitioner-interviews-and-observation/record-session | command | yes | G5 part proposed | `pt.undecided.practitioner-participation-shortfall-or-withdrawal` draft |
| practitioner-interviews-and-observation/record-findings | command | no | G5 part proposed | `pt.not-found.research-records-not-found` draft |
| practitioner-interviews-and-observation/list-findings | query | no | G5 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/ai-assisted-interview-method/interview-method-set | consumes | The interview and observation methods | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | tech:subdomain/practitioner-research-methods | - |
| tech:event/practitioner-observation-method/observation-method-approved | consumes | The interview and observation methods | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | tech:subdomain/practitioner-research-methods | - |
| tech:event/agent-conducted-practitioner-interviews/agent-interview-method-published | consumes | The agent-conducted interview method | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | tech:subdomain/domain-agent-methods | - |

### pt:tools/operations/rag-source-curation

File: `ontologies/product-team/tools/operations/rag-source-curation.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/rag-source-curation.md`. Mode ai-led-human-approved, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| rag-source-curation/propose-source | command | yes | G6 part proposed | `pt.undecided.reference-material-licence-clearance` draft; `pt.undecided.rag-curation-for-adopted-agent-tooling` draft |
| rag-source-curation/approve-source | command | no | G6 part proposed | `pt.undecided.reference-material-licence-clearance` draft |
| rag-source-curation/decline-source | command | no | G6 part proposed | - |
| rag-source-curation/record-source-review | command | yes | P3 part proposed; G4 proposed; G6 part proposed | `pt.not-ready.rag-source-change-not-approved` draft; `pt.undecided.rag-review-period` draft |
| rag-source-curation/withdraw-source | command | no | P3 part proposed; G6 part proposed | `pt.not-ready.rag-source-change-not-approved` draft; `pt.undecided.catalog-entries-on-withdrawn-source` draft |
| rag-source-curation/read-source | query | no | P3 part proposed | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/agent-led-domain-research/domain-research-method-approved | consumes | That an approved version of the research method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | tech:subdomain/domain-agent-methods | - |

### pt:tools/operations/research-privacy-safeguards

File: `ontologies/product-team/tools/operations/research-privacy-safeguards.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/research-privacy-safeguards.md`. Mode ai-assisted, provider in-house, realization not_decided (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| research-privacy-safeguards/check-research-against-requirements | query | yes | - | `bss.undecided.privacy-jurisdictions-in-scope` draft |
| research-privacy-safeguards/record-safeguards-applied | command | no | G6 proposed | - |
| research-privacy-safeguards/record-practitioner-consent | command | yes | - | - |
| research-privacy-safeguards/record-practitioner-withdrawal | command | yes | - | `pt.not-found.research-records-not-found` draft |
| research-privacy-safeguards/record-new-use-consent | command | yes | - | - |
| research-privacy-safeguards/request-requirement-explanation | command | no | - | - |
| research-privacy-safeguards/list-research-records | query | yes | - | `pt.not-found.research-records-not-found` draft; `pt.undecided.research-records-retention-period` draft |
| research-privacy-safeguards/dispose-research-records | command | yes | - | `pt.not-found.research-records-not-found` draft; `pt.undecided.research-records-retention-period` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| bss:event/privacy-requirements-publication/privacy-requirements-published | consumes | That new or changed privacy requirements have been approved and published | bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements | bss:subdomain/privacy-data-protection | - |
| tech:event/practitioner-research-safeguards/research-safeguards-set | consumes | The practitioner research safeguards | tech:catalog/contract/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods | tech:subdomain/practitioner-research-methods | - |

### pt:tools/operations/rule-classification-and-state-modeling

File: `ontologies/product-team/tools/operations/rule-classification-and-state-modeling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/rule-classification-and-state-modeling.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| rule-classification-and-state-modeling/propose-rule-classification | command | no | - | - |
| rule-classification-and-state-modeling/approve-rule-draft | command | no | - | `pt.not-found.rule-draft-not-found` draft |
| rule-classification-and-state-modeling/decline-rule-draft | command | no | - | `pt.not-found.rule-draft-not-found` draft |
| rule-classification-and-state-modeling/record-technical-choice | command | no | - | `pt.not-found.rule-draft-not-found` draft |
| rule-classification-and-state-modeling/list-rules-needing-evidence | query | no | - | `pt.not-found.rule-draft-not-found` draft |
| rule-classification-and-state-modeling/read-rule-draft | query | no | - | `pt.not-found.rule-draft-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/rule-proposal-for-stewards/rule-proposal-method-approved | consumes | That an approved version of the rule-proposal method is available to Product Teams | tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods | tech:subdomain/domain-agent-methods | - |

### pt:tools/operations/rule-correctness-review

File: `ontologies/product-team/tools/operations/rule-correctness-review.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/rule-correctness-review.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| rule-correctness-review/request-rule-review | command | yes | - | - |
| rule-correctness-review/check-rule-against-evidence | query | yes | - | `pt.not-found.rule-review-not-found` draft |
| rule-correctness-review/record-review-outcome | command | yes | - | `pt.not-found.rule-review-not-found` draft |
| rule-correctness-review/hand-over-rule-finding | command | yes | - | `pt.not-found.rule-review-not-found` draft |
| rule-correctness-review/read-review-outcome | query | no | - | `pt.not-found.rule-review-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/rule-correctness-review-method/method-set | consumes | A version of the method for checking that a rule is right | tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right | tech:subdomain/ontology-quality-validation-tooling | - |

### pt:tools/operations/scope-change-modeling

File: `ontologies/product-team/tools/operations/scope-change-modeling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/scope-change-modeling.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| scope-change-modeling/propose-reworked-model | command | yes | - | `pt.undecided.new-product-scope-boundary` draft |
| scope-change-modeling/record-reworked-model-agreed | command | yes | - | `pt.not-found.reworked-model-not-found` draft; `pt.undecided.declined-scope-change-model` draft |
| scope-change-modeling/read-reworked-model | query | no | - | `pt.not-found.reworked-model-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/scope-change-initiation/scope-change-handed-over | consumes | The confirmed scope change, to be modelled | pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes | pt:subdomain/product-roadmap-improvement | - |

### pt:tools/operations/shared-asset-dependency-tracking

File: `ontologies/product-team/tools/operations/shared-asset-dependency-tracking.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/shared-asset-dependency-tracking.md`. Mode deterministic, provider in-house, realization open_source (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| shared-asset-dependency-tracking/record-asset-dependency | command | yes | - | `pt.undecided.shared-model-versioning-convention` draft |
| shared-asset-dependency-tracking/check-asset-notice | query | yes | - | `pt.not-found.shared-asset-dependency-not-found` draft; `pt.undecided.shared-asset-status-not-defined` draft |
| shared-asset-dependency-tracking/propose-dependency-response | command | yes | - | `pt.not-found.shared-asset-dependency-not-found` draft; `pt.undecided.code-side-effects-handover` draft |
| shared-asset-dependency-tracking/approve-dependency-response | command | no | - | - |
| shared-asset-dependency-tracking/decline-dependency-response | command | no | - | - |
| shared-asset-dependency-tracking/list-asset-dependencies | query | no | - | `pt.not-found.shared-asset-dependency-not-found` draft |
| shared-asset-dependency-tracking/record-dependency-risk | command | no | - | `pt.not-found.shared-asset-dependency-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/shared-model-fault-notification/shared-model-fault-warning | consumes | That a model the team adopted has been found faulty or withdrawn by its governing team | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | tech:subdomain/shared-semantic-model-registry | - |

### pt:tools/operations/shared-model-registration

File: `ontologies/product-team/tools/operations/shared-model-registration.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/shared-model-registration.md`. Mode ai-led-human-approved, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| shared-model-registration/list-reusable-models | query | no | - | `pt.not-found.registered-model-not-found` draft |
| shared-model-registration/propose-model-adoption | command | yes | - | `pt.not-found.registered-model-not-found` draft; `pt.undecided.shared-model-versioning-convention` draft |
| shared-model-registration/approve-model-adoption | command | no | - | - |
| shared-model-registration/propose-model-offer | command | yes | - | `pt.undecided.shared-model-registrability-not-defined` draft |
| shared-model-registration/approve-model-offer | command | yes | - | `pt.undecided.shared-model-generalization` draft |
| shared-model-registration/decline-shared-model-proposal | command | no | - | - |
| shared-model-registration/record-model-change-decision | command | yes | - | `pt.undecided.shared-model-versioning-convention` draft |
| shared-model-registration/record-reuse-authorization | command | no | - | - |
| shared-model-registration/record-adoption-decline | command | no | - | `pt.not-found.registered-model-not-found` draft |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| tech:event/semantic-model-registration/model-registered | consumes | That a model is in the registry with its governing team and scope of meaning | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | tech:subdomain/shared-semantic-model-registry | - |
| tech:event/shared-model-adoption-support/candidate-models-found | consumes | Which registered models may fit a part of a team's domain, each with its governing team | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | tech:subdomain/shared-semantic-model-registry | - |
| tech:event/shared-model-adoption-support/adoption-help-given | consumes | That a team adopting a registered model has been given help | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | tech:subdomain/shared-semantic-model-registry | - |
| tech:event/shared-model-fault-notification/proposed-version-notice | consumes | That the governing team of a model the team adopted proposes a new version, before publishing it; comments are advice and nothing waits on them | tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry | tech:subdomain/shared-semantic-model-registry | - |

### pt:tools/operations/strategic-domain-modeling

File: `ontologies/product-team/tools/operations/strategic-domain-modeling.yaml`. Contract: `ontologies/product-team/knowledge-catalog/contracts/strategic-domain-modeling.md`. Mode ai-assisted, provider in-house, realization build (none of the three is approved in this round).

| Operation | Kind | Open | Terms cited that are not decided | Codes not accepted |
|---|---|---|---|---|
| strategic-domain-modeling/propose-domain-model-draft | command | yes | - | `pt.undecided.domain-model-content` draft |
| strategic-domain-modeling/record-domain-model-agreed | command | yes | - | `pt.undecided.domain-model-content` draft |
| strategic-domain-modeling/read-domain-model | query | yes | - | - |

| Event | Direction | Fact | Contract between domains | Counterpart | Pre-check |
|---|---|---|---|---|---|
| pt:event/proposed-ontology-drafting/proposed-ontology-approved | consumes | The proposed ontology: the approved outline of the ontology a new product would start from | pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology | pt:subdomain/new-product-ontology-proposals | - |
| tech:event/domain-modeling-and-context-mapping-method/ontology-method-set | consumes | The domain modeling and context mapping method | tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching | tech:subdomain/ontology-engineering-methods | - |

