---
id: tech:catalog/capability/reference-architecture-publication
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/reference-architecture-publication]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards; Reference architectures & patterns, "Proven architectures and patterns teams can adopt, including how to observe them"; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Architecture & platform services"; Decisions from review "Who approves technical standards?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Reference architectures & patterns | Reliability & observability practices | observability patterns | Architectures include how to observe them"; section 4, Product Teams, "Reference architectures & patterns | reference architectures | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Product engineering | reference architectures | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Reference architecture from proven pattern to retirement, outcome and stage 4)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, description, mode, mode reason, owner, contributing roles and relates_to; basis "map")
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/observability-pattern-design
  - tech:catalog/capability/architecture-demonstration
  - tech:catalog/capability/pattern-catalog-curation
  - pt:catalog/contract/architecture-and-framework-selection
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 11)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 12)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-049)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-050)
---

# Reference architecture publication

Publishes proven reference architectures that Product Teams can adopt for their own products (graph description). A published reference architecture is advice: each Product Team chooses its own architecture, and only standards approved in Standards bind.

## Where it sits

Subdomain **Reference architectures & patterns** (`tech:subdomain/reference-architectures-patterns`), in the Technical Team's **Architecture & Standards** domain: "Proven architectures and patterns teams can adopt, including how to observe them" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Product engineering** (Product Team, Product Development), "destination of the architectures; adoption by choice". Both teams' context maps carry it: "Reference architectures & patterns | reference architectures | Out to the team" (Technical) and "Product engineering | reference architectures | Into the Product Team" (Product Team). The cross-domain contract for this row is written with this entry ([contract](../contracts/reference-architectures-patterns-to-product-engineering-reference-architectures.md)). On the Product Team side, Architecture and framework selection takes reference architectures as advice, "when they exist" ([its contract](../../../product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md), Inputs and precondition 2).

## Roles

- **Accountable:** Reference architect (`tech:role/reference-architect`), who "must vouch that it is proven before teams rely on it" (graph mode reason).
- **Contributing:** Component maintainer (`tech:role/component-maintainer`): "Shared frameworks and components named in each reference architecture". Design system steward (`tech:role/design-system-steward`): "Design system and accessibility elements of the front-end layers" (graph).
- **On the journey stage:** the Reference architect and the Design system steward (`tech:journey/reference-architecture-lifecycle`, stage 4, "Publication of the reference architecture").

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft and assemble the architecture from proven work; a role must vouch that it is proven before teams rely on it." A drafted reference architecture is not published until a person holding the Reference architect role has vouched that it is proven.

## Starts when

- A pattern proven in use has been captured, demonstrated and given its observability pattern, and the reference architecture is to be published (`tech:journey/reference-architecture-lifecycle`, trigger "A pattern is proven in a product, an experiment or a technology transfer", stages 1 to 4).
- A published reference architecture is retired: this capability withdraws it (`tech:journey/reference-architecture-lifecycle`, stage 6; steward survey, Architecture & Standards 12).
- Also, in the graphs, not taken through phase 5 here: `tech:journey/technical-risk-reporting` (stage 4) and `pt:journey/architecture-decision` (stage 2), where a team framing an architecture choice looks at the published reference architectures.

## Ends when

The Reference architect has vouched that the drafted reference architecture is proven and it is published, with its observability pattern, for Product Teams to adopt by choice; or has declined it, and nothing is published. Whether and how a team adopts it is the team's choice, in Architecture and framework selection (Product engineering); recording a recommendation or an adoption sits in the Recommendation and adoption register (Reusable frameworks & components).

## Exceptions

Settled by a recorded decision, a domain or context map, a contract or a catalog rule:

- **A person vouches.** A reference architecture drafted with AI is published only once the Reference architect vouches that it is proven (graph mode reason; candidate).
- **Published with how to observe it.** The subdomain's responsibility includes "how to observe them" (Technical domain map); "Architectures include how to observe them" (Technical context map, row "observability patterns"); the journey's outcome is "A published, demonstrated reference architecture with its observability pattern" (candidate). So an architecture is not published without its approved observability pattern, nor without its confirmed demonstration. Decided (steward survey, Architecture & Standards 11): a reference architecture is published only with an approved observability pattern and a confirmed demonstration; the Observability tooling engineer role is consulted on the pattern and the Reference architect role approves it (in Observability pattern design; needs agreement from `tech-delivery-practices-tooling`, recorded in the decision).
- **Retirement.** A retired reference architecture is withdrawn here; the teams the register shows as having adopted it are told; its observability pattern is revised or withdrawn; and Reliability & observability practices is told (steward survey, Architecture & Standards 12). A withdrawn architecture binds no team any more than a published one did.
- **What makes an architecture retired (tech-049, 9 December 2026).** An architecture is retired when it is no longer proven in use, or when a published replacement supersedes it, or when a component or vendor it depends on is withdrawn. This capability decides to withdraw an architecture; `tech:capability/pattern-catalog-curation` decides to revise or withdraw the matching pattern on notice from it. Which role decides between revising and withdrawing the pattern is settled (The Board, R-50, third open register, 10 December 2026): the Reference architect, with the Observability tooling engineer and the Component maintainer contributing.
- **A retirement reads the register by an existing edge type (tech-050, 9 December 2026).** `tech:capability/reference-architecture-publication` `uses` `tech:capability/recommendation-and-adoption-register` (to find the adopting teams); no new edge type is needed.
- **Advice, not a requirement.** "Demonstrate, don't police ... Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose; Decisions from review, "Who approves technical standards?"). On the Product Team side a reference architecture "is treated as advice; only an approved standard binds, and departing from advice needs no exception" (`pt:catalog/contract/architecture-and-framework-selection`, precondition 2). Becoming a standard goes only through Technical standards and Standards.
- **Practices, not execution.** "Architecture & platform services: Practices and tooling only. Product Teams carry out the work for their own products" (Technical domain map, scope decisions); the Technical Team runs nothing in production ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1).
- **Publishing is not recording.** Recommendations and adoptions are recorded only in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 1). Whether a reference architecture is a recommendation the register holds is undecided (`tech.undecided.what-counts-as-a-recommendation`).

