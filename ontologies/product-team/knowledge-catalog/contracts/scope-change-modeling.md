---
id: pt:catalog/contract/scope-change-modeling
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/scope-change-modeling
graph_nodes: [pt:capability/scope-change-modeling]
sources:
  - pt:catalog/capability/scope-change-modeling
  - pt:catalog/specification/scope-change-modeling
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/strategic-domain-modeling
  - pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-078)
---

# Scope change modeling: capability contract

Promises the team, Product roadmap & improvement and Catalog stewardship & change control that the domain model of an existing product is reworked only for a confirmed scope change (a proposed ontology for a new product is drafted in Strategic domain modeling, Product Evolution 2; open register pt-078), that the reworked model is the agreed model only once the team has agreed it by consensus, and that reworking the model decides no change of mandate and changes nothing in the catalog.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The confirmed scope change | A change to what the product covers, recognised and confirmed in Scope change initiation | Product roadmap & improvement (context map, "scope changes"); Roadmap steward (`pt:role/roadmap-steward`) | no | when the roadmap changes scope (the one trigger) |
| ~~The proposed ontology~~ | Removed 9 December 2026 (Product Evolution 2; open register pt-078): a proposed ontology is drafted in Strategic domain modeling and is not an input of this capability | | | |
| The model of the product's domain | The product's business scope and its division into subdomains, draft or agreed | Domain modeling & context mapping (Strategic domain modeling, `pt:catalog/contract/strategic-domain-modeling`, outputs) | no | always, for a scope change of an existing product |
| Impact on catalog entries | Which catalog entries the reworked model touches | Catalog steward (`pt:role/catalog-steward`), Catalog stewardship & change control (graph, contributing role) | no | when catalog entries exist |
| The team's agreement | That the team has agreed the reworked model by consensus | Consensus decisions & escalation (Consensus decision-making). *Proposed:* Open: no context-map row runs this way | no | always, for the reworked model to be the agreed model |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted reworked model | The domain model and its division into subdomains, revised for one scope change | Domain modeler (`pt:role/domain-modeler`), Domain modeling & context mapping | no |
| The agreed reworked model | The reworked model the team has agreed, as the product's agreed model | Catalog stewardship & change control (context map, "agreed model"); Catalog steward | no |

No input or output is personal data.

## Preconditions

1. A scope change has been confirmed in Scope change initiation (`pt:capability/scope-change-initiation`; context map, "scope changes"). Specification, "Nothing is reworked without a confirmed scope change". (The second condition, an approved proposed ontology, is withdrawn: Product Evolution 2; open register pt-078.)
2. A model of the product's domain exists, draft or agreed (`pt:capability/strategic-domain-modeling`). Specification, "A reworked model the team agrees becomes the agreed model", second Given.
3. For the reworked model to be the agreed model: the team has agreed it by consensus (`pt:capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`, point 1; stage 5 of `pt:journey/product-scope-change`). Specification, same scenario. Open: what that agreement requires (entry, open question 3).

## Guarantees

