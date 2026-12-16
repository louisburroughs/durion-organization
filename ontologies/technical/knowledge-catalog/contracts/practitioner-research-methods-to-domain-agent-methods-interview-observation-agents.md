---
id: tech:catalog/contract/practitioner-research-methods-to-domain-agent-methods-interview-observation-agents
status: accepted
steward: tech:role/practitioner-research-methodologist
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/practitioner-research-methods
  to: tech:subdomain/domain-agent-methods
  carries: "interview & observation agents"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/practitioner-research-methods, tech:subdomain/domain-agent-methods]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/technical/domain-models/journey-map.md, guidelines/product-ontology/04-practitioner-research.md, tech:catalog/capability/ai-assisted-interview-method, tech:catalog/contract/ai-assisted-interview-method, tech:catalog/capability/practitioner-observation-method, tech:catalog/specification/practitioner-observation-method, tech:catalog/contract/practitioner-observation-method, tech:catalog/contract/practitioner-research-safeguards, tech:catalog/policy/practitioner-research-safeguards-consent-minimal-data-access-retention]
---

# Practitioner research methods to Domain agent methods, interview & observation agents: cross-domain contract

Promises Domain agent methods the interview method and the observation method, and the safeguards they carry, as the Practitioner research methodologist has set or approved them, so that agents conducting structured interviews and observation are built on them; and promises that nothing on this link runs research, interviews or observes a practitioner, or carries research records.

## Context-map link realized

- Technical Team context map, section 1: "Practitioner research methods | Domain agent methods | interview & observation agents | Agents conduct structured interviews and observation" (`ontologies/technical/domain-models/context-map.md`).

The link is inside the Technical Team, between two domains (Knowledge Engineering and AI & Agent Engineering), so only the Technical context map shows it. The coupling between the two domains is a **partnership** ("Domain agents apply the knowledge-engineering methods", section 2). The row names "interview & observation agents" as what flows; the graph says what Practitioner research methods supplies: the methods the agents are built on (`tech:capability/ai-assisted-interview-method` relates to Domain agent methods, "source of interview and observation agents"; `tech:capability/practitioner-observation-method` has the contributing role Agent methods engineer, "Observation agents built on the method"). The agents themselves are built in Domain agent methods (open question 1).

## Owner

Practitioner research methods (Technical Team, Knowledge Engineering) owns the meaning of the methods and of the safeguards that cross. Domain agent methods (Technical Team, AI & Agent Engineering) is its partner and customer, and owns the agents and agent methods it builds on them. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities: `tech:capability/ai-assisted-interview-method`, `tech:capability/practitioner-observation-method` and `tech:capability/practitioner-research-safeguards`, each with a capability contract. On the receiving side: `tech:capability/agent-conducted-practitioner-interviews` (Domain agent methods).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The AI-assisted interview method | How structured, AI-assisted interviews of practitioners are run, with interview guides and the safeguards it carries | no | Once the Practitioner research methodologist has set it and the safeguards have been set (`tech:catalog/contract/ai-assisted-interview-method`, preconditions 1 and 2) |
| The approved observation method | How practitioners are observed at work and how observations become evidence, with its version and the safeguards it carries | no | Once the Practitioner research methodologist has approved a version and the safeguards it carries have been set (`tech:catalog/contract/practitioner-observation-method`, preconditions 2 and 3) |
| The practitioner research safeguards | What interviews and observation must follow, including where agents take part | no | Once the Practitioner research methodologist has set them (`tech:catalog/contract/practitioner-research-safeguards`, precondition 2) |

## Required

Nothing on this link. What Domain agent methods contributes to the methods (the agent side, through the Agent methods engineer, a contributing role in the graph) is an input of the capability contracts, not something this link requires. No research record, recording, transcript, consent or other fact about a practitioner crosses on this link.

## Permitted interactions

