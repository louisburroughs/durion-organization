---
id: pt:catalog/capability/domain-agent-scoping
status: accepted
steward: pt:role/domain-modeler
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/domain-agent-scoping]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - pt:catalog/policy/domain-agents-propose-stewards-decide
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - guidelines/product-ontology/07-domain-agents.md
  - guidelines/product-ontology/08-how-to-build.md
  - mgmt:rag/organizational-operating-model
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 9)
---

# Domain agent scoping

The team can scope one domain agent per product domain from the domain map and write each agent's contract: its inputs, the drafts it produces, what it reads as rules, how it asks the steward and when it escalates (graph description, meaning unchanged).

## Where it sits

Domain modeling & context mapping subdomain, Product Ontology domain, Product Team (Product Team domain map). (A subdomain says where the responsibility lives; it does not act.) The graph relates it to the Technical Team's Domain agent methods ("Source of the domain agent methods") and Automation & agent tooling ("Source of agent tooling the team runs itself"), and to Catalog stewardship & change control ("Destination of agents' drafts for the steward's choices and approval").

## Roles

- Accountable: Domain modeler (`pt:role/domain-modeler`).
- Contributing: Catalog steward (`pt:role/catalog-steward`), "steward decision points and approval of agent drafts"; Practitioner researcher (`pt:role/practitioner-researcher`), "agent-led research and agent-conducted interviews".
- In `pt:journey/existing-product-ontology-build`, stage 21, the Agent methods engineer (Technical Team) is also named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: "Agent scopes follow from the domain map and can be drafted or generated; a role holder approves each agent's contract and escalation limits."

## Starts when

- `pt:journey/existing-product-ontology-build`, stage 21 ("Rescoping of the product's domain agents"): the product's domain map has been drawn (stage 7) and the MCP tool catalog generated (stage 20). For an existing product, the agents it already has are listed in the inventory as agent configuration (graph description of Existing knowledge inventory).
- `pt:journey/initial-ontology-establishment`, stage 18 ("Scoping of the product's domain agents"), for a new product.
- The domain map changes, so an agent's scope must follow it (guide 7, *Proposed*: "a change of scope can't leave an agent working to an old boundary").

## Ends when

Each domain of the product's domain map has one domain agent, scoped to that domain's subdomains, with a contract the Domain modeler has approved stating its inputs, the drafts it produces, what it reads as rules, how it asks the steward and when it escalates (graph description; how-to guide 8, step 9).

## Exceptions

Settled by a catalog rule:

- A domain agent proposes and the steward decides meaning: an agent's contract never lets the agent approve its own drafts or the product's meaning ([domain agents propose; human stewards decide meaning](../policies/domain-agents-propose-stewards-decide.md); guidelines rule 5, *Established*).
- When knowledge is missing or contradictory, the agent escalates and does not fill the gap with a plausible rule (same policy, statement 3; guidelines rule 6, *Established*; guide 8, step 9, "Escalation").

Decided 7 December 2026 (steward survey, Product Ontology 9): the approved AI agent standards cover the product's agent in production; the agents that draft the ontology follow guide 7.

Not settled (open questions):

- Whether a domain agent may conduct practitioner interviews, and under which safeguards (graph contributing role of the Practitioner researcher).

## Rules it depends on

- [Domain agents propose; human stewards decide meaning](../policies/domain-agents-propose-stewards-decide.md) (Product Team, draft; new in this run).
- [The team owns and oversees its own AI agent, within approved AI standards, and reports its agents' risk](../policies/team-owns-and-oversees-its-own-ai-agent.md) (Product Team, draft): covers the product's agent in production; whether it covers domain agents is open.
- Guide 7 (*Proposed*): one agent per domain, scope from the domain map, generated and checked in CI. Guide 8, step 9 (*Proposed*): the content of each agent's contract.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build` | 21, Rescoping of the product's domain agents (with Agent tooling from methods, Technical Team) |
| `pt:journey/initial-ontology-establishment` | 18, Scoping of the product's domain agents; read for its general behaviour only |

## Specification

[`../specifications/domain-agent-scoping.feature`](../specifications/domain-agent-scoping.feature)

## Contract

[`../contracts/domain-agent-scoping.md`](../contracts/domain-agent-scoping.md) (draft)

## Open questions

1. *Decided* (Product Ontology 9): only to the product's agent in production; drafting agents follow guide 7.
2. The Technical Team's row "domain agent methods" lands in Knowledge acquisition & practitioner research, not in Domain modeling & context mapping where this capability sits; and no row carries agent tooling from Automation & agent tooling to the Product Team's Product Ontology domain, though the graph relates both.
3. Whether a domain agent may conduct practitioner interviews or lead research, and under which safeguards (Practitioner researcher's contribution; guide 4 safeguards are *Proposed*).
4. Who the steward is that an agent asks and escalates to, per domain (journey gap, stage 4: "Whether a domain steward approves alone or the team decides by consensus is not decided").
5. What an existing product's agents become when they are rescoped: guide 8, step 9 notes that an existing product's agents describe themselves as the "final authority" on their domain, which the policy does not allow; whether old agent configuration is retired, rewritten or kept as history is not recorded.
6. Whether a domain agent may act unattended for any part of its work, and what it may read: the agent's access is a permissions question for Contracts & MCP tool catalog, not recorded here.
