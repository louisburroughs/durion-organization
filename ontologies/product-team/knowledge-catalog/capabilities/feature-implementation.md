---
id: pt:catalog/capability/feature-implementation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/feature-implementation]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/management/domain-models/domain-map.md
  - guidelines/product-ontology/README.md
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - pt:catalog/contract/project-management-to-product-engineering-planned-work
  - pt:catalog/contract/mandatory-change-planning
  - tech:catalog/contract/mandatory-change-tooling
  - tech:catalog/contract/cross-team-migration-method
  - mgmt:catalog/contract/standards-to-product-engineering-approved-standards
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 14)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
---

# Feature implementation

Building and coding the product to the approved catalog and contracts (graph description). In the journey *Supplying the method for a mandatory cross-team change* (`tech:journey/mandatory-change-method-supply`) it is where each Product Team carries out a declared mandatory change in its own product (stage 6, "Planning and carrying out of the change in each product").

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **Product engineering**, in the Product Team's **Product Development** domain (`pt:subdomain/product-engineering`): "Building, coding and testing the product to the approved catalog and contracts, using the team's chosen architectures, frameworks and approved standards" (domain map).

The graph relates the capability to:

- **Contracts & MCP tool catalog** (Product Ontology domain): "source of contracts and MCP catalog". Context-map row "Contracts & MCP tool catalog | Product engineering | contracts, MCP catalog | Code is built to the contracts; the MCP catalog is generated from them". No cross-domain contract is written for that row yet; it is the Product Ontology domain's to write.
- **Project management** (Management domain): "source of planned work". Row "Project management | Product engineering | planned work", carried by `pt:catalog/contract/project-management-to-product-engineering-planned-work`.
- **Product design & UX** (same domain): "source of designs". Row "Product design & UX | Product engineering | designs".

Other rows that reach Product engineering and bear on this capability: "Product engineering | DevOps | releases" (same domain); "Product engineering | approved standards", carried by `mgmt:catalog/contract/standards-to-product-engineering-approved-standards`; "Product engineering | technology transfer support | Two-way" (Technical Team); "SRE | Product engineering | fixes, sandbox environments" (same domain).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Product engineer (`pt:role/product-engineer`).
- **Contributing:** Product designer (`pt:role/product-designer`): designs and design review of built features. Innovation liaison (`pt:role/innovation-liaison`): collection of discoveries made while building features.
- **Named on stage 6 of the method-supply journey:** Work coordinator (`pt:role/work-coordinator`) and Product engineer.

## How it is done

Candidate, from the graph: **mode** AI-led and human-approved; **provider** in-house. Reason given: "AI agents can write code to the catalog and contracts; a role reviews and approves each change before it merges."

## Starts when

- Planned work from an approved plan reaches Product engineering (cross-domain contract *planned work*; journey *Changing product behavior through the catalog first*, stage 7, "Release to engineering").
- In the method-supply journey: a declared mandatory change has been planned into the team's work (`pt:capability/mandatory-change-planning`, guarantee 1), on the same stage 6.

## Ends when

- A built change has been approved by the Product engineer and passed to DevOps as a release (graph mode reason; row "releases"), or has been declined.
- In the method-supply journey, the team's part of stage 6 ends when the change is built in its own product; deployment is in DevOps and tracking to the date is in Shared services management (stage 8).

## Exceptions

Settled by a recorded decision, a catalog rule or an established guideline:

