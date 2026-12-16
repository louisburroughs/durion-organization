---
id: pt:catalog/contract/strategic-domain-modeling
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/strategic-domain-modeling
graph_nodes: [pt:capability/strategic-domain-modeling]
sources:
  - pt:catalog/capability/strategic-domain-modeling
  - pt:catalog/specification/strategic-domain-modeling
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/proposed-ontology-drafting
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/02-lifecycle.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 2)
  - tech:catalog/policy/engineering-principles-domain-modelling
---

# Strategic domain modeling: capability contract

Promises the team, and Catalog stewardship & change control, that the model of the product's domain and its division into subdomains is the agreed model only when the team has agreed it by consensus, and that a draft is never more than a draft: it approves no meaning, changes nothing in the catalog and, for a new product idea, authorizes no venture.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What is to be modelled | The product whose domain is to be modelled, or the new product idea whose ontology is being outlined | Domain modeler (`pt:role/domain-modeler`), Domain modeling & context mapping; for a new product idea, New product & ontology proposals (context map, "proposed ontology") | no | always |
| *Proposed.* Ontology methods and coaching | The Technical Team's method for modelling a domain, and coaching in using it | Ontology engineering methods, Technical Team (context map, "ontology methods, coaching") | no | Open: the methods are "adopted by demonstrated value"; no source makes them a condition |
| The product ontology guidelines | The rules every product ontology follows | Published in the organization ontology (approved in the Management Team's Standards subdomain, proposed by the Technical Team). *Proposed:* Open: no context-map row brings them into Domain modeling & context mapping | no | always (the Domain modeler keeps the model "consistent with the product ontology guidelines"; graph, role description) |
| Practitioner evidence behind the subdomain boundaries | Findings about how practitioners divide their work; never who said what | Practitioner researcher (`pt:role/practitioner-researcher`), Knowledge acquisition & practitioner research, which holds the research records | no | when evidence exists |
| The team's agreement | That the team has agreed the division by consensus | Consensus decisions & escalation (Consensus decision-making). *Proposed:* Open: no context-map row runs this way (question 5) | no | always, for the agreed model. Not needed for a draft division for a new product idea, which stays a draft (question 2, decided) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted division | A draft model of the domain: its business scope and its division into subdomains | The team, through the Domain modeler, Domain modeling & context mapping | no |
| The agreed model | The division the team has agreed by consensus | Catalog stewardship & change control (context map, "agreed model"); Catalog steward (`pt:role/catalog-steward`) | no |
| A draft division for a new product idea | The outline of the proposed ontology for a new product idea, drafted here and kept as `status: draft` in the proposing team's product ontology repository (Product Evolution 2) | Venture proposer (`pt:role/venture-proposer`), New product & ontology proposals. *Proposed:* Open: no context-map row runs this way (question 4) | no |

No input or output is personal data as the sources describe them. Practitioner evidence reaches this capability as findings; the interviews and observation it rests on, and the privacy requirements for them, stay in Knowledge acquisition & practitioner research (context map, "privacy requirements").

## Preconditions

1. There is something to model: a product whose domain is to be modelled or whose division is reconsidered, or an idea for a new product that has been taken up in New product & ontology proposals (`pt:capability/new-product-idea-referral`; trigger and stage 3 of `pt:journey/new-product-proposal`). Specification, "A draft division for a new product idea supports the outline and nothing more", first Given; entry, "Starts when".
2. For a division to be the agreed model: the team has agreed it by consensus (`pt:capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`, point 1). Specification, "A division of the domain the team agrees by consensus is the agreed model".

## Guarantees

1. A division of the domain the team has agreed by consensus is the agreed model ("A division of the domain the team agrees by consensus is the agreed model").
2. Nothing is the agreed model, or passes to Catalog stewardship & change control as one, until the team has agreed it; a draft is a draft whoever or whatever drafted it ("A drafted division is not the agreed model until the team has agreed it").
3. A vote or a tie-breaker agrees no model ("A vote does not agree a model").
4. The agreed model is available to Catalog stewardship & change control, and the capability itself changes nothing in the catalog and approves no meaning ("Agreeing a model records nothing in the catalog").
5. A draft division for a new product idea is available for the outline of the proposed ontology; it authorizes no venture and is not approved meaning in any product's catalog ("A draft division for a new product idea supports the outline and nothing more").
6. The Technical Team's methods and coaching decide nothing for the team: the team stays accountable for its model ("A drafted division is not the agreed model until the team has agreed it", last Then; entry, "Where it sits").
7. The outline of a new product idea's proposed ontology is drafted in this capability by the proposing team, kept as `status: draft` in the proposing team's product ontology repository, and moved to the new product's repository only once the venture is authorized; Scope change modeling is not used for it, and stays for changes to an existing product (scenario "The outline of a proposed ontology stays a draft with the proposing team"; Product Evolution 2).

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; the others exist there.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A division is asked for a new product idea that has not been taken up in New product & ontology proposals | `pt.not-ready.new-product-idea-not-taken-up` | Nothing is drafted for it (precondition 1) | Refers the idea to New product & ontology proposals first |
| *Proposed.* A model is asked for and none, draft or agreed, exists for that product or idea | `pt.not-found.domain-model-not-found` (*new*) | Nothing is returned as a model | Starts the modelling, or checks which product or idea is meant |
| The agreed model is asked for and the team has not agreed a division | `pt.not-ready.domain-model-not-agreed` (*new*) | Nothing is passed on as the agreed model (guarantee 2) | Puts the drafted division to the team; a draft is not the agreed model |
| The team has not reached consensus on the division | `pt.declined.consensus-not-reached` | The division stays a draft (guarantees 2 and 3) | Keeps working on it, asks Business Support for coaching and advice, or escalates an unresolved issue to the Management Team (invariant, point 3) |
| A vote or tie-breaker is offered as the team's agreement | `pt.declined.vote-or-tie-breaker` | No model is agreed by it (guarantee 3) | Returns to seeking consensus |
| The capability is asked to record a model in the catalog, or to treat a model as approved meaning | `pt.not-permitted.catalog-record-outside-change-control` (*new*) | Nothing in the catalog is changed (guarantee 4) | Takes the agreed model to Catalog stewardship & change control |
| *Proposed.* The caller asks whether a model holds what it must hold to be agreed | `pt.undecided.domain-model-content` (*new*) | The team's agreement stands as its judgement; no test is applied | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantees 1 to 3, and the errors `pt.declined.consensus-not-reached` and `pt.declined.vote-or-tie-breaker`.
- Engineering principles EP-DOM-02 and EP-DOM-05 (approved standards, 15 December 2026; `tech:catalog/policy/engineering-principles-domain-modelling`).

Recorded statements the contract shows, without adding a rule:

- Product Team context map, "Domain modeling & context mapping | Catalog stewardship & change control | agreed model | Agreed models are recorded in the catalog", and product ontology guidelines, rule 2 (Established): guarantee 4.
- Product ontology guidelines, rule 5 (Established), and the graph's mode reason: guarantee 2.
- Product Team context map, Technical Team to Product Ontology (open host service; "The team stays accountable for its ontology and its product"): guarantee 6.
- Product Team domain map, New product & ontology proposals ("The Management Team decides whether to authorize a new venture"): guarantee 5.
- Steward survey, Product Evolution 2: guarantee 7.

## Related capabilities

Only capabilities of `pt:journey/new-product-proposal` are listed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Strategic domain modeling | parallel_with | Proposed ontology drafting (`pt:capability/proposed-ontology-drafting`) | Both are used at stage 3, with no order given. The drafting takes "Modelling of the proposed ontology's subdomains and contexts" as an input, but whether it is always needed is Open (its contract, Inputs), so not `requires` |
| Opportunity assessment (`pt:capability/opportunity-assessment`) | precedes | Strategic domain modeling | Order only: stage 2 before stage 3 |
| Strategic domain modeling | precedes | Product business model outline (`pt:capability/product-business-model-outline`) | Order only: stage 3 before stage 4 |

Not reported: New product idea referral (stage 1) makes precondition 1 true in this journey only; the capability starts in other ways in the eight other journeys that use it, so no `requires` edge is reported. Consensus decision-making is used in this journey at stage 5 for the agreement to submit, not for the model; the model of a new product idea does not need it while it is a draft (question 2, decided).

## Links

- Capability entry: [`../capabilities/strategic-domain-modeling.md`](../capabilities/strategic-domain-modeling.md)
- Specification: [`../specifications/strategic-domain-modeling.feature`](../specifications/strategic-domain-modeling.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: steward survey, Product Evolution 2 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology`](new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology.md) (owned by New product & ontology proposals; this capability is on the receiving side). The Technical Team's "ontology methods, coaching" is carried by `tech:catalog/contract/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching`, owned by Ontology engineering methods.

## Open questions

1. *Decided* (Product Evolution 2): this capability drafts the outline of a proposed ontology; Scope change modeling stays for changes to an existing product (guarantee 7). The graph's description and relations of Scope change modeling were brought into line (open register 2, pt2-009).
2. *Decided* (third open register, pt3-043.1, 10 December 2026): a draft division for a new product idea needs no team consensus before it supports the outline; it stays `status: draft` and needs consensus only when it becomes the first model of an authorized product (Product Ontology 1). Whether the outline itself is approved is checked with `pt.declined.ontology-outline-not-approved` (C-08 B). `pt.undecided.proposal-model-agreement` retires with no replacement.
3. What a model must contain before it can be agreed (entry, open question 4), and what consensus on a model requires (entry, open question 3).
4. The draft division for a new product idea crosses from Product Ontology to Product Evolution with no context-map row (the only row runs the other way). Reported in the run's notes; no link is invented here.
5. The team's agreement crosses from the team's Management domain (Consensus decisions & escalation) to Product Ontology with no context-map row. Reported in the run's notes.
6. *Decided* (Product Evolution 2): the proposing team's, which keeps the draft until the venture is authorized (guarantee 7).
7. What becomes of the model of a new product idea when the proposal is declined or withdrawn (entry, open question 7): no `withdrawn` code is defined because no source describes the case.
8. The contract was written for `pt:journey/new-product-proposal`; the eight other journeys that use the capability have not been examined (entry, open question 8).
