---
id: pt:catalog/capability/actor-role-and-journey-modeling
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/actor-role-and-journey-modeling]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/04-practitioner-research.md
  - guidelines/product-ontology/08-how-to-build.md
  - guidelines/product-ontology/09-capabilities-and-roles.md
  - pt:catalog/capability/strategic-domain-modeling
---

# Actor, role and journey modeling

Describing the product's actors and personas, the roles in its domain and the journeys through it, keeping personas, roles and access roles apart, and using the journeys to find missing capabilities.

## Where it sits

Subdomain **Domain modeling & context mapping**, in the Product Team's **Product Ontology** domain (`pt:subdomain/domain-modeling-context-mapping`). The domain map gives the subdomain "Strategic domain modeling, subdomains, bounded contexts and their relationships"; the graph adds this capability as a proposal. (A subdomain says where the responsibility lives; it does not act.)

The roles and journeys described here are those **of the product's domain** (the people and work the product serves), not Durion's own team roles.

The graph relates the capability to three other subdomains:

- **Product design & UX** (Product Team, Product Development): "Source of personas from design work". No context-map row runs from Product design & UX to Domain modeling & context mapping (open question 2).
- **Customer feedback & discovery** (Product Team, Customer Experience): "Source of customer needs and observed journeys". No context-map row runs from it to Domain modeling & context mapping (open question 2).
- **Contracts & MCP tool catalog** (Product Team, same domain): "Access roles, kept apart from personas and roles".

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Domain modeler (`pt:role/domain-modeler`).
- **Contributing:** Practitioner researcher (`pt:role/practitioner-researcher`): "Evidence of how practitioners work". Contract and tool curator (`pt:role/contract-and-tool-curator`): "Separation of access roles from personas and roles".
- **In `pt:journey/existing-product-ontology-build`, stage 11:** the Domain modeler, the Practitioner researcher and the Product designer (`pt:role/product-designer`). The graph gives the Product designer no edge to this capability (open question 3).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-led, human-approved.
- **Provider:** in-house.
- **Reason given in the graph:** "AI can draft actors, roles and journeys and spot missing capabilities; a role holder confirms they match the real domain."

Guide 8, step 13 (*Proposed* outputs) describes the work: one concept per actor (personas, external parties and the system where it acts on its own); personas kept apart from access roles; one concept per role, "a named set of responsibilities, not a person or a position", with a home domain; one concept per journey with its start, end, outcome, stages and the capabilities each stage uses; and journeys used to find gaps both ways (stages with no capability, capabilities in no journey). Guide 9 sets the three notions apart: a **persona** is "a kind of person the product serves, for design"; a **role** is "a set of responsibilities in the domain, for the model"; an **access capability or access role** is "the permissions a job needs, for authorization", kept in `tools/`. "A persona never grants access, and a role says what someone is answerable for, not what they may do in the software."

## Starts when

A model of the product's domain exists and its actors, roles and journeys are to be described or revised. In `pt:journey/existing-product-ontology-build` it is stage 11, "Description of actors, roles and journeys", after the glossary is drafted (stage 10).

## Ends when

The Domain modeler has confirmed that the drafted actors, roles and journeys match the real domain (graph, mode reason), and the confirmed description, with the gaps the journeys found, is available for the team's agreement of the model and for meaning approval in Catalog stewardship & change control (stages 15 and 16 of the same journey). Missing capabilities the journeys found are available to Capability and specification writing (stage 12).

Defining access roles and their permissions is not this capability: it sits in Contracts & MCP tool catalog. Writing capabilities and specifications is Capability and specification writing (`pt:capability/capability-and-specification-writing`).

## Exceptions

Settled by the sources:

- **The draft has not been confirmed.** It is a draft, not a description of the domain (graph, mode reason; guidelines, rule 5, *Established*). A declined draft does not stand.
- **A persona or a role is used to grant access.** It grants none: access comes from access roles in Contracts & MCP tool catalog (guide 9; guidelines rule 9, *Established*: "Enforce authorization at execution time").
- **A journey stage has no fitting capability or an open question.** It is marked as a gap; the open question is not answered by filling the stage (guide 9, Journeys).
- **A persona would describe a real person.** It describes a kind of person; personal details stay out of the catalog and the graph (guide 9; guide 4, "Keep personal details out of the catalog and the graph").
- **The confirmed description is taken for approved meaning.** It becomes authoritative only through meaning approval in Catalog stewardship & change control (guidelines, rule 2, *Established*).

Not settled; each is an open question: whether the confirmation is the Domain modeler's or another role holder's (open question 1); how personas and observed journeys reach this subdomain (open question 2).

## Rules it depends on

No catalog policy or invariant governs this capability, and this entry adds none. It rests on these recorded statements, which it does not turn into rules:

- Product ontology guidelines, [one-page summary](../../../../guidelines/product-ontology/README.md#the-rules-on-one-page): rules 2, 5 and 9 (*Established*); rules 19, 20 and 23 (*Proposed*).
- [Guide 8](../../../../guidelines/product-ontology/08-how-to-build.md), step 13; [guide 9](../../../../guidelines/product-ontology/09-capabilities-and-roles.md), Roles and Journeys; [guide 4](../../../../guidelines/product-ontology/04-practitioner-research.md), Safeguards.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build`, Building the ontology of an existing product | 11, Description of actors, roles and journeys |
| `pt:journey/initial-ontology-establishment`, Establishing a new product's ontology | 10, Description of actors, roles and journeys |

This entry was written for the first journey.

## Specification

[`../specifications/actor-role-and-journey-modeling.feature`](../specifications/actor-role-and-journey-modeling.feature)

## Contract

[`../contracts/actor-role-and-journey-modeling.md`](../contracts/actor-role-and-journey-modeling.md) (draft).

## Open questions

1. **Who confirms.** The mode reason says "a role holder confirms they match the real domain"; it does not say which. The entry takes the accountable role, the Domain modeler; it may mean a holder of the role being described, or a practitioner.
2. **How personas and observed journeys arrive.** The graph relates the capability to Product design & UX (personas) and Customer feedback & discovery (needs and observed journeys); neither has a context-map row into Domain modeling & context mapping. Reported in the run's notes.
3. **The Product designer.** Named at stage 11 of the journey but has no edge to the capability; guide 9 says to report a role that should contribute rather than link it.
4. **Where the descriptions live.** Guide 8 proposes `domain-models/actors/`, `roles/` and `journeys/`; guide 9 puts personas in `domain-models/actors/`. Whether they become catalog concepts and through which approval is not recorded beyond rule 2.
5. **The roles are candidates.** Who holds "Domain modeler", "Practitioner researcher" and "Contract and tool curator" is a role question, parked in the Management domain map's open questions.
