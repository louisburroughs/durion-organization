---
id: tech:catalog/capability/mcp-specification-tracking
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/mcp-specification-tracking]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, MCP tool generation; purpose, "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations"; Decisions from review, "Does the Technical Team run a mandatory cross-team change, hold a shared vendor's contract, or operate a product whose team cannot?")
  - ontologies/technical/domain-models/context-map.md (section 3, Specification bodies OpenAPI · MCP · OKF; section 4, Product Teams, "MCP tool generation | MCP generators | Out to the team")
  - ontologies/technical/domain-models/journey-map.md (Scouting a new technology into an experiment; Taking up a change to the MCP specification; Revising the API documentation standards)
  - ontologies/technical/domain-models/capability-map.md (MCP tool generation)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, roles and journeys; none agreed)
---

# MCP specification tracking

Follows changes to the MCP specification and translates them into generator updates. It proposes the update to the generators; it releases no generator and regenerates no product's tool catalog.

## Where it sits

Subdomain **MCP tool generation**, in the Technical Team's **AI & Agent Engineering** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to no subdomain outside its own (capability map, "Spans": none). Inside the domain, the subdomains share a model ("Agent, tool, generator, permission mapping"; Technical context map, section 2), so a generator update proposed here is taken up by *MCP tool catalog generation* in the same subdomain without a cross-domain contract.

The source side is the external party **Specification bodies OpenAPI · MCP · OKF** (Technical context map, section 3: "Specification bodies OpenAPI · MCP · OKF | MCP tool generation | MCP specification | Into the Technical Team"), reached, as every external party is, through an anti-corruption layer: "a specification's own vocabulary is translated into Durion's reusable assets and standards at the edge" (same section).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** MCP generator maintainer (`tech:role/mcp-generator-maintainer`), whose description includes "their tracking of the MCP specification".
- **Contributing:** Agent tooling engineer (`tech:role/agent-tooling-engineer`): "Impact of MCP specification changes on agent frameworks and model integration".
- **In the journey this entry is written for** (`tech:journey/technology-scouting-to-experiment`, stage 1), the stage names the Technology researcher, the Model provider watcher and the Agent tooling engineer. The MCP generator maintainer is not named in that stage (Open questions 2).

## How it is done

Candidate, from the graph: mode **AI-led, human-approved**, with **AI-autonomous** as a secondary mode; provider **in-house**. Reason given there: "AI can watch the specification unattended, but each resulting generator change is approved by a role holder before release." The limits of the unattended watching are not recorded (Open questions 3).

## Starts when

- "The MCP specification body publishes a new or changed version of the specification" (`tech:journey/mcp-specification-change-uptake`, trigger; stage 1, "Detection of the specification change").
- In `tech:journey/technology-scouting-to-experiment`, stage 1, "Scouting of the technology", alongside Technology scouting and Model provider watch. The journey's trigger ("spotted by scouting, a vendor, an open-source community or a model provider change") does not name a change to the MCP specification (Open questions 1).

## Ends when

The change has been recorded in Durion's own terms, its effect on the generators assessed (`tech:journey/mcp-specification-change-uptake`, stage 2, "Assessment of the effect on generators and catalogs"), and the generator update it calls for has been approved or declined by the MCP generator maintainer (graph mode reason). Updating and validating the generators is the next stage and uses *MCP tool catalog generation* and *Generator validation for other languages* (same journey, stage 3); where the graph description's "translates them into generator updates" stops and that stage begins is Open (Open questions 4).

## Exceptions

Settled by a recorded decision, a domain map or a context-map row:

