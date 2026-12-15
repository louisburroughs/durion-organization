---
id: tech:catalog/capability/agent-action-observability
status: accepted
steward: tech:role/observability-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/agent-action-observability]
sources:
  - ontologies/technical/domain-models/domain-map.md (Delivery Practices & Tooling; Reliability & observability practices; scope decisions "DevOps, CI/CD & reliability", "Security, identity & compliance" and "Production operations"; Decisions from review "Who approves technical standards?", "Who owns AI governance for product AI agents?" and "How far do legal holds and the retention schedule reach?")
  - ontologies/technical/domain-models/context-map.md (Product Teams, "Reliability & observability practices | observability practices & tooling | Out to the team"; domain coupling "Delivery Practices & Tooling → Product Teams", open host service, and "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling", customer–supplier)
  - ontologies/technical/domain-models/journey-map.md (Providing observability for product AI agents, stage 2 and its gap; Providing agent action trail tooling, stage 4)
  - ontologies/business-support/domain-models/journey-map.md (Giving an AI agent or service an identity and access, stage 5)
  - ontologies/product-team/domain-models/journey-map.md (Halting and correcting the product's AI agent, stage 1)
  - ontologies/management/domain-models/journey-map.md (Reporting the risk from Product Teams' AI agents, stage 1)
  - ontologies/product-team/domain-models/context-map.md (Technical Team, "SRE | observability practices & tooling | Into the Product Team")
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles, relations and journeys)
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - pt:catalog/capability/production-ai-agent-oversight
  - bss:catalog/contract/security-monitoring
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 7)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 6)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-076)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-126)
  - ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md (Business Support runtime policies, The Board, 14 December 2026)
---

# Agent action observability

Provides practices, dashboards and alerts with which a Product Team observes its product AI agent's actions in production, on top of the trail that Agent action trail tooling records and reads, and can export what it observes to Security monitoring (decision, Delivery Practices & Tooling 7). It offers what it builds; it keeps no agent's trail, observes no agent and runs nothing in any product, and what it offers binds no team.

## Where it sits

Subdomain **Reliability & observability practices** (`tech:subdomain/reliability-observability-practices`), in the Technical Team's **Delivery Practices & Tooling** domain: "Reliability practices and monitoring tooling that teams operate themselves" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- **Automation & agent tooling** (AI & Agent Engineering), "source of the agent frameworks the tooling observes". No subdomain row links it with Reliability & observability practices; the domain coupling "AI & Agent Engineering → Delivery Practices & Tooling" is customer–supplier (Technical context map). Agent action trail tooling (`tech:capability/agent-action-trail-tooling`), which "records what a product's agent did, with which tool and on which ontology rule", sits there. The line is decided: Agent action trail tooling records and reads the trail as one built component; this capability adds practices, dashboards and alerts on top of it (decision, Delivery Practices & Tooling 7). This capability fits the trail component into the monitoring tooling only after it has been demonstrated in a sandbox and released (decision, AI & Agent Engineering 6).
- **Technical standards** (Architecture & Standards), "proposal of the requirements for how agents are checked". The Technical Team proposes the AI agent requirements and the Management Team's Standards subdomain approves them (Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?").
- **SRE** (Product Team), "operation of the tooling and oversight of the product's agent". What is offered reaches the Product Team on the two-way row "reliability and observability practices & tooling" (Technical context map, Product Teams; Product Team context map, SRE). The interface is an **open host service**, "Tooling the teams run themselves". Its cross-domain contract exists ([`reliability-observability-practices-to-sre-observability-practices-tooling`](../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md)) and leaves its tooling half open.
- **Records management & retention** (Business Support Team), "the retention and legal-hold rules that the Product Team holding the agent logs carries out". No context-map row carries those rules to this subdomain.

## Roles

- **Accountable:** Observability tooling engineer (`tech:role/observability-tooling-engineer`); approves the built tooling (graph mode reason).
- **Contributing:** Reliability practice engineer (`tech:role/reliability-practice-engineer`): "Oversight practice for product agents in production".
- **Named on the journeys that use it:** Agent tooling engineer (`tech:role/agent-tooling-engineer`) on the Technical Team's journeys; Site reliability engineer (`pt:role/site-reliability-engineer`, Product Team), who operates the tooling and oversees the agent; Security incident responder (`bss:role/security-incident-responder`, Business Support), named with the Observability tooling engineer on stage 5 of *Giving an AI agent or service an identity and access*.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**, with deterministic as the secondary mode; provider **in-house**. Reason given there: "AI builds the trail and monitoring tooling; a role approves it because accountability for agent actions depends on a complete trail."

