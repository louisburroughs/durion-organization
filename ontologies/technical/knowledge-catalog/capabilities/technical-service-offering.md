---
id: tech:catalog/capability/technical-service-offering
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/technical-service-offering]
sources:
  - ontologies/technical/domain-models/domain-map.md (purpose, "Practices and tooling, not execution" and "Demonstrate, don't police"; Experimentation & Innovation, Packaging & dissemination; scope decision "Production operations")
  - "ontologies/technical/domain-models/context-map.md (Business Support Team, \"Packaging & dissemination | service catalog | Two-way\"; Management Team, \"Packaging & dissemination | service agreements: research, tools, methods | Two-way\")"
  - ontologies/management/domain-models/context-map.md (Technical Team, "Shared services management | Service agreements for research, tools and methods (the Technical Team runs nothing in production) | Two-way")
  - ontologies/business-support/domain-models/context-map.md (Technical Team, "Service catalog & service levels | service catalog | Two-way")
  - ontologies/management/domain-models/journey-map.md (Agreeing and renewing a shared-service agreement, stage 2)
  - ontologies/technical/domain-models/journey-map.md (Keeping the Technical Team's service offering current, stage 2)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - bss:catalog/capability/service-catalog-publication
  - mgmt:catalog/capability/service-agreement-management
  - mgmt:catalog/capability/service-standards-alignment
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-081)
---

# Technical service offering

Describes the research, tools and methods the Technical Team offers, for the service catalog and the service agreements.

This entry is written for what `mgmt:journey/service-agreement-lifecycle` uses of it: stage 2, "Description of the service on offer and its proposed service levels", when the service is one the Technical Team provides.

## Where it sits

