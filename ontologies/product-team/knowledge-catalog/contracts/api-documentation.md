---
id: pt:catalog/contract/api-documentation
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/api-documentation
graph_nodes: [pt:capability/api-documentation]
sources:
  - pt:catalog/capability/api-documentation
  - pt:catalog/specification/api-documentation
  - pt:catalog/contract/contract-definition
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
---

# API documentation: capability contract

Promises the team, the people who explore its API and the models that pick its tools, that every API operation of the product is documented completely, in step with its approved contract, within eight sentences of description, and that AI-written text is reviewed afterwards. It sits in **Contracts & MCP tool catalog** (Product Team, Product Ontology). Written for `pt:journey/feature-delivery`, stage 2. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved contracts | The obligations each operation realizes | Contracts & MCP tool catalog (Contract definition, `pt:capability/contract-definition`) | no | always |
| The implementation metadata | The operations the product exposes, as implemented, with their annotations | Product engineering (graph relation "implementation of the documented API"; Product engineer) | no | always |
| The documentation tooling | The generators and the documentation standard | API documentation & contract tooling (Technical Team; graph relation). Open: no context-map row carries it here (open question 3) | no | always |
| Explanatory text | The description of an operation, written by AI within set limits | Contracts & MCP tool catalog (graph secondary mode). Open: the limits are not recorded (open question 4) | no | when an operation needs one |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The API documentation | For each operation: purpose, when to use it, inputs and outputs, schemas, return codes, error conditions and a description; human-readable and machine-readable, from the same metadata | Contract and tool curator; Product engineer; MCP catalog generation (`pt:capability/mcp-catalog-generation`) | no |
| The review afterwards | That the Contract and tool curator has reviewed AI-written text | Contract and tool curator | no |

## Preconditions

1. The operations documented realize approved contracts (scenario "The documentation is kept in step with the contracts"; made true by Contract definition).
2. The product's implementation metadata for its operations is available (scenario "Every API operation is documented completely"; guide 5, "Generate the human and machine interfaces").

## Guarantees

1. Every operation's documentation states its purpose, when to use it, its inputs and outputs, their schemas, its return codes and its error conditions (scenario "Every API operation is documented completely"; guide 5, *Established*).
2. The documentation matches the approved contracts and adds no obligation they do not hold (scenario "The documentation is kept in step with the contracts"; guidelines rule 7, *Established*).
3. Each description is at most eight sentences (scenario "An operation's description stays within eight sentences").
4. AI-written explanatory text is reviewed by the Contract and tool curator after it is published (scenario "AI-written explanatory text is reviewed after it is published"; graph mode reason; candidate).
5. The human-readable and machine-readable descriptions come from the same metadata, ready for the MCP catalog to be regenerated (guide 5; guidelines rule 8, *Established*). No scenario.

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An operation is to be documented and no approved contract describes it | `pt.not-ready.contract-not-approved` (*new*, shared with Contract definition) | It is not documented as realizing a contract | Have the contract approved through Contract definition |
| An operation's documentation lacks a required part | `pt.not-ready.api-documentation-incomplete` (*new*) | The documentation is not given as complete (guarantee 1) | Complete the annotations in Product engineering and generate again |
| An operation is looked for and is not documented | `pt.not-found.api-operation-not-found` (*new*) | Nothing is changed | Check which operation is meant |
| The documentation tooling cannot be run | `pt.provider-unavailable.api-documentation-tooling-unavailable` (*new*) | Nothing is published as current | Restore the tooling and generate again |
| The implementation and its contract differ | `pt.undecided.api-documentation-differs-from-contract` (*new*) | The documentation is not given as in step; nothing is assumed about which is right | Stop and raise the open question (open question 2) |
| Missing or stale documentation is to be rejected in the pipeline | `pt.undecided.ci-rejection-of-stale-documentation` (*new*) | Nothing is rejected on an unratified rule | Stop and raise the open question (open question 1) |

## Rules enforced

- Guide 5 and guidelines rules 7 and 8 (*Established*): guarantees 1, 2, 3 and 5. No catalog entry restates them.
- Guidelines rule 14 (*Proposed*): shown only as an open question.
- Guarantee 4 rests on the graph's candidate secondary mode.

## Related capabilities

Edges within `pt:journey/feature-delivery` only. Proposed; not in a graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/api-documentation` | requires | `pt:capability/contract-definition` | Precondition 1: the documentation is kept in step with approved contracts, which come only from Contract definition |

## Links

- Capability entry: [`../capabilities/api-documentation.md`](../capabilities/api-documentation.md)
- Specification: [`../specifications/api-documentation.feature`](../specifications/api-documentation.feature)
- Rules: guidelines rules 7, 8 and 14 (`guidelines/product-ontology/README.md`); guide 5 (`guidelines/product-ontology/05-contracts-and-tools.md`)
- Decisions: none recorded.
- Cross-domain contracts it relies on: none. Whether the documentation travels on [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md) is open (its open question 3).

## Open questions

1. Whether missing or stale documentation is rejected in the pipeline (entry, open question 1).
2. Which source wins when implementation metadata and the contract differ (entry, open question 2).
3. No row carries the Technical Team's documentation tooling into this subdomain (entry, open question 3).
4. The limits on AI-written text and the timing of the review afterwards (entry, open question 4).
5. The implementation metadata comes from Product engineering by no recorded row: the only row between the two runs from Contracts & MCP tool catalog to Product engineering.
