---
id: tech:catalog/capability/domain-modeling-and-context-mapping-method
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/domain-modeling-and-context-mapping-method]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, mode reason, roles and relations to pt:subdomain/domain-modeling-context-mapping and tech:subdomain/domain-agent-methods; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Ontology engineering methods; purpose; Decisions from review, "Is there a method for building an ontology from a product that already exists")
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 1, rows "modeling method", "specification practice" and "knowledge-engineering method"; section 2, "Knowledge Engineering → Product Teams, Open host service"; section 4, Product Teams row "Ontology engineering methods | ontology methods, coaching | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team row "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stages 7 and 8)
  - ontologies/technical/domain-models/journey-map.md (Developing an ontology engineering method, stages 3, 4 and 8 and their gaps)
  - ontologies/product-team/knowledge-graph/graph.yaml (pt:journey/existing-product-ontology-build, stage 7 uses)
  - guidelines/product-ontology/02-lifecycle.md (steps 1 and 2, Established; context-mapping guidance, Proposed)
  - guidelines/product-ontology/08-how-to-build.md (steps 5 to 7)
  - guidelines/product-ontology/README.md (who decides; rule 4)
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - pt:catalog/capability/strategic-domain-modeling
  - pt:catalog/contract/strategic-domain-modeling
  - ontologies/technical/domain-models/decisions-steward-survey.md (Knowledge Engineering 1, 11 and 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 16)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-3-OUTCOME.md (Q-126, confirmed in BOARD-ANSWERS.md)
---

# Domain modeling and context mapping method

Maintains the domain-first method for strategic domain modeling, decomposition into subdomains and context mapping that product ontologies follow (graph description).

## Where it sits

Subdomain **Ontology engineering methods**, in the Technical Team's **Knowledge Engineering** domain: "The domain-first lifecycle: strategic domain modeling, decomposition and context mapping, the knowledge graph and the authoritative catalog" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The method reaches Product Teams on the row "Ontology engineering methods | ontology methods, coaching | Out to the team" (Technical context map, section 4), which the Product Team map receives in **Domain modeling & context mapping** ("ontology methods, coaching | Into the Product Team"). The coupling is an **open host service**: "Methods, templates and coaching. Each team stays accountable for its own ontology" (section 2). The graph relates the capability to the same Product Team subdomain ("application of the method to the Product Team's own product").

Inside the Technical Team, the method is carried to Domain agent methods on the row "knowledge-engineering method" ("Domain agents follow the knowledge-engineering lifecycle", section 1; graph relation "use of the lifecycle by domain agents"), to Specification & contract methods on the row "specification practice" ("Specifications follow from the domain model"), and to the Shared semantic model registry on the row "modeling method".

Not this capability: turning an existing product's code, decision records, stories and business-rule documents into ontology drafts sits in *Reverse engineer existing product*, in the same subdomain (Technical domain map, Decisions from review). Coaching a team in the method sits in *Ontology method coaching*; moving agreed meaning into the graph and catalog sits in *Knowledge graph and catalog method*.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Ontology methodologist (`tech:role/ontology-methodologist`).
- **Contributing:** Agent methods engineer (`tech:role/agent-methods-engineer`): "Alignment of domain agents' use of the lifecycle with the method".
- Named at stage 7 of `pt:journey/existing-product-ontology-build`, as users of the method in their own team: the Domain modeler, the Product engineer and the Catalog steward (Product Team).

## How it is done

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given there: "Shaping the strategic modeling method needs a person's judgement about how domains are cut; AI helps draft and compare options." An AI agent may draft and compare in a session a person drives; a person holding the Ontology methodologist role sets the method.

## Starts when

- In `pt:journey/existing-product-ontology-build` (stage 7, "Drawing of the domain map"): a Product Team that has inventoried its existing product draws its domain map and takes up the method to do so.
- In `tech:journey/ontology-method-development` (stage 3, "Drafting of the method and templates"): a gap in the ontology methods has been found and candidate practices tried.
- In `pt:journey/existing-product-ontology-build` (stage 8, "Drawing of the context map"): the team draws its context map with the method (Knowledge Engineering 12).

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: a person holding the Ontology methodologist role has set the method, new or revised, and it is available to Product Teams on the open host service and to Domain agent methods. What follows is not this capability: drawing a product's domain map and context map sits in the Product Team's Strategic domain modeling and Bounded context mapping. Teams learn that a method was revised or withdrawn from the method event this capability emits when it sets a version (Exceptions); no further notice is sent.

