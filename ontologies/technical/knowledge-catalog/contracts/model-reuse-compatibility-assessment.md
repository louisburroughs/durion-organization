---
id: tech:catalog/contract/model-reuse-compatibility-assessment
status: accepted
steward: tech:role/semantic-registry-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/model-reuse-compatibility-assessment
graph_nodes: [tech:capability/model-reuse-compatibility-assessment]
sources:
  - tech:catalog/capability/model-reuse-compatibility-assessment
  - tech:catalog/specification/model-reuse-compatibility-assessment
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/shared-model-adoption-support
  - tech:catalog/contract/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
---

# Model reuse compatibility assessment: capability contract

Promises a Product Team that may reuse a registered model a method, with AI help, for judging whether the model's domain and meanings are compatible with its product, and a recorded compatibility judgement that is the team's own; and promises that the assessment changes neither the registered model nor the team's ontology, and authorizes no reuse. "Meaning difference" is a *Proposed* name.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The registered model | A model in the registry, with its governing team, version and scope of meaning | Shared semantic model registry (registry entries, cross-domain contract) | no | always |
| The product's terms and domain | The part of the product's domain map, context map and glossary the model would cover | Domain modeling & context mapping, Product Team: Domain modeler (`pt:role/domain-modeler`) | no | always |
| *Proposed.* The compatibility method | How to compare meanings and what to weigh | This capability; criteria from the Ontology methodologist (`tech:role/ontology-methodologist`). Open: no criteria are written (entry, open question 1) | no | always; Open |
| The team's judgement | Compatible, not compatible, or compatible except for named meaning differences | Domain modeler, Product Team | no | to record a judgement |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Meaning differences | Where the model's definitions and the product's terms differ, flagged by an AI agent | Domain modeler; Semantic registry curator (`tech:role/semantic-registry-curator`) | no |
| The compatibility judgement | The adopting team's judgement for a named model (or version) and product, with any meaning differences | Domain modeling & context mapping, Product Team; Shared model adoption support, same subdomain (`tech:catalog/contract/shared-model-adoption-support`, input "The compatibility judgement"). *Proposed:* Open: where it is kept (entry, open question 3) | no |

## Preconditions

1. The registered model is named and in the registry (scenario "The adopting team judges whether a registered model fits its product", Given; `tech:journey/shared-model-reuse`, stage 1).
2. The product's domain is drawn far enough to compare: in this journey, the domain map and *Proposed:* context map (stages 7 and 8 before stage 9).
3. *Proposed.* For a judgement to rest on the method: the compatibility criteria are written. Open (entry, open question 1).

## Guarantees

1. Flagged meaning differences are shown as flags for a person; the compatibility judgement is recorded only from a person's judgement (scenario "The adopting team judges whether a registered model fits its product"; graph mode reason; guidelines rule 5).
2. The judgement is the adopting team's; the method and the Semantic registry curator help and do not decide, and nothing in the team's ontology is changed by the assessment (scenario "The method helps and does not decide"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, points 1 and 2).
3. The registered model is not changed by the assessment; a change to it is for its governing team (scenario "A meaning difference does not change the registered model"; `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`, point 1).
4. A judgement of compatible is never given or taken as authorization to reuse the model (scenario "A compatible model is not thereby authorized for reuse"; guidelines rule 15, Established).

Not promised, because nothing recorded supports it: what "compatible" means beyond the team's judgement; any time limit; that a judgement holds for a later version.

## Error behaviour

Codes marked (existing) are in the Technical Team's `contracts/errors.md`; the others are new and reported in this run's notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The model named is not in the registry | `tech.not-found.registered-model-not-found` (existing) | Nothing is compared or judged | Names a registered model, or searches with Shared model adoption support |
| *Proposed.* The product's terms or domain to compare are not given | `tech.not-ready.product-terms-not-drawn` | Nothing is compared or judged | Draws or names the part of the domain first |
| *Proposed.* A judgement is to rest on compatibility criteria and none are written | `tech.undecided.compatibility-criteria-not-defined` | Differences may still be flagged; no judgement is presented as meeting criteria | Stops and raises the open question (entry, open question 1); the team may still record its own judgement, marked as made without criteria |
| The assessment is asked to change the registered model, decide for the adopting team, change the team's ontology, or adopt the model | `tech.declined.outside-model-reuse-compatibility-assessment` | Nothing is changed or decided for the team (guarantees 2 and 3) | Asks the governing team for a change to the model; adopts in its own ontology |
| *Proposed.* A judgement of compatible is to be used as authorization to reuse | `tech.undecided.model-reuse-authorization-not-defined` | No reuse is authorized by the judgement (guarantee 4) | Stops and raises the open question (entry, open question 2) |
| *Proposed.* A judgement to read is not found | `tech.not-found.compatibility-judgement-not-found` | Nothing changes | Names the model and product, or records a judgement |

## Rules enforced

- `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them` (point 1): guarantee 3.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 and 2): guarantee 2 and `tech.declined.outside-model-reuse-compatibility-assessment`.
- Guidelines rules 5 and 15 (Established; no catalog entry): guarantees 1 and 4.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `tech:capability/shared-model-adoption-support` | requires | `tech:capability/model-reuse-compatibility-assessment` | Adoption help's precondition 3 holds only because the judgement has been made (`tech:catalog/contract/shared-model-adoption-support`); the same edge is reported by that run |
| `pt:capability/shared-model-registration` | requires | `tech:capability/model-reuse-compatibility-assessment` | Adoption holds only on a compatibility judgement made with this method (`pt:catalog/contract/shared-model-registration`, precondition 3); in `tech:journey/shared-model-reuse` the assessment (stage 2) comes before adoption (stage 3). Replaces an earlier `parallel_with` row |
| `pt:capability/bounded-context-mapping` | precedes | `tech:capability/model-reuse-compatibility-assessment` | Journey order (stage 8, then stage 9); precondition 2 names the drawn maps but no recorded rule makes the context map a condition |

## Links

- Capability entry: [`../capabilities/model-reuse-compatibility-assessment.md`](../capabilities/model-reuse-compatibility-assessment.md)
- Specification: [`../specifications/model-reuse-compatibility-assessment.feature`](../specifications/model-reuse-compatibility-assessment.feature)
- Rules: [`shared-semantic-models-are-governed-by-the-team-that-built-them`](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md); [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Decisions from review "Who governs shared semantic models?"
- Cross-domain contracts it relies on: [`shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`](shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (draft, written by the run for Shared model adoption support; it does not yet list this capability, its open question 4).

## Open questions

1. Compatibility criteria (entry, open question 1): precondition 3.
2. Who authorizes reuse (entry, open question 2): guarantee 4 says only what a judgement is not.
3. Where the judgement is kept (entry, open question 3).
4. Re-assessment on a new version depends on an undefined versioning convention (entry, open question 4).
