---
id: tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/practitioner-research-methods
  to: tech:subdomain/domain-agent-methods
  carries: "interview & observation agents"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/practitioner-research-methods, tech:subdomain/domain-agent-methods]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/technical/domain-models/journey-map.md, ontologies/technical/knowledge-graph/graph.yaml, guidelines/product-ontology/04-practitioner-research.md, tech:catalog/capability/ai-assisted-interview-method, tech:catalog/specification/ai-assisted-interview-method, tech:catalog/contract/ai-assisted-interview-method, tech:catalog/contract/practitioner-research-safeguards]
---

# Practitioner research methods to Domain agent methods, interview & observation agents: cross-domain contract

Promises Domain agent methods the interview method, and the safeguards it carries, as the Practitioner research methodologist has set them, so that agents conducting structured interviews and observation are built on them; and promises that nothing on this link runs an agent in production, runs a team's research, or carries research records or practitioners' data.

## Context-map link realized

- Technical Team context map, section 1: "Practitioner research methods | Domain agent methods | interview & observation agents | Agents conduct structured interviews and observation" (`ontologies/technical/domain-models/context-map.md`).
- Section 2, between domains: "Knowledge Engineering ↔ AI & Agent Engineering | Partnership | Domain agents apply the knowledge-engineering methods."

Both subdomains are in the Technical Team, in different domains (Knowledge Engineering and AI & Agent Engineering), so only agreed messages cross (design principle 4). The link appears in one map only, since it does not leave the team. The row's wording names the agents as what flows; the graph names the source side: `tech:capability/ai-assisted-interview-method` relates to Domain agent methods as "source of interview and observation agents", and `tech:capability/agent-conducted-practitioner-interviews` (part of Domain agent methods) relates to Practitioner research methods as "source of the interview and observation methods and safeguards". This contract reads the row as carrying the methods and safeguards the agents are built on; the agents themselves are built in Domain agent methods. *Proposed* reading; needs agreement from `tech-ai-agent-engineering`.

## Owner

Practitioner research methods (Knowledge Engineering) owns the meaning of the interview method and of the safeguards. Domain agent methods (AI & Agent Engineering) owns the agents and how they are adapted to run sessions (*Agent-conducted practitioner interviews*). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities written so far: `tech:capability/ai-assisted-interview-method` (this run) and `tech:capability/practitioner-research-safeguards`. The practitioner observation method, in the same subdomain, has no contract yet.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The AI-assisted interview method | How structured, AI-assisted interviews of practitioners are run, with interview guides and the safeguards it carries | no | Once the Practitioner research methodologist has set it (`tech:catalog/contract/ai-assisted-interview-method`, precondition 2) |
| The practitioner research safeguards | What interviews and observation must follow, including agents that take part | no | Once set (`tech:catalog/contract/practitioner-research-safeguards`, precondition 2) |
| The observation method | How practitioners are observed at work | no | Open: its capability contract is not written |

## Required

| What | Kind of fact | Personal data | Why |
| --- | --- | --- | --- |
| The agent side of the method | What the method and safeguards must say for agents that take part in sessions | no | The Agent methods engineer contributes to both capabilities in the graph ("Interview agents built on the method"; "Safeguards for agents taking part in interviews and observation"). Offered by Domain agent methods within the partnership; not a gate |

## Permitted interactions

Kind of interface: a **partnership** between the two domains (section 2). Neither side approves the other's work.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Practitioner research methods | Make the set interview method and safeguards available; take in the agent side when revising them | Build or run agents; offer a draft as the method; run a team's research or hold research records |
| Domain agent methods | Build interview and observation agents on the set method and safeguards; say what agents need of them | Change the method or the safeguards; treat a draft as the method; run agents in a Product Team's production (design principle 1) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Practitioner research methods | Technical | Existing |
| Practitioner research safeguards | Technical | Existing |
| AI-assisted interview method | none | Proposed in this run's notes for the Technical glossary |
| Interview & observation agents | none | The row's own wording; proposed in this run's notes for the Technical glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| An agent is to be built on a drafted method the methodologist has not set | `tech.not-ready.interview-method-not-set` | Builds on the method set; waits for the revision |
| The method is asked for and none has been set | `tech.not-found.interview-method-not-found` | Waits for, or asks for, the method |
| The safeguards are asked for and none has been set | `tech.not-found.research-safeguards-not-found` (existing) | Waits for the safeguards; builds no session agent without them |
| Domain agent methods is to be told that the method changed | `tech.undecided.interview-method-change-notice-not-defined` | Reads the method again; raises the open question |

## Links

- Capability contracts on the source side: [`ai-assisted-interview-method.md`](ai-assisted-interview-method.md); [`practitioner-research-safeguards.md`](practitioner-research-safeguards.md). Receiving side: *Agent-conducted practitioner interviews*, no contract yet.
- Specification: [`../specifications/ai-assisted-interview-method.feature`](../specifications/ai-assisted-interview-method.feature)
- Decisions: Technical domain map, Knowledge Engineering (Practitioner research methods) and AI & Agent Engineering (Domain agent methods); guide 4, last paragraph ("The Technical Team owns the research methods and the interview-agent tooling").

## Open questions

1. Whether the row carries the methods (this reading) or the built agents (needs agreement from `tech-ai-agent-engineering`).
2. How Domain agent methods learns that the method or safeguards changed (`tech.undecided.interview-method-change-notice-not-defined`; gap in the same spirit as `tech:journey/ontology-method-development`, stage 4).
3. The observation method carried by the same row has no contract yet.
