---
id: tech:catalog/capability/architecture-demonstration
status: accepted
steward: tech:role/reference-architect
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/architecture-demonstration]
sources:
  - ontologies/technical/domain-models/domain-map.md (Architecture & Standards, Reference architectures & patterns; purpose "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations"; Decisions from review "Lab environments")
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; Product Teams, "Reference architectures & patterns | reference architectures | Out to the team"; shared kernel of Architecture & Standards "Pattern, decision, standard, component")
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "Product engineering | reference architectures | Into the Product Team")
  - ontologies/technical/domain-models/journey-map.md (Adopting a packaged innovation, trigger and stage 1; Reference architecture from proven pattern to retirement, stage 2)
  - ontologies/technical/knowledge-graph/graph.yaml (capability and roles, basis "proposal")
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/adoption-support
  - tech:catalog/contract/adoption-support
  - ontologies/technical/domain-models/decisions-steward-survey.md (Experimentation & Innovation 6)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Architecture demonstration

Builds working demonstrations of an architecture so that teams can judge it on demonstrated value rather than instruction (graph description, meaning unchanged). It builds and shows; it decides nothing for a team and runs nothing in production.

The graph marks this capability `basis: proposal`: it was proposed by the domain agent and is named in no domain map.

## Where it sits

Subdomain **Reference architectures & patterns**, in the Technical Team's **Architecture & Standards** domain: "Proven architectures and patterns teams can adopt, including how to observe them" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

A demonstration runs in a **tools-development sandbox**, the only kind of environment the Technical Team runs ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1); setting up the sandbox sits in Sandbox provisioning (Tools-development sandboxes), which `tech:journey/reference-architecture-lifecycle`, stage 2, uses beside this capability.

In `tech:journey/innovation-adoption-by-a-team`, stage 1 ("Demonstration of the innovation") uses this capability together with **Adoption support** (Packaging & dissemination), whose contract already promises that "a team that asks sees the item working in a tools-development sandbox" ([contract](../contracts/adoption-support.md), guarantee 1). *Proposed:* this capability builds the demonstration and has it confirmed; Adoption support shows it to the asking team and records that it did. That division is not recorded (Open questions 2); only architectures are demonstrated here (Open questions 1, decided).

What reaches the Product Teams from this subdomain is recorded as "Reference architectures & patterns | reference architectures | Out to the team" (Technical context map) and "Product engineering | reference architectures | Into the Product Team" (Product Team context map). Whether that row also carries a demonstration is not recorded (Open questions 3).

## Roles

- **Accountable:** Reference architect (`tech:role/reference-architect`).
- **Contributing:** Component maintainer (`tech:role/component-maintainer`): "Working builds of the shared components used in the demonstration".
- In stage 1 of this journey the journey map names the Innovation disseminator (`tech:role/innovation-disseminator`) and the Technology researcher (`tech:role/technology-researcher`), through Adoption support.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led, human-approved**, with an **AI-assisted** secondary mode; provider **in-house**. Reason given there: "Coding agents can build the demonstration; a role sets what it must show and confirms it honestly demonstrates the value." So the Reference architect sets the **demonstration aim** first, and no demonstration is shown to a team before the Reference architect confirms it. What "honestly demonstrates the value" is checked against is not recorded (Open questions 4).

## Starts when

