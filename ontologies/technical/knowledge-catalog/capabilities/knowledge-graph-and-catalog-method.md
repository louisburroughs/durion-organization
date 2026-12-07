---
id: tech:catalog/capability/knowledge-graph-and-catalog-method
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/knowledge-graph-and-catalog-method]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, mode reason, accountable and contributing roles, and its relations to pt:subdomain/catalog-stewardship-change-control and tech:subdomain/ontology-quality-validation-tooling; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, "Each Product Team remains accountable for its own ontology"; Ontology engineering methods; purpose, "Practices and tooling, not execution" and "Demonstrate, don't police"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 1, "quality criteria" and "knowledge-engineering method"; section 2, "Knowledge Engineering → Product Teams, Open host service"; section 4, "Ontology engineering methods | ontology methods, coaching | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 3, and the gap at stage 17)
  - ontologies/technical/domain-models/journey-map.md (Developing an ontology engineering method, stage 3; Equipping a new product ontology; Defining the quality criteria, stage 1)
  - guidelines/product-ontology/README.md (rules 2, 3, 5, 11 and 22)
  - guidelines/product-ontology/03-knowledge-authority.md (Evidence is not policy; Human semantic stewardship; Change control)
  - guidelines/product-ontology/08-how-to-build.md (How the ontology grows; steps 15 to 18; status mapping, Proposed)
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/capability/ontology-consistency-checking
  - tech:catalog/capability/ambiguity-detection
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 10)
---

# Knowledge graph and catalog method

Defines how agreed meaning moves from a domain model into the knowledge graph and the authoritative catalog (graph description).

## Where it sits

Subdomain **Ontology engineering methods**, in the Technical Team's **Knowledge Engineering** domain: "The domain-first lifecycle: strategic domain modeling, decomposition and context mapping, the knowledge graph and the authoritative catalog" (Technical domain map). Knowledge Engineering supplies "methods and tooling for building product ontologies. Each Product Team remains accountable for its own ontology." The subdomain says where the responsibility sits; it does not act.

Inside Knowledge Engineering the subdomains share a model (shared kernel, Technical context map, section 2). The method is the source of the **quality criteria** that Ontology quality & validation tooling checks ("Quality checks test what the method requires", section 1; graph relation "destination of the quality criteria to check"), and of the knowledge-engineering lifecycle that Domain agent methods follows (section 1).

What leaves the team is the row "Ontology engineering methods | ontology methods, coaching | Out to the team" (section 4), received in the Product Team's **Domain modeling & context mapping**. The graph relates this capability to the Product Team's **Catalog stewardship & change control** ("application of the method to the product's catalog"); no context-map row carries the method to that subdomain (open question 3). The coupling is an **open host service**: "Methods, templates and coaching. Each team stays accountable for its own ontology" (section 2).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Ontology methodologist (`tech:role/ontology-methodologist`).
- **Contributing:** Ontology quality toolsmith (`tech:role/ontology-quality-toolsmith`): "Quality criteria for the graph and catalog that the tooling checks".
- Named with it at stage 3 of `pt:journey/existing-product-ontology-build`: the Domain modeler (`pt:role/domain-modeler`) and the Catalog steward (`pt:role/catalog-steward`), Product Team, who apply the method to their own product.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "The promotion steps are procedural, so AI can draft method revisions; a role holder approves each change before teams follow it." So an AI agent may draft a **method revision** (*Proposed* name); it stands, and is offered to Product Teams, only once a person holding the Ontology methodologist role has approved it.

## Starts when

- In `pt:journey/existing-product-ontology-build` (stage 3, "Coaching in the ontology methods"): the Product Team has decided to build the ontology of the product it already runs (stage 1) and planned the build (stage 2), and takes up the method, with coaching (`tech:capability/ontology-method-coaching`, same stage).
- In the Technical Team's own journeys: a method gap is drafted into a revision (`tech:journey/ontology-method-development`, stage 3), or quality criteria are to be defined (`tech:journey/ontology-quality-tool-release`, stage 1).

## Ends when

*Proposed* boundary, drawn from the graph description and the journeys, not from a decision: an approved version of the method is available to Product Teams, saying how agreed meaning moves from a domain model into the graph and the catalog, and the quality criteria it implies are available to Ontology quality & validation tooling. Applying the method to a product (approving meaning, writing the catalog, authoring the graph) is not this capability: it sits in the Product Team's Catalog stewardship & change control (`pt:capability/meaning-approval`, `pt:capability/knowledge-graph-authoring`).

