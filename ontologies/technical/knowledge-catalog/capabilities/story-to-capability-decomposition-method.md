---
id: tech:catalog/capability/story-to-capability-decomposition-method
status: accepted
steward: tech:role/specification-practice-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/story-to-capability-decomposition-method]
sources:
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Specification & contract methods "User stories into capabilities, ..."; purpose "Practices and tooling, not execution" and "Demonstrate, don't police")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Specification & contract methods | specification & contract templates | Out to the team"; section 1, "Ontology engineering methods | Specification & contract methods | specification practice"; section 2, "Knowledge Engineering → Product Teams | Open host service")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Catalog stewardship & change control | specification & contract templates | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 12)
  - ontologies/technical/domain-models/journey-map.md (Releasing specification and contract methods, stage 2; Equipping a new product ontology, stage 6; Coaching a Product Team on its ontology, stage 3)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode and roles)
  - guidelines/product-ontology/02-lifecycle.md (phase 3, Structured specifications)
  - guidelines/product-ontology/08-how-to-build.md (step 15)
  - guidelines/product-ontology/README.md (rules 5 and 20)
  - mgmt:rag/organizational-operating-model
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
---

# Story-to-capability decomposition method

Providing the method and templates for turning user stories into capabilities.

## Where it sits

Subdomain **Specification & contract methods**, in the Technical Team's **Knowledge Engineering** domain: "User stories into capabilities, Gherkin acceptance criteria, capability and cross-domain contracts, DDR practice (ADR practice sits in Architecture decision practice (ADRs))" (Technical domain map). The subdomain says where the responsibility sits; it does not act. Gherkin acceptance criteria, contracts and decision records are other candidate capabilities of the same subdomain. Applying the method to a product sits in the Product Team: the graph relates this capability to **Contracts & MCP tool catalog** ("application of the templates to the product"), where Capability and specification writing sits.

What reaches the Product Teams is recorded in both teams' context maps:

- Technical context map, Product Teams: "Specification & contract methods | specification & contract templates | Out to the team".
- Product Team context map, Technical Team: "Catalog stewardship & change control | specification & contract templates | Into the Product Team".

The maps end the row in Catalog stewardship & change control, while the graph names Contracts & MCP tool catalog (Open questions 4). Inside the Technical Team, "Ontology engineering methods | Specification & contract methods | specification practice | Specifications follow from the domain model" (Technical context map, section 1). The coupling to the Product Teams is an **open host service** (section 2).

## Roles

