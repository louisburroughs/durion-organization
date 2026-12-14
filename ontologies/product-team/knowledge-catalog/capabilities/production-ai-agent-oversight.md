---
id: pt:catalog/capability/production-ai-agent-oversight
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/production-ai-agent-oversight]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/contract/records-disposal
  - bss:catalog/contract/legal-hold-handling
  - tech:catalog/policy/model-providers-watched-in-automation-agent-tooling
  - mgmt:catalog/capability/enterprise-risk-register
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 5)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 3)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-036)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-047)
  - ontologies/business-support/domain-models/reviews/runtime-policies/OUTCOME.md (Business Support runtime policies, The Board, 14 December 2026)
---

# Production AI agent oversight

Watching the product's AI agent in production, keeping a trail of its actions, and halting or restricting it when it acts wrongly. In the journey *Keeping and disposing of records under the retention schedule* (`bss:journey/retention-and-disposal-cycle`) it is where the agent's logs, its action trail, are kept and disposed of under the schedule by their holder (stage 5, "Disposal by each holder").

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **SRE**, in the Product Team's **Product Development** domain (`pt:subdomain/sre`): "keeping the product reliable, and handling incidents with Business Support's security operations where security is involved" (domain map). The Product Team "owns and oversees its own agent, within AI standards that the Technical Team proposes and the Management Team approves" ([policy](../policies/team-owns-and-oversees-its-own-ai-agent.md)).

The graph relates the capability to:

- **Technical standards** (Technical Team), proposal of the AI agent standards, and **Standards** (Management Team), their approval. Rows "Product engineering | approved standards" and "technical standards", into the Product Team (they land in Product engineering, not SRE).
- **Automation & agent tooling** (Technical Team): agent tooling, watch on AI model providers and notice of a model change. Rows "SRE | observability practices & tooling" (Reliability & observability practices) and "Product engineering | Notice when an AI model provider changes a model or ends support".
- **Catalog stewardship & change control** (Product Team, Product Ontology): correction of the catalog rule an agent acted on. No context-map row links SRE with it.
- **Enterprise risk** (Management Team): the team's report of its own agents' risk. Row "SRE | The risk from the team's own AI agents | Out to the Management Team", carried by [`sre-to-enterprise-risk-risk-from-own-ai-agents`](../contracts/sre-to-enterprise-risk-risk-from-own-ai-agents.md). Decided (open register, pt-029; confirmed 9 December 2026): AI-agent risk also joins the team's periodic risk report (`pt:capability/team-risk-reporting`) as a periodic input from this capability, sent through Project management on the row "SRE -> Project management" and the edge `precedes` `pt:capability/team-risk-reporting` ("An input to the team's risk report."; open register 2, pt2-036); an event (an AI-agent incident, customer data loss, an emergency) keeps its own route to Enterprise risk and has no edge. What the periodic report holds is Enterprise risk's policy content (P) and is not fixed here.
- **Records management & retention** (Business Support Team): the retention schedule and legal holds the agent's logs are kept under. No context-map row carries either to the Product Team.

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Site reliability engineer (`pt:role/site-reliability-engineer`).
- **Contributing:** Product engineer (`pt:role/product-engineer`): the agent action trail and halt controls in the product. Incident coordinator (`pt:role/incident-coordinator`): coordination when an agent's wrong action becomes an incident.

## How it is done

Candidate, from the graph: **mode** AI-led and human-approved, with deterministic as the secondary mode; **provider** in-house. Reason given: "Action trails and automatic halts are rule-based; a person must stay accountable for restricting or restoring the agent."

## Starts when

- The product's AI agent is in production: the trail is kept for as long as it runs.
- Oversight, a customer or a member finds the agent acting wrongly (`pt:journey/ai-agent-misbehaviour`, stages 1 and 2), or a model it uses changes (`pt:journey/ai-model-change`, stages 2 and 5).
- In the retention journey: entries of the action trail reach the end of their retention period, and the check against legal holds has been made (stage 4).
- A report of the agent's risk is due (`pt:journey/ai-agent-misbehaviour`, stage 6; `mgmt:journey/ai-agent-risk-reporting`, stages 1 and 3).

## Ends when

- The agent's restriction, or its restoration, has taken effect on the Site reliability engineer's approval, or been declined.
- In the retention journey: trail entries past their published period, with no hold, are disposed of; entries under a hold are kept.
- A report of the agent's risk has gone to Enterprise risk.

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Legal holds** reach AI agent logs ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)): a log under a hold is not disposed of.
- **Agent logs are disposed of here** (open register 2, pt2-047, Board answer 7, decided 10 December 2026): entries in the AI agent's action trail are disposed of in this capability at the end of their retention period. It keeps its `requires` edges to `bss:capability/retention-schedule-management` and `bss:capability/legal-hold-handling` and its stage 5 use in `bss:journey/retention-and-disposal-cycle`; [Backup and restore operation](backup-and-restore-operation.md) covers trail entries only as part of a backup it disposes of; evidence of disposal still goes to `bss:capability/records-disposal`.
- **The action trail holds record ids only** (Business Support runtime policies, The Board, 14 December 2026): never names, contacts or request text. It stays under the access policy, the retention periods and de-identification before review.
- **SRE keeps and disposes of agent logs** (Business Support runtime policies, The Board, 14 December 2026): it deletes by age, pauses deletion for a legal hold and records each disposal. The periods are: decision logs 13 months; allowed request text 30 days; security-incident logs their own period, set by Records management & retention, never less than 2 years.
- **The rule an agent acted on is corrected elsewhere**, in Catalog stewardship & change control (graph edge; `pt:journey/ai-agent-misbehaviour`, stage 4).
- **Model providers are watched by the Technical Team**, not here ([`tech:catalog/policy/model-providers-watched-in-automation-agent-tooling`](../../../technical/knowledge-catalog/policies/model-providers-watched-in-automation-agent-tooling.md)).

