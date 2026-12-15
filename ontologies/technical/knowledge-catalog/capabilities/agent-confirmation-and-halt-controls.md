---
id: tech:catalog/capability/agent-confirmation-and-halt-controls
status: accepted
steward: tech:role/agent-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/agent-confirmation-and-halt-controls]
sources:
  - ontologies/technical/domain-models/domain-map.md (AI & Agent Engineering, Automation & agent tooling; purpose rules "Practices and tooling, not execution" and "Demonstrate, don't police"; scope decision "Production operations"; Decisions from review, "Who owns AI governance for product AI agents?")
  - ontologies/technical/domain-models/context-map.md (section 4, Product Teams; Business Support Team)
  - ontologies/business-support/domain-models/journey-map.md (Giving an AI agent or service an identity and access)
  - ontologies/technical/domain-models/journey-map.md (Providing agent confirmation and halt controls; Drafting the requirements for product AI agents)
  - ontologies/technical/knowledge-graph/graph.yaml (capability, mode, roles and relations; basis "proposal")
  - tech:catalog/policy/tools-development-sandboxes-are-non-production
  - tech:catalog/policy/one-register-of-recommendations-and-adoptions
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/capability/production-ai-agent-oversight
  - pt:catalog/capability/agent-tool-exposure
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 3)
---

# Agent confirmation and halt controls

Provides reusable mechanisms that let a Product Team set its agent's autonomy level, require human confirmation before an action and halt the agent (graph description). It builds the controls and has them verified; the Product Team applies them to the tools its agent may call and operates them itself.

## Where it sits

Subdomain **Automation & agent tooling**, in the Technical Team's **AI & Agent Engineering** domain ("Agent frameworks, automation tools and their integration with models"). The subdomain says where the responsibility sits; it does not act.

The graph relates it to two Product Team subdomains:

- **SRE**: "operation of the controls on its own product's agent".
- **Contracts & MCP tool catalog**: "application of the controls to the tools its agent may call".

The verified controls go out to Product Teams on the row "Automation & agent tooling | Verified agent confirmation and halt controls ... | Out to the team" (Technical context map, section 4), received in SRE on "Agent confirmation and halt controls from Automation & agent tooling, applied and operated by the team | Into the Product Team" (Product Team context map).

## Roles

- **Accountable:** Agent tooling engineer (`tech:role/agent-tooling-engineer`).
- **Contributing:** MCP generator maintainer (`tech:role/mcp-generator-maintainer`): "Mapping of the controls onto the generated tool catalog".
- **Named in the journey beside it:** Site reliability engineer (`pt:role/site-reliability-engineer`, Product Team) in stage 3 of `bss:journey/agent-and-service-identity-lifecycle`.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**, with deterministic as the secondary mode; provider **in-house**. Reason given there: "These are the safeguards over agents, so a person designs and verifies them with AI help; the controls run as code." This entry takes the accountable role, the Agent tooling engineer, as the person who verifies them.

## Starts when

In `bss:journey/agent-and-service-identity-lifecycle` ("Giving an AI agent or service an identity and access"), at stage 3, "Controls on agent actions", after a team has asked for an identity for an agent or service (stage 1) and its access has been scoped against the permissions catalog (stage 2). The capability's own journey starts when "AI agent requirements or a Product Team's need call for controls on an agent's autonomy" (`tech:journey/agent-control-tooling-release`, trigger).

## Ends when

The Agent tooling engineer has verified the controls, and they are available for a Product Team to apply to the tools its agent may call and operate itself; or has declined them, and they do not stand. In the identity journey, privileged access is then recorded (stage 4), the agent's activity is monitored (stage 5) and, when the agent is withdrawn, its identity is retired (stage 6). The outcome of the controls' own journey, "A Product Team has applied confirmation and halt controls to the tools its agent may call and operates them itself", is the Product Team's.

## Exceptions

Settled by a recorded decision, a domain or context map, the graph (candidate) or a catalog rule:

