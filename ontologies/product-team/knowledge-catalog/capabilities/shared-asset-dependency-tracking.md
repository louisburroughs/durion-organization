---
id: pt:catalog/capability/shared-asset-dependency-tracking
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/shared-asset-dependency-tracking]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - pt:catalog/capability/shared-model-registration
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)
---

# Shared asset dependency tracking

Recording which shared semantic models, generators and validation tooling versions the product ontology depends on, and, when one of them is changed, withdrawn or found faulty, deciding when to act and recording the risk.

## Where it sits

Subdomain **Domain modeling & context mapping**, in the Product Team's **Product Ontology** domain (`pt:subdomain/domain-modeling-context-mapping`). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three other subdomains:

- **Shared semantic model registry** (Technical Team): "the shared models; signals of changes or faults". The context maps carry "shared model registry; originating team governs" (two-way) between it and Domain modeling & context mapping.
- **MCP tool generation** (Technical Team): "source of the generators; signals of changes or faults". The context maps carry "MCP generators" from it to **Contracts & MCP tool catalog**, a subdomain of the same Product Ontology domain.
- **Contracts & MCP tool catalog** (Product Team, same domain): "regeneration of the MCP catalog when a generator changes". Inside one domain the subdomains may share a model.

Validation tooling reaches the team on the row "ontology validation tooling" into **Catalog stewardship & change control** (same domain), whose cross-domain contract is the Technical Team's (`tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`).

## Roles

- **Accountable:** Domain modeler (`pt:role/domain-modeler`).
- **Contributing:** Contract and tool curator (`pt:role/contract-and-tool-curator`; "Record of generator and validation tooling versions, and MCP catalog regeneration after a change"); Product engineer (`pt:role/product-engineer`; "Code-side effects of a changed or withdrawn shared asset").
- **In the journeys, from other roles:** Catalog steward (`pt:role/catalog-steward`), at the assessment of a dependency in `pt:journey/shared-asset-change-response`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**, with a secondary mode **AI-led, human-approved**; provider **in-house**. Reason given there: "Recording versions and detecting changes is programmable; deciding how to respond to a withdrawn or faulty asset needs a role holder's approval."

## Starts when

One of, each from a journey:

- The product's ontology has been built and the shared assets it uses are to be recorded (`pt:journey/existing-product-ontology-build`, stage 23, "Recording of shared asset dependencies", after the reuse of shared models at stage 9, the MCP tool catalog at stage 20 and the indexing and checking of the bundle at stage 22; `pt:journey/initial-ontology-establishment`, stage 20).
- The team has adopted a registered model (`tech:journey/shared-model-reuse`, stage 4, "Recording of the dependency in the product"), or another shared asset (`tech:journey/innovation-adoption-by-a-team`, stage 5; `tech:journey/shared-component-lifecycle`, stage 4).
- The Technical Team notifies a change, withdrawal or fault in a shared asset the product depends on (`pt:journey/shared-asset-change-response`, trigger and stage 2, "Assessment of the dependency"; `tech:journey/shared-model-fault-or-withdrawal`, stage 4; `tech:journey/shared-model-version-update`, stage 4; `tech:journey/ontology-quality-tool-release`, stage 5; `tech:journey/ontology-quality-tool-fault`, stage 4).
- The ontology is prepared for handover (`pt:journey/ontology-handover-readiness`, stage 3, "Review of dependencies and sources").

## Ends when

The dependency record holds each shared semantic model, generator and validation tooling version the product ontology depends on; and, after a notice, the team's approved response is recorded and the record updated (`pt:journey/shared-asset-change-response`, stage 6, "Update of the dependency record"; outcome: "brought back in step with a supported asset").

## Exceptions

Settled by the sources:

