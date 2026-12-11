---
id: tech:catalog/capability/agent-evaluation-tooling
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/agent-evaluation-tooling]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations"; Decisions from review, "Who owns AI governance for product AI agents?" and "Who watches the risk from AI agents and from the AI model providers they depend on?")
  - ontologies/technical/domain-models/context-map.md (section 1, "Automation & agent tooling | CI/CD practices & pipeline tooling | automation"; section 4, Product Teams)
  - ontologies/product-team/domain-models/context-map.md (Technical Team rows)
  - ontologies/product-team/domain-models/journey-map.md (Adapting the product to an AI model change)
  - ontologies/technical/domain-models/journey-map.md (Providing agent evaluation tooling; Proposing requirements for product AI agents)
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, mode, roles and relations; basis "proposal"; none agreed)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - tech:catalog/capability/model-integration
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 5)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5)
---

# Agent evaluation tooling

Provides tooling a Product Team can run to evaluate whether its agent's actions are correct, before release and while the agent is in use (graph description). It builds the tooling and has it approved; the Product Team runs it on its own agent and judges the result.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain ("Agent frameworks, automation tools and their integration with models"). The subdomain says where the responsibility sits; it does not act.

The graph relates it to three other subdomains:

- **Ontology quality & validation tooling** (Knowledge Engineering): "source of the ontology consistency checks the evaluation builds on". No context-map row runs from that subdomain to Automation & agent tooling; the domains are in partnership ("Knowledge Engineering ↔ AI & Agent Engineering", context map, section 2).
- **CI/CD practices & pipeline tooling** (Delivery Practices & Tooling): "running of the evaluation as a pipeline step", on the row "Automation & agent tooling | CI/CD practices & pipeline tooling | automation".
- **SRE** (Product Team): "running of the evaluation and monitoring for its own product's agent". Neither the Technical nor the Product Team context map has a row carrying agent evaluation tooling to a Product Team (Open questions 1).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Agent tooling engineer (`tech:role/agent-tooling-engineer`), whose responsibility includes "agent evaluation".
- **Contributing:** Agent methods engineer (`tech:role/agent-methods-engineer`): "Evaluation criteria tied to the ontology rules agents act on".
- **Named in the journey beside it:** Product engineer (`pt:role/product-engineer`, Product Team) in stage 3 of `pt:journey/ai-model-change`.

## How it is done

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI builds the evaluation tooling; a role holder approves it, since teams rely on it to judge their agents' correctness." The graph does not name the role holder; this entry takes the accountable role, the Agent tooling engineer (Open questions 4).

## Starts when

In `pt:journey/ai-model-change` ("Adapting the product to an AI model change"), at stage 3, "Choice and integration of the replacement model", after the Technical Team's model provider watch has given notice that a model the product uses changes or is ending (trigger) and the team has assessed the effect (stage 2). The capability's own journey starts when "Approved or proposed AI agent requirements, or a Product Team's request, call for a way to evaluate an agent's actions" (`tech:journey/agent-evaluation-tooling-release`, trigger). How a Product Team's request reaches Automation & agent tooling is not recorded (Open questions 1).

## Ends when

The Agent tooling engineer has approved the evaluation tooling, and it is available for a Product Team to run on its own agent; or has declined it, and it does not stand. In `pt:journey/ai-model-change`, the team then tests against contracts and catalog rules (stage 4, Automated testing) and watches its agent's behaviour after deployment (stage 5). The journey's outcome, "The product's AI features and agent run on a supported model and behave as the catalog says", is the Product Team's.

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate) or a catalog rule:

- **Tooling that is not approved is not relied on.** No team relies on evaluation tooling until a role holder has approved it (graph mode reason). This capability approves the build and the release; a failed validation or packaging withdraws the approval, and every released version is entered in the one register (decisions-steward-survey, AI & Agent Engineering 8 and 1).
- **The Product Team runs it and judges its agent.** "Each Product Team owns and oversees its own agent" (Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?"). The tooling gives the team a result; it approves no release, chooses no model, halts no agent and decides nothing about the product's agent.
- **Built and tested only in the Technical Team's tools-development sandboxes; run by the Technical Team on no product.** ([policy](../policies/tools-development-sandboxes-are-non-production.md); Technical domain map, purpose and scope decision "Production operations").
- **It evaluates against criteria the Product Team supplies.** When the team runs the tooling, it supplies the criteria from its own catalog and from approved standards; drafted or proposed AI agent requirements are not criteria (decisions-steward-survey, AI & Agent Engineering 5). The tooling invents no criterion of correctness.
- **It binds no team.** "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, purpose); tooling the Technical Team offers is a candidate recommendation, recorded in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).
- **The model change itself is not handled here.** Telling teams of a model change is Model provider watch's; connecting to the replacement model is Model integration's ([Model integration](model-integration.md)); choosing it is the Product Team's (Architecture and framework selection).

Not settled; each is an open question:

- How a Product Team's request reaches this subdomain, and the context-map row for the decided route out (Open questions 1).
- Whether evaluation tooling must be revised or re-approved for a replacement model (Open questions 2).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?": recorded decision; no catalog entry.
- No law is stated here. Whether evaluating an AI agent's actions is subject to a legal duty in any jurisdiction is a point with no source in the RAG (see the notes' evidence needed).

## Used by

- `pt:journey/ai-model-change`, "Adapting the product to an AI model change", stage 3. The specification and contract are written for this journey.
- Also, in the Technical graph, not taken through phase 5 here: `tech:journey/agent-evaluation-tooling-release` (stage 2), `tech:journey/agent-incident-learning` (stage 3) and `tech:journey/ai-agent-requirements-proposal` (stage 4).

## Specification

[`../specifications/agent-evaluation-tooling.feature`](../specifications/agent-evaluation-tooling.feature)

## Contract

[`../contracts/agent-evaluation-tooling.md`](../contracts/agent-evaluation-tooling.md) (draft). No cross-domain contract is written: no context-map row carries agent evaluation tooling to a Product Team, and the row to CI/CD practices & pipeline tooling ("automation") carries pipeline automation, which is its own capability.

## Personal data

None is needed to build the tooling. When a Product Team runs it on its own agent, the agent's actions may touch customer or member data; that stays in the team's product, never here. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used to test the tooling in a sandbox; no customer or personal data (P-78, third open register, 10 December 2026, draft; AI & Agent Engineering 12).

## Open questions

1. **Route to the Product Team.** Decided: the tooling reaches SRE and Product engineering on its own context-map row; for a model change the team uses fitting tooling when offered, otherwise its own tests with the gap recorded (Product Team decisions-steward-survey, Product Development 5). Still open: the row is not yet in either context map, and no row carries a Product Team's request into Automation & agent tooling.
2. **Replacement model.** Whether existing evaluation tooling serves a replacement model as it is, or must be revised and approved again, is not recorded.
3. **Criteria while no requirement is approved.** Decided: the Product Team supplies the criteria from its catalog and approved standards; proposed requirements are not criteria (decisions-steward-survey, AI & Agent Engineering 5). The graph's trigger for `tech:journey/agent-evaluation-tooling-release` still says "Approved or proposed AI agent requirements".
4. **Approver.** The mode reason says "a role holder"; this entry takes the accountable role. Since the Product Team supplies the criteria (decisions-steward-survey, AI & Agent Engineering 5), the Agent methods engineer approves no criteria here.
5. **Ontology consistency checks.** The graph builds the evaluation on Ontology quality & validation tooling's checks; no context-map row carries them into Automation & agent tooling.
6. **Role question, parked:** who holds the Agent tooling engineer role is a role question for the Management domain map's open questions.
