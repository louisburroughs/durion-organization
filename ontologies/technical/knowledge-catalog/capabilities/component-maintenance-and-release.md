---
id: tech:catalog/capability/component-maintenance-and-release
status: accepted
steward: tech:role/component-maintainer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/component-maintenance-and-release]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reusable frameworks & components; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "frameworks, standard billing integration"; subdomain links into Reusable frameworks & components from Packaging & dissemination and from Component sourcing)
  - ontologies/technical/domain-models/journey-map.md (Sourcing and integrating the standard billing service; Shared component from intake to retirement; Advisory for a faulty shared component)
  - ontologies/product-team/domain-models/context-map.md (Technical Team, Product engineering, "frameworks, standard billing integration")
  - ontologies/technical/knowledge-graph/graph.yaml (capability, role and journeys)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-standard-billing-service-for-every-product
  - tech:catalog/contract/standard-billing-integration
  - tech:catalog/contract/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-048)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Component maintenance and release

Maintains, versions and releases the shared frameworks and components that products embed. It provides releases; it embeds, deploys and runs nothing in any product.

## Where it sits

Subdomain **Reusable frameworks & components**, in the Technical Team's **Architecture & Standards** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to the Product Team's **Product engineering** ("embedding of the frameworks and components in its product"). The context maps carry it: Technical context map, Product Teams, "Reusable frameworks & components | frameworks, standard billing integration | Out to the team"; Product Team context map, "Product engineering | frameworks, standard billing integration | Into the Product Team".

What is maintained arrives on two rows of the Technical context map: "Packaging & dissemination | Reusable frameworks & components | reusable components" and "Component sourcing (build or buy) | Reusable frameworks & components | sourced or built components". Taking a component into the maintained reusable set is another capability's ([Component intake](component-intake.md), same subdomain).

## Roles

- **Accountable:** Component maintainer (`tech:role/component-maintainer`), who approves each release (graph mode reason).
- **Contributing:** none is recorded in the graph for this capability. The journey names the Sourcing analyst (`tech:role/sourcing-analyst`) in the same stage, for Standard billing integration.
- **On the embedding side:** Product engineer (`pt:role/product-engineer`), named with this capability in `tech:journey/shared-component-lifecycle`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with a deterministic secondary mode; provider **in-house**. Reason given there: "Agents can make changes and pipelines can version and build; a role approves each release because products embed it."

## Starts when

- A component in the maintained reusable set is to be released for the first time, or a change to it is to be released (`tech:journey/shared-component-lifecycle`, stage 2, "Versioned release").
- The standard billing integration is built and released for a selected provider, or for a replacement provider (`tech:journey/billing-service-sourcing-and-integration`, stage 5; `tech:journey/shared-vendor-reselection`, stage 5). It was decided that the integration is released here, with one approval (steward survey, Architecture & Standards 10); Standard billing integration builds it.
- AI & Agent Engineering has an item the team agrees is a shared component products embed, for example an agent framework or a model integration taken into the maintained set (Architecture & Standards 10, amended in review).
- A corrected release of a faulty component is needed (`tech:journey/component-fault-advisory`, stage 4).

## Ends when

A release has been approved by the Component maintainer and is available, under its own version, to every Product Team for embedding; or the drafted release has been declined and is not available. Embedding and running a release in a product is the Product Team's work.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Provided, not run.** The Technical Team "owns practices and tooling, not execution" and runs nothing in production (Technical domain map, purpose; scope decision "Production operations": "None"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1).
- **A release binds no team.** "Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose, "Demonstrate, don't police"). The one recorded limit on a team's choice here is billing: billing stays standardized ([policy](../policies/one-standard-billing-service-for-every-product.md), point 1).
- **A drafted release is not a release.** Each release is approved by a role (graph mode reason; candidate).
- **A release changes no product by itself.** A product changes only when its own team embeds the release (same purpose rule; for billing, `pt:catalog/contract/billing-integration-operation`, guarantee 4).
- **The standard billing integration is released here, with one approval** (steward survey, Architecture & Standards 10). The Component maintainer approves it once, not once in Standard billing integration and again here. The one approval is the release approval here; Standard billing integration builds and changes the integration and has no approval of its own (tech-048, 9 December 2026).
- **The design system is released here too** (tech-048, 9 December 2026). `tech:capability/design-system-maintenance` prepares it and checks design quality before the release approval given here.
- **Tooling products do not embed is not released here.** It is released by the domain that builds it: the owning capability approves the build and the release, and a failed validation or packaging withdraws the approval. An AI & Agent Engineering item the team agrees is a shared component products embed is released here (Architecture & Standards 10, amended in review; needs agreement from `tech-delivery-practices-tooling` and `tech-ai-agent-engineering`, recorded in the decision).
- **Every released version is entered in the one register** ([Recommendation and adoption register](recommendation-and-adoption-register.md); Architecture & Standards 10, citing AI & Agent Engineering 1).