1. A reworked model the team has agreed is the product's agreed model and is available to Catalog stewardship & change control ("A reworked model the team agrees becomes the agreed model").
2. No reworked model is drafted without a confirmed scope change ("Nothing is reworked without a confirmed scope change").
3. Nothing passes as the agreed model until the team has agreed it; a draft is a draft whoever or whatever drafted it ("A drafted rework is a draft until the team has agreed it").
4. A vote or a tie-breaker agrees no reworked model ("A vote does not agree a reworked model").
5. The capability does not decide whether a change stays within the product mandate, authorizes no reserved change, approves no meaning and changes nothing in the catalog ("Reworking the model authorizes no change of mandate and records nothing in the catalog").

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; the others exist there.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A rework is asked for and no scope change has been confirmed in Scope change initiation | `pt.not-ready.scope-change-not-confirmed` (*new*) | Nothing is drafted (guarantee 2) | Has the scope change confirmed in Scope change initiation |
| A rework for a scope change is asked for and no model of the product's domain exists | `pt.not-found.domain-model-not-found` | Nothing is drafted (precondition 2) | Has the domain modelled first (Strategic domain modeling) |
| *Proposed.* A reworked model is asked for and none, draft or agreed, exists for that scope change | `pt.not-found.reworked-model-not-found` (*new*) | Nothing is returned as a reworked model | Checks which change is meant, or has the rework drafted |
| The agreed reworked model is asked for, or to be passed on, and the team has not agreed it | `pt.not-ready.domain-model-not-agreed` | Nothing passes as the agreed model (guarantee 3) | Puts the drafted rework to the team |
| The team has not reached consensus on the reworked model | `pt.declined.consensus-not-reached` | The rework stays a draft (guarantees 3 and 4) | Keeps working on it, asks Business Support for coaching, or escalates an unresolved issue (invariant, point 3) |
| A vote or tie-breaker is offered as the team's agreement | `pt.declined.vote-or-tie-breaker` | No reworked model is agreed by it (guarantee 4) | Returns to seeking consensus |
| The capability is asked to record the reworked model in the catalog or treat it as approved meaning | `pt.not-permitted.catalog-record-outside-change-control` | Nothing in the catalog is changed (guarantee 5) | Takes the agreed model to Catalog stewardship & change control |
| The capability is asked to decide whether the change stays within the product mandate | `pt.not-permitted.model-rework-decides-no-mandate` (*new*) | Nothing is decided about the mandate (guarantee 5) | Takes the question to the check against the product mandate (Roadmap prioritization, stage 3) |
| *Proposed.* It must be said whether the change is a replacement of the product mandate, and the line is not defined | `pt.undecided.new-product-scope-boundary` | The rework stays as it is | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The caller asks what becomes of a reworked model after the Management Team declines a reserved change | `pt.undecided.declined-scope-change-model` (*new*) | The rework stays as it is; nothing is settled here | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 3, guarantees 3 and 4, errors `pt.declined.consensus-not-reached` and `pt.declined.vote-or-tie-breaker`.

Recorded statements the contract shows, without adding a rule:

- Product Team domain map, "What the team decides, and what is reserved" (replacing the product mandate is reserved): guarantee 5.
- Guidelines rules 2, 3, 4 and 5 (*Established*); Product Team context map, "scope changes" and "agreed model": preconditions 1 and 3, guarantees 1 to 3 and 5.

## Related capabilities

Only capabilities of `pt:journey/product-scope-change` are listed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Scope change initiation (`pt:capability/scope-change-initiation`) | triggers | Scope change modeling | A confirmed scope change starts the rework (graph description of Scope change initiation, "starting that change with the domain model"; context map, "A change of scope starts with the model"). The edge is `triggers` (as in the graph) |
| Scope change modeling | parallel_with | Bounded context mapping (`pt:capability/bounded-context-mapping`) | Both at stage 2, no order; the model and its contexts are reworked together (`pt:journey/scope-change-remodeling`, stage 2, "Rework of the model and contexts") |
| Scope change modeling | precedes | Roadmap prioritization (`pt:capability/roadmap-prioritization`) | Order only: stage 2 before stage 3, "Check against the product mandate" |
| Scope change modeling | precedes | Consensus decision-making (`pt:capability/consensus-decision-making`) | Order only: the rework drafted at stage 2 is decided at stage 5, "Team decision and model record" |
| Scope change modeling | precedes | Model decision record (`pt:capability/model-decision-record`) | Order only: the reasons for the rework are recorded at stage 5 |

Not reported: Change impact tracing (`pt:capability/change-impact-tracing`), also at stage 2; whether it traces the rework before the team agrees it is not recorded (entry, open question 5).

## Links

- Capability entry: [`../capabilities/scope-change-modeling.md`](../capabilities/scope-change-modeling.md)
- Specification: [`../specifications/scope-change-modeling.feature`](../specifications/scope-change-modeling.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): steward survey, Product Evolution 2 (`ontologies/product-team/domain-models/decisions-steward-survey.md`); open register pt-078.
- Cross-domain contracts it relies on: [`product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes`](product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes.md) (owned by Product roadmap & improvement), which carries the confirmed scope change. The `proposed ontology` contract no longer reaches this capability (Product Evolution 2; open register pt-078).

## Open questions

1. Where a scope change becomes a replacement of the product mandate (gap on stage 3).
2. *Decided (Product Evolution 2; open register pt-078):* Strategic domain modeling drafts a new product idea's ontology outline; this capability stays for changes to an existing product.
3. What agreement a reworked model needs; if less than the whole team's consensus, precondition 3 and guarantee 1 change.
4. What becomes of a reworked model when a reserved change is declined (gap on stage 4).
5. The team's agreement crosses from the team's Management domain to Product Ontology with no context-map row.
6. The "scope changes" row is carried by `pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes`, and its event is consumed by `propose-reworked-model` (confirmations of 10 December 2026, point 23). Still open: the confirmed scope change's content (that contract's open question 1).
