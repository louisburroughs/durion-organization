---
id: pt:catalog/contract/bounded-context-mapping
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/bounded-context-mapping
graph_nodes: [pt:capability/bounded-context-mapping]
sources:
  - pt:catalog/capability/bounded-context-mapping
  - pt:catalog/specification/bounded-context-mapping
  - pt:catalog/invariant/consensus-not-voting
  - tech:catalog/policy/engineering-principles-domain-modelling
  - pt:catalog/contract/strategic-domain-modeling
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/02-lifecycle.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
---

# Bounded context mapping: capability contract

Promises the team, Catalog stewardship & change control and Contract definition that the product's context map (its bounded contexts, the links between them and each link's integration pattern) is part of the agreed model only once the team has agreed it, that every departure from a design rule carries its recorded reason, and that drawing the map writes no contract and changes nothing in the catalog.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The model of the product's domain | The product's business scope and its division into subdomains, draft or agreed | Domain modeling & context mapping (Strategic domain modeling; `pt:catalog/contract/strategic-domain-modeling`, outputs) | no | always |
| *Proposed.* Ontology methods and coaching | The Technical Team's method for context mapping | Ontology engineering methods, Technical Team (context map, "ontology methods, coaching") | no | Open: "adopted by demonstrated value"; no source makes it a condition |
| Feasibility of context boundaries in the code | Where boundaries can fall in the product as built | Product engineer (`pt:role/product-engineer`), Product engineering | no | when the product exists (graph, contributing role) |
| Integration patterns reflected in contracts | The patterns the cross-domain contracts already realize | Contract and tool curator (`pt:role/contract-and-tool-curator`), Contracts & MCP tool catalog | no | when contracts exist (graph, contributing role) |
| The team's agreement | That the team has agreed the context map by consensus | *Proposed:* Consensus decisions & escalation (Consensus decision-making). Open: no context-map row runs this way (open question 3) | no | always, for the map to be part of the agreed model (decided: the context map needs team consensus, Product Ontology 1) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted context map | Bounded contexts, the links between them, what flows on each, its direction and its integration pattern, with the findings of the check against the design rules | Domain modeler (`pt:role/domain-modeler`), Domain modeling & context mapping | no |
| The agreed context map | The context map the team has agreed, as part of the agreed model | Catalog stewardship & change control (*Proposed:* context map, "agreed model"; open question 2); Catalog steward (`pt:role/catalog-steward`) | no |
| Links to be realized | Each agreed link, for a cross-domain contract | Contract and tool curator, Contracts & MCP tool catalog (Contract definition) | no |

No input or output is personal data.

## Preconditions

1. A model of the product's domain exists, draft or agreed (`pt:capability/strategic-domain-modeling`; guide 2, steps 1 and 2; stage 7 before stage 8 of `pt:journey/existing-product-ontology-build`). Specification, "A context map the team agrees becomes part of the agreed model", first Given.
2. For the map to be part of the agreed model: the team has agreed it by consensus (`pt:capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`, point 1; stage 15 of the same journey). Specification, same scenario. Decided 7 December 2026: the context map needs the team's consensus; a role's confirmation alone is not enough (steward survey, Product Ontology 1).
3. *Proposed.* For a link that departs from a context-mapping design rule to be put to the team: its reason is recorded (guidelines README, "How to read the rules"). Specification, "A link that departs from a design rule stands only with its reason recorded".

## Guarantees

