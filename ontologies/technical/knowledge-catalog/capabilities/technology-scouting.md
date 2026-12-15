---
id: tech:catalog/capability/technology-scouting
status: accepted
steward: tech:role/technology-researcher
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/technology-scouting]
sources:
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation; Technology research & experiments; purpose "Practices and tooling, not execution" and "Demonstrate, don't police")
  - ontologies/technical/domain-models/context-map.md (section 3, external parties and their anti-corruption layer; "Technology vendors & open-source communities | Technology research & experiments | tools to evaluate | Two-way")
  - ontologies/technical/domain-models/journey-map.md (Recommending an agent framework or automation tool, stage 1; Scouting a new technology into an experiment, stages 1 and 3; Setting the research agenda, stage 1)
  - ontologies/technical/knowledge-graph/graph.yaml (capability and roles)
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
---

# Technology scouting

Finding and tracking new technologies, tools and methods worth a practical experiment, including tools offered by vendors and open-source communities.

## Where it sits

Subdomain **Technology research & experiments**, in the Technical Team's **Experimentation & Innovation** domain. The subdomain says where the responsibility sits; it does not act.

The external party it deals with is recorded in the Technical context map, section 3: "Technology vendors & open-source communities | Technology research & experiments | tools to evaluate | Two-way". Every external interface goes through an anti-corruption layer: "A vendor's product model or a specification's own vocabulary is translated into Durion's reusable assets and standards at the edge" (same section).

Innovations a Product Team discovers come in through Product Team innovation intake, a candidate capability of the same subdomain, not through scouting (`tech.not-ready.innovation-not-shared`: "the Technical Team's own finds go to Technology scouting").

## Roles

- **Accountable:** Technology researcher (`tech:role/technology-researcher`), who reviews the watch list afterwards (graph mode reason).
- **Contributing:** Agent tooling engineer (`tech:role/agent-tooling-engineer`): "Scouting of candidate agent frameworks and automation tools"; Model provider watcher (`tech:role/model-provider-watcher`): "Signals of new or changing AI models from provider notices". Both sit in AI & Agent Engineering, another domain (Open questions 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-autonomous**; provider **in-house**. Reason given there: "AI can scan and track sources continuously within a set scope; a role reviews the resulting watch list afterwards."

## Starts when

- A new technology, tool or method is spotted by scouting, a vendor, an open-source community or a model provider change (`tech:journey/technology-scouting-to-experiment`, trigger; a candidate journey).
- Scouting, a vendor or a Product Team brings forward a candidate agent framework or automation tool (`tech:journey/agent-framework-recommendation`, trigger and stage 1, "Scouting and intake of the candidate").
- The research agenda's candidate topics are collected (`tech:journey/research-agenda-cycle`, stage 1).

The scope within which AI scans unattended is not set (Open questions 1).

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the technology, tool or method is on the **watch list** (proposed name for what the mode reason calls "the resulting watch list"), described in Durion's own terms with where it was found, and is available as a candidate topic for the research agenda; the entries an AI agent made unattended are open to the Technology researcher's review afterwards.

What follows is not scouting: choosing what is investigated sits in Research agenda setting; the licence and vendor check in Vendor and licence assessment (Architecture & Standards); the trial in Practical experimentation.

## Exceptions

Settled by a domain map, a context map or a catalog rule:

- **Scouting commits Durion to nothing.** It finds and tracks (graph description); a vendor's or community's material is translated at the edge (context map, section 3). Assessing a vendor or licence sits in Vendor and licence assessment, a vendor every product depends on is selected in Component sourcing and its contract held in Procurement ([policy](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md)).
- **An entry on the watch list is not a recommendation.** "Adoption is driven by demonstrated value. Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose). What the Technical Team recommends is recorded in the one register in Reusable frameworks & components ([policy](../policies/one-register-of-recommendations-and-adoptions.md)), not here.
- **Scouting runs nothing.** The Technical Team runs nothing in production (domain map, scope decision "Production operations"); anything tried is tried in Practical experimentation, in a tools-development sandbox.
- **Reviewed afterwards, not before.** AI keeps the watch list within a set scope with no person present; a role reviews it afterwards (graph mode reason; candidate).

Not settled; each is an open question:

- The scope of scouting, and who sets it (Open questions 1).
- What follows when the review afterwards finds an entry wrong (Open questions 2).
- How a candidate passes to Vendor and licence assessment and to the research agenda (Open questions 3).
- Signals from AI & Agent Engineering (Open questions 4).

## Rules it depends on

- [A vendor every product depends on is selected in Component sourcing; its contract is held in Procurement](../policies/shared-vendor-selected-in-component-sourcing-contract-held-in-procurement.md) (Technical Team, draft).
- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft): why the watch list is not a register of recommendations.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): the watch list is a record the team keeps itself; no period is set.
- "External parties always connect through an anti-corruption layer" (context-map design rules; Technical context map, section 3). Recorded; no catalog entry.
- No law is stated here. Whether reading a vendor's or a community's published material, or accepting its terms of use, raises a legal point has no source in the RAG.

