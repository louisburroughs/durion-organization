---
id: pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/production-ai-agent-oversight, pt:subdomain/sre]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/technical/domain-models/domain-map.md
  - tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
---

# The team owns and oversees its own AI agent, within approved AI standards, and reports its agents' risk

The product's AI agent in production is the Product Team's own: the team oversees it and answers for its risk. The standards it is overseen within come from outside the team.

## Statement

1. **The team owns and oversees its own agent.** The Product Team owns and oversees its product's AI agent in production.
2. **Within approved AI standards.** It does so within the AI standards that the Technical Team proposes and the Management Team's Standards subdomain approves: the requirements for agent behaviour, autonomy and checks.
3. **The team reports its own agents' risk.** Each Product Team reports its own agents' risk to Enterprise risk (Management Team), as it does other product risk.

## Where it comes from

- Product Team domain map, Decisions from review: "Who owns the product's AI agent in production? **The Product Team** owns and oversees its own agent, within AI standards that the Technical Team proposes and the Management Team approves. It also meets the approved backup and recovery requirements." (`ontologies/product-team/domain-models/domain-map.md`).
- Management domain map, Decisions from review: "Who owns AI governance: how product AI agents behave, how much autonomy they have and how they are checked? It follows the standards path: the **Technical Team proposes, Standards approves**. Each Product Team owns and oversees its own agent within those standards." The Technical domain map records the same ("Who owns AI governance for product AI agents?").
- Statement 3: the three domain maps, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?" (**Split by ownership**). Product Team context map: "SRE | The risk from the team's own AI agents | Out to the Management Team"; Management context map: "Product Teams | Enterprise risk | The risk from the team's own AI agents | Into the Management Team". The Technical Team's side of the same decision is [`tech:catalog/policy/model-providers-watched-in-automation-agent-tooling`](../../../technical/knowledge-catalog/policies/model-providers-watched-in-automation-agent-tooling.md).
- The graph places oversight in SRE as the candidate capability `pt:capability/production-ai-agent-oversight` (`props.basis: map`).

## Standing of this entry

A policy, not an invariant: a choice about where a responsibility sits, which a recorded decision could change. The domain maps cited are themselves `status: draft`. The approved AI standards are a constraint the team accepts as it is (context-map design principle 3), but none is written. The backup and recovery part of the first decision is a separate matter and is not restated here.

## What this entry does not say

- What the AI standards require: none is proposed or approved in the repository.
- When the agent is halted automatically (gap, `pt:journey/ai-agent-misbehaviour`, stage 5). Its return after a halt is settled elsewhere (Product Team decisions, Product Development 5 and R-35).
- What an agent risk report contains and how often it is made (the role that sends it is settled by R-26).
- How long the agent's logs and action trail are kept: the retention schedule and legal holds reach "AI agent logs" ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)), and no period is written.
- Any law on AI systems (US federal or state, Canada): none is in the RAG.

## Governs

- [`../capabilities/production-ai-agent-oversight.md`](../capabilities/production-ai-agent-oversight.md)