- **No generator update goes to release without the MCP generator maintainer's approval** (graph mode reason).
- **Tracking regenerates no product's tool catalog.** The Technical Team runs nothing in production (Technical domain map, purpose and scope decision "Production operations"); generators go "Out to the team" (Technical context map, section 4) and the Product Team regenerates its own catalog (`tech:journey/mcp-specification-change-uptake`, stage 5, "MCP catalog generation (Product Team)").
- **An updated generator is not an order to a team.** Interfaces to Product Teams are services or published constraints with help to meet them, never routine approval gates (context-map design rules); adoption is driven by demonstrated value (Technical domain map, "Demonstrate, don't police").
- **A change every team must make by a fixed date is not run or tracked here.** The Management Team tracks it in Shared services management; the Technical Team supplies the method and tooling (Technical domain map, Decisions from review). `tech:journey/mcp-specification-change-uptake` hands such a case to the mandatory cross-team change ("Leads to").
- **The OpenAPI specification and knowledge formats are not tracked here.** The same external party sends the OpenAPI specification to API documentation & contract tooling and knowledge formats to the Shared semantic model registry (Technical context map, section 3).
- **Notice to adopting teams is not given here.** `tech:journey/mcp-specification-change-uptake`, stage 4, uses Component adoption support and the Recommendation and adoption register for it.

Not settled; each is an open question:

- A change that is worth an experiment rather than, or as well as, a generator update (Open questions 5).
- A proposed update the MCP generator maintainer declines (Open questions 6).
- The specification cannot be read (Open questions 7).

## Rules it depends on

- Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police") and scope decision "Production operations": recorded; no catalog entry.
- Technical domain map, Decisions from review, "Does the Technical Team run a mandatory cross-team change…": recorded; no catalog entry for the mandatory-change part.
- Context-map design rules ("External parties always connect through an anti-corruption layer"; "Product Teams are customers"): recorded in `CLAUDE.md` and the Technical context map; no catalog entry.

No rule is recorded on how soon a change is detected, which versions or parts of the specification are tracked, or the limits of unattended watching.

## Used by

- `tech:journey/technology-scouting-to-experiment`, "Scouting a new technology into an experiment", stage 1, Scouting of the technology. The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/mcp-specification-change-uptake` (stages 1 and 2), `tech:journey/api-documentation-standard-revision` (stage 1) and `pt:journey/shared-asset-change-response` (stage 1).

## Specification

[`../specifications/mcp-specification-tracking.feature`](../specifications/mcp-specification-tracking.feature)

## Contract

[`../contracts/mcp-specification-tracking.md`](../contracts/mcp-specification-tracking.md) (draft). No cross-domain contract: the only recorded link outside the domain is with an external party.

## Personal data

None is needed. A change record names a version and parts of a published specification; no person is recorded. No law is stated here.

## Open questions

1. **Does a change to the MCP specification start this journey?** The journey's trigger names scouting, a vendor, an open-source community and a model provider change, not a specification body; the capability's own route is `tech:journey/mcp-specification-change-uptake`. Whether it belongs in stage 1 here decides that stage's capabilities. Needs agreement from `tech-experimentation-innovation`.
2. **The accountable role is absent from the stage.** Stage 1 names the Technology researcher, the Model provider watcher and the Agent tooling engineer; the MCP generator maintainer, who owns the capability, is not named.
3. **The limits of unattended watching.** The mode reason allows AI to watch "unattended"; which sources, versions (published or draft) and parts of the specification are watched, and how often, is not recorded.
4. **Where tracking stops and generation begins.** The description says tracking "translates" changes "into generator updates"; the uptake journey puts the update itself in stage 3 under MCP tool catalog generation. Both sit in MCP tool generation, so this is a boundary inside one subdomain.
5. **Passing a change on to scouting or the research agenda.** In this journey the stage-1 finding would reach Research agenda setting (stage 2) in Technology research & experiments. No context-map row runs from MCP tool generation, or from AI & Agent Engineering, to Technology research & experiments (the contract for Technology scouting records the same gap for inputs from this domain). Needs agreement from `tech-experimentation-innovation`.
6. **A declined update.** What follows when the MCP generator maintainer declines a proposed generator update (a revised proposal, a record that the change is not taken up, a notice to anyone) is not recorded.
7. **The specification cannot be read.** Through what the published specification is received, and what follows when it cannot be read, is not recorded.
8. **Effect on agent frameworks.** The Agent tooling engineer's contribution is the impact on agent frameworks and model integration, which sit in Automation & agent tooling; how that assessment reaches this capability is not recorded beyond the shared model inside the domain.
