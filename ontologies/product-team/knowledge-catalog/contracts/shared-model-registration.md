---
id: pt:catalog/contract/shared-model-registration
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/shared-model-registration
graph_nodes: [pt:capability/shared-model-registration]
sources:
  - pt:catalog/capability/shared-model-registration
  - pt:catalog/specification/shared-model-registration
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - guidelines/product-ontology/02-lifecycle.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 15)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 6)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-063, P-33)
---

# Shared model registration: capability contract

Promises the team that a registered model is adopted into its product only once its domain and meanings are judged compatible and the Domain modeler approves, and that a model the team built is offered to the shared registry only with the team named as its governing team. It promises that registration moves neither governance nor accountability to the Technical Team, and that the team never changes a shared model it does not govern. It sits in **Domain modeling & context mapping** (Product Team, Product Ontology domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A registered model | A model in the registry, with its governing team, version and scope of meaning | Shared semantic model registry, Technical Team (row "shared model registry; originating team governs") | no | to adopt |
| The compatibility judgement | Whether the model's domain and meanings are compatible with the product's | Domain modeler, using the Technical Team's method (`tech:capability/model-reuse-compatibility-assessment`) | no | to adopt |
| A model the team built | A part of the product's model the team originated, with its meaning | Domain modeling & context mapping (Domain modeler) | no | to offer |
| Its consistency with the approved catalog | Whether the model matches the team's approved meaning | Catalog steward, Catalog stewardship & change control (same domain) | no | to offer |
| A proposed change to a model the team governs | A change put forward by the team, an adopting team or the Technical Team | Domain modeler; Shared semantic model registry, Technical Team | no | to govern |
| The notice of a proposed version | That the governing team of a model this team adopted proposes a new version, before publishing it; this team's comments are advice and nothing waits on them | Shared semantic model registry, Technical Team (`tech:capability/shared-model-fault-notification`, operation `issue-proposed-version-notice`; event `tech:event/shared-model-fault-notification/proposed-version-notice`), on the row "shared model registry; originating team governs" (fourth open register, tech4-063; guarantee 9) | no | when a model the team adopted has a proposed new version |
| The Domain modeler's approval or refusal | Whether an offer, an adoption or a change goes ahead | Domain modeler | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed adoption, offer or change | Prepared by AI or a member, not yet approved; it changes nothing | Domain modeler | no |
| An adopted model | That a registered model, in a version, is part of the product's model | Domain modeling & context mapping; Shared asset dependency tracking (same subdomain) for the dependency record; Shared semantic model registry for its record of adoptions (`tech:capability/model-adoption-record`) | no |
| A model offered for registration | The model, with this team named as its governing team | Shared semantic model registry, Technical Team (`tech:capability/semantic-model-registration`) | no |
| The governing team's decision on a change | Whether a model the team governs changes, and the new version if it does | Shared semantic model registry, Technical Team | no |
| A decision not to adopt, with its reason | That the team decided not to adopt a registered model, and why; only when the team chooses to share it (Knowledge Engineering 6) | Shared semantic model registry, Technical Team (`tech:capability/model-adoption-record`) | no |
| The governing team's authorization of reuse | Whether another Durion product may reuse a model this team governs (Product Ontology 15) | The asking team; Shared semantic model registry, Technical Team. *Proposed:* Open: no row names it. Intellectual property support (Business Support) advises, on the two-way row "Advice on authorizing reuse of a registered model" | no |

## Preconditions

1. To offer a model: this team built it (scenario "The team offers a model it built, as its governing team"; Technical Team domain map, Decisions from review).
2. To offer a model: its meaning has been approved and it is consistent with the team's approved catalog (same scenario and "A model is not offered before its meaning is approved"; the Catalog steward's contribution in the graph; Product Ontology 2).
3. To adopt a model: its domain and meanings have been judged compatible with the product's (scenarios "A registered model is adopted only once it is judged compatible" and "A registered model judged not compatible is not adopted"; guide 2, Established).
4. For any offer, adoption or change: the Domain modeler has approved it (scenario "Nothing is offered or adopted without the Domain modeler's approval"; graph mode reason).