## Exceptions

Settled by a domain map, a context map, a recorded decision, the guidelines or a catalog rule:

- **The method moves nothing itself.** Only agreed meaning moves into the catalog and graph, and a steward approves it: "The catalog is authoritative; RAG is evidence" and "human stewards decide meaning" (guidelines, rules 2 and 5, Established); "They become policy only when a steward approves them into the catalog" (guide 3). The method describes the move; the Product Team makes it.
- **A revision stands only when approved.** An AI-drafted revision is not offered until the Ontology methodologist has approved it (graph mode reason; guidelines rule 5).
- **The method is not binding.** "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose and Decisions from review). A team adopts the method because it helps (open host service); a revision that should become a rule goes on to *Revising the product-ontology guidelines* (`tech:journey/ontology-method-development`, "Leads to").
- **The Product Team stays accountable.** [Policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 to 3: the method changes nothing in a team's ontology and approves nothing.
- **Ambiguity criteria come first.** The Ontology methodologist role writes the ambiguity criteria first; a domain agent method version must then pass a trial and a missed-ambiguity test in Domain agent methods before the Agent methods engineer role approves it (decided 7 December 2026, Technical survey decisions, AI & Agent Engineering 10). This entry carries the criteria with the method's quality criteria, as the method is the source of the lifecycle Domain agent methods follows (stage 2 of `tech:journey/domain-agent-method-release`); the criteria are not yet written (open question 6).

Not settled; each is an open question:

- The node and edge types of a product graph (open question 1).
- The quality criteria (open question 2).
- Which Product Team subdomain receives the method (open question 3).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft), points 1 to 3.
- Guidelines rules 2, 3 and 5 (Established), rule 11 (Proposed), and guide 3, Change control (Established). Recorded in `guidelines/product-ontology/`; no catalog entry.
- Context-map design rules (`CLAUDE.md`): interfaces to Product Teams are services, never routine approval gates. Recorded; no catalog entry.
- No law is stated here; none is known to bear on the method.

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 3, Coaching in the ontology methods. The specification and contract are written for this journey.
- Also, in the graphs: `pt:journey/initial-ontology-establishment` (stage 2), `tech:journey/ontology-method-development` (3), `tech:journey/domain-agent-method-release` (2), `tech:journey/ontology-quality-tool-release` (1).

## Specification

[`../specifications/knowledge-graph-and-catalog-method.feature`](../specifications/knowledge-graph-and-catalog-method.feature)

## Contract

[`../contracts/knowledge-graph-and-catalog-method.md`](../contracts/knowledge-graph-and-catalog-method.md) (draft). It reaches Product Teams through the cross-domain contract for the row "ontology methods, coaching": [`../contracts/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md`](../contracts/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md) (draft).

## Personal data

None. The method holds no product's content and no person's data.

## Open questions

1. **Product graph types.** "The node and edge types guide 8 proposes for product graphs are not yet agreed with the Technical Team or added to the schema" (gap, `pt:journey/existing-product-ontology-build`, stage 17). The method cannot say which types agreed meaning becomes until they are agreed (existing code `tech.undecided.product-graph-schema-not-agreed`). Needs agreement from `pt-product-ontology`.
2. **Quality criteria.** The checks "test what the method requires" (Technical context map, section 1), but no criteria are written (`tech:catalog/capability/ontology-consistency-checking`, open question 1). *Proposed:* the first approved method version carries them, starting from guide 6's consistency questions.
3. **Receiving subdomain.** The graph relates the method to Catalog stewardship & change control; the context maps carry "ontology methods, coaching" only into Domain modeling & context mapping. Reported as a hand-over without a context-map row.
4. **Status words.** Guide 8 proposes mapping the house statuses to OKF's and says guide 6 and the catalog-entry template "should be brought into line"; which the method follows is not decided.
5. **Role question, parked:** who holds the Ontology methodologist role belongs in the Management domain map's open questions.
6. **Ambiguity criteria.** Decided 7 December 2026 (AI & Agent Engineering 10) that the Ontology methodologist writes them first; what they say is not written, and how the missed-ambiguity test is run is Domain agent methods' (`tech:catalog/capability/ambiguity-detection`, open question 1). Which capability of Ontology engineering methods holds them is read here as this one; the decision does not name it.