## Starts when

- The Management Team's Standards subdomain approves AI agent requirements, or a Product Team puts an agent into production (trigger of `tech:journey/agent-action-observability-provision`). No context-map row brings a Product Team's need to this subdomain (open question 4).
- Agent action trail tooling has been built and is to be fitted to the monitoring tooling (`tech:journey/agent-action-trail-tooling-release`, stage 4).
- A team deploys an AI agent, integration or service that needs to act on Durion systems or data, and its activity is to be monitored (`bss:journey/agent-and-service-identity-lifecycle`, trigger and stage 5). What this capability does for one agent at that stage, beyond what it already offers, is not recorded (open question 2).

## Ends when

Built agent observability tooling has been approved by the Observability tooling engineer and is offered to every Product Team's SRE; or it has been declined and is offered to no team. Keeping the trail and observing the agent in production is the Product Team's work, in Production AI agent oversight (`pt:capability/production-ai-agent-oversight`, SRE).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Provided, not run.** The Technical Team runs nothing in production; Product Teams build, deploy and run their own products (Technical domain map, scope decisions "DevOps, CI/CD & reliability" and "Production operations"; [policy](../policies/tools-development-sandboxes-are-non-production.md), point 1). The Product Team "owns and oversees its own agent" ([Product Team policy](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md), point 1). So this capability keeps no agent's trail, holds no agent log, observes, halts or restricts no agent and handles no incident.
- **Offered, not required.** Only standards approved by the Management Team's Standards subdomain bind a team (Technical domain map, Decisions from review, "Who approves technical standards?"). The AI agent requirements bind once approved; the tooling offered here binds no team.
- **Retention is carried out by the holder.** Legal holds and the retention schedule reach AI agent logs; Records management & retention sets the rules and whoever holds the record carries them out (Technical domain map, Decisions from review; [Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)). The Product Team holding the logs carries them out; this capability sets no retention period and disposes of nothing itself. The tooling it offers lets the team that runs the runtime delete logs by age (decision logs 13 months, allowed request text 30 days, security-incident logs their own period of at least 2 years), pause deletion for a legal hold placed through Records management & retention, and record each disposal; the logs hold record ids only, never names, contacts or request text (Business Support runtime policies, The Board, 14 December 2026).
- **Built tooling is not offered tooling.** A role approves the tooling before it is offered (graph mode reason; candidate).
- **One trail component.** The trail is recorded and read by Agent action trail tooling's one built component; this capability builds no recorder or reader of its own, and adds practices, dashboards and alerts on top (decision, Delivery Practices & Tooling 7).
- **Export to Security monitoring.** What a team observes with the tooling can be exported to Business Support's Security monitoring (decision, Delivery Practices & Tooling 7). Whether and how agent activity reaches Security monitoring is Business Support's to decide (decision, AI & Agent Engineering 6). Security operations & incident response watches AI agent activity; each holder sends agreed security events, the trail tooling records the trail, and the holder's observability forwards the security events. The holder is the Product Team running the agent; this capability supplies the tooling and forwards nothing itself (decision, Data Management & Security 1).

Not settled; each is an open question:

- What it does for one agent in the identity journey's stage 5 (open question 2).
- Whether tooling may be built and offered on AI agent requirements that are proposed but not approved (open question 3).
- How a Product Team's need for the tooling reaches this subdomain (open question 4).
- What personal data the trail may hold, and which security and privacy policy applies (open question 5).

## Rules it depends on

- [The tools-development sandboxes are non-production](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft), point 1: the Technical Team runs nothing in production.
- [The team owns and oversees its own AI agent](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft): oversight and the trail stay with the Product Team, within approved AI standards.
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft): AI agent logs are reached; the holder carries the rules out.
- Business Support's security and privacy policies are a constraint the Technical Team accepts as it is (Technical domain map, scope decision "Security, identity & compliance"; context map, "Technical standards | security policies | Into the Technical Team"). None specific to agent identities or agent logs is written (gap on `bss:journey/agent-and-service-identity-lifecycle`, stage 2).
- [Engineering principles: AI](../policies/engineering-principles-ai.md) (Technical Team, accepted), EP-AI-06 and EP-AI-14.
- [Engineering principles: delivery](../policies/engineering-principles-delivery.md) (Technical Team, accepted), EP-OPS-11.
- No law is stated here. The RAG holds no source on keeping logs of AI agents' actions or on what such logs may capture about customers or users (see the notes' evidence needed).