- A team asks to adopt a packaged innovation, or sees it demonstrated and wants it (`tech:journey/innovation-adoption-by-a-team`, trigger and stage 1).
- A pattern proven in use is captured and is to become a reference architecture (`tech:journey/reference-architecture-lifecycle`, stages 1 and 2).

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the Reference architect has confirmed that the demonstration honestly shows the value it was set to show, and it is available in a tools-development sandbox for showing to teams; or the Reference architect has declined it and it is shown to no team. Deciding whether to adopt is the team's own, by consensus (`tech:journey/innovation-adoption-by-a-team`, stage 2).

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **Only in a tools-development sandbox.** The Technical Team runs nothing in production and its sandboxes are the only environments it runs ([policy](../policies/tools-development-sandboxes-are-non-production.md), point 1; Technical domain map, scope decision "Production operations"). A demonstration never runs in production, in a team's product or in a Product Team's own product-development sandbox (same policy, point 2).
- **Never an approval gate or a requirement.** "Demonstrate, don't police ... Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose); interfaces to Product Teams are never routine approval gates (repository context-map design rules). A demonstration asks no team for approval, gives none and requires nothing; the team stays free not to adopt.
- **Not confirmed, not shown.** A demonstration the Reference architect has not confirmed is shown to no team (graph mode and mode reason).
- **Not the register.** A demonstration records no recommendation and no adoption; the one register sits in Reusable frameworks & components ([policy](../policies/one-register-of-recommendations-and-adoptions.md), point 1).

- **Architectures only.** A packaged tool or method is demonstrated by Adoption support, not here (steward survey, Experimentation & Innovation 6; Open questions 1).

Not settled; each is an open question:

- How the work divides with Adoption support (Open questions 2).
- Which data a demonstration may use in a sandbox (Open questions 5).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), points 1 and 2.
- [There is one register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft), point 1.
- "Demonstrate, don't police" (Technical domain map, purpose). Recorded; no catalog entry.
- "Product Teams are customers ... never routine approval gates" (repository context-map design rules). Recorded; no catalog entry.
- [Engineering principles: architecture](../policies/engineering-principles-architecture.md) (accepted), EP-ARC-05.
- No law is stated. The RAG holds no source on licence terms for third-party or open-source software run in a demonstration (see the run notes, evidence needed).

## Used by

- `tech:journey/innovation-adoption-by-a-team`, "Adopting a packaged innovation", stage 1, Demonstration of the innovation. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/reference-architecture-lifecycle` (stage 2), `tech:journey/release-and-rollback-practice-adoption` (stage 2), `pt:journey/architecture-decision` (stage 2) and `mgmt:journey/technical-standard-approval` (stage 6).

## Specification

[`../specifications/architecture-demonstration.feature`](../specifications/architecture-demonstration.feature)

## Contract

[`../contracts/architecture-demonstration.md`](../contracts/architecture-demonstration.md) (draft). No cross-domain contract was written: the only row out of this subdomain to the Product Teams carries "reference architectures", not demonstrations, and no row links this subdomain to Packaging & dissemination or to Tools-development sandboxes (Open questions 3).

## Personal data

None. A demonstration concerns software; what is recorded names the item and, where one asked, the team, never a member.

## Open questions

1. **Architectures or any packaged innovation.** Decided (steward survey, Experimentation & Innovation 6): only architectures are demonstrated here; Adoption support demonstrates tools and methods, with Packaging & dissemination confirming each demonstration honestly shows the value. A tool or method asked to be demonstrated here is refused with the proposed code `tech.declined.tool-or-method-demonstrated-in-adoption-support`, which replaces the retired `tech.undecided.demonstration-scope-beyond-architectures` (open register 2, confirmations point 16, 10 December 2026).
2. **Division with Adoption support.** Both capabilities sit in stage 1 and Adoption support's contract already promises the team sees the item working. The *Proposed* division (build and confirm here; show and record there) needs agreement from `tech-experimentation-innovation`.
3. **Rows.** No context-map row carries a demonstration out to the Product Teams, from this subdomain to Packaging & dissemination, or a sandbox from Tools-development sandboxes to this subdomain; nor does one carry the packaged innovation in from Packaging & dissemination.
4. **What is checked.** What the Reference architect checks "honestly demonstrates the value" against is not recorded.
5. **Data in the sandbox.** Which data may enter a tools-development sandbox is not stated (Business Support's security and privacy policies; sandbox policy, "Not settled by this rule").
6. **Afterwards.** How long a confirmed demonstration is kept available, and what happens to it when the item is withdrawn, is not recorded.
7. **Role question, parked:** who holds the Reference architect role is for the Management domain map's open questions.
