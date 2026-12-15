---
id: pt:catalog/capability/agent-tool-exposure
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/agent-tool-exposure]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - guidelines/product-ontology/README.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent
  - pt:catalog/contract/contract-definition
  - pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog
  - pt:catalog/contract/production-ai-agent-oversight
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 9)
---

# Agent tool exposure

Deciding which contract capabilities are exposed as MCP tools to the product's AI agent and which permissions each tool requires, within the approved AI standards.

## Where it sits

Subdomain **Contracts & MCP tool catalog**, in the Product Team's **Product Ontology** domain (`pt:subdomain/contracts-mcp-tool-catalog`). The domain map gives the subdomain "Capability and cross-domain contracts, API documentation, `permissions.yaml` and the generated MCP catalog". (A subdomain says where the responsibility lives; it does not act.)

The graph relates the capability to four other subdomains:

- **MCP tool generation** (Technical Team): "source of the generators that build the tools". The Product Team context map carries "Contracts & MCP tool catalog | MCP generators | Into the Product Team".
- **Domain agent methods** (Technical Team): "source of agent methods; proposal of the AI standards". The only row from Domain agent methods lands in Knowledge acquisition & practitioner research ("domain agent methods"), not here (open question 4).
- **Standards** (Management Team): "approval of the AI standards the exposure must stay within". The row that carries approved standards lands in Product engineering ("approved standards | Into the Product Team"), not here (open question 4).
- **Product engineering** (Product Team, Product Development): "implementation and enforcement of the permissions behind each tool". The row "Contracts & MCP tool catalog | Product engineering | contracts, MCP catalog" carries the MCP catalog; whether it also carries the exposure decision is not recorded (open question 5).

The decision that frames it: "Who owns the product's AI agent in production? **The Product Team** owns and oversees its own agent, within AI standards that the Technical Team proposes and the Management Team approves" (Product Team domain map, Decisions from review; [policy](../policies/team-owns-and-oversees-its-own-ai-agent.md)).

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Contract and tool curator (`pt:role/contract-and-tool-curator`).
- **Contributing:** Product engineer (`pt:role/product-engineer`): "Implementation and enforcement of the permissions behind each tool". Catalog steward (`pt:role/catalog-steward`): "Consistency of exposed tools with approved meaning".
- **In `pt:journey/agent-tool-exposure-request`:** the Standards steward (`mgmt:role/standards-steward`) at the check against the approved AI standards (stage 2); the Agent tooling engineer (`tech:role/agent-tooling-engineer`) at the decision on confirmation and halt controls (stage 4).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "What the product's AI agent may do is a risk and accountability decision for people; AI lists candidates and checks them against the standards."

Guide 5 (*Established*): `OpenAPI.yaml` and `permissions.yaml` "are the inputs for generating the tool catalog"; "Where tools overlap, give clear guidance on which to use"; "**Enforce authorization at execution time.** Filtering the tool list is not a substitute for access control" (also guidelines rule 9).

## Starts when

A member or customer need calls for the product's AI agent to perform a capability (trigger of `pt:journey/agent-tool-exposure-request`), or the product's tools are first decided while its ontology is built (`pt:journey/existing-product-ontology-build`, stage 20, "Generation of the MCP tool catalog"), or a changed contract or permissions catalog reaches the product (`pt:journey/contract-change-implementation`, stage 2), or a wrong action by the agent is traced to a tool's exposure (`pt:journey/ai-agent-misbehaviour`, stage 4, "Finding the cause: rule, tool exposure or model").

## Ends when

People have decided, for each candidate capability, whether it is exposed as a tool and which permissions the tool requires, and the decision is available to MCP catalog generation (`pt:capability/mcp-catalog-generation`) and to Product engineering, which enforces the permissions when the tool runs. A request that is not accepted ends declined with its reasons (outcome of `pt:journey/agent-tool-exposure-request`).

Generating the tool catalog is MCP catalog generation. Keeping `permissions.yaml` is Permissions catalog maintenance (`pt:capability/permissions-catalog-maintenance`). Watching, halting or restricting the agent in production is Production AI agent oversight (`pt:capability/production-ai-agent-oversight`, in SRE).

## Exceptions

Settled by the sources:

- **The capability has no approved contract.** It is not exposed: the capability exposes "contract capabilities" (graph description), and no contract stands without the Contract and tool curator's approval (`pt:catalog/contract/contract-definition`, guarantee 2).
- **An AI-listed candidate is taken as a decision.** It is a candidate; the decision is for people (graph, mode reason; guidelines rule 5, *Established*).
- **The exposure falls outside the approved AI standards.** It is not made. The team may ask Standards for an exception; "Standards decides after the Technical Team's advice" (domain map, Decisions from review, "Who proposes retiring an approved standard, and who decides an exception to one?"; `pt:journey/agent-tool-exposure-request`, hands_to "Standards exception request").
- **Filtering the tool list is offered as access control.** It is not: each tool names the permissions it requires, and authorization is enforced when the tool runs (guidelines rule 9, *Established*).

