---
id: tech:catalog/capability/model-provider-watch
status: accepted
steward: tech:role/model-provider-watcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/model-provider-watch]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?" and "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?")
  - ontologies/technical/domain-models/context-map.md (section 3, AI model providers; section 4, Product Teams, "Notice when an AI model provider changes a model or ends support")
  - ontologies/technical/domain-models/journey-map.md (Notice of a model change or end of support; Providing a model integration)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/product-team/domain-models/context-map.md (Technical Team, Product engineering)
  - ontologies/product-team/domain-models/journey-map.md (Exiting or replacing a team vendor; Adapting the product to an AI model change)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
  - tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 9)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Coaching & Advice 19)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (R-08, tech4-086)
---

# Model provider watch

Watches AI model providers for model changes and end of support, and tells the teams when a model they depend on changes or is ending. It tells; it changes nothing in any product and decides nothing for a team.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- the Product Team's **Product engineering** ("destination of the notice of a model change or ending, and action on it in its own product"). Both context maps carry it: Technical map, "Automation & agent tooling | Notice when an AI model provider changes a model or ends support | Out to the team"; Product Team map, "Product engineering | Notice when an AI model provider changes a model or ends support | Into the Product Team".
- the Management Team's **Enterprise risk** ("destination of each Product Team's report of its own agents' risk, which the provider watch does not replace"). No context-map row runs from the watch to Enterprise risk, and none is needed for what the graph states: the report is the Product Team's.

The provider side is the external party **AI model providers** (Technical context map, section 3: "AI model providers | Automation & agent tooling | models, APIs | Two-way"), reached, as every external party is, through an anti-corruption layer.

## Roles

- **Accountable:** Model provider watcher (`tech:role/model-provider-watcher`).
- **Contributing:** Agent tooling engineer (`tech:role/agent-tooling-engineer`): "Identification of the integrations and adopting teams an affected model touches".
- **On the receiving side, in the journey this entry is written for** (`pt:journey/team-vendor-exit`, stage 1): Site reliability engineer (`pt:role/site-reliability-engineer`) and Team purchasing coordinator (`pt:role/team-purchasing-coordinator`). In `pt:journey/ai-model-change`, stage 1: Product engineer (`pt:role/product-engineer`). Decided (R-08, The Board, fourth open register, 11 December 2026, tech4-086; draft): the receiver is set by task. A model change or end of support that affects a product's model integration goes to the Product engineer; a provider exit that touches the team's vendor account goes to the Team purchasing coordinator, with the Site reliability engineer contributing. The sender stays the Model provider watcher. Both hold (L4-26, The Board, 11 December 2026): the notice is addressed to Product engineering; the team's purchasing coordinator acts on the vendor account.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "Watching provider announcements and notifying dependent teams is routine within set limits; a role reviews missed or false alerts afterwards." The limits are not recorded (Open questions 3).

## Starts when

- "An AI model provider announces a change to a model, its deprecation or its end of support" (`tech:journey/model-change-notice`, trigger; stage 1, "Detection of the provider's notice").
- In `pt:journey/team-vendor-exit`: the journey's trigger includes that a team vendor "announces the end of a service or model", and the journey is handed "from Technical: model provider watch" (stage 1, "Notice of vendor failure or service end").

## Ends when

The teams known to depend on the affected model have been told (graph description; context-map row). The journey `tech:journey/model-change-notice` goes further (migration guidance, an updated integration or a recommended replacement); those stages use other roles and are not this capability's end (Open questions 4).

## Exceptions

Settled by a recorded decision, a domain map or a context-map row:

- **The notice does not replace a Product Team's own risk report.** Each Product Team reports its own agents' risk to Enterprise risk ([policy](../policies/model-providers-watched-in-automation-agent-tooling.md), statement 2).
- **The notice changes nothing in a product.** The Technical Team runs nothing in production; Product Teams build, deploy and run their own products (Technical domain map, purpose and scope decision "Production operations"). Acting on the notice is the Product Team's, "in its own product" (graph edge to Product engineering).
- **The notice is not a gate.** Interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates (context-map design rules). Whether to replace or exit a provider is the team's (`pt:journey/team-vendor-exit`, stage 2).
- **A change every team must make by a fixed date is not run or tracked here.** The Management Team tracks it in Shared services management; the Technical Team supplies the method and tooling (Technical domain map, Decisions from review).
- **A vendor that is not an AI model provider is not watched here.** The capability's description covers AI model providers only; other vendor failures reach `pt:journey/team-vendor-exit` by the team's own monitoring and purchasing.
- **Which teams depend on a model is read from the products' shipped-component records.** Each Product Team records the AI models it depends on with the components it ships; the watch reads those records, and the one register does not keep model dependencies (Technical decisions-steward-survey, Architecture & Standards 9; Product Team decisions-steward-survey, Finance other 18).
- **The notice goes to Product engineering** and is passed inside the team to Purchasing & outside services and SRE (Finance other 18).

