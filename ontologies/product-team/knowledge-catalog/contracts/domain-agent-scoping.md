---
id: pt:catalog/contract/domain-agent-scoping
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/domain-agent-scoping
graph_nodes: [pt:capability/domain-agent-scoping]
sources:
  - pt:catalog/capability/domain-agent-scoping
  - pt:catalog/specification/domain-agent-scoping
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/contract/strategic-domain-modeling
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/07-domain-agents.md
  - guidelines/product-ontology/08-how-to-build.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 9)
---

# Domain agent scoping: capability contract

Promises the team that each domain of its agreed domain map has one domain agent scoped to that domain's subdomains, that each agent has a contract stating its inputs, drafts, what it reads as rules, how it asks the steward and when it escalates, that no contract stands before the Domain modeler approves it, and that no contract lets an agent decide meaning. It sits in **Domain modeling & context mapping** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 21. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed domain map | The product's domains and subdomains, as the team agreed them | Strategic domain modeling (`pt:catalog/contract/strategic-domain-modeling`, "agreed model") | no | always |
| The domain agent methods | How domain agents research, find ambiguities and propose rules (Technical Team glossary, "Domain agent method") | *Proposed:* Domain agent methods (Technical Team). Open: the row lands in Knowledge acquisition & practitioner research (open question 1) | no | when the team adopts them |
| The existing agents, for an existing product | The product's current agent configuration, as listed in the inventory | Existing knowledge inventory | no | in `pt:journey/existing-product-ontology-build` only |
| The steward decision points | Which choices go to which steward, and how drafts are approved | Catalog steward (graph contributing role) | no | always |
| The approval or decline | That the Domain modeler approves an agent's contract and escalation limits, or declines it | Domain modeler | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agent's scope | The domain and subdomains one domain agent covers | Domain modeling & context mapping | no |
| The agent's contract | Its inputs, the drafts it produces, what it reads as rules, how it asks the steward and when it escalates | Domain modeling & context mapping; Catalog stewardship & change control, where its drafts go (graph relation) | no |

## Preconditions

1. The product's domain map has been agreed by the team (scenario "Each domain of the domain map has one domain agent scoped to its subdomains"; `pt:catalog/contract/strategic-domain-modeling`).
2. Before an agent's contract stands: the Domain modeler has approved it and its escalation limits (scenario "An agent's contract stands only once the Domain modeler approves it"; graph mode reason).

## Guarantees

1. Each domain of the agreed domain map has one domain agent, scoped to that domain's subdomains as the map states them (scenario "Each domain of the domain map has one domain agent scoped to its subdomains").
2. Each agent's contract states its inputs, the drafts it produces, what it reads as rules, how it asks the steward and when it escalates (scenario "Each agent's contract states how it works with the steward"; graph description).
3. No agent's contract stands, and no agent is set to work under it, before the Domain modeler approves it (scenario "An agent's contract stands only once the Domain modeler approves it").
4. No agent's contract lets the agent approve its own drafts or the product's meaning; its drafts go to the steward (scenario "No agent's contract lets the agent decide meaning"; `pt:catalog/policy/domain-agents-propose-stewards-decide`).
5. When the domain map changes a domain's subdomains, the agent's scope is drafted again from the new map and stands only once approved (scenario "An agent whose domain changed is rescoped from the new domain map").
6. Each drafting agent's contract follows guide 7; the approved AI agent standards, which cover the product's production agent, are not applied to it (scenario "Drafting agents are scoped to guide 7, not to the production agent standards"; Product Ontology 9).

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Agents are to be scoped and the domain map is not agreed | `pt.not-ready.domain-model-not-agreed` | No scope is drafted (precondition 1) | Put the drafted domain map to the team; wait for its consensus |
| *Proposed.* An agent's contract is looked for and none exists | `pt.not-found.domain-agent-contract-not-found` | Nothing is changed | Check which domain is meant, or have its agent scoped |
| An agent is to be set to work and its contract has not been approved | `pt.not-ready.domain-agent-contract-not-approved` | The agent is not set to work under it (guarantee 3) | Take the contract to the Domain modeler |
| The Domain modeler declines an agent's contract | `pt.declined.domain-agent-contract-not-accepted` | It does not stand | Change the contract and propose it again |
| A contract would let the agent approve its own drafts or the product's meaning | `pt.not-permitted.domain-agent-decides-no-meaning` | The contract is not approved (guarantee 4) | Send the decision point to the steward instead |

## Rules enforced

- `pt:catalog/policy/domain-agents-propose-stewards-decide`: guarantee 4 and the error `pt.not-permitted.domain-agent-decides-no-meaning`.
- `pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`: it governs this capability in the graph and the specification; which term it enforces is open (guarantee 6 says the production standards are not applied to drafting agents).

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only, as in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/domain-agent-scoping` | requires | `pt:capability/strategic-domain-modeling` | Precondition 1: the agreed domain map, which Strategic domain modeling produces, is what each scope is taken from |
| `pt:capability/domain-agent-scoping` | parallel_with | `tech:capability/agent-tooling-from-methods` | Both at stage 21 with no order given |
| `pt:capability/domain-agent-scoping` | precedes | `pt:capability/bundle-indexing-and-competency-testing` | Stage 21 before stage 22; guide 8, step 10, checks that generated agents match their source |

## Links

- Capability entry: [`../capabilities/domain-agent-scoping.md`](../capabilities/domain-agent-scoping.md)
- Specification: [`../specifications/domain-agent-scoping.feature`](../specifications/domain-agent-scoping.feature)
- Rules: [`../policies/domain-agents-propose-stewards-decide.md`](../policies/domain-agents-propose-stewards-decide.md); [`../policies/team-owns-and-oversees-its-own-ai-agent.md`](../policies/team-owns-and-oversees-its-own-ai-agent.md)
- Decisions: steward survey, Product Ontology 9 (`ontologies/product-team/domain-models/decisions-steward-survey.md`): the approved AI agent standards cover the production agent; drafting agents follow guide 7 (guarantee 6).
- Cross-domain contracts it relies on: none. Drafts go to Catalog stewardship & change control inside the Product Ontology domain; no row carries domain agent methods or agent tooling to Domain modeling & context mapping.

## Open questions

1. The "domain agent methods" row lands in another subdomain, and no row carries agent tooling (entry, open question 2).
2. Whether an agent may conduct practitioner interviews (entry, open question 3).
3. Who the steward is per domain (entry, open question 4).
4. What becomes of an existing product's agent configuration (entry, open question 5).
5. What an agent may do unattended and read (entry, open question 6).
