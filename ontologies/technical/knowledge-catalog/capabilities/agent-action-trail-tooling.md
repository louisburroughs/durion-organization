---
id: tech:catalog/capability/agent-action-trail-tooling
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/agent-action-trail-tooling]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations"; Decisions from review, "Who owns AI governance for product AI agents?")
  - ontologies/technical/domain-models/context-map.md (section 4, Product Teams; Business Support Team)
  - ontologies/business-support/domain-models/journey-map.md (Giving an AI agent or service an identity and access)
  - ontologies/technical/domain-models/journey-map.md (Providing agent action trail tooling)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles and relations; basis "proposal")
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/capability/production-ai-agent-oversight
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
---

# Agent action trail tooling

Provides tooling that records what a product's agent did, with which tool and on which ontology rule, so the Product Team can trace and review its actions (graph description). It builds the trail and its reader and has them approved (decisions-steward-survey, AI & Agent Engineering 6); the Product Team keeps and reviews the trail of its own agent.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain ("Agent frameworks, automation tools and their integration with models"). The subdomain says where the responsibility sits; it does not act.

The graph relates it to three other subdomains:

- **Reliability & observability practices** (Delivery Practices & Tooling): "source of the monitoring tooling the trail fits into". Decided: this capability builds the trail and its reader; Reliability & observability practices fits it into the monitoring tooling only after sandbox demonstration and release (decisions-steward-survey, AI & Agent Engineering 6).
- **Records management & retention** (Business Support Team): "the retention and legal-hold rules, which reach AI agent logs, that the trail must allow for". A notice to suspend disposal and the hold check at disposal reach this subdomain on a context-map row from Business Support; no row yet carries the retention schedule into the Technical Team ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), open question 2).
- **SRE** (Product Team): "keeping and review of the trail for its own product". No context-map row carries agent tooling from Automation & agent tooling to a Product Team (Technical context map, section 4; Open questions 1).

## Roles

- **Accountable:** Agent tooling engineer (`tech:role/agent-tooling-engineer`).
- **Named in the journeys beside it:** Site reliability engineer (`pt:role/site-reliability-engineer`, Product Team) in stage 3 of `bss:journey/agent-and-service-identity-lifecycle`; Observability tooling engineer (`tech:role/observability-tooling-engineer`) at the fitting to the monitoring tooling (`tech:journey/agent-action-trail-tooling-release`, stage 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with deterministic as the secondary mode; provider **in-house**. Reason given there: "AI builds the recording tooling and a role holder approves its completeness; the recording itself is plain code." The graph does not name the role holder; this entry takes the accountable role, the Agent tooling engineer.

## Starts when

In `bss:journey/agent-and-service-identity-lifecycle` ("Giving an AI agent or service an identity and access"), at stage 3, "Controls on agent actions", after a team has asked for an identity for an agent or service (stage 1) and its access has been scoped against the permissions catalog (stage 2). The capability's own journey starts when "AI agent requirements or a Product Team's need call for a trail of an agent's actions" (`tech:journey/agent-action-trail-tooling-release`, trigger).

## Ends when

The Agent tooling engineer has approved the trail tooling and its reader as complete, they have been demonstrated in a sandbox and released, and are available for a Product Team to keep and review the trail of its own agent and for Reliability & observability practices to fit into the monitoring tooling; or the engineer has declined them, and they do not stand. Every released version is entered in the one register (decisions-steward-survey, AI & Agent Engineering 1, 6 and 8). In the identity journey, the agent's activity is then monitored (stage 5, Security monitoring and Agent action observability) and, when the agent is withdrawn, its identity is retired (stage 6). The journey's outcome, "its actions are traceable", is reached only once the team keeps the trail in its product.

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate) or a catalog rule:

