---
id: pt:catalog/contract/mcp-catalog-generation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/mcp-catalog-generation
graph_nodes: [pt:capability/mcp-catalog-generation]
sources:
  - pt:catalog/capability/mcp-catalog-generation
  - pt:catalog/specification/mcp-catalog-generation
  - pt:catalog/contract/api-documentation
  - pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
---

# MCP catalog generation: capability contract

Promises Product engineering, and the product's AI agent through it, that the MCP tool catalog is generated from the current API documentation and `permissions.yaml` with the Technical Team's generators, regenerated whenever an operation changes, never given as complete while an operation lacks its documentation or permission entry, and never offered as a substitute for authorization. It sits in **Contracts & MCP tool catalog** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 20. The grouping of inputs and outputs, and the name "generation result", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The API documentation | For each operation: purpose, when to use it, inputs and outputs, schemas, return codes, error conditions and description, machine-readable | Contracts & MCP tool catalog (API documentation, `pt:capability/api-documentation`) | no | always |
| The permissions | `permissions.yaml`: the permissions each operation requires | Contracts & MCP tool catalog (Permissions catalog maintenance, `pt:capability/permissions-catalog-maintenance`) | no | always |
| The MCP generators | The generators that turn the documentation and permissions into a tool catalog | MCP tool generation (Technical Team; row "MCP generators") | no | always |
| That an operation has changed | A change to an operation's behaviour, contract, schema, permissions or suitability | Delivery pipeline (DevOps). Open: no context-map row carries it here (open question 4) | no | for regeneration |
| Which tools are exposed to the product's AI agent | The exposure decision | Contracts & MCP tool catalog (Agent tool exposure, `pt:capability/agent-tool-exposure`). Open: whether generation uses it (open question 3) | no | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The MCP tool catalog | The tools the product's AI agent may call, each with its documentation and required permission | Product engineering (row "contracts, MCP catalog"); Product engineer; Contract and tool curator | no |
| The generation result | Whether the catalog is complete, and which operations lack documentation or a permission entry | Contract and tool curator | no |

## Preconditions

1. The API documentation for the operations is current (scenario "The MCP tool catalog is generated from the API documentation and the permissions"; made true by API documentation).
2. `permissions.yaml` lists the permissions each operation requires (same scenario; made true by Permissions catalog maintenance; guidelines rule 8).
3. The Technical Team's MCP generators are available to the team (same scenario; row "MCP generators"; guide 5: "The Technical Team provides the generators ... each Product Team runs them in its own pipelines").

## Guarantees

1. Each documented operation's tool carries its documentation and the permission it requires, from the same inputs (scenario "The MCP tool catalog is generated from the API documentation and the permissions"; guide 5, *Established*).
2. When an operation's behaviour, contract, schema or permissions change, the catalog is regenerated automatically in the delivery pipeline (scenario "The catalog is regenerated when an operation changes"; guide 5, "Keep the MCP catalog in sync", *Established*).
3. A catalog generated while an operation lacks complete documentation or a permission entry is not given as complete, and the generation result names what is lacking (scenario "A catalog generated from incomplete inputs is not given as complete"; guidelines rule 8, *Established*; naming what is lacking is *Proposed* shape).
4. The catalog is never offered as access control: authorization is enforced when a tool runs (scenario "The tool catalog does not replace authorization"; guidelines rule 9, *Established*).
5. Generation adds no tool, permission or description the inputs do not hold, and decides no exposure (graph mode reason: "the judgement sits in those inputs, not in generation"). No scenario.

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An operation's documentation lacks a required part | `pt.not-ready.api-documentation-incomplete` (existing) | The catalog is not given as complete (guarantee 3) | Complete the documentation through API documentation and generate again |
| An operation has no entry in `permissions.yaml` | `pt.not-ready.permission-entry-missing` (*new*) | The catalog is not given as complete (guarantee 3) | Have the entry added through Permissions catalog maintenance and generate again |
| The MCP generators cannot be run | `pt.provider-unavailable.mcp-generators-unavailable` (*new*) | No catalog is generated; the earlier catalog is not given as current | Restore the generators and generate again |
| The MCP tool catalog is looked for and none has been generated | `pt.not-found.mcp-tool-catalog-not-found` (*new*) | Nothing is changed | Generate it |
| Incomplete or stale inputs are to be rejected in the pipeline | `pt.undecided.ci-rejection-of-stale-documentation` (existing) | Nothing is rejected on an unratified rule | Stop and raise the open question (open question 1) |
| It must be said whether the catalog holds every documented operation or only those Agent tool exposure decides | `pt.undecided.tool-exposure-in-generation` (*new*) | No operation is left out or added on an assumption | Stop and raise the open question (open question 3) |
| The regeneration is to be triggered from the delivery pipeline with no context-map row | `pt.undecided.pipeline-regeneration-handover-not-agreed` (*new*) | Nothing crosses on an unrecorded link; the catalog is regenerated only when asked within this subdomain | Stop and raise the open question (open question 4) |

## Rules enforced

- Guidelines rules 8 and 9 and guide 5 (*Established*): guarantees 1 to 4. No catalog entry restates them.
- Guidelines rule 14 (*Proposed*): shown only as an open question.
- Guarantee 5 rests on the graph's candidate mode.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build`. Proposed; not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/mcp-catalog-generation` | requires | `pt:capability/api-documentation` | Precondition 1: the documentation comes only from API documentation, which names MCP catalog generation among its receivers |
| `pt:capability/mcp-catalog-generation` | requires | `pt:capability/permissions-catalog-maintenance` | Precondition 2: `permissions.yaml` is kept there |
| `pt:capability/mcp-catalog-generation` | requires | `tech:capability/mcp-tool-catalog-generation` | Precondition 3: the generators come from it (row "MCP generators") |

## Links

- Capability entry: [`../capabilities/mcp-catalog-generation.md`](../capabilities/mcp-catalog-generation.md)
- Specification: [`../specifications/mcp-catalog-generation.feature`](../specifications/mcp-catalog-generation.feature)
- Rules: guidelines rules 8, 9 and 14 (`guidelines/product-ontology/README.md`); guide 5 (`guidelines/product-ontology/05-contracts-and-tools.md`)
- Decisions (domain map "Decisions from review", ADR or DDR): none recorded.
- Cross-domain contracts it relies on: [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md), which carries the MCP catalog to Product engineering (its open question 1 can now point here). The Technical Team's row "MCP generators" has no cross-domain contract yet.

## Open questions

1. Whether incomplete or stale inputs are rejected in the pipeline (entry, open question 1).
2. Whether generation is from the contracts or from the OpenAPI documentation (entry, open question 2).
3. Whether the catalog holds only the tools Agent tool exposure decides (entry, open question 3).
4. No row carries the pipeline's trigger into this subdomain (entry, open question 4).
5. No cross-domain contract for the row "MCP generators" (entry, open question 5).
