---
id: pt:catalog/contract/scope-change-initiation
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/scope-change-initiation
graph_nodes: [pt:capability/scope-change-initiation]
sources:
  - pt:catalog/capability/scope-change-initiation
  - pt:catalog/specification/scope-change-initiation
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs
  - pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 16)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 13)
---

# Scope change initiation: capability contract

Promises a Product Team, and Domain modeling & context mapping in particular, that a scope change reaches the model only once the Roadmap steward has confirmed it, and that starting a scope change changes no roadmap, makes no team decision and decides nothing about the product mandate. Written for `pt:journey/product-scope-change`, stage 1. The capability sits in **Product roadmap & improvement** (`pt:subdomain/product-roadmap-improvement`). The capability and the roles named are accepted (approval rounds 3 and 4a); the names "flagged scope change" and "confirmed scope change" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The candidate change | A roadmap item, candidate improvement or customer need found to change what the product covers | Product roadmap & improvement (Roadmap steward); or a stated need from Customer feedback & discovery over the row "feedback & needs" | *Proposed:* no (*Proposed*: stated by kind). Whether a stated need can identify a customer or a person is not recorded (open question 6) | always |
| A rule needing remodeling | A business rule that a catalog correction or a rule correctness review found to need remodeling, taken in as a scope change (Product Ontology 13) | Catalog stewardship & change control (`pt:capability/catalog-error-correction`, `pt:capability/rule-correctness-review`). Context-map row "A rule needing remodeling, as a scope change" (Product Ontology 13) | no | when one is sent |
| *Proposed.* The domain model | The product's model of its domain, against which the change is compared | Domain modeling & context mapping. Open: no context-map row carries it to Product roadmap & improvement (open question 3) | no | Open (open question 3) |
| *Proposed.* The Domain modeler's input | Modelling input on whether the change alters the product's domain boundaries | Domain modeler (graph, contributing role) | no | Open |
| The Roadmap steward's confirmation or decline | That the flagged scope change is, or is not, a scope change to start | Roadmap steward | no | always, before anything is handed on |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The flagged scope change | The finding that a candidate changes what the product covers, with the comparison behind it | Roadmap steward, for confirmation | no |
| The confirmed scope change | A scope change the Roadmap steward has confirmed, to be modelled | Domain modeling & context mapping, over the row "scope changes" (`pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes`) | no |
| That a flag does not stand | The decline of a flagged scope change | Product roadmap & improvement | no |

## Preconditions

1. A candidate change has been put forward: a roadmap item, a candidate improvement, a customer need, or a rule needing remodeling sent by Catalog stewardship & change control (trigger of `pt:journey/product-scope-change`; entry, Starts when; Product Ontology 13).
2. A domain model exists to compare the candidate with (graph mode reason; spec scenario "A confirmed scope change starts with the model"). How it reaches this capability is Open (open question 3).
3. Before a scope change is handed on: the Roadmap steward has confirmed the flag (graph mode reason; scenarios "A confirmed scope change starts with the model" and "A flag alone starts nothing").

The team's consensus is not needed before a scope change starts: the Roadmap steward starts it alone, and the team's consensus is needed to agree the scope change (journey stage 5) (decisions from the steward survey, Product Evolution 1).

## Guarantees

1. A confirmed scope change is handed to Domain modeling & context mapping, where the change starts with the model (scenario "A confirmed scope change starts with the model"; context map, row "scope changes").
2. A flagged scope change the Roadmap steward has not confirmed starts nothing and is not handed on; an AI agent's flag alone never starts a scope change (scenario "A flag alone starts nothing"; graph mode reason).
3. A declined flag does not stand, and nothing is handed on for it (scenario "A declined flag does not stand").
4. A scope change is not placed in the roadmap as an improvement by this capability (scenario "A confirmed scope change starts with the model"; `pt:catalog/contract/roadmap-prioritization`, guarantee 4).
5. Starting a scope change leaves the agreed roadmap unchanged, makes no team decision on the scope change and neither replaces nor changes the product mandate (scenario "Starting a scope change decides nothing"; `pt:catalog/invariant/consensus-not-voting`; `mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team`, point 3).
6. The Roadmap steward's confirmation is enough to start a scope change; nothing waits for the team's consensus until the scope change is to be agreed (scenario "The Roadmap steward starts a scope change without waiting for consensus"; Product Evolution 1).
7. A confirmed scope change may be traced for its impact while it is still a proposal, to inform the team's decision; starting it records no version of meaning and puts nothing in force, since the version is recorded at approval and the meaning is in force from release (Product Evolution 16).
8. A rule that Catalog stewardship & change control finds to need remodeling is taken in here as a scope change and goes the same way as any other: flagged, confirmed by the Roadmap steward and started with the model; it is not remodelled by a catalog correction (scenario "A rule needing remodeling is taken in as a scope change"; Product Ontology 13).