- **The team has not adopted the shared model.** No dependency on it is recorded: in `tech:journey/shared-model-reuse` the dependency is recorded (stage 4) after adoption (stage 3), and adoption is approved in Shared model registration.
- **A notice concerns an asset the product does not depend on.** Nothing in the product follows from it.
- **A response to a changed, withdrawn or faulty asset has not been approved.** It is not carried out (graph mode reason: "needs a role holder's approval").
- **A new version of a shared model is released.** The product keeps its recorded version until the team chooses to move: adopting teams move "at their own choice" (`tech:journey/shared-model-version-update`, description).
- **The capability is asked to change the shared asset, the registry or the MCP catalog.** It changes none. The Technical Team supplies the assets and changes nothing in the team's ontology ([product teams stay accountable](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md), point 2); regenerating the MCP catalog sits in Contracts & MCP tool catalog (graph); correcting a catalog entry after a faulty model is Catalog error correction (`tech:journey/shared-model-fault-or-withdrawal`, hands to).
- **The components the product ships.** They are not recorded here: that record is the team's under [the team records the components its product ships](../policies/team-records-the-components-its-product-ships.md), in Product engineering.

Decided 7 December 2026 (steward survey, Product Ontology 16):

- Every new version, fault or withdrawal of an adopted shared model is notified to the team, an ordinary new version included.
- A faulty or withdrawn model stays findable with a warning; the team decides when to act and records the risk if it stays on it for now.
- Recording the dependency after adoption is order only, not a gate.

Not settled; each is an open question:

- What registry statuses mean (faulty, superseded, withdrawn) (1); the Technical Team's to define.
- The versioning convention for shared models (2).
- How code-side effects reach Product engineering (5).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft, application policy): the team records and decides; the Technical Team changes nothing in the team's ontology.
- [The team records the third-party and open-source components its product ships](../policies/team-records-the-components-its-product-ships.md) (Product Team, draft): a different record, kept apart.

It also rests on the Technical Team domain map, Decisions from review, "Who governs shared semantic models?": the building team governs a model, so a change, a new version or a fault comes from that team through the registry.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build`, Building the ontology of an existing product | 23, Recording of shared asset dependencies |
| `pt:journey/initial-ontology-establishment` | 20, Recording of shared asset dependencies |
| `pt:journey/shared-asset-change-response`, Responding to a change in a shared model, generator or validation tool | 2, Assessment of the dependency; 6, Update of the dependency record |
| `pt:journey/ontology-handover-readiness` | 3, Review of dependencies and sources |
| `tech:journey/shared-model-reuse` | 4, Recording of the dependency in the product |
| `tech:journey/shared-model-fault-or-withdrawal` | 4, Correction in each adopting product |
| `tech:journey/shared-model-version-update` | 4, Compatibility re-assessment by each adopter |
| `tech:journey/ontology-quality-tool-release` | 5 |
| `tech:journey/ontology-quality-tool-fault` | 4 |
| `tech:journey/shared-component-lifecycle` | 4 |
| `tech:journey/innovation-adoption-by-a-team` | 5 |

Only the first journey has been taken through phases 5 to 8 for this capability.

## Specification

[`../specifications/shared-asset-dependency-tracking.feature`](../specifications/shared-asset-dependency-tracking.feature)

## Contract

[`../contracts/shared-asset-dependency-tracking.md`](../contracts/shared-asset-dependency-tracking.md) (draft)

## Open questions

1. **Registry statuses.** Statuses for faulty, superseded or withdrawn models are not defined (gap on stage 5 of `tech:journey/shared-model-fault-or-withdrawal`).
2. **Versions.** The versioning convention for registered models is not defined (gap on stage 2 of `tech:journey/shared-model-version-update`); none is recorded for generators or validation tooling either.
3. **Ordinary new versions.** *Decided* (Product Ontology 16): they are notified. Which Technical capability sends the notice is the Technical Team's (gap on stage 3 of the same journey).
4. **Using a withdrawn or faulty asset.** *Decided* (Product Ontology 16): the team decides when to act and records the risk.
5. **Code-side effects.** The Product engineer contributes "Code-side effects of a changed or withdrawn shared asset", but no context-map row carries anything from Domain modeling & context mapping to Product engineering.
6. **Generator notices.** The row "MCP generators" goes into Contracts & MCP tool catalog; whether notices of a changed or faulty generator travel on it, and so reach this capability inside the domain, is not recorded.
7. **Handover.** Whether RAG licences and research consents carry over to a receiving team is a gap on stage 3 of `pt:journey/ontology-handover-readiness`; what the dependency record owes a handover is not recorded.
8. **The roles are candidates.** Who holds "Domain modeler" is a role question, parked in the Management domain map's open questions.