- **Controls that are not verified are not relied on.** A person designs and verifies them with AI help (graph mode reason); no team relies on them before that.
- **The Product Team applies and operates them.** "Each Product Team owns and oversees its own agent" (Technical domain map, Decisions from review; [Product Team policy](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md)). Setting the autonomy level, confirming an action, halting the agent and restricting or restoring it are the team's ([Production AI agent oversight](../../../product-team/knowledge-catalog/capabilities/production-ai-agent-oversight.md); [Agent tool exposure](../../../product-team/knowledge-catalog/capabilities/agent-tool-exposure.md)).
- **Built and tested only in the Technical Team's tools-development sandboxes; operated by the Technical Team on no product** ([policy](../policies/tools-development-sandboxes-are-non-production.md); Technical domain map, scope decision "Production operations").
- **The controls carry no rule of their own.** What autonomy an agent may have and which checks apply follow the standards path: the Technical Team proposes the requirements and the Management Team's Standards subdomain approves them (Technical domain map, Decisions from review). The controls fix no autonomy level, no confirmation requirement and no automatic halt on a team's behalf.
- **Halting an agent is not retiring its identity.** The agent's identity and access are created, scoped and revoked in Business Support's Identity & access management (journey stages 1, 2 and 6). The controls grant, suspend or revoke no identity or access.
- **In an incident the team halts first.** The owning team's halt control stops the agent first; its identity is suspended in Identity & access management once triage confirms an incident; the owning team restores the agent once the Security incident responder role agrees (Business Support decisions-steward-survey, Data Management & Security 3).
- **Confirmation needs are declared in `permissions.yaml`**, and the controls read them from there (Data Management & Security 3).
- **Corporate agents get the same controls** (Data Management & Security 3).
- **They bind no team.** Only standards approved by the Standards subdomain are binding (Technical domain map, purpose); controls the Technical Team offers are a candidate recommendation, recorded in the one register ([policy](../policies/one-register-of-recommendations-and-adoptions.md)).

Not settled; each is an open question:

- How the controls reach another team for its corporate agents, and how a team's request comes in (Open questions 1).
- Which wrong actions halt an agent automatically (Open questions 3).
- What autonomy levels exist while no AI agent requirement is approved (Open questions 4).

## Rules it depends on

- [Tools-development sandboxes are non-production and are for the Technical Team's tools development](../policies/tools-development-sandboxes-are-non-production.md) (Technical Team, draft).
- [The Technical Team keeps one register of what it has recommended and who adopted it](../policies/one-register-of-recommendations-and-adoptions.md) (Technical Team, draft).
- [The team owns and oversees its own AI agent](../../../product-team/knowledge-catalog/policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft).
- Technical domain map, Decisions from review, "Who owns AI governance for product AI agents?": recorded decision; no Technical catalog entry.
- No law is stated here. Whether human oversight of, or a means to halt, an AI agent is required by law in the US (federal or a state) or Canada has no source in the RAG (see the notes' evidence needed).

## Used by

- `bss:journey/agent-and-service-identity-lifecycle`, "Giving an AI agent or service an identity and access", stage 3, "Controls on agent actions". The specification and contract are written for this journey.
- Also, in the graphs, not taken through phase 5 here: `tech:journey/agent-control-tooling-release` (stages 2 and 3), `tech:journey/ai-agent-requirements-proposal` (stage 4), `pt:journey/ai-agent-misbehaviour` (stage 2) and `pt:journey/agent-tool-exposure-request` (stage 4) and `bss:journey/security-incident-response` (stage 3).

## Specification

[`../specifications/agent-confirmation-and-halt-controls.feature`](../specifications/agent-confirmation-and-halt-controls.feature)

## Contract

[`../contracts/agent-confirmation-and-halt-controls.md`](../contracts/agent-confirmation-and-halt-controls.md) (draft). No cross-domain contract is written yet for the row to SRE.

## Personal data

None is needed to build the controls. A confirmation recorded in a product may name the person who confirmed; that stays in the team's product, never here. Only synthetic or made-up data, the Technical Team's own test accounts, public data that relates to no person and Durion's own non-personal artifacts are used to test the controls in a sandbox; no customer or personal data (K-21; AI & Agent Engineering 12).

## Open questions

1. **Route for corporate agents and a team's request.** The controls reach Product Teams on the rows to SRE (above). Still open: no context-map row carries them to the Management or Business Support Team for their corporate agents, and none carries a team's request into Automation & agent tooling. Needs agreement from `pt-product-development` and `pt-product-ontology`.
2. **Declaring a tool's confirmation requirement.** Decided: confirmation needs are declared in `permissions.yaml` (Data Management & Security 3), which closes the gap at `tech:journey/agent-control-tooling-release`, stage 3. Which tool actions need confirmation is still open on the Product Team's side ([Agent tool exposure](../../../product-team/knowledge-catalog/capabilities/agent-tool-exposure.md), open question 3). Touches MCP tool generation (this domain) and Permissions file tooling (`tech-delivery-practices-tooling`).
3. **Automatic halts.** Which wrong actions halt an agent with no person's approval is not written; the Product Team's oversight asks this domain for a proposal ([Production AI agent oversight](../../../product-team/knowledge-catalog/capabilities/production-ai-agent-oversight.md), open question 2). It is a standards-path matter (`tech-architecture-standards`, `mgmt-shared-operations`).
4. **Autonomy levels.** No AI agent requirement is approved, so no set of autonomy levels is defined; whether controls may be offered against proposed requirements is not recorded.
5. **Agents in corporate systems.** Decided: corporate agents get the same controls (Data Management & Security 3). The graph description still says "a Product Team"; how the controls reach the Management or Business Support Team has no context-map row (Open questions 1).
6. **Role question, parked:** who holds the Agent tooling engineer role is a role question for the Management domain map's open questions.
