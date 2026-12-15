---
id: tech:catalog/capability/component-adoption-support
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/component-adoption-support]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reusable frameworks & components; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "Production operations" and "Billing"; Decisions from review, "Who records the third-party and open-source components products ship?" and "How many registers does the Technical Team keep of what it has recommended and who adopted it?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Reusable frameworks & components | frameworks, standard billing integration | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Product engineering | frameworks, standard billing integration | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Keeping shipped components and dependencies current, stage 3)
  - ontologies/technical/domain-models/journey-map.md (Shared component from intake to retirement, stages 3 and 5)
  - ontologies/technical/knowledge-graph/graph.yaml (capability and role, basis "proposal")
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - pt:catalog/policy/team-records-the-components-its-product-ships
  - tech:catalog/contract/component-maintenance-and-release
  - tech:catalog/contract/component-advisory-and-withdrawal
  - tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration
  - pt:catalog/capability/architecture-and-framework-selection
---

# Component adoption support

Documents the shared components products embed and helps teams embed and upgrade them (graph description: "Documenting components and helping teams embed and upgrade them"). It documents and helps; it chooses no upgrade or replacement for a team and changes nothing in any product.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map.

## Where it sits

Subdomain **Reusable frameworks & components**, in the Technical Team's **Architecture & Standards** domain: "Maintained shared frameworks and components that products embed" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

Inside the same subdomain, **Component maintenance and release** makes the releases documented here ([contract](../contracts/component-maintenance-and-release.md), guarantees 1 and 5), **Component advisory and withdrawal** issues the advisories and withdrawals a team may need help with ([contract](../contracts/component-advisory-and-withdrawal.md), Outputs), and the **one register** of recommendations and adoptions is kept by another capability ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).

What reaches the Product Teams from this subdomain is recorded in both teams' context maps: "Reusable frameworks & components | frameworks, standard billing integration | Out to the team" (Technical) and "Product engineering | frameworks, standard billing integration | Into the Product Team" (Product Team). Its cross-domain contract leaves the frameworks half of the row open and names no documentation or help ([contract](../contracts/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md), open question 1). Whether the row carries documentation and help, and the team's questions coming back, is not recorded (Open questions 3).

## Roles

- **Accountable:** Component maintainer (`tech:role/component-maintainer`).
- **Contributing:** none is recorded in the graph for this capability.
- **On the adopting side:** Product engineer (`pt:role/product-engineer`), named with this capability in stage 3 of `pt:journey/component-and-dependency-upkeep` ("Product engineer, Component maintainer (Technical Team)").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, with an **AI-assisted** secondary mode; provider **in-house**. Reason given there: "AI can write documentation and answer most embedding and upgrade questions; a person steps in only for hard cases." What counts as a hard case is not recorded (Open questions 2).

## Starts when

- A release of a shared component is published, so that its embedding and upgrade documentation is due (`tech:journey/shared-component-lifecycle`, stage 3, "Documentation and adoption help").
- A Product Team is choosing an upgrade or replacement of a component its product ships, after a new release, an advisory or a withdrawal, or after its own review of its dependencies (`pt:journey/component-and-dependency-upkeep`, trigger and stage 3, "Choice of upgrade or replacement").
- Adopting products are upgraded to a new release (`tech:journey/shared-component-lifecycle`, stage 5).

## Ends when