## Guarantees

1. A model is adopted only when judged compatible, and the adoption is passed on for the product's dependency record (scenario "A registered model is adopted only once it is judged compatible").
2. A model judged not compatible is not adopted (scenario "A registered model judged not compatible is not adopted").
3. A model offered names this team as its governing team (scenario "The team offers a model it built, as its governing team").
4. Registration moves no governance and no accountability to the Technical Team (scenarios "The team offers a model it built, as its governing team" and "A change to a model the team governs is the team's decision"; `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`).
5. Nothing is offered, adopted or changed without the Domain modeler's approval (scenario "Nothing is offered or adopted without the Domain modeler's approval").
6. Whether a model the team governs changes is the team's decision; the team never changes a shared model another team governs (scenario "A change to a model the team governs is the team's decision"; Technical Team domain map, Decisions from review).
7. Reuse of a model this team governs by another Durion product is authorized or refused by this team, with Intellectual property support advising, and the authorization assigns no intellectual property (scenario "Reuse of a model inside Durion is authorized by its governing team"; Product Ontology 15).
8. A decision not to adopt a registered model reaches the registry only when the team chooses to share it, and then with its reason; nothing is sent by default (scenario "A decision not to adopt is shared only by the team's choice"; Knowledge Engineering 6).
9. Before it publishes a new version of a model it governs, the team notifies every team that recorded the model as adopted, through the registry's notification (Product Ontology 16). Adopters' comments are advice; nothing waits for their approval (scenario "Adopters are notified before a new version, and their comments are advice"; third open register, pt3-043.9, 10 December 2026; context-map design rule: no routine approval gate between Product Teams).

## Error behaviour

Codes marked (new) are reported in the run's notes for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A model is to be offered that this team did not build | `pt.not-permitted.model-not-built-by-team` (new) | Nothing is offered (precondition 1) | The team that built it may offer it |
| A model is to be offered that is not consistent with the approved catalog | `pt.not-ready.offered-model-not-in-approved-catalog` (new) | Nothing is offered (precondition 2) | Take the model's meaning through approval first |
| A model is to be adopted and its compatibility has not been judged | `pt.not-ready.model-compatibility-not-judged` (new) | Nothing is adopted (precondition 3) | Judge compatibility with the Technical Team's method |
| A model judged not compatible is proposed for adoption | `pt.declined.shared-model-not-compatible` (new) | Nothing is adopted (guarantee 2) | Model that part of the domain within the product |
| An offer, adoption or change is relied on before the Domain modeler has approved it | `pt.not-ready.shared-model-proposal-not-approved` (new) | Nothing is offered, adopted or changed (guarantee 5) | Put it to the Domain modeler |
| The Domain modeler does not approve an offer, adoption or change | `pt.declined.shared-model-proposal-not-approved` (new) | Nothing is offered, adopted or changed | Change the proposal, or leave it |
| *Proposed.* A registered model is asked for and the registry holds none | `pt.not-found.registered-model-not-found` (new) | Nothing is adopted | Check which model is meant, or model it within the product |
| The team is to change a shared model another team governs | `pt.not-permitted.shared-model-changed-only-by-governing-team` (new) | The model is unchanged (guarantee 6) | Put the change to the governing team |
| A model is to be offered before its meaning is approved | `pt.not-ready.offered-model-not-in-approved-catalog` | Nothing is offered (precondition 2) | Put the meaning for approval first |
| *Proposed.* Whether a model is registrable must be said and no criteria exist | `pt.undecided.shared-model-registrability-not-defined` (new) | The offer stands as made; nothing is assumed registered | Stop and raise the open question (open question 3) |
| *Proposed.* The Technical Team's generalization would change an offered model's terms | `pt.undecided.shared-model-generalization` (new) | The model is unchanged | Stop and raise the open question (open question 4) |
| *Proposed.* A version of a model must be named and no convention exists | `pt.undecided.shared-model-versioning-convention` (new) | No version is named on an assumption | Stop and raise the open question (open question 5) |

## Rules enforced