## Used by

- `tech:journey/agent-framework-recommendation`, "Recommending an agent framework or automation tool", stage 1, Scouting and intake of the candidate. The specification and contract are written for this journey.
- Also, in the graph: `tech:journey/technology-scouting-to-experiment` (stage 1), `tech:journey/research-agenda-cycle` (stage 1) and `tech:journey/mcp-specification-change-uptake` (stage 1).

## Specification

[`../specifications/technology-scouting.feature`](../specifications/technology-scouting.feature)

## Contract

[`../contracts/technology-scouting.md`](../contracts/technology-scouting.md) (draft). No cross-domain contract: the only recorded link is with an external party, through the anti-corruption layer.

## Personal data

None intended. The watch list names technologies, tools, methods and where they were found, not people. Vendor or community material can name contact persons or contributors; whether any of that is kept is not recorded. If it is, it is a fact about an identifiable person, held in Technology research & experiments and never in this repository.

## Open questions

1. **Scope of scouting.** The mode reason allows unattended scanning "within a set scope". Which sources, which kinds of technology and which limits make up that scope, and who sets it, are not recorded. Until it is set, nothing is recorded unattended outside a scope a person has stated.
2. **What the review afterwards does.** The mode reason has a role review the watch list afterwards; whether the reviewer may remove or correct an entry, and what follows a wrong entry already used as a candidate topic, is not recorded.
3. **Hand-on to the next stage.** In `tech:journey/agent-framework-recommendation` the candidate goes from scouting (stage 1) to Vendor and licence assessment (stage 2, Architecture & Standards). The only row from Technology research & experiments to Component sourcing carries findings from an experiment (D-11); none carries a scouted candidate before an experiment; in other journeys the research agenda chooses first (`tech:journey/technology-scouting-to-experiment`, stage 2). Whether an agent framework candidate needs the research agenda's choice before it is assessed is not recorded. Needs agreement from `tech-architecture-standards`.
4. **Signals from AI & Agent Engineering.** The graph has the Agent tooling engineer and the Model provider watcher contribute candidates and provider signals; no context-map row carries them from Automation & agent tooling or Domain agent methods to Technology research & experiments (the model provider watch contract records the same gap). Needs agreement from `tech-ai-agent-engineering`.
5. **Trial licences. Settled** (Q-118; The Board, C-10 and R-52, 10 December 2026): a trial starts before licence clearance only where the technology's licence allows evaluation use without anyone signing for Durion; the trial owner judges, and unclear terms go to Contract counsel. Scouting accepts no licence.
6. **What the watch list holds** and how long an entry is kept (the retention schedule reaches it; no period is set).
7. **Role question, parked:** who holds the Technology researcher role belongs in the Management domain map's open questions.
