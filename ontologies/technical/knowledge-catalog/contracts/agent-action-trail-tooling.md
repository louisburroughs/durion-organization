---
id: tech:catalog/contract/agent-action-trail-tooling
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-action-trail-tooling
graph_nodes: [tech:capability/agent-action-trail-tooling]
sources:
  - tech:catalog/capability/agent-action-trail-tooling
  - tech:catalog/specification/agent-action-trail-tooling
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/contract/production-ai-agent-oversight
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 6)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 8)
  - ontologies/technical/domain-models/decisions-steward-survey.md (AI & Agent Engineering 12)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 7)
---

# Agent action trail tooling: capability contract

Promises a Product Team that the trail tooling it is offered records what its agent did, with which tool and on which ontology rule, was built and tested only in the Technical Team's tools-development sandboxes, sets no retention period and disposes of nothing itself, and was approved as complete by the Agent tooling engineer before any team could rely on it; and promises every team that the Technical Team keeps no product's trail, decides nothing about any agent and binds no team. Written for `bss:journey/agent-and-service-identity-lifecycle`, stage 3. The grouping of inputs and outputs, and the names "call for a trail", "built trail tooling" and "approved trail tooling", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The call for a trail | That AI agent requirements or a Product Team's need call for a trail of an agent's actions; in this journey, a team deploying an agent that needs to act on Durion systems or data | Open: no context-map row carries a Product Team's need into Automation & agent tooling (entry, open question 1) | no | always |
| *Proposed.* The retention and legal-hold rules for agent logs | What the trail must allow for: that the schedule and legal holds reach AI agent logs, and any period set | Records management & retention (Business Support Team; graph relation). Open: no context-map row, no period published (entry, open question 2) | no | always |
| A ready sandbox | That a tools-development sandbox is set up for building, testing and demonstrating | Tools-development sandboxes (Sandbox provisioning), on the row "a ready sandbox" (Technical context map, section 1) | no | to build, test and demonstrate |
| Test data | Data used to test the tooling | Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data (P-78, third open register, 10 December 2026; AI & Agent Engineering 12) | no | to test |
| The approval or the decline | The Agent tooling engineer's decision on the built tooling's completeness | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | always, before any team relies on the tooling |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Built trail tooling, awaiting approval | The tooling as built with AI and tested in a sandbox; available to no team | Agent tooling engineer | no |
| *Proposed.* The approved trail tooling | Tooling, with its reader, that a Product Team puts in its product so that each action of its agent is recorded with the tool used and the ontology rule acted on | Automation & agent tooling. Open: to the Product Team (SRE), no context-map row (entry, open question 1) | no |
| The released trail tooling and its reader, for fitting | The trail and its reader, demonstrated in a sandbox and released, to be fitted into the monitoring tooling | Reliability & observability practices (decisions-steward-survey, AI & Agent Engineering 6), on the row "released trail tooling and its reader" (Technical context map, section 1) | no |
| The register entry of a released version | The version released, for the one register with the teams that adopt it | Reusable frameworks & components (decisions-steward-survey, AI & Agent Engineering 1), on the row "released versions for the one register" (Technical context map, section 1) | no |
| That no tooling stands | That the build was declined, is not approved, or its approval was withdrawn after a failed validation or packaging | Whoever asked | no |

## Preconditions

1. A trail has been called for: by AI agent requirements or by a Product Team's need (`tech:journey/agent-action-trail-tooling-release`, trigger; `bss:journey/agent-and-service-identity-lifecycle`, stage 3).
2. To build: the retention and legal-hold rules that reach AI agent logs are known to the build, so that the tooling allows for them (graph relation; specification, "The tooling leaves retention and legal holds to the rules and their holder"). How they reach this subdomain is open (entry, open question 2).
3. To build: a tools-development sandbox is ready (sandbox policy, statement 1; specification, first scenario, Given).
4. To approve or decline: built tooling exists (first and second scenarios, Given).

## Guarantees