Kind of interface: a **partnership** inside the Technical Team (section 2), carried as published methods that Domain agent methods builds on. It is not an approval gate.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Practitioner research methods | Make the set or approved methods and the set safeguards available; say which safeguards each carries | Offer a draft as a method; build or run agents; run research, interview or observe practitioners; hold research records |
| Domain agent methods | Build interview and observation agents on the set or approved methods, carrying the safeguards; contribute the agent side of a revision | Treat a draft as a method; build agents that drop a safeguard a method carries; take a method as binding a Product Team (only Standards-approved standards and Business Support's security and privacy policies bind, design principle 2) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Practitioner research methods | Technical | Existing entry |
| Practitioner research safeguards | Technical | Existing entry |
| *Proposed.* AI-assisted interview method | none | Capability label; glossary term, if any, proposed in that capability's run |
| *Proposed.* Practitioner observation method | none | Proposed in the observation method run's notes for the Technical glossary |
| Research records | Technical | Existing entry (held by the Product Team that runs the research) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A drafted interview method or guide is to be relied on and the methodologist has not set it | `tech.not-ready.interview-method-not-set` | Builds nothing on the draft; waits for the set method |
| *Proposed.* The interview method is asked for and none has been set | `tech.not-found.interview-method-not-found` | Waits for, or asks for, the method |
| The observation method is asked for and no version has been approved | `tech.not-ready.observation-method-not-approved` | Waits for, or asks the Practitioner research methodologist for, an approved version; builds nothing on a draft |
| A method is to be offered and the safeguards it carries have not been set | `tech.not-ready.research-safeguards-not-set` | Waits for the safeguards |
| *Proposed.* The safeguards are asked for and none has been set | `tech.not-found.research-safeguards-not-found` | Waits for, or asks for, the safeguards |
| Practitioner research methods is asked through this link to run or approve research, interview or observe practitioners, or hold research records | `tech.declined.outside-ai-assisted-interview-method` (interviews); `tech.declined.outside-practitioner-observation-method` (observation) | The Product Team runs its research and holds its records |
| *Proposed.* Domain agent methods is to be told that a method changed | `tech.undecided.interview-method-change-notice-not-defined` (interview); `tech.undecided.research-method-change-notice-not-defined` (observation) | Reads the set or approved version again; raises the open question |

## Links

- Capability contracts on each side: [`ai-assisted-interview-method.md`](ai-assisted-interview-method.md); [`practitioner-observation-method.md`](practitioner-observation-method.md); [`practitioner-research-safeguards.md`](practitioner-research-safeguards.md). Domain agent methods side: [`agent-conducted-practitioner-interviews.md`](agent-conducted-practitioner-interviews.md).
- Specifications: [`../specifications/ai-assisted-interview-method.feature`](../specifications/ai-assisted-interview-method.feature); [`../specifications/practitioner-observation-method.feature`](../specifications/practitioner-observation-method.feature); [`../specifications/practitioner-research-safeguards.feature`](../specifications/practitioner-research-safeguards.feature)
- Rules: [`practitioner-research-safeguards-consent-minimal-data-access-retention`](../policies/practitioner-research-safeguards-consent-minimal-data-access-retention.md)
- Decisions: Technical domain map, Knowledge Engineering (Practitioner research methods) and AI & Agent Engineering (Domain agent methods); guide 4, last paragraph ("The Technical Team owns the research methods and the interview-agent tooling").

## Open questions

1. The row's "what flows" names agents, which are built in Domain agent methods; this contract reads it as the methods the agents are built on, from the graph. Needs agreement from `tech-ai-agent-engineering`.
2. How Domain agent methods learns of a new or changed method: two codes now say the same thing for the two methods (`tech.undecided.interview-method-change-notice-not-defined`, `tech.undecided.research-method-change-notice-not-defined`); one may replace the other.
3. The interview method is "set" and the observation method "approved" by the same role; the two runs worded it differently, with the same effect.
4. This file was written twice in parallel runs on the same day (the AI-assisted interview method's run and the observation method's run); this text merges both. Compare it with the earlier version, if one is kept, before accepting it.