Not settled; each is an open question:

- What counts as proven, and whether a demonstration in a tools-development sandbox is enough (Open questions 1).
- Whether the existing row "observability patterns" also carries the notice of retirement (Open questions 3).
- What a published reference architecture contains (Open questions 4).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1.
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 1.
- "Only standards approved by the Management Team's Standards subdomain are binding" and "Demonstrate, don't police" (Technical domain map). Recorded; no catalog rule entry.
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (repository context-map rules; `CLAUDE.md`). No catalog entry.
- Engineering principles (accepted): EP-ARC-01, -05 and -15 ([architecture](../policies/engineering-principles-architecture.md)); EP-SEC-01, -02, -07 and -09 ([security](../policies/engineering-principles-security.md)); EP-UX-08 and -14 ([user experience](../policies/engineering-principles-user-experience.md)).
- No law is stated here.

## Used by

| Journey | Stage |
| --- | --- |
| `tech:journey/reference-architecture-lifecycle`, Reference architecture from proven pattern to retirement | 4, Publication of the reference architecture; 6, Retirement of a superseded architecture (steward survey, Architecture & Standards 12) |
| `tech:journey/technical-risk-reporting` | 4 (not taken through phase 5 here) |
| `pt:journey/architecture-decision` | 2 (not taken through phase 5 here) |

## Specification

[`../specifications/reference-architecture-publication.feature`](../specifications/reference-architecture-publication.feature)

## Contract

[`../contracts/reference-architecture-publication.md`](../contracts/reference-architecture-publication.md) (draft). Cross-domain: [`../contracts/reference-architectures-patterns-to-product-engineering-reference-architectures.md`](../contracts/reference-architectures-patterns-to-product-engineering-reference-architectures.md) (draft, written with this entry).

## Personal data

None. A reference architecture describes how software is built and observed; it names no person. Which teams adopted it, if recorded, is in the Recommendation and adoption register, by team.

## Open questions

1. **Proven.** The mode reason has the Reference architect vouch "that it is proven"; the journey's trigger counts a pattern proven "in a product, an experiment or a technology transfer". What counts as proven, and whether an architecture demonstrated only in a tools-development sandbox is enough, is not recorded (the same question as `tech.undecided.proven-in-use-not-defined` for the pattern catalog).
2. **What must exist before publication.** Decided (steward survey, Architecture & Standards 11): an approved observability pattern and a confirmed demonstration.
3. **Retirement.** Decided (steward survey, Architecture & Standards 12): this capability withdraws a retired architecture, tells adopters from the register, revises or withdraws its observability pattern, and Reliability & observability practices is told. Decided (tech-049, 9 December 2026): an architecture is retired when it is no longer proven in use, a published replacement supersedes it, or a component or vendor it depends on is withdrawn; this capability decides to withdraw an architecture and Pattern catalog curation decides to revise or withdraw the matching pattern on notice from it. Decided (tech-050): the retirement reads the register by the existing edge `uses`. Decided (The Board, R-50, third open register, 10 December 2026): the Reference architect decides between revising and withdrawing the pattern, with the Observability tooling engineer and the Component maintainer contributing. Not recorded: whether the existing row to Reliability & observability practices ("observability patterns") also carries the notice of retirement.
4. **Content.** What a published reference architecture contains (its layers, the shared components and design system elements named in it) is not defined; the contributing roles only indicate parts of it.
5. **The register.** Architecture & Standards 12 has adopters told "from the register", which implies that adoptions of a reference architecture are in it; no decision says a published architecture is entered as a recommendation, or how its adoptions come to be recorded (Recommendation and adoption register, open question 1).
6. **The pattern catalog.** Whether a reference architecture must draw on patterns in the pattern catalog (Pattern catalog curation) is not recorded; the journey only orders stage 1 before stage 4.
7. **Becoming a standard.** No row carries a reference architecture to Technical standards; only "proven patterns" are carried there. Whether a reference architecture can be proposed as a standard is not recorded.
8. **Role question, parked:** who holds the Reference architect role is for the Management domain map's open questions.
