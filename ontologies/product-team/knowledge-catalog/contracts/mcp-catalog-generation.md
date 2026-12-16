---
id: pt:catalog/contract/mcp-catalog-generation
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 19)
  - tech:catalog/policy/engineering-principles-security
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/policy/engineering-principles-ai
---

# MCP catalog generation: capability contract

Promises Product engineering, and the product's AI agent through it, that the MCP tool catalog is generated in the delivery pipeline, after implementation, from `OpenAPI.yaml` and `permissions.yaml` with the Technical Team's generators; that it holds every documented operation, from which Agent tool exposure selects a subset for the product's agent; that it is regenerated whenever an operation changes; that an operation with a missing input is left out, named and the catalog marked incomplete; that stale inputs are reported to the team's release decision rather than stopping generation; and that it is never offered as a substitute for authorization. It sits in **Contracts & MCP tool catalog** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 20. The grouping of inputs and outputs, and the name "generation result", are *Proposed*. Decided 7 December 2026: steward survey, Product Ontology 7, 8, 10 and 19.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The API documentation | `OpenAPI.yaml`, generated from the implementation: for each operation, purpose, when to use it, inputs and outputs, schemas, return codes, error conditions and description, machine-readable (Product Ontology 7) | Contracts & MCP tool catalog (API documentation, `pt:capability/api-documentation`) | no | always |
| The permissions | `permissions.yaml`: the permissions each operation requires, defined before exposure (Product Ontology 7) | Contracts & MCP tool catalog (Permissions catalog maintenance, `pt:capability/permissions-catalog-maintenance`) | no | always |
| The MCP generators | The generator version the team has adopted as a pipeline step | MCP tool generation (Technical Team; row "MCP generators"), offered by CI/CD practices (Product Ontology 19) | no | always |
| That an operation has changed | A change to an operation's behaviour, contract, schema, permissions or suitability | Delivery pipeline (DevOps), as a pipeline run that regenerates the catalog, on the two-way row DevOps and Contracts & MCP tool catalog (third open register, pt3-043.8, 10 December 2026; drawn by the cartographer in that apply) | no | for regeneration |
| The capability contracts | The contracts an operation's documentation must be in step with | Contracts & MCP tool catalog (Contract definition) | no | to report staleness (Product Ontology 8) |
| A warning of a faulty generator version | That a generator version the team uses is faulty, with the risk and a workaround | *Proposed:* MCP tool generation (Technical Team). Open: whether the row "MCP generators" carries it | no | when one is issued (Product Ontology 19) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The MCP tool catalog | Every documented operation's tool, each with its documentation and required permission; the product's agent is offered the subset Agent tool exposure selects | Product engineering (row "contracts, MCP catalog"); Product engineer; Contract and tool curator | no |
| The lexicon | The terms the catalog's tools use, generated with the catalog (Product Ontology 7) | Product engineering; Contract and tool curator | no |
| The generation result | Whether the catalog is complete; which operations were left out for a missing input; which inputs are stale | Contract and tool curator; the team's release decision (Release planning and rollback, DevOps), back on the same two-way row (pt3-043.8) | no |

## Preconditions

1. The operations are implemented and `OpenAPI.yaml` documents them (scenario "The MCP tool catalog is generated from the API documentation and the permissions"; made true by API documentation; Product Ontology 7).
2. `permissions.yaml` lists the permissions of the operations to be generated (same scenario; made true by Permissions catalog maintenance; guidelines rule 8). An operation without an entry is left out, not generated (guarantee 3).
3. The Technical Team's MCP generators are available to the team as a pipeline step (same scenario; row "MCP generators"; guide 5: "The Technical Team provides the generators ... each Product Team runs them in its own pipelines").

## Guarantees

