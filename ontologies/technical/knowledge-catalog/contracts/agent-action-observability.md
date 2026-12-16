---
id: tech:catalog/contract/agent-action-observability
status: accepted
steward: tech:role/observability-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-action-observability
graph_nodes: [tech:capability/agent-action-observability]
sources:
  - tech:catalog/capability/agent-action-observability
  - tech:catalog/specification/agent-action-observability
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - tech:catalog/policy/engineering-principles-ai
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/contract/reliability-observability-practices-to-sre-observability-practices-tooling
  - pt:catalog/contract/production-ai-agent-oversight
  - bss:catalog/contract/security-monitoring
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-076)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-085, Q-126)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (tech3-035, P-14)
  - "ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md (Business Support runtime policies, The Board, 14 December 2026: C1 to C3, record ids only, fix 5)"
---

# Agent action observability: capability contract

Promises every Product Team's SRE that agent observability tooling offered by the Technical Team was approved by the Observability tooling engineer before it was offered; and promises that the Technical Team keeps no agent's trail, observes no agent, sets no retention period and binds no team with what it offers. Written for `bss:journey/agent-and-service-identity-lifecycle`, stage 5 ("Monitoring of agent and service activity"). The grouping of inputs and outputs and the name "agent observability tooling" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The call for the tooling | Approved AI agent requirements, or a Product Team putting an agent into production (trigger of `tech:journey/agent-action-observability-provision`) | Requirements: Standards (Management Team), on the proposal from Technical standards (graph `relates_to`; Technical domain map, Decisions from review). A team's agent: Open, no row carries it (entry, open question 4) | no | always |
| *Proposed.* The agent frameworks the tooling observes | Which agent frameworks a product's agent is built on | Automation & agent tooling (graph `relates_to`). Open: no subdomain row carries it | no | Open |
| The agent action trail component | The one built component that records and reads what a product's agent did, on which this tooling adds practices, dashboards and alerts | Agent action trail tooling, Automation & agent tooling (`tech:journey/agent-action-trail-tooling-release`, stage 3; decision, Delivery Practices & Tooling 7) | no | always; fitted only once it has been demonstrated in a sandbox and released (decision, AI & Agent Engineering 6) |
| *Proposed.* Built agent observability tooling | The tooling built with AI | Reliability & observability practices, same subdomain | no | always |
| *Proposed.* The approval or the decline of the tooling | The Observability tooling engineer's decision on the built tooling | Observability tooling engineer (`tech:role/observability-tooling-engineer`) | no | always, before tooling is offered |
| *Proposed.* The oversight practice for agents in production | How the tooling fits the reliability practices | Reliability practice engineer (`tech:role/reliability-practice-engineer`; graph, contributing role) | no | Open: whether needed before approval (entry, open question 7) |
| The retention period of each class of agent log | AI agent decision logs 13 months; allowed request text 30 days; security-incident logs their own period, never less than 2 years (Business Support runtime policies, The Board, 14 December 2026, C1 to C3) | Records management & retention (Business Support), which sets the security-incident period. No context-map row carries it (open question 8) | no | always, for a disposal |
| That a legal hold covers agent logs, or no longer does | A hold placed through Records management & retention, naming a matter, a log class and a time span or record ids, never a person | Records management & retention (Business Support), recorded by the holding team's Site reliability engineer (`pt:role/site-reliability-engineer`). No context-map row carries it (open question 8) | no | always, for a disposal |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The built tooling, awaiting approval | The build | Observability tooling engineer | no |
| Offered agent observability tooling | Practices, dashboards and alerts with which a Product Team observes its agent's actions in production, on the trail component (decision, Delivery Practices & Tooling 7) | SRE, Product Teams (context-map row "observability practices & tooling", renamed "reliability and observability practices & tooling", out to the team); used in Production AI agent oversight (`pt:capability/production-ai-agent-oversight`) | no |
| *Proposed.* That tooling is offered to no team | That the build was declined or is not approved | Whoever built or asked for it | no |
| A security-relevant finding about recommended observability or monitoring tooling | That a fault in agent observability tooling this capability approved and offered has a security effect, what it is and which version it affects | Security operations & incident response (Business Support Team), once, for vulnerability tracking, on the finding row Reliability & observability practices to Security operations & incident response only, not also on the Automation & agent tooling row (open register 2, Q-085; third open register, tech3-035) | no |
| A record of each disposal of agent logs | The date, the log class, the number of entries deleted, the holding team and the holds that kept entries back; no log content (guarantee 12) | The holding team's SRE, readable by Records management & retention (Business Support). No context-map row carries it (open question 8) | no |
| An export of observed agent activity | The means for a team to export what it observes to Security monitoring (decision, Delivery Practices & Tooling 7) | Security monitoring (Business Support), as Business Support decides (decision, AI & Agent Engineering 6). The holder of the agent forwards the agreed security events through its own observability, in the security-event format Business Support publishes (Technical context map, row "The security-event format ..." into Reliability & observability practices); no Technical row carries agent activity at run time (open register tech-076; Data Management & Security 1; open register 2, Q-085 and Q-126) | *Proposed:* Open |