## Exceptions

Settled by a domain map, a context map, the guidelines or a catalog rule:

- **What the method covers.** Strategic domain modeling (core, supporting and generic domains), decomposition into subdomains and bounded contexts, and context mapping with the DDD relationships the guidelines list (guide 2, steps 1 and 2, *Established*; context-mapping guidance, *Proposed*).
- **A draft is not the method.** A method drafted with AI help stands only once the Ontology methodologist has set it (graph mode reason; candidate).
- **The team stays accountable.** The method models no product's domain and approves no team's domain map or context map; Product Teams take it up because it helps, and only a standard approved in the Management Team's Standards subdomain binds a team ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 to 3; Technical context map, design principles 1 and 2).
- **The guidelines are not changed through the method.** The product-ontology guidelines are proposed by the Technical Team and approved in Standards (guidelines README). A method that should become a rule goes on as a proposal to revise the guidelines (`tech:journey/ontology-method-development`, hands to "Revision of the product-ontology guidelines").
- **A revised method reaches Domain agent methods as a message.** It crosses as an agreed "method revised" message on the existing row "knowledge-engineering method", with no new capability (decided 7 December 2026, Technical survey decisions, Knowledge Engineering 11).
- **The method is used for the context map too.** Journeys that build or move an ontology use context mapping when drawing the map: in `pt:journey/existing-product-ontology-build` the method is used at stage 8, "Drawing of the context map", as well as at stage 7 (Knowledge Engineering 12).
- **Teams learn of a revised or withdrawn method from the method events.** A Product Team learns of it from the method events on the existing row "ontology methods, coaching" (here `tech:event/domain-modeling-and-context-mapping-method/ontology-method-set`); a withdrawal is a method version that withdraws the method. The notice binds no team (second confirmation cycle, 10 December 2026: open-register-2 `confirm-apply/ROUND-3-OUTCOME.md` Q-126, confirmed by The Board in `BOARD-ANSWERS.md`; Technical survey decisions, Knowledge Engineering 1; Product Team survey decisions, Product Ontology 16).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 7, Drawing of the domain map. The specification and contract are written for this journey.
- Also, in the graphs: `pt:journey/initial-ontology-establishment` (stage 2), `tech:journey/ontology-method-development` (3), `tech:journey/new-product-ontology-start` (3), `tech:journey/domain-agent-method-release` (2).

## Specification

[`../specifications/domain-modeling-and-context-mapping-method.feature`](../specifications/domain-modeling-and-context-mapping-method.feature)

## Contract

[`../contracts/domain-modeling-and-context-mapping-method.md`](../contracts/domain-modeling-and-context-mapping-method.md) (draft).

## Personal data

None. The method describes how to model a domain and names no person.

## Jurisdiction

No legal point arises: the method is internal practice. Nothing here states a law for the US, Canada or elsewhere.

## Open questions

1. **Notice of a changed method.** Settled 10 December 2026 (second confirmation cycle, Q-126): teams learn from the method events on the existing row, and the notice binds no team (Exceptions). `tech.undecided.ontology-method-change-notice-not-defined` is no longer cited and retires with no replacement. The gap at stage 8 of `tech:journey/ontology-method-development` ("No capability covers retiring a superseded ontology method or telling teams that still use it") is the Technical steward's to reword.
2. **Hand-off to agent methods.** Decided 7 December 2026 (Knowledge Engineering 11): an agreed "method revised" message on the row "knowledge-engineering method", with no new capability (Exceptions). The row's cross-domain contract is not written; the message is to be added to the context map's row.
3. **Stage 8.** Decided 7 December 2026 (Knowledge Engineering 12): stage 8 of `pt:journey/existing-product-ontology-build` uses the method (Exceptions); the graph's journey stage is to be changed.
4. **Standing of the lifecycle.** Guide 2 tags the lifecycle *Established*, while the guidelines as a whole are `status: draft`, approved in Standards only as far as recorded. Whether any part of the method binds a team is therefore read from the policy above (point 3), not from the tag. Needs agreement from `mgmt-shared-operations`.
5. **Role question, parked:** who holds the Ontology methodologist role belongs in the Management domain map's open questions.