Not settled; each is an open question:

- A missed or false alert found at the review afterwards (Open questions 5).
- The provider's announcements cannot be read (Open questions 7).

## Rules it depends on

- [`tech:catalog/policy/model-providers-watched-in-automation-agent-tooling`](../policies/model-providers-watched-in-automation-agent-tooling.md): where the watch sits and where it stops. Written with this entry from the domain-map decision.
- Technical domain map, scope decision "Production operations" ("None"): recorded; no team-wide catalog entry exists (see the note in [`tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md)).

No rule is recorded on how soon a team is told, on what a notice holds, or on the limits of unattended notice.

## Used by

- `pt:journey/team-vendor-exit`, "Exiting or replacing a team vendor", stage 1, Notice of vendor failure or service end. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/model-change-notice` (stages 1, 2 and 4), `tech:journey/model-integration-provision` (stage 6), `tech:journey/technology-scouting-to-experiment` (stage 1), `tech:journey/migration-method-development` (stage 1), `pt:journey/ai-model-change` (stage 1), `pt:journey/external-change-into-roadmap` (stage 1), `mgmt:journey/ai-agent-risk-reporting` (stage 2) and `mgmt:journey/mandatory-cross-team-change` (stage 1).

## Specification

[`../specifications/model-provider-watch.feature`](../specifications/model-provider-watch.feature)

## Contract

[`../contracts/model-provider-watch.md`](../contracts/model-provider-watch.md) (draft). Cross-domain: [`../contracts/automation-agent-tooling-to-product-engineering-model-change-notice.md`](../contracts/automation-agent-tooling-to-product-engineering-model-change-notice.md) (draft).

## Personal data

None is needed. A notice names a provider's model and what changes; the teams told are teams, not persons. No law is stated here.

## Open questions

1. **Which teams depend on which model.** Decided: each Product Team records the AI models it depends on with the components it ships, and model provider watch reads those shipped-component records; model dependencies are not kept in the register (Architecture & Standards 9; Finance other 18). Still open: the context-map row that carries the records to the watch.
2. **Where the notice arrives for a vendor exit.** Decided: the notice goes to Product engineering and is passed inside the team to Purchasing & outside services and SRE (Finance other 18). Which Product engineering capability passes it on is the Product Team's.
3. **The limits.** The mode reason says "routine within set limits"; no limit is recorded (which providers and models, what counts as a change worth a notice, when a person is asked first).
4. **What a notice holds, and how soon.** The role is described as telling teams "in time to act"; no period is recorded. Whether migration guidance is part of the notice or a later step (journey stage 4 names the Portability method steward) is not recorded. Needs agreement from `tech-experimentation-innovation`.
5. **The review afterwards.** What the Model provider watcher's review covers, and what follows a missed or a false alert (a correction to the teams told, for example), is not recorded.
6. **Other receivers.** The graphs use the capability in journeys of the Management Team (`mgmt:journey/mandatory-cross-team-change`, stage 1; `mgmt:journey/ai-agent-risk-reporting`, stage 2) and of the Technical Team's Experimentation & Innovation domain (scouting; migration method development). No context-map row carries the notice to Shared services management, Enterprise risk, Technology research & experiments or Technology portability & migration methods.
7. **Provider side.** Decided: the Management Team's Procurement holds a shared contract with an AI model provider and each team has its own account under it (AI & Agent Engineering 7; Coaching & Advice 19). Still open: through whom the provider's announcements are received, and what happens when they cannot be read.
8. **Whether the watch reports to Enterprise risk itself.** Raised from the other side as open question 10 of `tech:catalog/capability/technical-risk-reporting`. The decision gives the watch one duty (telling the teams); nothing more is recorded. Needs agreement from `tech-architecture-standards` and `mgmt-risk-compliance`.
9. **Is a change of model provider a team purchase or vendor change?** "Not stated" (gap, `pt:journey/ai-model-change`, stage 3). It decides whether a model ending always opens `pt:journey/team-vendor-exit`. The Product Team's question; parked there.
