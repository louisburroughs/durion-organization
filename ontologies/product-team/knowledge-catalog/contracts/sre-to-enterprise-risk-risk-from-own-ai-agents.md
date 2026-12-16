---
id: pt:catalog/contract/sre-to-enterprise-risk-risk-from-own-ai-agents
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/sre
  to: mgmt:subdomain/enterprise-risk
  carries: "The risk from the team's own AI agents"
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/sre, mgmt:subdomain/enterprise-risk]
sources:
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/domain-map.md
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/contract/production-ai-agent-oversight
  - mgmt:catalog/capability/enterprise-risk-register
---

# SRE to Enterprise risk, the risk from the team's own AI agents: cross-domain contract

Promises Enterprise risk (Management Team) that each Product Team reports its own AI agents' risk, as it does other product risk. An agreed message out of the team; it gives Enterprise risk no approval over the agent.

## Context-map link realized

- Product Team context map, section 4, Management Team: "SRE | The risk from the team's own AI agents | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map: "Product Teams | Enterprise risk | The risk from the team's own AI agents | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses the same way; the Management map names "Product Teams" without a subdomain.

## Owner

SRE (Product Team, Product Development) owns the oversight of the product's AI agent and so the meaning of the risk it reports; it governs this contract as the side that exposes it ([policy](../policies/team-owns-and-oversees-its-own-ai-agent.md)). Enterprise risk is its customer and translates the report into the enterprise risk taxonomy in its own anti-corruption layer (`mgmt:catalog/capability/enterprise-risk-register`). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The report of the agent's risk | The risk the team's own AI agent carries, in the team's own terms. *Proposed:* Open: what it contains (open question 1) | no | When the Site reliability engineer has approved it (`pt:catalog/contract/production-ai-agent-oversight`, guarantee 6). *Proposed:* Open: how often (open question 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing on this link | The enterprise risk taxonomy is Enterprise risk's own; the team does not have to adopt it | no | n/a |

## Permitted interactions

An **agreed message** out of the Product Team, not an approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| SRE | Report its own agent's risk in its own terms | Report on another team's agents; withhold its agent's risk because the Technical Team watches model providers |
| Enterprise risk | Record and translate the report into its taxonomy | Restrict, halt or approve the team's agent; require the team to use the taxonomy |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| AI agent risk report | Product Team | In the Product Team glossary (draft) |
| Action trail (of an AI agent) | Product Team | In the Product Team glossary (draft) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A report is asked for and the Site reliability engineer has not approved one | `pt.not-ready.agent-control-change-not-approved` | Waits for the team's report |
| *Proposed.* It must be said what an event report contains or when it is sent (the periodic input is settled by P-32 and travels inside the team's quarterly report) | `pt.undecided.agent-risk-report-content` (to narrow to the event report, third open register) | Raises the open question with the team |

## Links

- Capability contracts on each side: [`production-ai-agent-oversight.md`](production-ai-agent-oversight.md); Management side: [`enterprise-risk-register`](../../../management/knowledge-catalog/contracts/enterprise-risk-register.md).
- Specifications: [`../specifications/production-ai-agent-oversight.feature`](../specifications/production-ai-agent-oversight.feature), scenario "The team reports its own agent's risk to Enterprise risk".
- Rules: [`team-owns-and-oversees-its-own-ai-agent`](../policies/team-owns-and-oversees-its-own-ai-agent.md)
- Decisions: Product Team, Management and Technical domain maps, Decisions from review, "Who watches the risk from AI agents and from the AI model providers they depend on?".

## Open questions

1. What the report contains and how often it is sent (`mgmt:catalog/capability/enterprise-risk-register`, open question 3). The periodic part is settled (third open register, P-32, 10 December 2026): AI agent risk goes in the team's quarterly risk report through Project management, not on this link. What an event report on this link contains, and when, is still open.
2. Which Product Team role sends it. The Board answered (third open register, R-26, mgmt3-103, 10 December 2026): the Work coordinator sends the risk report and SRE contributes. In the tool design the Work coordinator is added as a caller of `issue-agent-risk-report`, and the Site reliability engineer's approval of the content stays. Whether R-26 meant this event report or only the quarterly report is not said; listed as a point to confirm.
3. Whether an agent's wrong action that became an incident is reported here, as delivery risk, or both.