Packaging & dissemination subdomain, Experimentation & Innovation domain, Technical Team: "Packaging validated innovations, documenting them and helping other teams adopt them" (Technical domain map). (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to Business Support's Service catalog & service levels ("exchange of service catalog entries") and to the Management Team's Shared services management ("agreement of service agreements for research, tools and methods"). Both links are carried by context-map rows, two-way on each side:

- Technical: "Packaging & dissemination | service catalog | Two-way"; Business Support: "Service catalog & service levels | service catalog | Two-way".
- Technical: "Packaging & dissemination | service agreements: research, tools, methods | Two-way"; Management: "Shared services management | Service agreements for research, tools and methods (the Technical Team runs nothing in production) | Two-way".

Publishing a catalog listing sits in Service catalog & service levels (`bss:capability/service-catalog-publication`); agreeing the service agreement sits in Shared services management (`mgmt:capability/service-agreement-management`); checking it against the service standards sits in Service standards alignment (`mgmt:capability/service-standards-alignment`). None of them sits here.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Innovation disseminator (`tech:role/innovation-disseminator`), who approves each description because agreements commit the team (graph mode reason).
- Contributing (graph): Technology researcher (`tech:role/technology-researcher`), "Description of the research services on offer"; Portability method steward (`tech:role/portability-method-steward`), "Description of the portability and migration methods on offer"; Sandbox steward (`tech:role/sandbox-steward`), "Description of the tools-development sandbox scope, without production service".
- Named beside it at stage 2 of the journey: Business Support's Service catalog owner (`bss:role/service-catalog-owner`), for Business Support's own services.

## How it is done

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "AI can draft the service descriptions from what exists; a role holder approves each because agreements commit the team."

*Proposed (shape only):* the description awaiting approval is called the **drafted offering description**; once the Innovation disseminator approves it, it is the **technical service offering description**.

## Starts when

One of the journey's triggers concerns a service the Technical Team provides: "A new shared service is offered, an existing agreement falls due for renewal, the approved service standards change, or a service changes" (`mgmt:journey/service-agreement-lifecycle`). The Technical journey adds "The service catalog or service agreements come up for review, or the Technical Team's offering changes" (`tech:journey/technical-service-offering-cycle`).

## Ends when

The Innovation disseminator has approved the description, and it passes to Service catalog & service levels (row "service catalog") and to Shared services management (row "service agreements: research, tools, methods"), for the check against service standards (stage 3) and the agreement of terms (stage 4); or the drafted description is declined and goes nowhere.

## Exceptions

Settled by a recorded source:

- **Nothing in production.** No service described has the Technical Team run anything in production or in a product: "the Technical Team runs nothing in production" (Management context map, Technical Team row; Technical domain map, scope decision "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). The sandbox scope described is tools development only; Product Teams keep their own sandboxes (same policy, point 2; graph, Sandbox steward relation).
- **Only what is actually offered.** The descriptions are to show "what the Technical Team actually offers" (outcome of `tech:journey/technical-service-offering-cycle`); an item the team does not offer is not described.
- **Not approved, not passed on.** A drafted description the Innovation disseminator has not approved, or has declined, reaches neither the catalog nor the agreement (graph mode reason).
- **An offer, not a requirement.** A described service obliges no team to use it; only Standards-approved standards bind (Technical domain map, purpose, "Demonstrate, don't police").
- **No listing, no agreement here.** This capability publishes no catalog listing, sets no published service level and agrees no service agreement (Where it sits).

Not settled; each is an open question:

- What a description holds (Open questions, 1).
- Where the proposed service levels for a Technical Team service are drafted (Open questions, 2).
- Whether the service catalog lists Technical Team services at all (Open questions, 3).
- What happens after a decline (Open questions, 4).

## Rules it depends on

- [Tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft): points 1 and 2.
- Technical domain map, purpose, "Practices and tooling, not execution" and "Demonstrate, don't police" (no catalog entry).
- Management context map, design: Shared Operations to the Business Support and Technical Teams is an open host service with an anti-corruption layer at each team boundary (cited in `mgmt:catalog/capability/service-agreement-management`; no catalog entry).
- No law is stated; no legal point arises from describing an internal service.

## Used by

- `mgmt:journey/service-agreement-lifecycle`, "Agreeing and renewing a shared-service agreement", stage 2. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/technical-service-offering-cycle` (stage 2), `bss:journey/technical-offering-listing` (stage 1) and `bss:journey/unlisted-request-handling` (stage 2).

## Specification

[`../specifications/technical-service-offering.feature`](../specifications/technical-service-offering.feature)

## Contract

[`../contracts/technical-service-offering.md`](../contracts/technical-service-offering.md) (draft). No cross-domain contract is written here: the two rows carry the service catalog, whose meaning Business Support owns, and the service agreements, whose meaning the Management Team owns (Open questions, 5). **Decided** (open register, tech-081 and mgmt-076): the Technical party to the service-agreements row is `tech:subdomain/packaging-dissemination`, through this capability as a single contact point; one cross-domain contract names this capability as the Technical side, and the agreement names the subdomain that provides each service. Business Support's side stays `bss:subdomain/service-catalog-service-levels`. The contract is written by `mgmt-shared-operations`, which owns what the row exposes.

## Personal data

None. A description names services, methods and tools, never a person.

## Open questions

1. **What a description holds.** No source says what a description of a Technical Team service contains (scope, how to ask for it, limits), so approval cannot be judged against a stated criterion.
2. **Service levels for Technical Team services.** Stage 2 is "Description of the service on offer and its proposed service levels". Service level definition (`bss:capability/service-level-definition`) defines levels for Business Support services; the Technical graph gives this capability no service levels. Where the proposed levels of a Technical Team service are drafted is not recorded. For the steward: it may change a capability's owner.
3. **Whether the catalog lists Technical Team services.** The context maps carry "service catalog" two-way between this subdomain and Service catalog & service levels, and the Technical journey publishes the offering there (stage 3), yet Business Support's glossary says "Whether it also points to Technical Team and Management Team services is not decided" (also a gap in `bss:journey/unlisted-request-handling`, stage 2).
4. **After a decline.** What follows when the Innovation disseminator declines a drafted description, for a renewal that is falling due, is not recorded.
5. **Cross-domain contracts.** Neither row has a cross-domain contract. The Management entry notes the Technical row "has no cross-domain contract" (`mgmt:catalog/capability/service-agreement-management`, open question 8); Business Support notes the same for "service catalog" (`bss:catalog/contract/service-catalog-service-levels-to-purchasing-outside-services-service-catalog`, open question 4). Each is for the owning team to write.
6. **Stage 1 for a Technical Team service.** The journey's first stage (review of service levels against performance and demand) uses Business Support capabilities; whether it covers Technical Team services is not recorded.
7. **Role question, parked:** who holds the Innovation disseminator role belongs in the Management domain map's open questions.