- **Behaviour comes from the approved catalog and contracts.** The product is built "to the approved catalog and contracts" (domain map), and "Update the catalog before changing business behavior" is an established product-ontology rule (guidelines, rule 3, *Established*). A change that would make the product behave in a way the approved catalog and contracts do not describe is taken to catalog change first (journey *Changing product behavior through the catalog first*).
- **Choices stay within approved standards.** A departure from an approved standard needs an exception that Standards decides after the Technical Team's advice (Product Team domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"). No approved standard is written yet.
- **A mandatory change is done by the team in its own product.** The Technical Team supplies the method and the tooling and does not run the change or do its work; Shared services management declares and tracks it ([mandatory cross-team change policy](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md), points 1 to 3; Technical domain map, Decisions from review).
- **Deployment is not done here.** Built changes go to DevOps as releases (row "Product engineering | DevOps | releases"), only after the Product engineer approves them and their automated tests pass (decided 7 December 2026, Product Development 7). Every change bound for production, a mandatory change included, counts as done only once deployed through Release deployment (Product Development 9).
- **The Technical Team's method and tooling are optional inputs** the team fits to its own choices; only Management-approved standards bind (Product Development 3).
- **Designs.** A design held for a known accessibility barrier is not built unless the team records an exception by consensus where no legal accessibility obligation applies; a design revised during building is followed in its new version (Product Development 14).

Not settled; each is an open question:

- How the method and the tooling reach Product engineering: the tooling row lands in DevOps ("DevOps | pipeline tooling, CI checks"), and no row carries the method for a mandatory change to any Product Team subdomain (`mgmt.undecided.mandatory-change-method-and-tooling-route`).
- How the progress of the work goes back from Product engineering to Project management, which reports it to Shared services management: the planned-work row runs one way (its contract, open question 1).
- What follows when the team will miss the fixed date (`mgmt.undecided.missed-fixed-date-handling`).

## Rules it depends on

- [A mandatory cross-team change is declared and tracked in Shared services management](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md) (`mgmt`, application policy).
- Product-ontology guidelines, rule 3, "Update the catalog before changing business behavior" (*Established*; `guidelines/product-ontology/README.md`). No catalog entry restates it.
- Approved standards are constraints the team accepts as they are (Product Team context map, design principle 3); none is written.
- Approval of each change before it merges rests on the graph's candidate mode and its reason, not on a catalog rule.

## Used by

| Journey | Stage |
| --- | --- |
| `tech:journey/mandatory-change-method-supply` | 6, Planning and carrying out of the change in each product |
| `pt:journey/mandatory-change-implementation` | 4, Carrying out the change |
| `pt:journey/feature-delivery` | 5 |
| `pt:journey/contract-change-implementation` | 2, Implementation in the product |
| `pt:journey/catalog-first-behavior-change` | 7, Release to engineering |
| `pt:journey/mandatory-change-delivery` | 4 |
| `pt:journey/sandbox-lifecycle` | 3 |
| `pt:journey/design-system-upkeep` | 5 |

Other teams' journeys (from their graphs; not examined for this draft): `mgmt:journey/standard-non-conformance` (3), `tech:journey/mandatory-change-tooling-supply` (5), `tech:journey/innovation-adoption-by-a-team` (4), `tech:journey/product-technology-transfer-support` (3).

## Specification

[`../specifications/feature-implementation.feature`](../specifications/feature-implementation.feature)

## Contract

[`../contracts/feature-implementation.md`](../contracts/feature-implementation.md) (draft)

## Open questions

1. **Whether the method and the tooling bind the team.** Settled on 7 December 2026 (Product Development 3): they are optional inputs. Needs agreement from `tech-experimentation-innovation` and `tech-delivery-practices-tooling`.
2. **How the method and the tooling reach Product engineering.** No context-map row carries the method for a mandatory change into a Product Team; the tooling row lands in DevOps. Needs agreement from `mgmt-shared-operations`.
3. **Progress back to Project management.** The planned-work row runs one way; how far a change has come reaches Project management (and through it Shared services management) by no recorded link.
4. **A missed fixed date.** What follows is not set (Management policy, open questions).
5. **Who approves a built change.** The graph's mode reason says "a role"; this entry assumes the accountable role, the Product engineer. Whether a second person reviews, or the team agrees a higher-risk change, is not recorded.
6. **Discoveries while building.** The row "Product engineering | Local innovation | discoveries" and the Innovation liaison's contributing role show discoveries leave here; no cross-domain contract carries them and no scenario covers them in this draft.