Decided 7 December 2026 (steward survey):

- **Who decides.** The team, by consensus (Product Ontology 1).
- **Order with permissions.** Permissions come first; the exposure selects a subset of the documented operations for the product's agent (Product Ontology 7).
- **No AI agent standard yet.** An exposure may be made provisionally, after a check against Business Support's security and privacy policies, recorded as provisional and rechecked once a standard is approved. The AI agent standards cover the production agent; the domain agents that draft the ontology follow guide 7 (Product Ontology 9).

Not settled; each is an open question:

- Which tool actions need human confirmation (gap on stage 4 of the same journey; open question 3). *Decided* 10 December 2026 (third open register, pt3-043.13): a person's confirmation is needed where the capability's mode is AI-led and human-approved or human-only, where the action changes recorded data or touches personal data, and where it acts outside the product; checked against Business Support's security and privacy policies.

## Rules it depends on

- [The team owns and oversees its own AI agent, within approved AI standards](../policies/team-owns-and-oversees-its-own-ai-agent.md) (`pt:catalog/policy/team-owns-and-oversees-its-own-ai-agent`, application policy, draft): point 2, the exposure stays within the approved AI standards.
- Approved engineering principles (Technical Team): EP-SEC-05 and EP-SEC-13 (`engineering-principles-security.md`); EP-AI-01, EP-AI-03, EP-AI-09 and EP-AI-11 (`engineering-principles-ai.md`).

It also rests on guidelines rules 5, 8 and 9 (*Established*), [guide 5](../../../../guidelines/product-ontology/05-contracts-and-tools.md), and the domain map's decision on exceptions to a standard. It adds no rule.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/existing-product-ontology-build`, Building the ontology of an existing product | 20, Generation of the MCP tool catalog |
| `pt:journey/initial-ontology-establishment`, Establishing a new product's ontology | 17, Generation of the first MCP tool catalog |
| `pt:journey/agent-tool-exposure-request`, Exposing a capability as an AI agent tool | 1, Receipt of the request; 2, Check against the approved AI standards |
| `pt:journey/contract-change-implementation`, Implementing a contract or tool catalog change | 2, Implementation in the product |
| `pt:journey/ai-agent-misbehaviour`, Halting and correcting the product's AI agent | 4, Finding the cause: rule, tool exposure or model |

This entry was written for the first journey and draws on the third, whose stages describe the capability most fully.

## Specification

[`../specifications/agent-tool-exposure.feature`](../specifications/agent-tool-exposure.feature)

## Contract

[`../contracts/agent-tool-exposure.md`](../contracts/agent-tool-exposure.md) (draft). Cross-domain contract on the same subdomain's row to Product engineering: [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](../contracts/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md).

## Open questions

1. *Decided (Product Ontology 9):* exposure before AI standards exist is provisional, checked against Business Support's security and privacy policies and rechecked once a standard is approved.
2. *Decided (Product Ontology 1):* the team decides by consensus.
3. **Which tool actions need human confirmation** (journey gap, stage 4); the Technical Team's Agent confirmation and halt controls supplies the controls. *Decided* (third open register, pt3-043.13, 10 December 2026): contract guarantee 9; `pt.undecided.tool-confirmation-not-decided` retires with no replacement.
4. **Rows that land elsewhere.** The approved AI standards (Standards) and the agent methods (Domain agent methods) reach the Product Team on rows that end in Product engineering and Knowledge acquisition & practitioner research, not in Contracts & MCP tool catalog. A request for an exception to a standard runs on Product engineering's row. Reported in the run's notes.
5. **What crosses to Product engineering.** The cross-domain contract lists the approved contracts and the MCP catalog; the exposure decision and the permissions each tool requires are not listed in its "Exposed" table.
6. **Hand-over to agent oversight.** `pt:journey/agent-tool-exposure-request` ends with "Hand-over to agent oversight" in SRE; no context-map row runs from Contracts & MCP tool catalog to SRE.
7. *Decided (Product Ontology 7):* permissions come first. `pt:journey/agent-tool-exposure-request` still puts the exposure (stage 2) before the permissions (stage 3); its stages need reordering in the graph.
8. **No law is stated.** Any US federal or state law, or Canadian law, on AI agents acting for a business or its customers is not in the RAG (listed in the run's notes as evidence needed).
9. **The roles are candidates.** Parked in the Management domain map's open questions.
