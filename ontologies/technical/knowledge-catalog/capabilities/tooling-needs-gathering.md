---
id: tech:catalog/capability/tooling-needs-gathering
status: accepted
steward: tech:role/innovation-disseminator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/tooling-needs-gathering]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (capability, its mode, mode reason, roles and relations to pt:subdomain/product-roadmap-improvement, tech:subdomain/technology-research-experiments and mgmt:subdomain/shared-services-management)
  - ontologies/technical/domain-models/domain-map.md (Experimentation & Innovation, Packaging & dissemination; purpose "Practices and tooling, not execution" and "Demonstrate, don't police")
  - "ontologies/technical/domain-models/context-map.md (section 2, shared kernel of Experimentation & Innovation; section 4, \"Packaging & dissemination | service agreements: research, tools, methods | Two-way\" and \"Packaging & dissemination | service catalog | Two-way\")"
  - ontologies/management/domain-models/context-map.md (Other Durion teams, "Technical Team | Shared services management | Service agreements for research, tools and methods ... | Two-way")
  - ontologies/management/domain-models/domain-map.md (Shared services management, "The service agreements with the Business Support and Technical Teams for the services they provide")
  - ontologies/technical/domain-models/journey-map.md (Setting the research agenda, stage 1; Keeping the Technical Team's service offering current, stages 1 and 5)
  - ontologies/product-team/domain-models/journey-map.md (Establishing and evolving the delivery pipeline, stage 4)
  - tech:catalog/capability/research-agenda-setting
  - tech:catalog/contract/research-agenda-setting
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
---

# Tooling needs gathering

Finding out from the teams that use the Technical Team's research, tools and methods what they need from them, and keeping that view current (graph description).

## Where it sits

Subdomain **Packaging & dissemination**, in the Technical Team's **Experimentation & Innovation** domain: "Packaging validated innovations, documenting them and helping other teams adopt them" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to three subdomains:

- **Technology research & experiments** (same domain): "destination of needs as input to what is researched". Inside Experimentation & Innovation the subdomains share a model (Technical context map, section 2), so the needs reach Research agenda setting without a cross-domain contract; that capability's contract names "A stated tooling need" as one of its inputs.
- **Product roadmap & improvement** (Product Team): "statement of what the product needs from tooling and methods". No context-map row carries a stated need from a Product Team into Packaging & dissemination (Open questions 1).
- **Shared services management** (Management Team): "review of the agreed services against the stated needs". The recorded row between the two is "service agreements: research, tools, methods" (two-way); whether stated needs travel on it is not recorded (Open questions 2).

## Roles

- **Accountable:** Innovation disseminator (`tech:role/innovation-disseminator`).
- **Contributing:** Technology researcher (`tech:role/technology-researcher`): "Use of the gathered needs as research input".
- Named with it in other journeys: the Roadmap steward (`pt:role/roadmap-steward`, Product Team) in `tech:journey/technical-service-offering-cycle`, stage 1; the Delivery engineer (`pt:role/delivery-engineer`, Product Team) and the Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`) in `pt:journey/delivery-pipeline-lifecycle`, stage 4.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with **AI-autonomous** as a secondary mode; provider **in-house**. Reason given there: "Real needs surface in conversation with the teams; AI can collect usage signals and survey answers and keep the view current." A person holding the Innovation disseminator role records each stated tooling need; what AI draws from usage signals or survey answers is a draft until that person records it. Which signals AI may collect unattended is not set (Open questions 3).

## Starts when

- In `tech:journey/research-agenda-cycle`, stage 1, "Collection of candidate topics": the Technical Team's planning cycle comes round, or a new strategic theme or urgent need appears (journey trigger).
- In other journeys, when a team states a need: for example "Feedback of tooling needs to the Technical Team" (`pt:journey/delivery-pipeline-lifecycle`, stage 4) or "Intake of the Product Team's request" (`tech:journey/pipeline-automation-request`, stage 1).

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: each stated tooling need is recorded with the team it came from and what it concerns, and the current view of stated needs is available to Research agenda setting as candidate topics. Choosing topics sits in Research agenda setting (`tech:journey/research-agenda-cycle`, stage 3) and agreeing them in the team's consensus (stage 4).

## Exceptions

Settled by a domain or context map, a catalog entry or a catalog rule:

- **A stated need is a candidate, not a commitment.** It is available to be chosen for investigation ("Candidate topic", Technical glossary); nothing is on the research agenda until the Technology researcher chooses it and the team reaches consensus ([Research agenda setting contract](../contracts/research-agenda-setting.md), guarantees 1 to 3). Recording a need commits the Technical Team to no work and is not a service agreement, which sits in the Management Team's Shared services management (Management domain map).
- **It asks nothing of the team that stated it.** Product Teams are customers; interfaces to them are services, never routine approval gates (context-map design rules). Gathering needs approves, ranks or changes nothing in a team's own roadmap.
- **It is not a recommendation.** Recommendations are recorded only in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).
- **A person records the need.** A need drawn by AI from usage signals or survey answers is a draft until the Innovation disseminator records it (graph mode and reason; candidate).
- **Not a customer need.** A stated tooling need is not the Product Team's "Stated need", which is a customer need (Technical glossary, *Stated tooling need*).

Not settled; each is an open question:

- How a Product Team's need reaches Packaging & dissemination (Open questions 1).
- Whether stated needs reach Shared services management, and by which row (Open questions 2).
- Which usage signals AI may collect, and whether they identify members (Open questions 3).
- Needs from the Business Support or Management Teams (Open questions 4).

## Rules it depends on

- [One register of recommendations and adoptions](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- "Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates" (context-map design rules). Recorded; no catalog entry.
- No law is stated here. Whether collecting usage signals about the use of tools is subject to notice or consent rules has no source in the RAG (Open questions 3).

## Used by

- `tech:journey/research-agenda-cycle`, "Setting the research agenda", stage 1, Collection of candidate topics. The specification and contract are written for this journey.
- Also, in the graphs: `tech:journey/technical-service-offering-cycle` (1), `tech:journey/migration-method-development` (1), `tech:journey/ontology-method-development` (1), `tech:journey/ontology-practice-assessment` (2), `tech:journey/product-ontology-guideline-revision` (1), `tech:journey/specification-method-release` (1), `tech:journey/knowledge-engineering-service-description` (1), `tech:journey/domain-agent-method-release` (1), `tech:journey/domain-agent-tooling-release` (1), `tech:journey/pipeline-automation-request` (1), `tech:journey/pipeline-tooling-development` (1), `tech:journey/mcp-catalog-pipeline-adoption` (1), `tech:journey/api-documentation-standard-revision` (1), `tech:journey/contract-compatibility-check-lifecycle` (5), `tech:journey/team-work-planning-cycle` (1) and `pt:journey/delivery-pipeline-lifecycle` (4).

## Specification

[`../specifications/tooling-needs-gathering.feature`](../specifications/tooling-needs-gathering.feature)

## Contract

[`../contracts/tooling-needs-gathering.md`](../contracts/tooling-needs-gathering.md) (draft). No cross-domain contract: no context-map row carries stated tooling needs across a domain boundary (Open questions 1 and 2).

## Personal data

None intended: a stated tooling need names the team it came from, not a member. Usage signals and survey answers may concern identifiable members (who used which tool, who answered what); whether and how they may be collected is not decided (Open questions 3), and they are never held in this repository.

## Open questions

1. **Needs from a Product Team.** The graph relates the capability to Product roadmap & improvement, and the Product Team's delivery pipeline journey feeds needs from DevOps (`pt:journey/delivery-pipeline-lifecycle`, stage 4); neither context map has a row carrying a stated need into Packaging & dissemination. Until one is agreed, a need is recorded only as a team states it in conversation (`tech.undecided.tooling-needs-route-not-agreed`). Needs agreement from `pt-product-evolution` and `pt-product-development`.
2. **Needs to Shared services management.** The graph says the agreed services are reviewed "against the stated needs"; the row "service agreements: research, tools, methods" carries agreements, and whether stated needs travel on it is not recorded. Needs agreement from `mgmt-shared-operations`.
3. **Usage signals.** The secondary mode lets AI "collect usage signals and survey answers and keep the view current"; which signals, from which tools, and whether they identify members is not set, and Business Support's privacy policies for it are not stated (`tech.undecided.usage-signals-scope-not-set`).
4. **Other teams.** The description says "the teams that use the Technical Team's research, tools and methods"; Business Support and Management are customers of some of them (service catalog, service agreements), but no row carries their needs here.
5. **Ranking.** How stated needs are weighed against scouting results and received innovations is Research agenda setting's open question 2.
6. **Role question, parked:** who holds the Innovation disseminator role belongs in the Management domain map's open questions.
