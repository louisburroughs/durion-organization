---
id: tech:catalog/contract/reference-architecture-publication
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: tech:capability/reference-architecture-publication
graph_nodes: [tech:capability/reference-architecture-publication]
sources:
  - tech:catalog/capability/reference-architecture-publication
  - tech:catalog/specification/reference-architecture-publication
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/contract/observability-pattern-design
  - tech:catalog/contract/architecture-demonstration
  - tech:catalog/contract/recommendation-and-adoption-register
  - tech:catalog/contract/reference-architectures-patterns-to-product-engineering-reference-architectures
  - pt:catalog/contract/architecture-and-framework-selection
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
---

# Reference architecture publication: capability contract

Promises every Product Team's Product engineering that a reference architecture is published only once the Reference architect has vouched that it is proven, and only with its approved observability pattern and a confirmed demonstration; and promises that a published architecture is advice that binds no team, needs no exception to depart from, and records no adoption. Written for `tech:journey/reference-architecture-lifecycle`, stage 4. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The proven work | The pattern proven in a product, an experiment or a technology transfer that the architecture is assembled from | Reference architectures & patterns, same subdomain (Pattern catalog curation, journey stage 1). Open: whether it must be a catalogued pattern (entry, open question 6) | no | always |
| The confirmed demonstration | That the architecture's demonstration honestly shows its value | Reference architectures & patterns (Architecture demonstration, journey stage 2) | no | always (entry, Exceptions; for the steward, open question 2) |
| The observability pattern | How a team can observe the architecture once running, approved | Reference architectures & patterns (Observability pattern design, journey stage 3) | no | always (entry, Exceptions; for the steward, open question 2) |
| The shared frameworks and components named | Which maintained frameworks and components the architecture names | Component maintainer (`tech:role/component-maintainer`), Reusable frameworks & components (same domain, shared kernel) | no | when the architecture names shared components |
| The design system and accessibility elements | The design system and accessibility elements of the front-end layers | Design system steward (`tech:role/design-system-steward`), Design systems & UX practices (same domain, shared kernel) | no | when the architecture has front-end layers |
| The Reference architect's decision | That the drafted architecture is proven, or a decline | Reference architect (`tech:role/reference-architect`) | no | always, before anything is published |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted reference architecture, awaiting the Reference architect | The architecture assembled with AI from the proven work, with its observability pattern | Reference architect | no |
| A published reference architecture | An architecture vouched for as proven, with its observability pattern, that teams can adopt by choice | Product engineering, every Product Team (context-map rows "reference architectures"; cross-domain contract, Exposed) | no |
| That nothing is published | That the draft was declined or is not vouched for | Reference architect; recorded in Reference architectures & patterns | no |

## Preconditions

1. A drafted reference architecture exists, assembled from proven work (graph mode reason; first and second scenarios, Given).
2. The architecture has an approved observability pattern (third scenario; journey outcome; Technical context map, "Architectures include how to observe them"; made true by Observability pattern design, guarantee 1).
3. The architecture's demonstration has been confirmed (third scenario; journey outcome "published, demonstrated"; made true by Architecture demonstration, guarantee 3).
4. For publication: the Reference architect has vouched that it is proven (first scenario; graph mode reason). Open: what counts as proven (entry, open question 1).
5. For an architecture to be read as published: it has been published (guarantee 1).

## Guarantees

1. A vouched-for architecture is published, with its observability pattern, for every Product Team's Product engineering ("A reference architecture is published once the Reference architect vouches that it is proven"; context-map rows "reference architectures").
2. A draft that is not vouched for, or is declined, is not published, and the architectures already published are unchanged ("A drafted architecture that is not vouched for, or is declined, is not published").
3. No architecture is published without its approved observability pattern and a confirmed demonstration ("An architecture is not published without how to observe it and a confirmed demonstration").
4. A published architecture is advice: it requires nothing of any team, a team may adopt, adapt or not use it, departing from it needs no exception, and only a standard approved in Standards binds ("A published reference architecture is advice, and each team chooses its own architecture"; Technical domain map, purpose and Decisions from review; `pt:catalog/contract/architecture-and-framework-selection`, precondition 2).
5. Publishing records no recommendation and no adoption in the register, and the Technical Team builds or runs nothing in a product (same scenario; `tech:catalog/policy/one-register-of-recommendations-and-adoptions`, point 1; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; Technical domain map, scope decision "Architecture & platform services").

Not promised, because nothing recorded supports it: that a published architecture is withdrawn when superseded, or that adopting teams are told (entry, open question 3); what a published architecture contains (entry, open question 4); that it is entered in the register (entry, open question 5).

## Error behaviour