## Preconditions

1. A call for the tooling exists: AI agent requirements approved in Standards, or a Product Team's agent going into production (journey trigger; scenario 1, Given). Made true by `mgmt:capability/ai-agent-standards-approval` on the proposal of `tech:capability/ai-agent-standards-proposal`; how a team's agent is made known here is open.
2. *Proposed.* Agent observability tooling has been built with AI (scenarios 1 and 2, Given; graph mode reason).
3. *Proposed.* For tooling to be offered: the Observability tooling engineer has approved it (scenario 1; rests on the capability's candidate mode).
4. For a disposal: the log class has a retention period set by Records management & retention, and the holding team has it (scenario "Agent logs are deleted by age, each class by its own period"; Business Support runtime policies, The Board, 14 December 2026, C1 to C3).
5. For a disposal: every entry to be deleted is past its class's period and no recorded legal hold covers it (scenarios "Agent logs are deleted by age, each class by its own period" and "A legal hold pauses the deletion of agent logs").

## Guarantees

1. *Proposed.* Tooling is offered only once the Observability tooling engineer has approved it ("Agent observability tooling is offered only once the Observability tooling engineer has approved it").
2. *Proposed.* Built tooling that is not approved, or is declined, is offered to no team, and tooling already offered is unchanged ("Built tooling that is not approved, or is declined, is offered to no team").
3. Approved tooling is offered to every Product Team's SRE, as a service published once (scenario 1; context-map row "observability practices & tooling"; domain coupling, open host service).
4. Provided, not run: the Technical Team keeps no agent's trail, holds no agent log, observes, halts or restricts no agent and handles no incident; the Product Team's Site reliability engineer operates the tooling and oversees the agent ("The Product Team keeps and observes its agent's trail; the Technical Team runs nothing"; `tech:catalog/policy/tools-development-sandboxes-are-non-production`, point 1; `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, point 1).
5. The Product Team holding an agent's logs carries out the retention schedule and legal holds that Records management & retention sets, with the tooling's retention operations (guarantees 10 to 12); the Technical Team sets no retention period and itself disposes of no agent log ("The team holding an agent's logs carries out the retention schedule and legal holds"; `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`; Technical domain map, Decisions from review).
6. Offered tooling binds no team; only AI agent requirements approved in Standards bind ("Offered tooling binds no team"; Technical domain map, Decisions from review, "Who approves technical standards?" and "Who owns AI governance for product AI agents?").
7. The tooling builds no recorder or reader of the trail: it uses the one component Agent action trail tooling builds, fitted only after that component's sandbox demonstration and release, and adds practices, dashboards and alerts on top (scenario "Observability is built on the one trail component"; decisions, Delivery Practices & Tooling 7 and AI & Agent Engineering 6).
8. The tooling lets a team export what it observes to Security monitoring; whether and how Security monitoring takes agent activity is Business Support's decision, not this capability's (scenario "Observed agent activity can be exported to Security monitoring"; decisions, Delivery Practices & Tooling 7 and AI & Agent Engineering 6). Security operations & incident response watches AI agent activity; the holder of the agent (the Product Team) forwards the agreed security events through its own observability, while the trail is recorded by Agent action trail tooling; this capability forwards nothing itself (decision, Data Management & Security 1). The tooling can export in the security-event format Business Support publishes and forwards nothing at run time; agent activity reaches Security monitoring through each holder's own observability, never over a Technical row (open register tech-076; open register 2, Q-126, confirmed by The Board on 10 December 2026; the finding row of Q-085 carries findings about tooling, not run-time activity).
9. A security-relevant finding about agent observability tooling this capability has approved and offered goes once, from this subdomain, to Security operations & incident response for vulnerability tracking, on the Q-085 finding row only; it carries no personal data and is never run-time agent activity (third open register, tech3-035, taking the shape of tech3-039). What counts as security-relevant is Business Support's policy content P-14 (third open register, bss3-061, draft): a fault that exposes or could expose data or secrets, lets a person or agent act beyond its permissions, bypasses a login, permission or logging control, or matches a published vulnerability (CVE); when in doubt, it is sent (scenario "A security-relevant finding about offered agent observability tooling goes once to Security operations").
10. *Proposed.* The tooling lets the team that runs the runtime delete agent logs by age, each class by its own period as Records management & retention sets it: AI agent decision logs after 13 months, allowed request text after 30 days, security-incident logs after their own period, never less than 2 years. An AI agent may propose a disposal; nothing is deleted until the holding team's Site reliability engineer approves it. The tooling sets no period of its own (scenario "Agent logs are deleted by age, each class by its own period"; Business Support runtime policies, The Board, 14 December 2026, C1 to C3; fix 5: keeping and disposing of logs sits in SRE).
11. A legal hold placed through Records management & retention, once the holding team records it, pauses the deletion of every entry it covers until the team records that it is lifted; the team places and lifts no hold of its own (scenario "A legal hold pauses the deletion of agent logs"; Business Support runtime policies, The Board, 14 December 2026, C1).
12. Each disposal is recorded: *Proposed:* its date, the log class, the number of entries deleted, the holding team and the holds that kept entries back. The record holds no log content and Records management & retention can read it (scenario "Each disposal of agent logs is recorded"; Business Support runtime policies, The Board, 14 December 2026, C1).
13. Agent logs kept with the tooling, and every disposal record, hold record ids only: never names, contacts or request text. Allowed request text is kept only as its own log class, for 30 days (scenario "Each disposal of agent logs is recorded"; Business Support runtime policies, The Board, 14 December 2026, "Personal data in a production agent's action trail" and C2).

Beyond record ids only (guarantee 13), it promises nothing about what the trail holds, about tooling built on proposed requirements, about what personal data the tooling captures or about what the approval checks (entry, open questions 3, 5 and 7).

## Error behaviour

All codes but two are new and are proposed in this run's notes. No scenario covers the `not-found` and `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Tooling is to be built and neither approved AI agent requirements nor a Product Team's agent call for it (precondition 1) | `tech.not-ready.no-agent-observability-call-stated` | Nothing is built on an assumed need | States the approved requirement or the team's agent |
| *Proposed.* Tooling is to be offered, or is asked for as offered, and the Observability tooling engineer has not approved it (precondition 3) | `tech.not-ready.agent-observability-tooling-not-approved` | The tooling is offered to no team (guarantee 2) | Takes the build to the Observability tooling engineer |
| *Proposed.* The Observability tooling engineer declines the built tooling | `tech.declined.agent-observability-tooling-not-accepted` | The tooling is offered to no team; tooling already offered is unchanged (guarantee 2) | Changes the build and proposes it again |
| *Proposed.* Built tooling is asked about, approved or declined and none exists | `tech.not-found.agent-observability-tooling-not-found` | Nothing is changed | Has the tooling built |
| *Proposed.* Offered agent observability tooling is asked for and none has been offered | `tech.not-found.no-agent-observability-tooling-offered` | Nothing is returned as offered; a build is not returned in its place | Waits for, or asks for, tooling; the team's own oversight is unaffected |
| The capability is asked to keep an agent's trail, observe, halt or restrict an agent, operate tooling in a product or handle an incident | `tech.declined.observability-is-provided-not-run` (existing) | None of it is done here (guarantee 4) | The Product Team's SRE does it (Production AI agent oversight) |
| The capability is asked to set a retention period for agent logs, or the Technical Team to dispose of or hold them itself | `tech.declined.agent-log-retention-not-set-here` | No period is set and nothing is disposed of by the Technical Team (guarantee 5) | Records management & retention sets the rules; the Product Team holding the logs carries them out with the tooling |
| A disposal is proposed for a log class that has no period from Records management & retention (precondition 4) | `tech.not-ready.agent-log-period-not-set` | Nothing of that class is deleted (guarantee 10) | Asks Records management & retention for the period |
| A disposal would delete an entry that is not yet past its class's period (precondition 5) | `tech.not-ready.agent-log-retention-period-not-passed` | The entry is kept (guarantee 10) | Waits until the period has passed |
| A disposal would delete an entry a recorded legal hold covers (precondition 5) | `tech.declined.agent-log-under-legal-hold` | The entry is kept until the hold is recorded as lifted (guarantee 11) | Waits for Records management & retention to lift the hold |
| *Proposed.* A proposed disposal is to take effect and the holding team's Site reliability engineer has not approved it | `tech.not-ready.agent-log-disposal-not-approved` | Nothing is deleted (guarantee 10) | Puts the proposed disposal to the Site reliability engineer |
| *Proposed.* A disposal record is asked for and none exists | `tech.not-found.no-agent-log-disposal-recorded` | Nothing is returned | Checks the log class and dates asked for |
| The capability is asked to require a team to use the tooling, or to treat it as binding | `tech.declined.agent-observability-tooling-is-not-a-requirement` | No team is required to use it (guarantee 6) | A requirement comes only from AI agent requirements approved in Standards, proposed through Technical standards |
| *Proposed.* Tooling is to be built or offered against AI agent requirements that are proposed but not approved | `tech.undecided.agent-observability-on-proposed-requirements` | Nothing is offered as meeting requirements that are not approved | Stops and raises the open question (entry, open question 3) |
| *Proposed.* A Product Team's agent going into production is to be taken in here and no row carries it | `tech.undecided.agent-observability-need-from-product-team-no-link` | Nothing is promised to the team on this contract | Stops and raises the open question (entry, open question 4) |
| *Proposed.* It is needed which personal data the tooling may tell a team to capture, or which security and privacy policy applies | `tech.undecided.telemetry-personal-data-handling` (existing) | Nothing is assumed about the data | Stops and raises the open question (entry, open question 5) |

## Rules enforced

- [tech:catalog/policy/tools-development-sandboxes-are-non-production](../policies/tools-development-sandboxes-are-non-production.md) (point 1): guarantee 4 and `tech.declined.observability-is-provided-not-run`.
- [pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md) (points 1 and 2): guarantees 4 and 6.
- [bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md): guarantee 5 and `tech.declined.agent-log-retention-not-set-here`.
- "Only standards approved by the Management Team's Standards subdomain are binding" (Technical domain map, Decisions from review; no Technical Team catalog rule entry): guarantee 6 and `tech.declined.agent-observability-tooling-is-not-a-requirement`.
- [Engineering principles: AI](../policies/engineering-principles-ai.md), EP-AI-06 and EP-AI-14; [Engineering principles: delivery](../policies/engineering-principles-delivery.md), EP-OPS-11 (entry, "Rules it depends on").
- The capability's candidate mode (graph: "a role approves it because accountability for agent actions depends on a complete trail"): precondition 3, guarantees 1 and 2. A candidate, not a rule.

## Related capabilities

Edges to other capabilities of `bss:journey/agent-and-service-identity-lifecycle`. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent action observability | parallel_with | Security monitoring (`bss:capability/security-monitoring`) | Both in stage 5. The tooling can export to Security monitoring (decision, Delivery Practices & Tooling 7), but whether Security monitoring takes it is Business Support's decision and the holder forwards it through its own observability, with no Technical run-time row (guarantee 8), so no `requires` or `triggers` is shown |
| Agent action observability | requires | Agent action trail tooling (`tech:capability/agent-action-trail-tooling`) | The tooling is built on the one trail component that Agent action trail tooling records and reads with, fitted only after its release (guarantee 7; decisions, Delivery Practices & Tooling 7 and AI & Agent Engineering 6). Proposed in place of the `precedes` edge |

Not reported: `requires` on AI agent standards approval (precondition 1), which is not in this journey's stages; any edge with Production AI agent oversight (stage 3), whose contract names no input from this capability; any edge with Identity lifecycle management, Access provisioning, the Privileged access register or Access revocation, since no source shows this capability giving them anything or taking anything from them.

## Links

- Capability entry: [`../capabilities/agent-action-observability.md`](../capabilities/agent-action-observability.md)
- Specification: [`../specifications/agent-action-observability.feature`](../specifications/agent-action-observability.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Technical domain map, scope decisions "DevOps, CI/CD & reliability", "Security, identity & compliance" and "Production operations"; Decisions from review, "Who approves technical standards?", "Who owns AI governance for product AI agents?" and "How far do legal holds and the retention schedule reach?"
- Cross-domain contracts it relies on: [`reliability-observability-practices-to-sre-observability-practices-tooling.md`](reliability-observability-practices-to-sre-observability-practices-tooling.md) (existing draft; its tooling half is open, its open question 1). On the Product Team side: [`production-ai-agent-oversight`](../../../product-team/knowledge-catalog/contracts/production-ai-agent-oversight.md). With Security operations & incident response, this subdomain has the inward row for the security-event format (open register tech-076) and the finding row decided by open register 2, Q-085 (findings about recommended observability or monitoring tooling, not run-time activity); neither carries agent activity, and no cross-domain contract is written for them here. No row links this subdomain with Records management & retention, so no cross-domain contract is written for it.

## Open questions

1. *Closed* (Delivery Practices & Tooling 7): the trail component is Agent action trail tooling's; this capability adds practices, dashboards and alerts.
2. This capability in stage 5, and whether Security monitoring takes the export (entry, open question 2). Business Support's to decide (AI & Agent Engineering 6); needs agreement from `bss-data-management-security`. *Closed* for the route (open register 2, Q-126, 10 December 2026): agent activity reaches Security monitoring through each holder's own observability, not over a Technical row (guarantee 8); `tech.undecided.agent-activity-route-to-security-monitoring` is no longer raised here.
3. Tooling built on proposed, not approved, AI agent requirements (entry, open question 3).
4. A Product Team's need, with no row (entry, open question 4).
5. Personal data in the trail and which policy applies (entry, open question 5). No law is stated: what US law (federal and the states involved, not listed) and Canadian law say about keeping AI agents' action logs has no source in the RAG.
6. *Closed* (Delivery Practices & Tooling 7; AI & Agent Engineering 6): agent observability is separate from Monitoring tooling provision, which fits the released trail component (entry, open question 6).
7. What the approval checks, and the Reliability practice engineer's part (entry, open question 7).
8. *Partly closed* (Business Support runtime policies, The Board, 14 December 2026): the tooling supports deletion by age, a pause for a legal hold and a record of each disposal (guarantees 10 to 13). Still open: no context-map row carries the retention periods, the holds or the disposal record between Records management & retention and the holding team's SRE or this subdomain (parked in the runtime policies' "Still open"; needs agreement from `bss-data-management-security`).