- **Accountable:** Specification practice coach (`tech:role/specification-practice-coach`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Consistency of capabilities with the domain decomposition".
- On the applying side, stage 12 of `pt:journey/existing-product-ontology-build` names the Contract and tool curator (`pt:role/contract-and-tool-curator`), the Domain modeler (`pt:role/domain-modeler`) and the Product engineer (`pt:role/product-engineer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "AI can draft and refine the decomposition method and templates from worked examples; a role holder approves each revision." The approving role is taken to be the accountable role, the Specification practice coach (candidate).

## What the method follows

The method sets out how a team does what the product-ontology guidelines already describe; it adds no rule of its own:

- "Organize user stories into capabilities with actors, goals, preconditions, exceptions and Gherkin acceptance criteria" (guide 2, phase 3; operating model, Product Ontology Lifecycle, 3).
- "A capability is something the business can do ..., not a screen or an endpoint", with one capability concept as the traceability record (guide 8, step 15, a how-to). Starting from candidate capabilities where stories are thin is *Proposed* there.
- "Every capability belongs to one subdomain and records what each other domain it spans contributes or receives" (rule 20, *Proposed*). Kept as proposed.

## Starts when

- A need to add or change the template for stories into capabilities is found (`tech:journey/specification-method-release`, trigger and stage 2, "Drafting of templates and guidance").
- A Product Team takes up the method: when starting a product's ontology (`tech:journey/new-product-ontology-start`, stage 6), when asking for coaching (`tech:journey/ontology-coaching-engagement`, stage 3), or, in this journey, when organizing the capabilities of a product it already runs (`pt:journey/existing-product-ontology-build`, stage 12).

## Ends when

*Proposed* boundary, from the candidate journeys and the graph mode: a drafted or revised method and its templates have been approved by the Specification practice coach and are offered to the Product Teams, or the draft has been declined and the method approved before stands. Applying it to a product (grouping the stories, writing capability entries and specifications) is the team's, in Capability and specification writing.

## Exceptions

Settled by a domain map, a context map, the guidelines or a catalog rule:

- **Approved before offered.** A drafted revision is not the method until the Specification practice coach approves it (graph mode reason; candidate).
- **Offered, not imposed.** Teams take up the method because it helps; only standards approved in the Management Team's Standards subdomain bind (Technical domain map, purpose; context-map design rules). The method is not a product-ontology guideline: those are proposed by the Technical Team and approved by Standards (`CLAUDE.md`, Product ontology guidelines).
- **The team decides its own capabilities.** The method decomposes no team's stories for it and approves no team's capabilities; human stewards in the team decide meaning (guidelines rule 5, Established; [policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2).

Not settled; each is an open question:

- How an existing product's stories are treated where they describe screens or endpoints, or disagree with the code and decision records (Open questions 1).
- Whether the method is put forward as a guideline for Standards' approval (Open questions 2).
- Its division of work with Reverse engineer existing product in stage 12 (Open questions 3).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).
- Guidelines rule 5 (Established): "Domain agents propose; human stewards decide meaning". Rule 20 (Proposed). Recorded in `guidelines/product-ontology/README.md`; no catalog entry.
- "Product Teams are customers ... never routine approval gates" (context-map design rules). Recorded; no catalog entry.
- No law is stated here.

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 12, Organization of capabilities and writing of specifications. The specification and contract are written for this journey.
- Its home journey is `tech:journey/specification-method-release` (stage 2). Also, in the graphs: `tech:journey/new-product-ontology-start` (6), `tech:journey/ontology-coaching-engagement` (3) and `pt:journey/initial-ontology-establishment` (11).

## Specification

[`../specifications/story-to-capability-decomposition-method.feature`](../specifications/story-to-capability-decomposition-method.feature)

## Contract

[`../contracts/story-to-capability-decomposition-method.md`](../contracts/story-to-capability-decomposition-method.md) (draft). The cross-domain contract for the row "specification & contract templates": [`../contracts/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md`](../contracts/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md) (draft).

## Personal data

None intended. Worked examples are drawn from ontologies, not from people; a story that names a person is not used as an example.

## Open questions

1. **Existing products' stories.** In an existing product, stories may describe screens or endpoints, or disagree with the code and decision records (guide 8, step 15, "Reference: durion": story files, few with Gherkin). When the Technical Team drafts from them at the team's request, screen and endpoint stories become evidence and conflicts between stories and code are listed as gaps for the steward (Product Ontology 17). How the method itself handles them is not recorded.
2. **Guideline or method.** Whether the decomposition method is put forward through Technical standards as a product-ontology guideline for Standards' approval, or stays an offered method, is not recorded.
3. **Reverse engineering.** Stage 12 also uses Reverse engineer existing product, which turns stories into ontology drafts. Whether its drafts must follow this method is not recorded. Needs agreement within Knowledge Engineering (Ontology engineering methods).
4. **Where the row ends.** Both context maps end "specification & contract templates" in Catalog stewardship & change control; the graph relates this capability to Contracts & MCP tool catalog, where Capability and specification writing sits. Needs agreement from `pt-product-ontology`.
5. **Revision notice.** No capability is recorded as telling teams that a template changed; the specification method release journey ends in "Offer and coaching" (stage 5).
6. **Role question, parked:** who holds the Specification practice coach role belongs in the Management domain map's open questions.
