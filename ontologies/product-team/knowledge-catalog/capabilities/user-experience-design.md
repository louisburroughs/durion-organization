---
id: pt:catalog/capability/user-experience-design
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/user-experience-design]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - guidelines/product-ontology/README.md
  - pt:catalog/policy/team-designs-its-own-product
  - pt:catalog/contract/feature-implementation
  - pt:catalog/contract/customer-discovery-research
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
---

# User experience design

Designing the product's user flows, interactions and interface before they are built (graph description).

This is a candidate capability (`props.status: candidate`, `basis: map`). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product design & UX**, in the Product Team's **Product Development** domain (`pt:subdomain/product-design-ux`): "Designing the product's user experience and interface, and keeping the product's own design system, using the Technical Team's design methods where they help" (domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to:

- **Product engineering** (same domain): "destination of designs to build". Context-map row "Product design & UX | Product engineering | designs | The team builds what it has designed".
- **Design systems & UX practices** (Technical Team): "source of design methods". Row "Product design & UX | design methods & systems | Into the Product Team" (Technical Team side owns what is exposed; no cross-domain contract for it was found).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Product designer (`pt:role/product-designer`).
- **Contributing:** Product engineer (`pt:role/product-engineer`): "Feasibility input on designs before they are built".
- Named on stage 3 of `pt:journey/feature-delivery`: Customer insight steward (`pt:role/customer-insight-steward`), through Customer discovery research.

## How it is done

Candidate, from the graph: **mode** AI-assisted; **provider** in-house. Reason given: "Design choices rest on judgement about users and product intent; AI drafts flows and mock-ups but a designer role leads."

## Starts when

- Planned work that changes what users see or do reaches the team's design work (`pt:journey/feature-delivery`, stage 1 "Intake of the planned work", then stage 3 "Design of the user experience"). Planned work reaches Product engineering on the row "planned work"; Product design & UX shares the Product Development domain's model with it.
- Discovery findings are delivered to design (`pt:journey/customer-discovery-research`, stage 5, "Delivery to design and roadmap").

## Ends when

A design the Product designer has recorded is available to Product engineering to build (row "designs"; graph relation "destination of designs to build").

## Exceptions

Settled by a recorded decision, a catalog rule or an established guideline:

- **The team designs its own product.** The Technical Team supplies methods and reusable design systems, used where they help; it does not design the product and does not approve the team's design ([team designs its own product](../policies/team-designs-its-own-product.md)).
- **Behaviour comes from the approved catalog.** A design that needs behaviour the approved catalog and contracts do not describe is taken to catalog change first (guidelines, rule 3, *Established*; [feature implementation contract](../contracts/feature-implementation.md), guarantee 3).
- **Testing, barriers and revisions during build.** A design that changes a user workflow is usability-tested before it is built (otherwise at the team's choice); a known accessibility barrier holds the design, unless the team records an exception by consensus where no legal obligation applies; a design may be revised during build and the build follows the new version (decided 7 December 2026, Product Development 14).

Not settled; each is an open question:

- How discovery findings reach Product design & UX: no context-map row carries them (`pt.undecided.discovery-findings-handover`).

## Rules it depends on

- [The team designs its own product, using the Technical Team's design methods where they help](../policies/team-designs-its-own-product.md) (Product Team, draft).
- Product-ontology guidelines, rule 3, "Update the catalog before changing business behavior" (*Established*; `guidelines/product-ontology/README.md`).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/feature-delivery` | 3, Design of the user experience |
| `pt:journey/customer-discovery-research` | 5, Delivery to design and roadmap |
| `pt:journey/customer-experience-design` | 3, Alignment with the in-product experience |
| `tech:journey/design-system-release-and-adoption` | 3 (Technical Team graph; not examined for this draft) |

The specification and contract are written for `pt:journey/feature-delivery`.

## Specification

[`../specifications/user-experience-design.feature`](../specifications/user-experience-design.feature)

## Contract

[`../contracts/user-experience-design.md`](../contracts/user-experience-design.md) (draft)

## Open questions

1. **Usability testing before build.** Settled on 7 December 2026 (Product Development 14): required for any change to a user workflow, otherwise at the team's choice.
2. **Discovery findings.** No context-map row carries discovery findings from Customer feedback & discovery to Product design & UX, although the graph and the discovery journey deliver them to design.
3. **Who records a design.** The entry takes the accountable role, the Product designer, as the person who records a design as the one to build. Whether the team agrees larger design changes by consensus is not recorded.
4. **The product's design system.** Whether a design must use the product's own design system (Product design system upkeep, same subdomain) is not stated; no scenario covers it.
5. **Accessibility.** Settled on 7 December 2026 (Product Development 14): a known barrier holds the design (Accessibility design, guarantee 5).
