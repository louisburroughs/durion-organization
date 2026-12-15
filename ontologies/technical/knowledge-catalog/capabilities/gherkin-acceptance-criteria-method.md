---
id: tech:catalog/capability/gherkin-acceptance-criteria-method
status: accepted
steward: tech:role/specification-practice-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/gherkin-acceptance-criteria-method]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, mode reason and accountable role)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Specification & contract methods; purpose)
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 1, row "specification practice"; section 2, "Knowledge Engineering → Product Teams, Open host service"; section 4, Product Teams row "Specification & contract methods | specification & contract templates | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team row "Catalog stewardship & change control | specification & contract templates | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stage 12)
  - ontologies/technical/domain-models/journey-map.md (Releasing specification and contract methods, stages 2 and 5)
  - guidelines/product-ontology/02-lifecycle.md (step 3, Established)
  - guidelines/product-ontology/05-contracts-and-tools.md (Backend contracts, Established)
  - guidelines/product-ontology/08-how-to-build.md (step 15, item 3)
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates
---

# Gherkin acceptance criteria method

Provides the practice and templates for writing acceptance criteria in Gherkin (graph description).

## Where it sits

Subdomain **Specification & contract methods**, in the Technical Team's **Knowledge Engineering** domain: "User stories into capabilities, Gherkin acceptance criteria, capability and cross-domain contracts, DDR practice (ADR practice sits in Architecture decision practice (ADRs))" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The practice reaches Product Teams on the row "Specification & contract methods | specification & contract templates | Out to the team" (Technical context map, section 4), which the Product Team map receives in **Catalog stewardship & change control** ("Into the Product Team"). The coupling is an **open host service** (section 2). A cross-domain contract for the row is written with this entry. Inside Knowledge Engineering, the row "Ontology engineering methods | Specification & contract methods | specification practice" says "Specifications follow from the domain model".

The graph gives this capability no relation to a Product Team subdomain. In the journey, the team's specifications are written in **Contracts & MCP tool catalog** (`pt:capability/capability-and-specification-writing`, stage 12), not in the subdomain the context map lands the templates in (open question 2).

## Roles

- **Accountable:** Specification practice coach (`tech:role/specification-practice-coach`). No contributing role is in the graph.
- Named at stage 12 of `pt:journey/existing-product-ontology-build`, as users in their own team: the Contract and tool curator, the Domain modeler and the Product engineer (Product Team), with the Specification practice coach.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "Gherkin practice is well documented, so AI can draft the practice and templates; a role holder approves them." An AI agent drafts; a person holding the Specification practice coach role approves or declines before anything is offered.

## Starts when

- In `pt:journey/existing-product-ontology-build` (stage 12, "Organization of capabilities and writing of specifications"): a Product Team organizes its existing product's stories into capabilities and writes their acceptance criteria.
- In `tech:journey/specification-method-release` (stage 2, "Drafting of templates and guidance"): a need to add or change a specification template is found.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the Specification practice coach has approved or declined a drafted practice or template, and an approved one is available to Product Teams with the specification and contract templates. Writing a product's acceptance criteria is not this capability: it sits in the Product Team's Capability and specification writing.

## Exceptions

Settled by a domain map, a context map, the guidelines or a catalog rule:

- **What the practice follows.** User stories organized into capabilities with actors, goals, preconditions, exceptions and Gherkin acceptance criteria (guide 2, step 3, *Established*); a scenario names the business outcome, not the click path, and the specification names the rules each scenario depends on and its sources (guide 8, step 15); contracts link to their Gherkin scenarios (guide 5, *Established*).
- **A draft is not the practice.** A drafted practice or template is offered only once the Specification practice coach has approved it; a declined draft does not stand (graph mode reason; candidate).
- **The team writes and approves its own criteria.** The practice writes no product's acceptance criteria and approves none; only a standard approved in Standards binds a team ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 to 3; Technical context map, design principles 1 and 2).

Not settled; each is an open question:

- How teams learn that the practice changed (open question 1).
- The receiving subdomain (open question 2).
- Where the `.feature` files sit (open question 3).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 12, Organization of capabilities and writing of specifications. The specification and contract are written for this journey.
- Also, in the graphs: `pt:journey/initial-ontology-establishment` (stage 11), `tech:journey/specification-method-release` (2), `tech:journey/ontology-coaching-engagement` (3).

## Specification

[`../specifications/gherkin-acceptance-criteria-method.feature`](../specifications/gherkin-acceptance-criteria-method.feature)

## Contract

[`../contracts/gherkin-acceptance-criteria-method.md`](../contracts/gherkin-acceptance-criteria-method.md) (draft), and the cross-domain contract for the row "specification & contract templates", written with this entry: [`../contracts/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md`](../contracts/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md) (draft).

## Personal data

None. The practice describes how acceptance criteria are written and names no person.

## Jurisdiction

No legal point arises: the practice is internal method. Nothing here states a law for the US, Canada or elsewhere.

## Open questions

1. **Notice of a changed practice.** `tech:journey/specification-method-release` ends at an offer and coaching (stage 5); no capability tells teams that a template changed; `tech.undecided.specification-method-change-notice-not-defined`.
2. **Receiving subdomain.** The context maps land the templates in Catalog stewardship & change control; the journey's specifications are written in Contracts & MCP tool catalog. Needs agreement from `pt-product-ontology`.
3. **Where the files sit.** Guide 8 (step 15) puts `.feature` files under `specifications/<slug>/` with a specification concept beside them; this repository keeps one `specifications/<slug>.feature` per capability with its header comments. Which the practice offers is not decided.
4. **Role question, parked:** who holds the Specification practice coach role belongs in the Management domain map's open questions.
