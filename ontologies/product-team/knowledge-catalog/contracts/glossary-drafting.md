---
id: pt:catalog/contract/glossary-drafting
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/glossary-drafting
graph_nodes: [pt:capability/glossary-drafting]
sources:
  - pt:catalog/capability/glossary-drafting
  - pt:catalog/specification/glossary-drafting
  - pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog
  - pt:catalog/contract/strategic-domain-modeling
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/08-how-to-build.md
  - tech:catalog/policy/engineering-principles-domain-modelling
  - tech:catalog/policy/engineering-principles-ai
---

# Glossary drafting: capability contract

Promises the team, and Meaning approval in particular, that every term entry put forward has been reviewed by the Domain modeler and states its definition, what it is not, its owner domain and its synonyms, with no unverified identifier format, and that nothing drafted here is taken as approved meaning. It sits in **Domain modeling & context mapping** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 10. The grouping of inputs and outputs, and the names "term entry" and "put forward", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed domain model | The domains and subdomains a term's owner domain is named from | Domain modeling & context mapping (Strategic domain modeling, `pt:capability/strategic-domain-modeling`) | no | always, before a term is put forward |
| Evidence of usage and synonyms | The words practitioners and sources use, with provenance | Knowledge acquisition & practitioner research (Practitioner researcher; same domain) | no (evidence drawn from research records, not the records themselves) | when a term rests on it |
| *Proposed.* Terms as customers meet them in help content | The words customers see in guides and help content | Customer onboarding & education (Education content author). Open: no context-map row carries it (open question 3) | no | open |
| The glossary method | How a term entry is written and what makes it ready | Ontology engineering methods (Technical Team; row "ontology methods, coaching") | no | always |
| The Domain modeler's review | That the Domain modeler accepts a drafted entry to put forward, or returns it | Domain modeler | no | always, before an entry goes forward |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted term entry | A term with its definition, what it is not, owner domain, synonyms and, once verified, terms by language and identifier format; not yet reviewed | Domain modeler | no |
| The term entry put forward | A reviewed term entry, a proposal for approval | Catalog stewardship & change control (Meaning approval, `pt:capability/meaning-approval`; Catalog steward) | no |
| That a draft is returned | The Domain modeler's decision not to put a drafted entry forward | Domain modeler | no |

## Preconditions

1. Before a term entry is put forward: the domain that owns the term exists in *Proposed:* the agreed domain model (scenario "A term is ready only when it says what it is, what it is not and which domain owns it"; made true by Strategic domain modeling; guide 8, step 8).
2. Before a term entry is put forward: the Domain modeler has reviewed it (scenario "A drafted term goes forward only after the Domain modeler has reviewed it"; graph mode reason).

## Guarantees