It promises nothing about where the existing scope ends, whether a change amounts to replacing the product mandate (journey stage 3, a recorded gap), what becomes of a declined candidate, or whether a handed-on scope change can be withdrawn (open questions 1, 4 and 5).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A flagged scope change is to be handed on, or looked for as a scope change to model, before the Roadmap steward has confirmed it (precondition 3) | `pt.not-ready.scope-change-not-confirmed` | Nothing is handed on (guarantee 2) | Take the flag to the Roadmap steward |
| The Roadmap steward declines the flag | `pt.declined.scope-change-flag-not-confirmed` | No scope change starts (guarantee 3) | *Proposed:* Open: what becomes of the candidate (open question 4) |
| *Proposed.* A flagged or confirmed scope change is looked for and none exists | `pt.not-found.scope-change-not-found` | Nothing is returned | Check which candidate is meant, or have it compared |
| There is no domain model to compare the candidate with (precondition 2) | `pt.not-found.domain-model-not-found` (existing code) | No flag is raised | Have the domain modelled (Domain modeling & context mapping) |
| *Proposed.* It cannot be said whether the candidate is inside or outside the existing scope | `pt.undecided.new-product-scope-boundary` (existing code) | Open; nothing is flagged or handed on on an assumption | Stop and raise the open question (open question 1) |
| *Proposed.* The domain model, or the Domain modeler's input, is to be read across from Product Ontology for the comparison | `pt.undecided.domain-model-reading-not-agreed` | Open: no context-map row carries it | Stop and raise the open question (open question 3) |
| The capability is asked to change the roadmap, record the team's decision on the scope change, or decide whether the change replaces the product mandate | `pt.not-permitted.scope-change-initiation-decides-nothing` | Nothing is changed or decided (guarantee 5) | Roadmap prioritization and the team's consensus for the roadmap; stage 3 of the journey for the mandate |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 5 (the team's decision is not taken here).
- `mgmt:catalog/policy/venture-authorization-reserved-to-the-management-team`, point 3: guarantee 5 and the last error row.
- Guarantee 4 rests on the domain map's wording of Product roadmap & improvement ("within its existing scope"), not on a catalog rule.

## Related capabilities

Edges in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/scope-change-initiation` | triggers | `pt:capability/scope-change-modeling` | The confirmed scope change handed over the row "scope changes" starts the modelling (context map, "A change of scope starts with the model"; trigger of `pt:journey/scope-change-remodeling`) |
| `pt:capability/scope-change-initiation` | precedes | `pt:capability/bounded-context-mapping` | Stage 1 before stage 2. Mere order |
| `pt:capability/scope-change-initiation` | precedes | `pt:capability/change-impact-tracing` | Stage 1 before stage 2. Mere order |
| `pt:capability/catalog-error-correction` | triggers | `pt:capability/scope-change-initiation` | A rule needing remodeling goes in as a scope change (guarantee 8; Product Ontology 13); now in the graph |
| `pt:capability/rule-correctness-review` | triggers | `pt:capability/scope-change-initiation` | As above (Product Ontology 13); now in the graph |

Not reported: edges to stages 3 to 6 (not adjacent; no contract shows them using this capability's output directly).

## Links

- Capability entry: [`../capabilities/scope-change-initiation.md`](../capabilities/scope-change-initiation.md)
- Specification: [`../specifications/scope-change-initiation.feature`](../specifications/scope-change-initiation.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`venture-authorization-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/venture-authorization-reserved-to-the-management-team.md)
- Decisions: decisions from the steward survey, Product Evolution 1 and 16; Product Ontology 13.
- Cross-domain contracts it relies on: [`product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes`](product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes.md) (written with this contract; carries the confirmed scope change out); [`customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`](customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md) (carries stated needs in).

## Open questions

For the steward:

2. *Settled (Product Evolution 1):* the Roadmap steward's confirmation is enough to start a scope change; the team's consensus is needed to agree it (journey stage 5). The journey's stages stand.

Parked:

1. **Where the existing product scope ends**, and how it is stated.
3. **How the domain model reaches the comparison**: no context-map row runs from Domain modeling & context mapping to Product roadmap & improvement. Needs agreement from `pt-product-ontology`.
4. **What becomes of a candidate whose flag is declined.**
5. **Whether a handed-on scope change can be withdrawn**, and what happens to modelling already started.
6. **Whether a stated need behind a scope change can identify a customer or a person.**