1. No team can rely on trail tooling until the Agent tooling engineer has approved it as complete; declined tooling does not stand, and tooling approved earlier is unchanged (first and second scenarios; graph mode reason).
2. The tooling is built and tested only in the Technical Team's tools-development sandboxes; the Technical Team runs it on no product and keeps no product's trail (sandbox policy, statement 1; Technical domain map, scope decision "Production operations"; third scenario).
3. Approved tooling records each action of the agent with the tool it used and the ontology rule it acted on (graph description; third scenario).
4. The tooling sets no retention period of its own and disposes of no trail entry; keeping and disposal under the schedule and legal holds are the holder's, the Product Team's (fourth scenario; Business Support policy, points 1 and 2).
5. The tooling grants or revokes no identity or access, halts no agent and judges no action; the Product Team reviews the trail and oversees its own agent (fifth scenario; Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?").
6. Approved tooling obliges no Product Team to adopt it; it becomes a recommendation only once entered in the register (one-register policy; Technical domain map, "Demonstrate, don't police").
7. The trail and its reader are built here as one component, which Agent action observability builds on (decisions-steward-survey, Delivery Practices & Tooling 7); they are offered to Reliability & observability practices for fitting into the monitoring tooling only after sandbox demonstration and release, and the fitting is not done here ("The trail and its reader reach the monitoring tooling only after sandbox demonstration and release"; decisions-steward-survey, AI & Agent Engineering 6).
8. The tooling decides nothing about what agent activity reaches Business Support's Security monitoring; that is as Business Support decides ("Agent activity reaches Security monitoring only as Business Support decides"; decisions-steward-survey, AI & Agent Engineering 6).
9. This capability approves the build and the release; a failed validation or packaging withdraws the approval, and every released version is entered in the one register ("A failed validation or packaging withdraws the approval"; "A released version is entered in the one register"; decisions-steward-survey, AI & Agent Engineering 8 and 1).

## Error behaviour

`tech.not-ready.tooling-sandbox-not-ready` exists; `tech.declined.data-not-allowed-in-sandbox` replaces `tech.undecided.sandbox-data-rules-not-stated` here (P-78, third open register; proposed). The other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Tooling is to be built and nothing calls for a trail | `tech.not-ready.no-trail-call-stated` | Nothing is built | States the requirement or the team's need |
| *Proposed.* Tooling is to be built and the retention and legal-hold rules for agent logs have not reached this subdomain | `tech.undecided.agent-log-retention-rules-not-received` | Nothing is built on an assumed period or an assumed route (guarantee 4) | Stops and raises the open question with Records management & retention (entry, open question 2) |
| Tooling is asked for fitting into the monitoring tooling before it has been demonstrated in a sandbox and released | `tech.not-ready.trail-tooling-not-demonstrated-and-released` | Nothing is offered for fitting (guarantee 7) | Demonstrates and releases the tooling first |
| A validation or packaging of approved tooling fails | `tech.withdrawn.agent-tooling-approval-withdrawn` | The approval is withdrawn and the tooling is not available as released (guarantee 9) | Corrects the tooling and puts it for approval again |
| *Proposed.* Tooling is to be approved and it is needed what a complete trail must contain beyond the action, the tool and the ontology rule | `tech.undecided.trail-completeness-not-defined` | The tooling is not declared complete on an assumption (guarantee 1) | Stops and raises the open question (entry, open question 5) |
| Tooling is to be built or tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` | Nothing is built or tested anywhere else (guarantee 2) | Asks the Sandbox steward for a sandbox and tries again |
| Data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts is to be used to test the tooling (P-78) | `tech.declined.data-not-allowed-in-sandbox` (proposed, third open register) | The data does not go into the sandbox and nothing is tested with it | Uses synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts |
| Tooling is asked for, or is to be relied on, and the Agent tooling engineer has not approved it | `tech.not-ready.agent-action-trail-tooling-not-approved` | It is available to no team (guarantee 1) | Puts the built tooling to the Agent tooling engineer |
| The Agent tooling engineer declines the built tooling | `tech.declined.agent-action-trail-tooling-not-accepted` | The build does not stand; tooling approved earlier is unchanged (guarantee 1) | Changes the build and proposes it again |
| *Proposed.* Built or approved tooling is asked about, approved or declined and none exists | `tech.not-found.agent-action-trail-tooling-not-found` | Nothing is changed or returned; built tooling is not returned as approved | Checks what is meant, or has tooling built |
| The capability is asked to keep or dispose of a product's trail, set a retention period, grant or revoke an identity or access, halt an agent, judge an action, require a team to adopt the tooling, fit the trail into the monitoring tooling, or decide what agent activity reaches Security monitoring | `tech.declined.outside-agent-action-trail-tooling` | None of it is done here (guarantees 2, 4, 5, 6, 7 and 8) | The Product Team keeps and reviews its trail; Records management & retention sets periods; Identity & access management handles identity and access; Reliability & observability practices fits the trail; Business Support decides what reaches Security monitoring |
| *Proposed.* Approved tooling is to go to a Product Team, or a team's need is to come in, and no context-map row carries it | `tech.undecided.agent-action-trail-tooling-route-to-teams` | Nothing crosses on an assumed link; the approved tooling stays recorded here | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The tooling is asked for an agent or service in corporate systems, not a product's agent | `tech.undecided.agent-tooling-for-corporate-systems` | Nothing is offered for it on an assumption | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), statement 1: precondition 3 and guarantee 2.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md) and Technical domain map, "Demonstrate, don't police": guarantee 6.
- [`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md), points 1 and 2: precondition 2 and guarantee 4.
- [`pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md), statement 1, and Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?": guarantee 5.
- Guarantees 1 and 3 rest on the accepted specification, first, second and third scenarios.

## Related capabilities

Edges to other capabilities of `bss:journey/agent-and-service-identity-lifecycle` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent action trail tooling | parallel_with | Agent confirmation and halt controls (`tech:capability/agent-confirmation-and-halt-controls`) | Both in stage 3, both built in Automation & agent tooling for a team's agent; no source shows either using the other's output |
| Agent action trail tooling | parallel_with | Production AI agent oversight (`pt:capability/production-ai-agent-oversight`) | Both in stage 3; the graph relates the tooling to SRE's "keeping and review of the trail", but no context-map row carries the tooling to the team, so not `requires` (entry, open question 1) |
| Agent action observability (`tech:capability/agent-action-observability`) | requires | Agent action trail tooling | Observability fits into the monitoring tooling only the trail and reader this capability built, demonstrated and released (guarantee 7; decisions-steward-survey, AI & Agent Engineering 6). Was `precedes` in the other direction. Agreed from the other side (decisions-steward-survey, Delivery Practices & Tooling 7) |

Not reported: edges with Identity lifecycle management, Access provisioning, Permissions catalog maintenance, Permissions file tooling and Agent tool exposure (stages 1 and 2), which come first but hand nothing to the tooling; with Privileged access register (stage 4) and Security monitoring (stage 5), which no source shows using the trail; and with Access revocation (stage 6), whose link to the retention of the agent's logs is the journey's gap on stage 6.

## Links

- Capability entry: [`../capabilities/agent-action-trail-tooling.md`](../capabilities/agent-action-trail-tooling.md)
- Specification: [`../specifications/agent-action-trail-tooling.feature`](../specifications/agent-action-trail-tooling.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`retention-schedule-and-legal-holds-reach-everything`](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md); [`team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Decisions from review, "Who owns AI governance for product AI agents?"
- Cross-domain contracts it relies on: none exists. No row carries the tooling to a Product Team or the retention rules into this subdomain.

## Open questions

1. How the tooling reaches a Product Team, and a team's need reaches this subdomain (entry, open question 1); the first input and the second output are open.
2. How the retention and legal-hold rules for agent logs reach this subdomain, and what period applies (entry, open question 2); the second input is open.
3. Decided: the trail and its reader are built here and fitted by Reliability & observability practices after sandbox demonstration and release; agent activity reaches Security monitoring as Business Support decides (decisions-steward-survey, AI & Agent Engineering 6). Open: the context-map row to Business Support's Security monitoring (entry, open question 3).
4. Whether the tooling serves agents and services in corporate systems (entry, open question 4).
5. What a complete trail contains beyond action, tool and rule (entry, open question 5).
6. Decided (P-78, third open register, tech3-061): test data is synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts only; no customer or personal data.