Not settled; each is an open question:

- When the agent is halted automatically: the rules for an automatic halt are not recorded.
- Who agrees that the agent may return to service after a halt (journey gap, `pt:journey/ai-agent-misbehaviour`, stage 5). Settled on 7 December 2026 is what must be in place first: a halted agent returns to full service only after its rule is corrected and the tools are released, and may run restricted meanwhile (Product Development 5). Agent activity feeds Business Support's Security monitoring; the team, as holder, forwards the agreed security events, and how they get there is Business Support's to decide (Product Development other 18; Data Management & Security 1). In a security incident the team's halt control stops the agent first, and the team restores it once the Security incident responder agrees (Data Management & Security 3); after any other halt, the further approver is still open.
- The AI standards are not written.

## Rules it depends on

- [The team owns and oversees its own AI agent](../policies/team-owns-and-oversees-its-own-ai-agent.md) (`pt`, application policy).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`, application policy).
- [AI model providers are watched in Automation & agent tooling](../../../technical/knowledge-catalog/policies/model-providers-watched-in-automation-agent-tooling.md) (`tech`, application policy).

## Used by

| Journey | Stage |
| --- | --- |
| `bss:journey/retention-and-disposal-cycle` | 5, Disposal by each holder |
| `pt:journey/ai-agent-misbehaviour` | 1, 2 and 6 |
| `pt:journey/ai-model-change` | 2 and 5 |
| `pt:journey/security-incident-product-side` | 4 |
| `pt:journey/external-change-into-roadmap` | 2 |
| `pt:journey/agent-tool-exposure-request` | 6 |

Other teams' journeys (from their graphs; not examined for this draft): `bss:journey/legal-hold` (4), `bss:journey/agent-and-service-identity-lifecycle` (3), `mgmt:journey/ai-agent-risk-reporting` (1 and 3), `tech:journey/model-change-notice` (6), `tech:journey/agent-evaluation-tooling-release` (5), `tech:journey/agent-control-tooling-release` (5), `tech:journey/agent-action-trail-tooling-release` (5), `tech:journey/agent-incident-learning` (1), `tech:journey/ai-agent-requirements-proposal` (5), `tech:journey/agent-action-observability-provision` (4).

## Specification

[`../specifications/production-ai-agent-oversight.feature`](../specifications/production-ai-agent-oversight.feature)

## Contract

[`../contracts/production-ai-agent-oversight.md`](../contracts/production-ai-agent-oversight.md) (draft)

## Open questions

1. **Who agrees the agent's return to service** after a halt (journey gap). The graph's mode reason makes the Site reliability engineer accountable for restoring; the journey says it is not decided. Product Development 5 (7 December 2026) settles the conditions (rule corrected, tools released, restricted running meanwhile) but names no further approver. Data Management & Security 3 names the Security incident responder for a halt in a security incident. Settled for any other halt (third open register, R-35, pt3-075, 10 December 2026): the Product engineer agrees the return. `pt.undecided.agent-return-to-service-approver` is retired.
2. **Automatic halts.** Which wrong actions halt the agent with no person's approval; the mode reason calls them "rule-based" and no rule is written. Needs agreement from `tech-ai-agent-engineering` (proposal) and `mgmt-shared-operations` (Standards).
3. **The AI standards** that oversight works within are not written.
4. **How the schedule and holds reach SRE.** No context-map row carries them (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`, open question 2). Needs agreement from `bss-data-management-security`.
5. **What evidence of disposal is returned** is not described (journey gap on stage 6). Where the logs are disposed of is decided (open register 2, pt2-047: in this capability), and so are their periods and that each disposal is recorded (Business Support runtime policies, The Board, 14 December 2026); they are not yet in the published schedule.
6. **The agent risk report:** its content, how often, and which role sends it (`mgmt:catalog/capability/enterprise-risk-register`, open question 3). Settled for the periodic input (third open register, P-32, R-26 and R-34, 10 December 2026): the team's report is quarterly, lists AI agent risk, is sent by the Work coordinator with SRE contributing, and is never a gate on work. Still open for the event report to Enterprise risk.
7. **Personal data in the trail** is settled (Business Support runtime policies, The Board, 14 December 2026): record ids only, never names, contacts or request text (Exceptions).
8. **Outside law** on AI systems and on keeping or deleting their logs (US federal and the states involved; Canada): no source in the RAG.
