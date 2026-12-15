---
id: tech:catalog/capability/pipeline-automation
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/pipeline-automation]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; Delivery Practices & Tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decisions "DevOps, CI/CD & reliability" and "Production operations")
  - ontologies/technical/domain-models/context-map.md (section 1, "Automation & agent tooling | CI/CD practices & pipeline tooling | automation"; section 2, domain coupling)
  - ontologies/technical/domain-models/journey-map.md (Providing agent evaluation tooling; Providing automation for a Product Team's pipeline)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles and relations; basis "map")
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/agent-evaluation-tooling
  - tech:catalog/contract/ontology-check-integration
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (tech2-009)
---

# Pipeline automation

Provides agent and automation tools packaged to run as steps in the delivery pipelines Product Teams operate (graph description); the pipeline tooling itself sits in CI/CD practices & pipeline tooling. It builds the automation and has each release approved; CI/CD practices & pipeline tooling hosts it in pipeline tooling, and each Product Team runs it in its own pipeline.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain ("Agent frameworks, automation tools and their integration with models"). The subdomain says where the responsibility sits; it does not act.

The graph relates it to two other subdomains:

- **CI/CD practices & pipeline tooling** (Delivery Practices & Tooling): "hosting of the automation in pipeline tooling", on the row "Automation & agent tooling | CI/CD practices & pipeline tooling | automation | Automation runs in the pipelines teams operate" (Technical context map, section 1). The domains are customer and supplier: "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling" (section 2). The cross-domain contract for this row is written with this entry.
- **DevOps** (Product Team): "operation of the pipelines where the automation runs". No row carries automation from Automation & agent tooling to a Product Team; it reaches teams through CI/CD practices & pipeline tooling, whose row to the team is "pipeline tooling, CI checks" (Open questions 1).

## Roles

- **Accountable:** Agent tooling engineer (`tech:role/agent-tooling-engineer`).
- **Contributing:** MCP generator maintainer (`tech:role/mcp-generator-maintainer`): "Tool-catalog refresh as one of the pipeline automations".
- **Named in the journey beside it:** Pipeline tooling engineer (`tech:role/pipeline-tooling-engineer`), stage 4 of `tech:journey/agent-evaluation-tooling-release`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with **deterministic** as a secondary mode; provider **in-house**. Reason given there: "AI builds the automation and a role holder approves each release; once adopted it runs as code in teams' pipelines." The graph does not name the role holder; this entry takes the accountable role, the Agent tooling engineer.

## Starts when

In `tech:journey/agent-evaluation-tooling-release`, stage 4, "Packaging as a pipeline step", once evaluation tooling has been built and approved (stage 2, Agent evaluation tooling) and demonstrated in a sandbox (stage 3). In `tech:journey/pipeline-automation-request`, when "A Product Team asks for automation in its delivery pipeline" (trigger); how that request reaches Automation & agent tooling is not recorded (Open questions 2).

## Ends when

The Agent tooling engineer has approved a release of the automation and it has been handed to CI/CD practices & pipeline tooling on the row "automation"; or the release has been declined and does not stand. Packaging it as pipeline steps is then Ontology check integration's (`tech:catalog/contract/ontology-check-integration`, precondition 2), and the journey's outcome, "A Product Team runs the evaluation tooling on its own agent in its pipeline and in production", is the Product Team's.

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate) or a catalog rule:

- **Each release is approved before it goes on.** No release of the automation is handed on or relied on until a role holder approves it (graph mode reason).
- **Only approved evaluation tooling is automated.** In this journey the automation carries evaluation tooling, which no team relies on until the Agent tooling engineer approves it ([Agent evaluation tooling](agent-evaluation-tooling.md), Exceptions).
- **Built and tested only in tools-development sandboxes; run in no team's pipeline.** The Technical Team runs nothing in production; Product Teams run their own pipelines ([policy](../policies/tools-development-sandboxes-are-non-production.md); Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations").
- **Hosting is CI/CD practices & pipeline tooling's.** The automation is handed over on the row "automation"; hosting it in pipeline tooling and packaging it as pipeline steps are not done here (graph relation; `tech:journey/pipeline-automation-request`, stage 3; Ontology check integration's contract, precondition 2).
- **It binds no team.** Teams adopt it because it helps; only approved standards bind ("Demonstrate, don't police"; [one register](../policies/one-register-of-recommendations-and-adoptions.md)).
- **A failed step is the team's to act on.** A failed step is a result reported to the Product Team, which sets whether a failure stops its own pipeline or release; the Technical Team sets no default that binds (fifth open register, tech5-061).

Not settled; each is an open question:

- How the automation reaches a Product Team after CI/CD practices & pipeline tooling (Open questions 1).
- How a Product Team's request reaches this subdomain (Open questions 2).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- Technical domain map, purpose and scope decisions "DevOps, CI/CD & reliability" and "Production operations": recorded; no catalog entry.

## Used by

- `tech:journey/agent-evaluation-tooling-release`, "Providing agent evaluation tooling", stage 4. The specification and contract are written for this journey.
- Also, in the Technical graph, not taken through phase 5 here: `tech:journey/pipeline-automation-request` (stage 2) and `tech:journey/pipeline-ontology-check-integration` (stage 1).

## Specification

[`../specifications/pipeline-automation.feature`](../specifications/pipeline-automation.feature)

## Contract

[`../contracts/pipeline-automation.md`](../contracts/pipeline-automation.md) (draft), and the cross-domain contract for the row "automation", [`../contracts/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation.md`](../contracts/automation-agent-tooling-to-ci-cd-practices-pipeline-tooling-automation.md) (draft).

## Personal data

None is needed to build the automation. When a Product Team runs it in its own pipeline, what passes through stays in the team's product, never here. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used to test it in a sandbox; no customer or personal data (K-21; AI & Agent Engineering 12).

## Open questions

1. **Onward route.** The automation reaches a Product Team only through CI/CD practices & pipeline tooling; whether its row "pipeline tooling, CI checks" (to DevOps) carries it is CI/CD practices & pipeline tooling's to say. Needs agreement from `tech-delivery-practices-tooling`.
2. **A team's request.** `tech:journey/pipeline-automation-request` starts with a Product Team's request, taken in by the Innovation disseminator and the team's Delivery engineer; no context-map row carries it into Automation & agent tooling.
3. **Tool-catalog refresh.** The graph names the tool-catalog refresh as one of the pipeline automations, but the context map carries it on its own row from MCP tool generation to CI/CD practices & pipeline tooling ("tool-catalog refresh"). Which row and capability hold it is not recorded.
4. **Role question, parked:** who holds the Agent tooling engineer role is a role question for the Management domain map's open questions.