Not settled; each is an open question:

- What is checked before a release is approved (Open questions 2).
- What a version says, and what a team may rely on between versions (Open questions 3).
- How adopting teams are told of a release, and whether a team must ever take one (Open questions 4).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- [There is one standard billing service for every product; the Technical Team sources it and provides the integration](../policies/one-standard-billing-service-for-every-product.md) (Technical Team, draft): the one component a product does not choose freely.
- Approved standards and Business Support's security and privacy policies are constraints the Technical Team accepts as they are (repository context-map rule; Technical context map, Business Support, "Technical standards | security policies; ... | Two-way"). Which of them a release must meet is not recorded (Open questions 2).
- Engineering principles (accepted): EP-ARC-08 ([architecture](../policies/engineering-principles-architecture.md)); EP-SEC-03 and EP-SEC-12 ([security](../policies/engineering-principles-security.md)).
- No law is stated here. The RAG holds no source on licence terms or other legal duties that attach to releasing a component for others to embed (see the notes' evidence needed).

## Used by

- `tech:journey/billing-service-sourcing-and-integration`, "Sourcing and integrating the standard billing service", stage 5, Build and release of the standard billing integration. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/shared-component-lifecycle` (stage 2), `tech:journey/shared-vendor-reselection` (stage 5), `tech:journey/component-fault-advisory` (stage 4), `tech:journey/design-system-release-and-adoption` (stage 2), `tech:journey/innovation-packaging-and-release` (stage 4), `tech:journey/adopter-fault-notification` (stage 5), `tech:journey/mcp-generator-release` (stage 5), `tech:journey/model-integration-provision` (stage 5), `tech:journey/agent-control-tooling-release` (stage 4), `tech:journey/agent-action-trail-tooling-release` (stage 4), `tech:journey/off-boarding-automation-release` (stage 5), `tech:journey/off-boarding-automation-revision` (stage 4), `bss:journey/vulnerability-remediation` (stage 4) and `pt:journey/vulnerability-remediation` (stage 3).

## Specification

[`../specifications/component-maintenance-and-release.feature`](../specifications/component-maintenance-and-release.feature)

## Contract

[`../contracts/component-maintenance-and-release.md`](../contracts/component-maintenance-and-release.md) (draft). Cross-domain: [`../contracts/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md`](../contracts/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md) (draft; written earlier with Standard billing integration, it marks the frameworks half of the row open and is not rewritten here).

## Personal data

None is held here. A component is software; the Technical Team runs it nowhere, so no data of a product's customers passes through anything the Technical Team operates.

## Open questions

1. **Division with Standard billing integration.** Decided: the integration is released here, with one approval (steward survey, Architecture & Standards 10). Decided (tech-048, 9 December 2026): the one approval is this capability's release approval; Standard billing integration has no approval of its own and its approve operation is removed.
2. **What is checked before a release is approved.** Conformance to approved standards and to Business Support's security and privacy policies, licence clearance of what a component contains, and testing in a sandbox are not recorded as conditions of approval.
3. **Versioning.** The graph says the components are versioned. No source says what a version means, what may change between versions, or how long an earlier release stays available.
4. **Notice and uptake.** How adopting teams are told of a release, and whether a team must ever take one. A change every team must make by a fixed date is tracked by the Management Team (Technical domain map, Decisions from review); whether a release is ever such a change is not recorded.
5. **Scope.** The graph description covers what "products embed". The journey map records the gap "component-maintenance-and-release covers embedded components, not pipeline tooling", yet journeys that release generators, agent tooling, off-boarding automation and a design system use this capability. Decided (steward survey, Architecture & Standards 10, amended in review): tooling is released by the domain that builds it, and an AI & Agent Engineering item agreed to be a shared component products embed is released here. The journeys that still use this capability to release tooling are to follow in the graph (see the notes). The design system, which products embed, is released here (tech-048, 9 December 2026). Nothing is left open on scope: what is released here is what is in the maintained reusable set, and an item not in it is refused (`tech.not-found.component-not-in-reusable-set`); `tech.undecided.component-release-scope` is retired (open register 2, confirmations point 16, 10 December 2026).
6. **Planned retirement.** "Withdrawal is defined for faulty components; planned retirement of a healthy but superseded component, and its notice to adopters, has no capability" (gap, `tech:journey/shared-component-lifecycle`, stage 6).
7. **Whether a release is a recommendation.** Decided: every released version is entered in the one register (steward survey, Architecture & Standards 10, citing AI & Agent Engineering 1).
8. **Role question, parked:** who holds the Component maintainer role is a role question for the Management domain map's open questions.