## Used by

| Journey | Stage |
| --- | --- |
| `bss:journey/agent-and-service-identity-lifecycle`, Giving an AI agent or service an identity and access | 5, Monitoring of agent and service activity |
| `tech:journey/agent-action-observability-provision`, Providing observability for product AI agents | 2, Building of the trail and observability tooling |
| `tech:journey/agent-action-trail-tooling-release`, Providing agent action trail tooling | 4, Fitting to the monitoring tooling |
| `pt:journey/ai-agent-misbehaviour`, Halting and correcting the product's AI agent | 1, Detection from the agent's action trail |
| `mgmt:journey/ai-agent-risk-reporting`, Reporting the risk from Product Teams' AI agents | 1, Oversight of the agent in production |

The specification and contract are written for the first; the others were read for triggers and roles.

## Specification

[`../specifications/agent-action-observability.feature`](../specifications/agent-action-observability.feature)

## Contract

[`../contracts/agent-action-observability.md`](../contracts/agent-action-observability.md) (draft). Cross-domain: [`../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md`](../contracts/reliability-observability-practices-to-sre-observability-practices-tooling.md) (existing draft; its tooling half is open).

## Personal data

None is held here. The capability builds and offers tooling and runs nothing, so no agent's trail or log passes through anything the Technical Team operates. The trail a Product Team keeps with the tooling holds record ids only, never names, contacts or request text; allowed request text is its own log class, kept 30 days (Business Support runtime policies, The Board, 14 December 2026). It is held in the product, in the Product Team's SRE, never in this repository.

## Open questions

1. *Closed* (Delivery Practices & Tooling 7; AI & Agent Engineering 6): Agent action trail tooling records and reads the trail as one component; this capability adds practices, dashboards and alerts on top, fitting the component in only after its sandbox demonstration and release. The gap on `tech:journey/agent-action-observability-provision`, stage 2, is to be removed.
2. **Stage 5 of the identity journey.** *Partly closed* (Delivery Practices & Tooling 7): the tooling can export observed agent activity to Security monitoring. *Closed for the route* (open register tech-076; open register 2, Q-126, confirmed by The Board on 10 December 2026): agent activity reaches Security monitoring through each holder's own observability, in the security-event format Business Support publishes; the Technical Team forwards nothing at run time and no Technical row carries it (`tech.undecided.agent-activity-route-to-security-monitoring` is no longer raised). Still open, and Business Support's to decide (AI & Agent Engineering 6): whether Security monitoring takes it, by which row, and whether this capability stays in stage 5 of `bss:journey/agent-and-service-identity-lifecycle`. Needs agreement from `bss-data-management-security`.
3. **Proposed, not approved, requirements.** The journey's trigger is the approval of AI agent requirements; none is written. Whether tooling may be built and offered against proposed requirements is not recorded.
4. **A Product Team's need.** The journey is also triggered when "a Product Team puts an agent into production"; no context-map row brings that to Reliability & observability practices (the row is two-way but carries only lessons from incidents back; cross-domain contract, open question 3).
5. **Personal data in the trail.** Which facts the tooling may tell a team to capture, and which security and privacy policy applies. Needs agreement from `bss-data-management-security`. No source is in the RAG; no law is stated (US federal and the states involved, not listed; Canada).
6. **Monitoring tooling provision.** *Closed* (Delivery Practices & Tooling 7; AI & Agent Engineering 6; confirm-apply of 10 December 2026): agent observability is separate from Monitoring tooling provision, which fits the released trail component into the monitoring tooling; this capability adds practices, dashboards and alerts on top.
7. **What the approval checks.** "A complete trail" (graph mode reason) is not defined, and whether the Reliability practice engineer's view is needed before approval is not recorded.
8. **How the retention rules reach the tooling.** *Partly closed* (Business Support runtime policies, The Board, 14 December 2026): the tooling supports deletion by age, a pause for a legal hold and a record of each disposal. Still open: no context-map row carries the retention schedule, legal holds or the disposal record between Records management & retention and the holding team's SRE or Reliability & observability practices (parked; needs agreement from `bss-data-management-security`).
9. **Role question, parked:** who holds the Observability tooling engineer role is a role question for the Management domain map's open questions.