`tech.not-ready.demonstration-not-confirmed`, `tech.undecided.proven-in-use-not-defined` and `tech.undecided.what-counts-as-a-recommendation` exist in the Technical `errors.md`; the others are new and are reported in the run notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A reference architecture is drafted, published or read and none is recorded by that name | `tech.not-found.reference-architecture-not-found` | Nothing changes | Checks which reference architecture is meant |
| An architecture is to be published and has no approved observability pattern (precondition 2) | `tech.not-ready.reference-architecture-observability-pattern-missing` | Nothing is published (guarantee 3) | Has the pattern designed and approved (Observability pattern design) |
| An architecture is to be published and its demonstration has not been confirmed (precondition 3) | `tech.not-ready.demonstration-not-confirmed` (existing) | Nothing is published (guarantee 3) | Waits for the Reference architect's confirmation in Architecture demonstration |
| An architecture is to be published, or is read as published, and the Reference architect has not vouched for it (precondition 4) | `tech.not-ready.reference-architecture-not-vouched` | Nothing is published (guarantee 2) | Puts the draft to the Reference architect |
| The Reference architect declines a drafted architecture | `tech.declined.reference-architecture-not-accepted` | Nothing is published; architectures already published are unchanged (guarantee 2) | Redrafts, or leaves it |
| A drafted architecture is vouched for, declined or read and none exists | `tech.not-found.reference-architecture-draft-not-found` | Nothing changes | Has the architecture drafted first |
| Published architectures are asked for and none has been published | `tech.not-found.no-reference-architecture-published` | Nothing is returned; no draft is returned in its place | The team carries on with its own architecture choice |
| The capability is asked to require a team to adopt an architecture, to treat one as binding, to grant or require an exception for departing from it, or to record an adoption | `tech.declined.reference-architecture-is-not-a-requirement` | Nothing is required, granted or recorded (guarantees 4 and 5) | Requirements come only from standards approved in Standards; adoptions go to the Recommendation and adoption register |
| The capability is asked to choose a product's architecture, or to build or run it in a product | `tech.declined.product-architecture-is-chosen-by-the-product-team` | Nothing is chosen, built or run (guarantees 4 and 5) | The Product Team chooses in Architecture and framework selection |
| An architecture is to be vouched for and it is needed what counts as proven, or whether a sandbox demonstration is enough | `tech.undecided.proven-in-use-not-defined` (existing) | The draft stays a draft | Stops and raises the open question (entry, open question 1) |
| A published architecture is to be withdrawn as superseded, or its adopting teams told | `tech.undecided.reference-architecture-retirement-not-defined` | Nothing is withdrawn; the architecture stays published | Stops and raises the open question (entry, open question 3) |
| It is needed whether a published architecture is a recommendation the register holds | `tech.undecided.what-counts-as-a-recommendation` (existing) | Nothing is entered on an assumption | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 5 and `tech.declined.product-architecture-is-chosen-by-the-product-team`.
- [tech:catalog/policy/one-register-of-recommendations-and-adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (point 1): guarantee 5 and `tech.declined.reference-architecture-is-not-a-requirement`.
- "Demonstrate, don't police" and "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map; no catalog entry): guarantee 4.
- "Product Teams are customers ... never routine approval gates" (repository context-map rules; no catalog entry): guarantee 4.
- The candidate mode (graph mode reason): preconditions 1 and 4, guarantees 1 and 2. The candidate journey outcome: preconditions 2 and 3, guarantee 3. Candidates, not rules.

## Related capabilities

Edges to other capabilities of `tech:journey/reference-architecture-lifecycle`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Reference architecture publication | requires | Observability pattern design (`tech:capability/observability-pattern-design`) | Precondition 2 holds only because Observability pattern design approved a pattern (its guarantee 1) |
| Reference architecture publication | requires | Architecture demonstration (`tech:capability/architecture-demonstration`) | Precondition 3 holds only because Architecture demonstration confirmed the demonstration (its guarantee 3) |
| Reference architecture publication | precedes | Architecture and framework selection (`pt:capability/architecture-and-framework-selection`) | Order only: stage 4 before stage 5. Not `requires`: that contract takes reference architectures "when they exist" |
| Reference architecture publication | precedes | Recommendation and adoption register (`tech:capability/recommendation-and-adoption-register`) | Order only: stage 4 before stage 5. Not `triggers`: whether a reference architecture is a recommendation is undecided |

Not reported: an edge from Pattern catalog curation (stage 1), since whether the architecture must draw on a catalogued pattern is open (entry, open question 6); and edges to Portability pattern capture, Sandbox provisioning and Observability pattern adoption, since no source shows them giving this capability anything directly.

## Links

- Capability entry: [`../capabilities/reference-architecture-publication.md`](../capabilities/reference-architecture-publication.md)
- Specification: [`../specifications/reference-architecture-publication.feature`](../specifications/reference-architecture-publication.feature)
- Rules: [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md); [`one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md)
- Decisions: Technical domain map, purpose; scope decision "Architecture & platform services"; Decisions from review "Who approves technical standards?"
- Cross-domain contracts it relies on: [`reference-architectures-patterns-to-product-engineering-reference-architectures`](reference-architectures-patterns-to-product-engineering-reference-architectures.md) (owning side; written with this contract). On the Product Team side: [`architecture-and-framework-selection`](../../../product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md).

## Open questions

1. What counts as proven, and whether a sandbox demonstration is enough (entry, open question 1): precondition 4.
2. Whether an observability pattern and a confirmed demonstration are required before publication (entry, open question 2; for the steward): preconditions 2 and 3, guarantee 3.
3. Retirement of a superseded architecture and telling adopting teams (entry, open question 3; for the steward).
4. What a published architecture contains (entry, open question 4).
5. Whether it is a recommendation the register holds (entry, open question 5).
6. Whether it must draw on catalogued patterns (entry, open question 6).
7. Whether it can be proposed as a standard (entry, open question 7).
8. No law is stated. Accessibility requirements for the front-end layers a reference architecture describes (US: federal law and the states involved, not listed; Canada differs federally and by province) and licence terms of the components it names have no source in the RAG.