- **Tooling that is not approved is not relied on.** A role holder approves the recording tooling's completeness (graph mode reason) before any team relies on it. This capability approves the build and the release; a failed validation or packaging withdraws the approval (decisions-steward-survey, AI & Agent Engineering 8).
- **The trail and its reader are built here; fitting them into monitoring is not.** Fitting them into the monitoring tooling sits in Reliability & observability practices, and only after sandbox demonstration and release (decisions-steward-survey, AI & Agent Engineering 6).
- **Agent activity reaches Security monitoring as Business Support decides.** The tooling decides nothing about what goes to Business Support's Security monitoring (decisions-steward-survey, AI & Agent Engineering 6).
- **The Product Team keeps and reviews the trail.** "Each Product Team owns and oversees its own agent" (Technical domain map, Decisions from review; [Product Team policy](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md)). The tooling holds no product's trail; the trail lives in the product, kept in SRE ([Production AI agent oversight](../../../product-team/knowledge-catalog/capabilities/production-ai-agent-oversight.md)).
- **Built and tested only in the Technical Team's tools-development sandboxes; run by the Technical Team on no product** ([policy](../policies/tools-development-sandboxes-are-non-production.md); Technical domain map, scope decision "Production operations").
- **It must allow for the retention schedule and legal holds.** They reach AI agent logs; they are set in Records management & retention and the holder carries them out ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)). The tooling sets no period of its own and disposes of nothing.
- **It records what the agent did; it decides nothing about the agent.** It grants or revokes no identity or access (Identity & access management, Business Support), halts no agent (Production AI agent oversight; controls from [Agent confirmation and halt controls](agent-confirmation-and-halt-controls.md)) and judges no action.
- **It binds no team.** Only standards approved by the Management Team's Standards subdomain are binding (Technical domain map, purpose); tooling the Technical Team offers is a candidate recommendation, recorded in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).

Not settled; each is an open question:

- How the tooling reaches a Product Team (Open questions 1).
- How the retention and legal-hold rules for agent logs reach this subdomain, and what period applies (Open questions 2).
- The context-map row to Business Support's Security monitoring (Open questions 3).
- Whether the tooling also serves agents and services in corporate systems (Open questions 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [The team owns and oversees its own AI agent](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft).
- No law is stated here. Whether keeping a trail of an AI agent's actions, or its content, is subject to a legal duty in the US (federal or a state) or Canada has no source in the RAG (see the notes' evidence needed).

## Used by

- `bss:journey/agent-and-service-identity-lifecycle`, "Giving an AI agent or service an identity and access", stage 3, "Controls on agent actions". The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/agent-action-trail-tooling-release` (stages 2 and 3), `tech:journey/agent-action-observability-provision` (stage 2) and `pt:journey/ai-agent-misbehaviour` (stage 1).

## Specification

[`../specifications/agent-action-trail-tooling.feature`](../specifications/agent-action-trail-tooling.feature)

## Contract

[`../contracts/agent-action-trail-tooling.md`](../contracts/agent-action-trail-tooling.md) (draft). No cross-domain contract is written: no context-map row carries the tooling to a Product Team or to Business Support, or the retention rules into this subdomain.

## Personal data

None is needed to build the tooling. A trail kept in a product may hold what a customer or user asked the agent (Product Team glossary, "Action trail (of an AI agent)": whether it holds personal data is not defined); that stays in the team's product, never here. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used to test the tooling in a sandbox; no customer or personal data (P-78, third open register, 10 December 2026, draft; AI & Agent Engineering 12).

## Open questions

1. **Route to the Product Team.** The graph relates the capability to the Product Team's SRE, but no context-map row in either team carries agent tooling to a Product Team, nor a team's need into Automation & agent tooling. Needs agreement from `pt-product-development`.
2. **Retention rules for agent logs.** Legal-hold notices (a notice to suspend disposal and the hold check at disposal) now reach this subdomain on a context-map row from Records management & retention. Still open: no row carries the retention schedule into the Technical Team, and no period is published for AI agent logs. The journey's gap on stage 6 ("no trigger links withdrawal to retention") also touches what the trail must allow for when an agent is withdrawn. Needs agreement from `bss-data-management-security`.
3. **Split with Agent action observability.** Decided: Agent action trail tooling builds the trail and its reader; Reliability & observability practices fits it into the monitoring tooling only after sandbox demonstration and release; agent activity reaches Security monitoring as Business Support decides (decisions-steward-survey, AI & Agent Engineering 6). Still open: the graph gap on `tech:journey/agent-action-observability-provision` stage 2 still stands. Needs agreement from `tech-delivery-practices-tooling` and `bss-data-management-security`.
4. **Agents in corporate systems.** The journey covers agents and services "in a product or in corporate systems"; the graph describes the tooling for "a product's agent". Whether it also serves agents the Management or Business Support Team runs is not recorded.
5. **What counts as complete.** The approval is of the tooling's "completeness" (mode reason); what a complete trail must contain beyond the action, the tool and the ontology rule is not stated, and the AI agent requirements that would say so are not approved.
6. **Role question, parked:** who holds the Agent tooling engineer role is a role question for the Management domain map's open questions.