The documentation for a published release is available to every Product Team, and reviewed afterwards by the Component maintainer; or a team's question has been answered and the help recorded. The team then chooses its upgrade or replacement in its own Architecture and framework selection and carries it out in its own product (`pt:journey/component-and-dependency-upkeep`, stages 3 and 4).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Help is not a choice made for the team.** The team chooses its architectures and frameworks within approved standards, and what the Technical Team offers is advice ([Architecture and framework selection](../../../product-team/knowledge-catalog/capabilities/architecture-and-framework-selection.md), Exceptions, "Only approved standards bind"; Technical domain map, purpose, "Demonstrate, don't police").
- **Never an approval gate.** Product Teams are customers; interfaces to them are services or published constraints, never routine approval gates (repository context-map design rules). Help asks the team for no approval and gives none.
- **Provided, not run.** The Technical Team embeds, upgrades, deploys and runs nothing in a product (Technical domain map, purpose and scope decision "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). The upgrade itself is the team's live product change (`pt:journey/component-and-dependency-upkeep`, stage 4).
- **Only a published release is documented as a release.** A drafted release is available to no team ([Component maintenance and release contract](../contracts/component-maintenance-and-release.md), guarantee 3).
- **No replacement for the standard billing service.** Billing stays standardized; help never proposes a second billing service in its place ([policy](../policies/one-standard-billing-service-for-every-product.md), point 1).
- **Not the product's record or the register.** Help does not stand in for the product's own record of what it ships ([Product Team policy](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md); [one register](../policies/one-register-of-recommendations-and-adoptions.md), point 3), and recording an adoption sits in the Recommendation and adoption register, not here.

Not settled; each is an open question:

- Whether help covers a third-party or open-source component a product ships that is not in the maintained reusable set (Open questions 1).
- Which questions AI answers with no person present (Open questions 2).
- Whether the context-map row carries documentation, help and the team's questions (Open questions 3).
- The division with Adoption support in Packaging & dissemination (Open questions 4).
- Whether, or by when, a team must upgrade (Open questions 5).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- [There is one register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), points 1 and 3.
- [There is one standard billing service for every product](../policies/one-standard-billing-service-for-every-product.md) (Technical Team, draft), point 1.
- [The team records the components its product ships](../../../product-team/knowledge-catalog/policies/team-records-the-components-its-product-ships.md) (Product Team, draft).
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md) (accepted), EP-ARC-08.
- No law is stated. The RAG holds no source on licence terms that attach to documentation or to help in embedding a component (see the notes' evidence needed).

## Used by

- `pt:journey/component-and-dependency-upkeep`, "Keeping shipped components and dependencies current", stage 3, Choice of upgrade or replacement. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/shared-component-lifecycle` (stages 3 and 5), `tech:journey/innovation-adoption-by-a-team` (stage 3) and `tech:journey/mcp-specification-change-uptake` (stage 4).

## Specification

[`../specifications/component-adoption-support.feature`](../specifications/component-adoption-support.feature)

## Contract

[`../contracts/component-adoption-support.md`](../contracts/component-adoption-support.md) (draft). No new cross-domain contract: the one for the row "frameworks, standard billing integration" exists and names no documentation or help (Open questions 3).

## Personal data

None is held here. Documentation and help concern software; a team is named, never a person.

## Open questions

1. **Components outside the maintained reusable set.** The journey covers "the third-party, open-source and shared components the product ships", but the subdomain holds "maintained shared frameworks and components". Whether this capability helps with a component a product ships on its own, or one the Technical Team recommends without maintaining it, is not recorded. Until decided, stage 3 has help only for shared components (for the steward: it decides this capability's place in stage 3 and the outcome of the first and second scenarios).
2. **Hard cases.** The mode reason has a person step in "only for hard cases"; which questions AI may answer with no person present is not recorded, so no unattended answer is promised.
3. **Hand-overs on the row.** Whether "frameworks, standard billing integration" carries documentation and help out to Product engineering is not recorded; the row is one-way, so no row carries a team's question in.
4. **Division with Adoption support.** `tech:journey/shared-component-lifecycle`, stage 3, and `tech:journey/innovation-adoption-by-a-team`, stage 3, use both capabilities; Adoption support's entry asks the same question (its open question 1).
5. **Uptake.** Whether, or by when, a team must take a release or act on an advisory is not recorded (Component maintenance and release, open question 4; Component advisory and withdrawal, open question 2).
6. **Review afterwards.** What the Component maintainer's review covers, and what follows documentation or an answer found wrong, is not recorded.
7. **Role question, parked:** who holds the Component maintainer role is for the Management domain map's open questions.
