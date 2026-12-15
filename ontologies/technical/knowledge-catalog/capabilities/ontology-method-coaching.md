---
id: tech:catalog/capability/ontology-method-coaching
status: accepted
steward: tech:role/ontology-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/ontology-method-coaching]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, secondary mode, mode reason, accountable and contributing roles, and its relation to pt:domain/product-ontology)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, "Each Product Team remains accountable for its own ontology"; purpose, "Demonstrate, don't police")
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 2, "Knowledge Engineering → Product Teams, Open host service"; section 4, "Ontology engineering methods | ontology methods, coaching | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Domain modeling & context mapping | ontology methods, coaching | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 3)
  - ontologies/technical/domain-models/journey-map.md (Coaching a Product Team on its ontology, stages 1, 3 and 5, and the gap at stage 1; Equipping a new product ontology, stage 2)
  - "guidelines/product-ontology/README.md (Who this is for: the Technical Team \"Runs nothing; coaches teams\"; rules 2 and 5)"
  - guidelines/product-ontology/03-knowledge-authority.md (Human semantic stewardship)
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/policy/shared-semantic-models-are-governed-by-the-team-that-built-them
  - tech:catalog/capability/knowledge-graph-and-catalog-method
---

# Ontology method coaching

Coaches Product Teams in using the ontology engineering methods and templates while each team stays accountable for its own ontology (graph description).

## Where it sits

Subdomain **Ontology engineering methods**, in the Technical Team's **Knowledge Engineering** domain (Technical domain map). The subdomain says where the responsibility sits; it does not act. The guidelines put it in one line: the Technical Team "owns the methods and tooling in these guidelines ... Runs nothing; coaches teams" (`guidelines/product-ontology/README.md`, Who this is for).

What leaves the team is the row "Ontology engineering methods | ontology methods, coaching | Out to the team" (Technical context map, section 4), received in the Product Team's **Domain modeling & context mapping** ("Into the Product Team"). The graph relates the capability to the whole Product Ontology domain ("destination of methods and coaching"). The coupling is an **open host service**: "Methods, templates and coaching. Each team stays accountable for its own ontology" (section 2). The cross-domain contract for the row is written with this entry.

## Roles

- **Accountable:** Ontology methodologist (`tech:role/ontology-methodologist`).
- **Contributing:** Specification practice coach (`tech:role/specification-practice-coach`): "Coaching on the specification and contract part of the method"; Semantic registry curator (`tech:role/semantic-registry-curator`): "Pointers to reusable registered models during coaching".
- Named with it at stage 3 of `pt:journey/existing-product-ontology-build`: the Domain modeler (`pt:role/domain-modeler`) and the Catalog steward (`pt:role/catalog-steward`), Product Team, who are coached.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with **AI-autonomous** as a secondary mode; provider **in-house**. Reason given there: "Coaching rests on trust between people and reading a team's situation; an agent can answer routine method questions unaided." So a person holding the Ontology methodologist role (or a contributing role) coaches, with AI help; an AI agent may answer a routine question about what an approved method says. The limits of unattended answers are not set (open question 3).

## Starts when

- In `pt:journey/existing-product-ontology-build` (stage 3, "Coaching in the ontology methods"): the Product Team has decided to build the ontology of the product it already runs (stage 1) and planned the build (stage 2).
- More generally, when "a Product Team asks for help with modeling, catalog, research, specification or quality questions on its ontology" (trigger, *Coaching a Product Team on its ontology*), or when a new or revised method is offered (*Developing an ontology engineering method*, stage 7).

## Ends when

*Proposed* boundary, drawn from the coaching journey: the team has been coached on the method it asked about, and the **method lessons** (*Proposed* name) are recorded for method improvement ("The Product Team has applied the methods to its problem and the lessons are recorded for method improvement", outcome of *Coaching a Product Team on its ontology*). Applying the method sits in the Product Team (stage 4 of that journey: Strategic domain modeling, Catalog change control, Contract definition); improving the method sits in Ontology practice assessment (stage 5).

## Exceptions

Settled by a domain map, a context map, a recorded decision, the guidelines or a catalog rule:

- **The team stays accountable and does the work.** "Each Product Team remains accountable for its own ontology" (Technical domain map); [policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 and 2. Coaching decides, approves, writes and changes nothing in a team's ontology; "human stewards decide meaning" (guidelines, rule 5, Established).
- **Coaching is a service, not a gate.** Interfaces to Product Teams are "services or published constraints with help to meet them, never routine approval gates" (context-map design rules). Being coached is not a condition of anything.
- **A pointer to a registered model is not adoption.** The Semantic registry curator may point to registered models during coaching (graph); whether one fits is judged with the compatibility method, and a registered model stays governed by the team that built it ([policy](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md), point 1).
- **Coaching covers approved methods.** What is offered to teams is an approved method version (`tech:catalog/contract/knowledge-graph-and-catalog-method`, guarantee 1); a drafted revision is not coached as the method.

Not settled; each is an open question:

- How a coaching request is taken in (open question 1).
- What of a team's ontology may be in the method lessons (open question 2).
- The limits of unattended answers (open question 3).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft), points 1 to 3.
- [Shared semantic models are governed by the team that built them](../policies/shared-semantic-models-are-governed-by-the-team-that-built-them.md) (Technical Team, draft), point 1.
- Guidelines rules 2 and 5 (Established); context-map design rules (`CLAUDE.md`). No catalog entry.
- No law is stated here; none is known to bear on method coaching.

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 3, Coaching in the ontology methods. The specification and contract are written for this journey.
- Also, in the graphs: `pt:journey/initial-ontology-establishment` (stage 2), `tech:journey/ontology-coaching-engagement` (1 and 3), `tech:journey/new-product-ontology-start` (2), `tech:journey/ontology-method-development` (7), `tech:journey/product-ontology-guideline-revision` (6), `tech:journey/practitioner-research-method-release` and `tech:journey/specification-method-release`.

## Specification

[`../specifications/ontology-method-coaching.feature`](../specifications/ontology-method-coaching.feature)

## Contract

[`../contracts/ontology-method-coaching.md`](../contracts/ontology-method-coaching.md) (draft), and the cross-domain contract for the row "ontology methods, coaching": [`../contracts/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md`](../contracts/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md) (draft).

## Personal data

None intended. Coaching here is on methods for a product's ontology, not coaching of a person; a coaching request and a method lesson name a team, a method and a problem, not people. Business Support's coaching of people is a different service (`bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall` governs that, not this).

## Open questions

1. **Intake.** "No intake or service-level step is defined for KE requests; the service catalog entry is a candidate only" (gap, *Coaching a Product Team on its ontology*, stage 1) (`tech.undecided.coaching-request-intake-not-defined`).
2. **What the lessons may hold.** The coaching row runs one way ("Out to the team"); the journey's outcome records lessons for method improvement. Whether a lesson may hold anything of the team's ontology, and on whose consent, is not recorded (`tech.undecided.coaching-lessons-content-not-agreed`). The neighbouring gap for quality results says "sharing would be by consent, not a gate" (`tech:journey/ontology-practice-assessment`, stage 1).
3. **Unattended answers.** The secondary mode is AI-autonomous; no limits are set on what an AI agent may answer with no person present (`tech.undecided.unattended-method-answer-limits-not-set`).
4. **Role question, parked:** who holds the Ontology methodologist role belongs in the Management domain map's open questions.
