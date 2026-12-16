---
id: tech:catalog/contract/agent-confirmation-and-halt-controls
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/agent-confirmation-and-halt-controls
graph_nodes: [tech:capability/agent-confirmation-and-halt-controls]
sources:
  - tech:catalog/capability/agent-confirmation-and-halt-controls
  - tech:catalog/specification/agent-confirmation-and-halt-controls
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/contract/production-ai-agent-oversight
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 3)
---

# Agent confirmation and halt controls: capability contract

Promises a Product Team that the controls it is offered let it set its agent's autonomy level, require human confirmation before an action and halt its agent, were designed and tested only in the Technical Team's tools-development sandboxes, carry no autonomy rule of their own, and were verified by the Agent tooling engineer before any team could rely on them; and promises every team that the Technical Team operates no control on any agent, changes no identity or access and binds no team. Written for `bss:journey/agent-and-service-identity-lifecycle`, stage 3. The grouping of inputs and outputs, and the names "call for controls", "built controls" and "verified controls", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The call for controls | That AI agent requirements or a Product Team's need call for controls on an agent's autonomy; in this journey, a team deploying an agent that needs to act on Durion systems or data | Open: no context-map row carries a Product Team's need into Automation & agent tooling (entry, open question 1) | no | always |
| *Proposed.* The autonomy requirements | What autonomy levels and checks the controls must make possible | Agent requirements drafting (same subdomain; `tech:journey/agent-control-tooling-release`, stage 1). Open: none is approved (entry, open question 4) | no | always |
| The mapping onto the tool catalog | How the controls attach to the tools a generated catalog exposes; a tool's confirmation needs are declared in `permissions.yaml` (Business Support decisions-steward-survey, Data Management & Security 3) | MCP generator maintainer (`tech:role/mcp-generator-maintainer`; graph, contributing role) | no | to link to the tool catalog |
| A ready sandbox | That a tools-development sandbox is set up for building and testing | Tools-development sandboxes (Sandbox provisioning), on the row "a ready sandbox" (Technical context map, section 1) | no | to build and test |
| Test data | Data used to test the controls | Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts; no customer or personal data (P-78, third open register, 10 December 2026; K-21; AI & Agent Engineering 12) | no | to test |
| The verification or the decline | The Agent tooling engineer's decision on the built controls | Agent tooling engineer (`tech:role/agent-tooling-engineer`) | no | always, before any team relies on the controls |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| Built controls, awaiting verification | The controls as designed with AI help and tested in a sandbox; available to no team | Agent tooling engineer | no |
| The verified controls | Reusable controls a Product Team applies to the tools its agent may call, to set the autonomy level, require confirmation and halt the agent | SRE (Product Team), on the row "Verified agent confirmation and halt controls" (Technical context map, section 4). Open: to the Management or Business Support Team for corporate agents, no context-map row (entry, open question 1) | no |
| That no controls stand | That the build was declined or is not verified | Whoever asked | no |

## Preconditions

1. Controls have been called for: by AI agent requirements or by a Product Team's need (`tech:journey/agent-control-tooling-release`, trigger; `bss:journey/agent-and-service-identity-lifecycle`, stage 3).
2. *Proposed.* To build: the autonomy requirements the controls must make possible are stated (`tech:journey/agent-control-tooling-release`, stage 1; specification, "The controls fix no autonomy rule of their own"). Whether proposed, not approved, requirements serve is open (entry, open question 4).
3. To build: a tools-development sandbox is ready (sandbox policy, statement 1; specification, first scenario, Given).
4. To verify or decline: built controls exist (first and second scenarios, Given).

## Guarantees