1. Every documented operation with its inputs has a tool carrying its documentation and the permission it requires, from the same inputs (scenario "The MCP tool catalog is generated from the API documentation and the permissions"; guide 5, *Established*).
2. When an operation's behaviour, contract, schema or permissions change, the catalog is regenerated automatically in the delivery pipeline (scenario "The catalog is regenerated when an operation changes"; guide 5, "Keep the MCP catalog in sync", *Established*).
3. An operation that lacks complete documentation or a permission entry is left out, the generation result names it, the catalog is marked incomplete, and the other operations are generated as usual (scenario "An operation with a missing input is left out and named"; guidelines rule 8, *Established*; Product Ontology 8).
4. The catalog is never offered as access control: authorization is enforced when a tool runs (scenario "The tool catalog does not replace authorization"; guidelines rule 9, *Established*).
5. Generation decides no exposure (Product Ontology 7), and *Proposed:* adds no tool, permission or description the inputs do not hold (graph mode reason: "the judgement sits in those inputs, not in generation"). No scenario.
6. The catalog holds every documented operation, not only the exposed ones; exposure selects a subset of it for the product's AI agent (scenario "The catalog holds every documented operation, whatever is exposed to the agent"; Product Ontology 7).
7. An input out of step with its capability contract or with the OpenAPI document is reported as stale in the generation result and goes to the team's release decision; generation is not stopped on it unless an approved standard, or a check the team adopted into its own pipeline, makes it blocking (scenario "A stale input is reported to the team, not rejected by the tooling"; Product Ontology 8 and 10).
8. The lexicon is generated with the catalog (scenario "The MCP tool catalog is generated from the API documentation and the permissions"; Product Ontology 7).
9. When a generator version the team uses is reported faulty, the team decides when to move to the corrected version; moving is advised, not required (scenario "A faulty generator version is the team's to weigh"; Product Ontology 19).

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; codes marked *to be defined* are listed in the survey knock-on notes.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An operation's documentation lacks a required part | `pt.not-ready.api-documentation-incomplete` (existing) | The operation is left out and named; the catalog is marked incomplete (guarantee 3) | Complete the documentation through API documentation and generate again |
| An operation has no entry in `permissions.yaml` | `pt.not-ready.permission-entry-missing` | The operation is left out and named; the catalog is marked incomplete (guarantee 3) | Have the entry added through Permissions catalog maintenance and generate again |
| *Proposed.* The MCP generators cannot be run | `pt.provider-unavailable.mcp-generators-unavailable` | No catalog is generated; the earlier catalog is not given as current | Restore the generators and generate again |
| *Proposed.* The MCP tool catalog is looked for and none has been generated | `pt.not-found.mcp-tool-catalog-not-found` | Nothing is changed | Generate it |
| An input is out of step with its capability contract or the OpenAPI document | `pt.not-ready.generation-input-stale` | Reported as a finding; generation is not stopped unless a blocking check applies (guarantee 7) | Bring the input into step, or weigh the finding at the release decision |

## Rules enforced

- Guidelines rules 8 and 9 and guide 5 (*Established*): guarantees 1 to 4. No catalog entry restates them.
- Guidelines rule 14 (*Proposed*): reports only, under guarantee 7; rejection in the pipeline needs an approved standard or the team's own adopted check (Product Ontology 10).
- Guarantee 5 rests on the graph's candidate mode.
- Engineering principles EP-SEC-06, EP-SEC-13, EP-OPS-06 and EP-AI-08 (approved standards, 15 December 2026; `tech:catalog/policy/engineering-principles-security`, `tech:catalog/policy/engineering-principles-delivery`, `tech:catalog/policy/engineering-principles-ai`).

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build`. All four are typed edges in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/mcp-catalog-generation` | requires | `pt:capability/api-documentation` | Precondition 1: the documentation comes only from API documentation, which names MCP catalog generation among its receivers |
| `pt:capability/mcp-catalog-generation` | requires | `pt:capability/permissions-catalog-maintenance` | Precondition 2: `permissions.yaml` is kept there |
| `pt:capability/mcp-catalog-generation` | requires | `tech:capability/mcp-tool-catalog-generation` | Precondition 3: the generators come from it (row "MCP generators") |
| `pt:capability/mcp-catalog-generation` | requires | `pt:capability/feature-implementation` | Precondition 1: generated after implementation (Product Ontology 7) |

## Links

- Capability entry: [`../capabilities/mcp-catalog-generation.md`](../capabilities/mcp-catalog-generation.md)
- Specification: [`../specifications/mcp-catalog-generation.feature`](../specifications/mcp-catalog-generation.feature)
- Rules: guidelines rules 8, 9 and 14 (`guidelines/product-ontology/README.md`); guide 5 (`guidelines/product-ontology/05-contracts-and-tools.md`)
- Decisions: steward survey, Product Ontology 7, 8, 10 and 19 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md), which carries the MCP catalog to Product engineering (its open question 1 can now point here). The Technical Team's row "MCP generators" is carried by `tech:catalog/contract/mcp-tool-generation-to-contracts-mcp-tool-catalog-mcp-generators`; it does not yet carry a faulty-version warning.

## Open questions

1. *Decided* (Product Ontology 8 and 10): missing inputs leave the operation out and mark the catalog incomplete; stale inputs are reported to the release decision; only an approved standard or a check the team adopts blocks.
2. *Decided* (Product Ontology 7): generation is from `OpenAPI.yaml` and `permissions.yaml`, after implementation; the capability contracts are what staleness is measured against.
3. *Decided* (Product Ontology 7): the catalog holds every documented operation; exposure selects a subset.
4. *Decided* (third open register, pt3-043.8, 10 December 2026): a two-way row DevOps and Contracts & MCP tool catalog carries the pipeline run that regenerates the MCP tool catalog, and the generation result back (operations left out, catalog marked incomplete); basis Product Ontology 7 and 8. `pt.undecided.pipeline-regeneration-handover-not-agreed` retires once the row is drawn. Its cross-domain contract is [`devops-to-contracts-mcp-tool-catalog-mcp-catalog-regeneration.md`](devops-to-contracts-mcp-tool-catalog-mcp-catalog-regeneration.md) (draft, fourth open register, pt4-035); no event id is named for it.
5. Whether a warning of a faulty generator version travels the row "MCP generators": its cross-domain contract leaves it open (its Owner section).