1. No drafted entry goes forward to Meaning approval without the Domain modeler's review; a returned draft does not go forward (scenario "A drafted term goes forward only after the Domain modeler has reviewed it").
2. Every entry put forward states its definition, what it is not and its owner domain, with the synonyms the evidence shows (scenario "A term is ready only when it says what it is, what it is not and which domain owns it"; guide 8, step 8).
3. No identifier format is stated unless verified; until then the entry says to ask for the identifier as entered (scenario "An identifier format is stated only once it is verified").
4. Each meaning of an overloaded word has its own term entry (scenario "Each meaning of an overloaded word gets its own term").
5. Nothing drafted or put forward here is approved meaning; it is a proposal until Meaning approval approves it (scenario "A drafted term is not approved meaning"; `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`).
6. It approves no term and records nothing in the approved catalog; that is Meaning approval and Catalog stewardship & change control (graph relation "destination of drafted terms for approval"). No scenario.

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A term is to be put forward and the domain model is not agreed | `pt.not-ready.domain-model-not-agreed` (existing) | Nothing is put forward with an owner domain taken from a draft | Wait for the team to agree the model (Strategic domain modeling) |
| A term is to be put forward and its owner domain is not named | `pt.not-ready.term-owner-domain-not-named` (*new*) | It is not put forward (guarantee 2) | Name the owner domain, then put it to the Domain modeler again |
| A drafted entry is to go forward and the Domain modeler has not reviewed it | `pt.not-ready.term-entry-not-reviewed` (*new*) | It does not go forward (guarantee 1) | Take it to the Domain modeler |
| The Domain modeler returns a drafted entry | `pt.declined.term-entry-returned` (*new*) | It does not go forward | Change the draft and put it to the Domain modeler again |
| *Proposed.* A term entry is looked for and none has been drafted | `pt.not-found.term-entry-not-found` (*new*) | Nothing is changed | Check which term is meant, or have it drafted |
| An identifier format is to be stated and has not been verified | `pt.not-ready.identifier-format-not-verified` (*new*) | No format is stated; the entry says to ask for the identifier as entered (guarantee 3) | Verify the format against its source first |
| A drafted or put-forward term is to be used as approved meaning | `pt.not-permitted.drafted-term-is-not-approved-meaning` (*new*) | Nothing is treated as approved (guarantee 5) | Take the term to Meaning approval |
| *Proposed.* Terms by language are to be drafted and the product's languages are not recorded | `pt.undecided.product-languages-not-defined` (*new*) | No term by language is drafted on an assumption | Stop and raise the open question (open question 1) |
| *Proposed.* Terms from help content are to cross from Customer onboarding & education with no context-map row | `pt.undecided.help-content-terms-handover-not-agreed` (*new*) | Nothing passes on an unrecorded link | Stop and raise the open question (open question 3) |

## Rules enforced

- `pt:catalog/policy/evidence-becomes-knowledge-only-through-the-catalog`: guarantee 5 and the error `pt.not-permitted.drafted-term-is-not-approved-meaning`.
- Guide 8, step 8 (how-to guide; two of its columns *Proposed*): guarantees 2, 3 and 4. No catalog entry restates it.
- Precondition 2 and guarantee 1 rest on the accepted entry's Exceptions and the decided scenario "A drafted term goes forward only after the Domain modeler has reviewed it".

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build`. All four are typed edges in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/glossary-drafting` | requires | `pt:capability/strategic-domain-modeling` | Precondition 1: the owner domain comes only from the agreed domain model |
| `pt:capability/shared-model-registration` | precedes | `pt:capability/glossary-drafting` | Stage 9 before stage 10. Order only |
| `pt:capability/glossary-drafting` | precedes | `pt:capability/actor-role-and-journey-modeling` | Stage 10 before stage 11. Order only |
| `pt:capability/glossary-drafting` | precedes | `pt:capability/meaning-approval` | Term entries put forward go to Meaning approval (graph relation "destination of drafted terms for approval"); stage 10 before stage 16. Not `requires`: Meaning approval also approves entries drafted elsewhere |

## Links

- Capability entry: [`../capabilities/glossary-drafting.md`](../capabilities/glossary-drafting.md)
- Specification: [`../specifications/glossary-drafting.feature`](../specifications/glossary-drafting.feature)
- Rules: [`../policies/evidence-becomes-knowledge-only-through-the-catalog.md`](../policies/evidence-becomes-knowledge-only-through-the-catalog.md); guide 8, step 8 (`guidelines/product-ontology/08-how-to-build.md`)
- Decisions (domain map "Decisions from review", ADR or DDR): none recorded.
- Cross-domain contracts it relies on: `tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching` (Technical Team, for the glossary method); the hand-over to Meaning approval is inside the Product Ontology domain.

## Open questions

1. Which languages the product supports (entry, open question 1).
2. Who verifies an identifier format (entry, open question 2).
3. No row carries terms from Customer onboarding & education (entry, open question 3).
4. Whether approval is term by term or of the glossary as a whole (entry, open question 4).
5. Whether drafting may start before the domain model is agreed (entry, open question 5).
