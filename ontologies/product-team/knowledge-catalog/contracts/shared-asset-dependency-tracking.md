---
id: pt:catalog/contract/shared-asset-dependency-tracking
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/shared-asset-dependency-tracking
graph_nodes: [pt:capability/shared-asset-dependency-tracking]
sources:
  - pt:catalog/capability/shared-asset-dependency-tracking
  - pt:catalog/specification/shared-asset-dependency-tracking
  - pt:catalog/contract/shared-model-registration
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)
  - pt:catalog/policy/team-records-the-components-its-product-ships
---

# Shared asset dependency tracking: capability contract

Promises the team a record of each shared semantic model, MCP generator and validation tooling version its product ontology depends on, that every notice of a change, withdrawal or fault in one of them is matched to that record and put to the Domain modeler, and that no response is carried out until approved. It promises that it changes no shared asset, no registry and no MCP catalog itself. It sits in **Domain modeling & context mapping** (Product Team, Product Ontology domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| An adopted model | That a registered model, in a version, is part of the product's model | Domain modeling & context mapping (Shared model registration, `pt:capability/shared-model-registration`) | no | to record a shared-model dependency |
| The generator and validation tooling versions used | Which MCP generator and which validation tooling release the product ontology was generated and checked with | Contract and tool curator, Contracts & MCP tool catalog (same domain); Catalog stewardship & change control (same domain) | no | to record those dependencies |
| A notice about a shared asset | That a shared model, a generator or validation tooling is changed, withdrawn or found faulty, or has a new version; every new version, fault or withdrawal of an adopted shared model is notified (Product Ontology 16) | Shared semantic model registry, *Proposed:* MCP tool generation, Ontology quality & validation tooling (Technical Team) | no | to start a response |
| The Domain modeler's approval or refusal | Whether a proposed response goes ahead | Domain modeler | no | to carry out a response |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The dependency record | Each shared asset the product ontology depends on, with its version | Domain modeling & context mapping; Contract and tool curator; Catalog steward | no |
| The parts affected by a notice | Which parts of the product ontology depend on the asset named in a notice | Domain modeler; Contract and tool curator; Catalog steward | no |
| A proposed response | What the team would do: move to a version, adapt the model, regenerate, or stay | Domain modeler | no |
| The recorded risk | When the team stays on a faulty or withdrawn asset for now, the risk it accepts and when it will act (Product Ontology 16) | Domain modeling & context mapping; Catalog steward | no |
| A changed generator to regenerate from | That the MCP catalog is to be regenerated with a changed generator | Contracts & MCP tool catalog (same domain; `pt:capability/mcp-catalog-generation`) | no |
| *Proposed.* Code-side effects | What a changed or withdrawn asset means for the product's code | Open: no context-map row carries it to Product engineering (open question 5) | no |

## Preconditions

1. A dependency on a shared model is recorded after its adoption in Shared model registration; this is order only, not a gate on recording (scenario "The shared assets the ontology depends on are recorded with their versions"; `tech:journey/shared-model-reuse`, stages 3 and 4; Product Ontology 16).
2. To match a notice: the dependency record holds the asset it names (scenario "A notice about a shared asset is matched to the dependency record").
3. To carry out a response: the Domain modeler has approved it (scenario "A response to a changed, withdrawn or faulty asset is carried out only once approved"; graph mode reason).

## Guarantees

1. The dependency record holds each shared asset the product ontology depends on, with its version (scenario "The shared assets the ontology depends on are recorded with their versions").
2. A notice about an asset in the record is matched to the parts that depend on it and put to the Domain modeler (scenario "A notice about a shared asset is matched to the dependency record").
3. No response is carried out, and the record is unchanged, until the Domain modeler approves it (scenario "A response to a changed, withdrawn or faulty asset is carried out only once approved").
4. The record keeps the version the product uses until the team's decision to move is approved (scenario "The product keeps its recorded version until the team chooses to move").
5. A changed generator is passed to Contracts & MCP tool catalog for regeneration; the capability regenerates nothing (scenario "A changed generator is passed on for regeneration of the MCP catalog").
6. It changes no shared asset and nothing in the Technical Team's registry or tooling (capability entry, Exceptions; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, point 2; no scenario).
7. Every notice of a new version, fault or withdrawal of an adopted asset is matched and put to the Domain modeler, ordinary new versions included (scenario "Every new version, fault or withdrawal is put to the team"; Product Ontology 16).
8. A faulty or withdrawn model the product depends on stays findable in the record with a warning; the team decides when to act, and if it stays on the asset for now, the risk is recorded (scenario "A faulty or withdrawn model stays findable with a warning and the team records the risk"; Product Ontology 16).

## Error behaviour

Codes marked (new) are reported in the run's notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A notice names an asset the record does not hold, or a dependency is asked for and none is recorded | `pt.not-found.shared-asset-dependency-not-found` (new) | Nothing in the product follows from it | Check the asset and version; if the product does use it, record the dependency |
| A response is relied on before the Domain modeler has approved it | `pt.not-ready.dependency-response-not-approved` (new) | Nothing is carried out; the record is unchanged (guarantee 3) | Put the response to the Domain modeler |
| The Domain modeler does not approve a proposed response | `pt.declined.dependency-response-not-approved` (new) | Nothing is carried out | Propose another response |
| The capability is asked to change a shared asset, the registry, the tooling or the MCP catalog | `pt.not-permitted.dependency-tracking-changes-no-shared-asset` (new) | Nothing is changed (guarantees 5 and 6) | Take a change to the asset to its governing team or the Technical Team; regeneration to Contracts & MCP tool catalog |
| *Proposed.* A notice's status (faulty, superseded, withdrawn) is to be acted on and no status is defined | `pt.undecided.shared-asset-status-not-defined` (new) | The record is unchanged | Stop and raise the open question (open question 1) |
| *Proposed.* A version must be recorded or compared and no convention exists | `pt.undecided.shared-model-versioning-convention` (new, shared with Shared model registration) | No version is recorded on an assumption | Stop and raise the open question (open question 2) |
| The team stays on a faulty or withdrawn asset and no risk is recorded | `pt.not-ready.dependency-risk-not-recorded` | The decision to stay is not recorded as taken (guarantee 8) | Record the risk and when the team will act |
| *Proposed.* Code-side effects are to be passed to Product engineering | `pt.undecided.code-side-effects-handover` (new) | Nothing crosses on an unrecorded link | Stop and raise the open question (open question 5) |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 6 and the error `pt.not-permitted.dependency-tracking-changes-no-shared-asset`.
- Guarantee 4 rests on `tech:journey/shared-model-version-update` ("at their own choice"); guarantee 3 on the decided scenario "A response to a changed, withdrawn or faulty asset is carried out only once approved". No catalog policy states either.

## Related capabilities

Both are typed edges in the Product Team graph. Edges to capabilities of `pt:journey/existing-product-ontology-build` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/shared-model-registration` | precedes | `pt:capability/shared-asset-dependency-tracking` | Order only (Product Ontology 16), in place of the earlier proposed `requires`: stage 9 before stage 23, and in `tech:journey/shared-model-reuse` adoption (stage 3) before the dependency record (stage 4) |
| `pt:capability/shared-asset-dependency-tracking` | triggers | `pt:capability/mcp-catalog-generation` | An approved response to a changed generator is passed on for regeneration (guarantee 5); graph: "regeneration of the MCP catalog when a generator changes" |

## Links

- Capability entry: [`../capabilities/shared-asset-dependency-tracking.md`](../capabilities/shared-asset-dependency-tracking.md)
- Specification: [`../specifications/shared-asset-dependency-tracking.feature`](../specifications/shared-asset-dependency-tracking.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical Team domain map, Decisions from review, "Who governs shared semantic models?"; steward survey, Product Ontology 16 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling`](../../../technical/knowledge-catalog/contracts/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling.md) (Technical Team) for validation tooling. `tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry` and `tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators` (Technical Team) carry those rows; no row carries code-side effects to Product engineering (reported in the run's notes).

## Open questions

1. Registry statuses for faulty, superseded or withdrawn models are not defined; the decision (Product Ontology 16) asks only that such models stay findable with a warning. The statuses are the Technical Team's (Shared semantic model registry). Kept open by the third open register (pt3-043.10, 10 December 2026): `pt.undecided.shared-asset-status-not-defined` stays until the registry statuses are defined; when they are, they are mapped here and the code retires. A Technical Team proposal (`current`, `superseded`, `faulty`, `withdrawn`) is not decided.
2. No versioning convention is defined for shared models, generators or validation tooling. Kept open by the third open register (pt3-043.11): `pt.undecided.shared-model-versioning-convention` stays until Standards approves a convention the Technical Team proposes (a three-part version is only a proposal).
3. *Decided* (Product Ontology 16): every new version is notified (guarantee 7); which Technical capability sends an ordinary version notice is the Technical Team's.
4. *Decided* (Product Ontology 16): the team decides when to act and records the risk (guarantee 8).
5. How code-side effects reach Product engineering: no context-map row from Domain modeling & context mapping.
6. Whether notices of a changed or faulty generator travel on the row "MCP generators" into Contracts & MCP tool catalog.
7. What the dependency record owes a handover of the ontology (`pt:journey/ontology-handover-readiness`, stage 3).
8. Guarantee 6 has no scenario.