- `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 2: precondition 1 and guarantees 3 and 6; the errors `pt.not-permitted.model-not-built-by-team` and `pt.not-permitted.shared-model-changed-only-by-governing-team`.
- `tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies`: guarantee 4.
- Knowledge Engineering 6 (Technical Team, steward survey): guarantee 8.
- Precondition 3 and guarantee 2 rest on guide 2, "Reuse across products" (*Established*); no catalog policy states it.

## Related capabilities

Both are typed edges in the Product Team graph. Edges to capabilities of `pt:journey/existing-product-ontology-build` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/shared-model-registration` | requires | `tech:capability/model-reuse-compatibility-assessment` | Adoption holds only on a compatibility judgement made with its method (precondition 3); in `tech:journey/shared-model-reuse` compatibility assessment (stage 2) comes before adoption (stage 3) |
| `pt:capability/shared-model-registration` | parallel_with | `tech:capability/shared-model-adoption-support` | Both at stage 9, "Reuse of shared semantic models" |

The edge `pt:capability/shared-model-registration` precedes `pt:capability/shared-asset-dependency-tracking` (order only, Product Ontology 16) is reported in the [shared asset dependency tracking contract](shared-asset-dependency-tracking.md).

## Links

- Capability entry: [`../capabilities/shared-model-registration.md`](../capabilities/shared-model-registration.md)
- Specification: [`../specifications/shared-model-registration.feature`](../specifications/shared-model-registration.feature)
- Rules: [`one-register-of-recommendations-and-adoptions`](../../../technical/knowledge-catalog/policies/one-register-of-recommendations-and-adoptions.md), [`product-teams-stay-accountable-for-their-ontologies`](../../../technical/knowledge-catalog/policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical Team domain map, Decisions from review, "Who governs shared semantic models?"; steward survey, Product Ontology 2 and 15 (`ontologies/product-team/domain-models/decisions-steward-survey.md`); Knowledge Engineering 6 (Technical Team); third open register pt3-043.9; fourth open register tech4-063 and P-33.
- Cross-domain contracts it relies on: [`shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry`](../../../technical/knowledge-catalog/contracts/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry.md) (Technical Team, draft) carries the registry-to-team direction of the row "shared model registry; originating team governs", including the notice of a proposed version (tech4-063). That contract covers both directions of the two-way row (its Required section) and is governed by the Shared semantic model registry.

## Open questions

1. *Decided* (Product Ontology 15): the governing team authorizes reuse inside Durion, with Intellectual property support advising (guarantee 7). Which row carries the authorization is open; Intellectual property support advises on the two-way row "Advice on authorizing reuse of a registered model".
2. *Decided* (third open register, pt3-043.9, 10 December 2026): by notice through the registry to every recorded adopter before a new version is published; comments are advice and nothing waits for approval (guarantee 9). `pt.undecided.reusers-consultation-before-change` retires with no replacement; the gap on stage 5 of `pt:journey/shared-model-contribution` can be removed. *Decided (fourth open register, tech4-063, 11 December 2026):* the Technical Team's `shared-model-fault-notification` sends the notice by its operation `issue-proposed-version-notice`; this capability receives it as an input when the team is an adopter (Inputs, "The notice of a proposed version").
3. What makes a model registrable (gap on stage 3 of `tech:journey/shared-model-registration`).
4. Whether generalization of a model's terms by the Technical Team changes the model (gap on stage 2 of the same journey).
5. The versioning convention for registered models (gap on stage 2 of `tech:journey/shared-model-version-update`). Kept open by the third open register (pt3-043.11): it waits on a convention the Technical Team proposes and Standards approves; `pt.undecided.shared-model-versioning-convention` stays until then. *In part (fourth open register, P-33, The Board, 11 December 2026; draft):* a minor version adds meaning existing adopters can ignore (a new concept, relationship or optional property); a patch changes no meaning (wording, a typo, an example, a source, formatting); a major step is any change of meaning. The convention as a whole still waits on Standards.
6. *Settled:* the registry's contract covers both directions and the registry governs it (that contract, Owner).
7. *Decided* (Product Ontology 2): a model is offered only after its meaning is approved (precondition 2).