1. A context map the team has agreed is part of the agreed model and is available to Catalog stewardship & change control ("A context map the team agrees becomes part of the agreed model").
2. Nothing passes as part of the agreed model until the team has agreed it; a draft is a draft whoever or whatever drafted it ("A drafted context map is a draft until the team has agreed it").
3. *Proposed.* Every drafted map is checked against the context-mapping design rules, and a departure is shown as a finding and goes no further without its recorded reason ("A link that departs from a design rule stands only with its reason recorded").
4. A vote or a tie-breaker agrees no context map ("A vote does not agree a context map").
5. The capability changes nothing in the catalog, approves no meaning and writes no contract; each agreed link is left for Contract definition to realize ("Drawing the context map writes no contract and records nothing in the catalog").

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A context map is asked to be drawn and no model of the product's domain exists | `pt.not-found.domain-model-not-found` | Nothing is drafted (precondition 1) | Has the domain modelled first (Strategic domain modeling) |
| *Proposed.* A context map is asked for and none, draft or agreed, exists | `pt.not-found.context-map-not-found` | Nothing is returned as a context map | Has one drafted |
| The agreed context map is asked for, or to be passed on, and the team has not agreed it | `pt.not-ready.context-map-not-agreed` | Nothing passes as part of the agreed model (guarantee 2) | Puts the drafted map to the team |
| *Proposed.* A link that departs from a design rule is to be put to the team without a recorded reason | `pt.not-ready.design-rule-departure-reason-not-recorded` | The link is not put to the team (guarantee 3) | Records the reason (Model decision record), or changes the link |
| The team has not reached consensus on the map | `pt.declined.consensus-not-reached` | The map stays a draft (guarantees 2 and 4) | Keeps working on it, asks Business Support for coaching, or escalates an unresolved issue (invariant, point 3) |
| A vote or tie-breaker is offered as the team's agreement | `pt.declined.vote-or-tie-breaker` | No map is agreed by it (guarantee 4) | Returns to seeking consensus |
| The capability is asked to record the map in the catalog or treat it as approved meaning | `pt.not-permitted.catalog-record-outside-change-control` | Nothing in the catalog is changed (guarantee 5) | Takes the agreed map to Catalog stewardship & change control |
| The capability is asked to write the cross-domain contract for a link | `pt.not-permitted.context-map-writes-no-contract` | No contract is written (guarantee 5) | Takes the link to Contract definition |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantees 2 and 4, errors `pt.declined.consensus-not-reached` and `pt.declined.vote-or-tie-breaker`.

Recorded statements the contract shows, without adding a rule:

- Guidelines README, "How to read the rules" (a proposed rule is followed unless the team records its reason): precondition 3, guarantee 3.
- Guidelines rules 2, 5 and 7 (*Established*); Product Team context map, "agreed model": guarantees 1, 2 and 5.
- `tech:catalog/policy/engineering-principles-domain-modelling` (EP-DOM-01, EP-DOM-04): they govern this capability in the graph and the specification; which term each enforces is open.

## Related capabilities

Only capabilities of `pt:journey/existing-product-ontology-build` are listed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Strategic domain modeling (`pt:capability/strategic-domain-modeling`) | precedes | Bounded context mapping | Stage 7 before stage 8; guide 2 step 1 before step 2. Not `requires`: the lifecycle is iterative (rule 4) and precondition 1 asks only for a model, draft or agreed |
| Bounded context mapping | parallel_with | Model decision record (`pt:capability/model-decision-record`) | Both at stage 8, no order; the record holds the reasons for context-boundary choices (graph description), including a departure's reason (precondition 3) |
| Bounded context mapping | parallel_with | `tech:capability/domain-modeling-and-context-mapping-method` | Both at stage 8, "Drawing of the context map": the method and the capability run together (Technical steward survey, Knowledge Engineering 12) |
| Bounded context mapping | precedes | Consensus decision-making (`pt:capability/consensus-decision-making`) | Order only: the map drawn at stage 8 is agreed at stage 15, "Team agreement of the model" |
| Bounded context mapping | precedes | `tech:capability/model-reuse-compatibility-assessment` | Order only: stage 8 before stage 9 (tech:catalog/contract/model-reuse-compatibility-assessment) |

Not reported: `tech:capability/reverse-engineer-existing-product` (also at stage 8) is the Technical Team's method; whether it is a condition of the drawing is not recorded.

## Links

- Capability entry: [`../capabilities/bounded-context-mapping.md`](../capabilities/bounded-context-mapping.md)
- Specification: [`../specifications/bounded-context-mapping.feature`](../specifications/bounded-context-mapping.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`engineering-principles-domain-modelling`](../../../technical/knowledge-catalog/policies/engineering-principles-domain-modelling.md) (EP-DOM-01, EP-DOM-04)
- Decisions: steward survey, Product Ontology 1 (the context map needs the team's consensus).
- Cross-domain contracts it relies on: none. The "agreed model" row is inside the Product Ontology domain. No cross-domain contract exists yet for the Technical Team's "ontology methods, coaching" (it would be owned by Ontology engineering methods).

## Open questions

1. What agreement the rest of a product's model needs before meaning is approved, and who in the team gives it (gap on stage 15 of the journey). The context map needs the team's consensus (Product Ontology 1).
2. Whether the context map travels on the "agreed model" row; the glossary's "Agreed model" covers the division into subdomains only.
3. The team's agreement crosses from the team's Management domain to Product Ontology with no context-map row (as for Strategic domain modeling).
4. The design rules checked are *Proposed*; none is an approved standard.
5. How a link from the product to a Durion team or another product is shown in both maps, and who changes the other map.
