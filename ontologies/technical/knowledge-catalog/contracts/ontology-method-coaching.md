---
id: tech:catalog/contract/ontology-method-coaching
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/ontology-method-coaching
graph_nodes: [tech:capability/ontology-method-coaching]
sources:
  - tech:catalog/capability/ontology-method-coaching
  - tech:catalog/specification/ontology-method-coaching
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/contract/knowledge-graph-and-catalog-method
  - tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - guidelines/product-ontology/README.md
---

# Ontology method coaching: capability contract

Promises a Product Team that asks coaching in applying Durion's approved ontology engineering methods to its own ontology, with the team doing the work and staying accountable; and promises that coaching decides, approves, changes or requires nothing in the team's ontology. "Coaching request", "coaching engagement" and "method lesson" are *Proposed* names.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed:* A coaching request | Which method, and on what problem in the team's ontology | Domain modeling & context mapping, Product Team: Domain modeler (`pt:role/domain-modeler`) or Catalog steward (`pt:role/catalog-steward`). *Proposed:* Open: no intake is defined (entry, open question 1) | no | always |
| The approved method | The approved version of the method the team asks about | Ontology engineering methods (e.g. `tech:catalog/contract/knowledge-graph-and-catalog-method`, guarantee 1) | no | always |
| What the team shows of its ontology | The parts of its ontology the team chooses to work through with the coach | The Product Team; stays with it | no | when the team chooses |
| Pointers to registered models | Registered models that may bear on the team's problem | Semantic registry curator (`tech:role/semantic-registry-curator`), Shared semantic model registry | no | when one may fit |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Coaching on the method | What the approved method asks of the team, applied to the team's problem; the team decides | Domain modeler and Catalog steward, Product Team (cross-domain contract for "ontology methods, coaching") | no |
| *Proposed.* The coaching engagement record | That a team was coached, on which method and problem | Ontology methodologist (`tech:role/ontology-methodologist`), Ontology engineering methods | no |
| *Proposed.* Method lessons | What the coaching showed about the method itself, for method improvement | Ontology methodologist, for Ontology practice assessment. Open: what of the team's ontology a lesson may hold (entry, open question 2) | no |

## Preconditions

1. The team has asked for coaching (scenario "The team is coached and does the work itself", Given; *Coaching a Product Team on its ontology*, trigger). *Proposed:* Open: how a request is taken in (entry, open question 1).
2. The method coached on has an approved version (scenario "Only approved methods are coached as the method"; `tech:catalog/contract/knowledge-graph-and-catalog-method`, guarantee 1).

## Guarantees

1. The team applies the method to its own ontology and stays accountable for it; coaching does the team's work for it in no part (scenario "The team is coached and does the work itself"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`, point 1).
2. Coaching decides, approves, writes or changes nothing in the team's ontology; every choice is the team's under its own decision rights (scenario "Coaching decides nothing in the team's ontology"; guidelines rule 5; same policy, point 2).
3. Coaching is no condition of the team's work; nothing waits on, or is approved by, the Technical Team (scenario "Coaching is not a condition of the team's work"; context-map design rules; Technical context map, section 2, open host service).
4. A pointer to a registered model is a pointer only: fit is judged with the model reuse compatibility method and the model stays governed by the team that built it (scenario "A pointer to a registered model is not adoption"; `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them`, point 1).
5. Only an approved method version is coached as the method (scenario "Only approved methods are coached as the method").

Not promised, because nothing recorded supports it: any response time; that coaching is available on every method; that an AI agent answers any question unattended (limits not set).

## Error behaviour

Codes are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Coaching is asked on a method that has no approved version | `tech.not-ready.ontology-method-not-offered` | No drafted revision is coached as the method (guarantee 5) | Waits, or asks for coaching on an approved method |
| The coach is asked to decide, approve, change or build part of the team's ontology, or to make something a condition of the team's work | `tech.declined.outside-ontology-method-coaching` | Nothing in the team's ontology is decided, approved, changed or required (guarantees 1 to 3) | The team decides in its own decision rights and catalog stewardship |
| *Proposed.* A coaching request is to be taken in and no intake is defined | `tech.undecided.coaching-request-intake-not-defined` | The request is not lost; nothing is promised on an assumed service level | The Ontology methodologist raises the open question (entry, open question 1) |
| *Proposed.* A method lesson is to hold content of the team's ontology | `tech.undecided.coaching-lessons-content-not-agreed` | The lesson is recorded about the method only; nothing of the team's ontology is kept on an assumption | Raises the open question (entry, open question 2) |
| *Proposed.* An AI agent is to answer a method question with no person present and no limits are set, or the question lies outside them | `tech.undecided.unattended-method-answer-limits-not-set` | No unattended answer is given outside set limits | A person answers; raises the open question (entry, open question 3) |
| *Proposed.* A coaching engagement to read or add a lesson to is not found | `tech.not-found.coaching-engagement-not-found` | Nothing changes | Names the engagement |

## Rules enforced

- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies` (points 1 to 3): guarantees 1 to 3 and `tech.declined.outside-ontology-method-coaching`.
- `tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them` (point 1): guarantee 4.
- Guidelines rule 5 (Established) and the context-map design rules (no catalog entry): guarantees 2 and 3.

## Related capabilities

Edges to other capabilities of `pt:journey/existing-product-ontology-build` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/work-planning` | precedes | `tech:capability/ontology-method-coaching` | Journey order (stage 2, then stage 3). Not `requires`: no precondition here rests on the team's plan |
| `tech:capability/knowledge-graph-and-catalog-method` | parallel_with | `tech:capability/ontology-method-coaching` | Both used at stage 3, "Coaching in the ontology methods", with no order given (written in the graph's direction) |
| `tech:capability/ontology-method-coaching` | precedes | `pt:capability/ontology-bundle-setup` | Journey order (stage 3, then stage 4). Not `requires`: coaching is no condition of the team's work (guarantee 3) |

## Links

- Capability entry: [`../capabilities/ontology-method-coaching.md`](../capabilities/ontology-method-coaching.md)
- Specification: [`../specifications/ontology-method-coaching.feature`](../specifications/ontology-method-coaching.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md); [`shared-semantic-models-are-governed-by-the-team-that-built-them`](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md)
- Decisions: Technical domain map, Knowledge Engineering ("Each Product Team remains accountable for its own ontology").
- Cross-domain contracts it relies on: [`ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching`](ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md) (draft).

## Open questions

1. Intake of a coaching request (entry, open question 1): precondition 1.
2. What a method lesson may hold of the team's ontology, and on whose consent (entry, open question 2).
3. Limits of unattended answers (entry, open question 3).
4. Whether a lesson reaches Ontology practice assessment as an input: the journey names that stage; no rule says how.