1. No team can rely on the controls until the Agent tooling engineer has verified them; declined controls do not stand, and controls verified earlier are unchanged (first and second scenarios; graph mode reason).
2. The controls are designed and tested only in the Technical Team's tools-development sandboxes; the Technical Team operates no control on any team's agent and runs nothing on a product (sandbox policy, statement 1; Technical domain map, scope decision "Production operations"; third scenario).
3. Verified controls let a Product Team set its agent's autonomy level, require human confirmation before an action and halt its agent; applying and operating them is the team's (graph description and relations; third scenario; Product Team policy, statement 1).
4. The controls fix no autonomy level, confirmation requirement or automatic halt on a team's behalf; those come through the standards path or the team's own choice (fourth scenario; Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?").
5. The controls grant or revoke no identity or access; a halt leaves the agent's identity and access to Identity & access management (fifth scenario; `bss:journey/agent-and-service-identity-lifecycle`, stages 1, 2 and 6).
6. Verified controls oblige no Product Team to adopt them; they become a recommendation only once entered in the register (one-register policy; Technical domain map, "Demonstrate, don't police").
7. In a security incident the controls let the owning team halt its agent first, without waiting for anyone; Identity & access management suspends the agent's identity once triage confirms an incident, and the owning team restores the agent once the Security incident responder role agrees. The controls let the team restore; they do not restore on their own, and halting does not suspend the identity ("In an incident the owning team halts first and restores only once the Security incident responder agrees"; Data Management & Security 3).
8. The controls read a tool's confirmation needs from its `permissions.yaml` entry and add none of their own ("Confirmation needs are read from permissions.yaml"; Data Management & Security 3).
9. The same controls serve agents the Management and Business Support Teams run in corporate systems ("Corporate agents get the same controls"; Data Management & Security 3).

## Error behaviour

`tech.not-ready.tooling-sandbox-not-ready` exists; `tech.declined.data-not-allowed-in-sandbox` replaces `tech.undecided.sandbox-data-rules-not-stated` here (P-78, third open register; proposed). `tech.undecided.agent-tooling-for-corporate-systems` is no longer raised here: corporate agents get the same controls (Data Management & Security 3). The other codes are new with this contract and are proposed in the notes. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Controls are to be built and nothing calls for them | `tech.not-ready.no-control-call-stated` | Nothing is built | States the requirement or the team's need |
| *Proposed.* Controls are to be built and no AI agent requirement states the autonomy levels and checks they must make possible | `tech.undecided.autonomy-levels-not-defined` | No autonomy level is fixed on an assumption (guarantee 4) | Stops and raises the open question with Agent requirements drafting (entry, open question 4) |
| *Proposed.* Controls are to halt an agent with no person's approval and the rules for an automatic halt are not written | `tech.undecided.automatic-halt-rules-not-written` | No automatic halt is built in (guarantee 4) | Stops and raises the open question (entry, open question 3) |
| Controls are to be built or tested and no tools-development sandbox is ready | `tech.not-ready.tooling-sandbox-not-ready` | Nothing is built or tested anywhere else (guarantee 2) | Asks the Sandbox steward for a sandbox and tries again |
| Data other than synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts is to be used to test the controls (P-78) | `tech.declined.data-not-allowed-in-sandbox` (proposed, third open register) | The data does not go into the sandbox and nothing is tested with it | Uses synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person or Durion's own non-personal artifacts |
| Controls are asked for, or are to be relied on, and the Agent tooling engineer has not verified them | `tech.not-ready.agent-controls-not-verified` | They are available to no team (guarantee 1) | Puts the built controls to the Agent tooling engineer |
| The Agent tooling engineer declines the built controls | `tech.declined.agent-controls-not-accepted` | The build does not stand; controls verified earlier are unchanged (guarantee 1) | Changes the build and proposes it again |
| *Proposed.* Built or verified controls are asked about, verified or declined and none exist | `tech.not-found.agent-controls-not-found` | Nothing is changed or returned; built controls are not returned as verified | Checks what is meant, or has controls built |
| The capability is asked to set a team's autonomy level, confirm an action, halt, restrict or restore an agent, grant, suspend or revoke an identity or access, or require a team to adopt the controls | `tech.declined.outside-agent-confirmation-and-halt-controls` | None of it is done here (guarantees 2, 3, 5, 6 and 7) | The owning team operates its controls and restores its agent once the Security incident responder agrees; Identity & access management suspends and revokes identity and access |
| *Proposed.* Verified controls are to go to a Product Team, or a team's need is to come in, and no context-map row carries it | `tech.undecided.agent-controls-route-to-teams` | Nothing crosses on an assumed link; the verified controls stay recorded here | Stops and raises the open question (entry, open question 1) |

## Rules enforced

- [`tech:catalog/policy/tools-development-sandboxes-are-non-production`](../policies/tools-development-sandboxes-are-non-production.md), statement 1: precondition 3 and guarantee 2.
- [`tech:catalog/policy/one-register-of-recommendations-and-adoptions`](../policies/one-register-of-recommendations-and-adoptions.md) and Technical domain map, "Demonstrate, don't police": guarantee 6.
- [`pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md), statements 1 and 2, and Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?": guarantees 3 and 4.
- Guarantees 1 and 5 rest on the accepted specification, first, second and fifth scenarios.

## Related capabilities

Edges to other capabilities of `bss:journey/agent-and-service-identity-lifecycle` only. Report only; proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Agent action trail tooling (`tech:capability/agent-action-trail-tooling`) | parallel_with | Agent confirmation and halt controls | Both in stage 3, both built in Automation & agent tooling for a team's agent; no source shows either using the other's output. Written in the graph's direction (the edge runs from Agent action trail tooling; journey-map stage 3), as that capability's contract lists it |
| Agent confirmation and halt controls | parallel_with | Production AI agent oversight (`pt:capability/production-ai-agent-oversight`) | Both in stage 3; the graph relates the controls to SRE's "operation of the controls", and the row "Verified agent confirmation and halt controls" (Technical context map, section 4) now carries them to the team. Open: whether the edge becomes `precedes` or `requires` is for the graph |

Not reported: an edge with Permissions catalog maintenance and Permissions file tooling (stage 2); confirmation needs are now declared in `permissions.yaml` (Data Management & Security 3), so an edge there is for the graph to consider; with Agent tool exposure (stage 1), which no source in this journey shows handing anything to the controls; and with Access revocation (stage 6): the halt comes first and Identity & access management suspends the identity once triage confirms an incident (Data Management & Security 3), but no source names the capability that suspends, so no edge is reported.

## Links

- Capability entry: [`../capabilities/agent-confirmation-and-halt-controls.md`](../capabilities/agent-confirmation-and-halt-controls.md)
- Specification: [`../specifications/agent-confirmation-and-halt-controls.feature`](../specifications/agent-confirmation-and-halt-controls.feature)
- Rules: [`../policies/tools-development-sandboxes-are-non-production.md`](../policies/tools-development-sandboxes-are-non-production.md); [`../policies/one-register-of-recommendations-and-adoptions.md`](../policies/one-register-of-recommendations-and-adoptions.md); [`team-owns-and-oversees-its-own-ai-agent`](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md)
- Decisions: Technical domain map, purpose ("Practices and tooling, not execution"; "Demonstrate, don't police"); Decisions from review, "Who owns AI governance for product AI agents?"
- Cross-domain contracts it relies on: none is written yet for the row to SRE (Technical context map, section 4).

## Open questions

1. How the controls reach the Management or Business Support Team for their corporate agents, and how a team's request reaches this subdomain (entry, open question 1); the first input is open.
2. Decided: in `permissions.yaml` (Data Management & Security 3; guarantee 8). Which tool actions need confirmation stays the Product Team's (entry, open question 2).
3. Which wrong actions halt an agent automatically (entry, open question 3).
4. Which autonomy levels exist while no AI agent requirement is approved (entry, open question 4); the second input is open.
5. Decided: corporate agents get the same controls (Data Management & Security 3; guarantee 9).
6. Decided: the owning team's halt control stops the agent first; Identity & access management suspends its identity once triage confirms an incident; the owning team restores it once the Security incident responder agrees (Data Management & Security 3; guarantee 7).
7. Decided: test data is synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts only (P-78; K-21).
