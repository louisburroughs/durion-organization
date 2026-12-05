---
id: tech:catalog/capability/model-provider-watch
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/model-provider-watch]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?" and "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?")
  - ontologies/technical/domain-models/context-map.md (section 3, AI model providers; section 4, Product Teams, "Notice when an AI model provider changes a model or ends support")
  - ontologies/technical/domain-models/journey-map.md (Notice of a model change or end of support; Providing a model integration)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/product-team/domain-models/context-map.md (Technical Team, Product engineering)
  - ontologies/product-team/domain-models/journey-map.md (Exiting or replacing a team vendor; Adapting the product to an AI model change)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
  - tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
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

Candidates from the graph; none is agreed.

- **Accountable:** Model provider watcher (`tech:role/model-provider-watcher`).
- **Contributing:** Agent tooling engineer (`tech:role/agent-tooling-engineer`): "Identification of the integrations and adopting teams an affected model touches".
- **On the receiving side, in the journey this entry is written for** (`pt:journey/team-vendor-exit`, stage 1): Site reliability engineer (`pt:role/site-reliability-engineer`) and Team purchasing coordinator (`pt:role/team-purchasing-coordinator`). In `pt:journey/ai-model-change`, stage 1: Product engineer (`pt:role/product-engineer`).

## How it is done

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

Not settled; each is an open question:

- Which teams depend on a model (Open questions 1).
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

1. **Which teams depend on which model.** "No capability keeps a record of which products depend on which model; the recommendation register shows adopters of the integration but not models used outside it" (gap, `tech:journey/model-integration-provision`, stage 6; the same gap in `tech:journey/model-change-notice`, stage 2). Until it is decided where that record sits, "the teams that depend on the model" can only mean the teams known from the register of adopted integrations.
2. **Where the notice arrives for a vendor exit.** The context-map row ends in Product engineering. `pt:journey/team-vendor-exit`, stage 1, names the Site reliability engineer and the Team purchasing coordinator, and the vendor exit plan sits in Purchasing & outside services; no row carries the notice there (the Product Team's contract for Team vendor exit planning records the same gap). Needs agreement from `pt-finance` and `pt-product-development`.
3. **The limits.** The mode reason says "routine within set limits"; no limit is recorded (which providers and models, what counts as a change worth a notice, when a person is asked first).
4. **What a notice holds, and how soon.** The role is described as telling teams "in time to act"; no period is recorded. Whether migration guidance is part of the notice or a later step (journey stage 4 names the Portability method steward) is not recorded. Needs agreement from `tech-experimentation-innovation`.
5. **The review afterwards.** What the Model provider watcher's review covers, and what follows a missed or a false alert (a correction to the teams told, for example), is not recorded.
6. **Other receivers.** The graphs use the capability in journeys of the Management Team (`mgmt:journey/mandatory-cross-team-change`, stage 1; `mgmt:journey/ai-agent-risk-reporting`, stage 2) and of the Technical Team's Experimentation & Innovation domain (scouting; migration method development). No context-map row carries the notice to Shared services management, Enterprise risk, Technology research & experiments or Technology portability & migration methods.
7. **Provider side.** Who holds an AI model provider's account and contract is not decided (gap, `tech:journey/model-integration-provision`, stage 3), and so neither is through whom the provider's announcements are received, nor what happens when they cannot be read.
8. **Whether the watch reports to Enterprise risk itself.** Raised from the other side as open question 10 of `tech:catalog/capability/technical-risk-reporting`. The decision gives the watch one duty (telling the teams); nothing more is recorded. Needs agreement from `tech-architecture-standards` and `mgmt-risk-compliance`.
9. **Is a change of model provider a team purchase or vendor change?** "Not stated" (gap, `pt:journey/ai-model-change`, stage 3). It decides whether a model ending always opens `pt:journey/team-vendor-exit`. The Product Team's question; parked there.
