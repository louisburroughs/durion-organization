---
id: pt:catalog/contract/api-documentation
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/api-documentation
graph_nodes: [pt:capability/api-documentation]
sources:
  - pt:catalog/capability/api-documentation
  - pt:catalog/specification/api-documentation
  - pt:catalog/contract/contract-definition
  - tech:catalog/policy/engineering-principles-architecture
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
---

# API documentation: capability contract

Promises the team, the people who explore its API and the models that pick its tools, that every API operation of the product is documented completely, in step with its approved contract, within eight sentences of description, and that AI-written text is reviewed afterwards. It sits in **Contracts & MCP tool catalog** (Product Team, Product Ontology). Written for `pt:journey/feature-delivery`, stage 2. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved contracts | The obligations each operation realizes | Contracts & MCP tool catalog (Contract definition, `pt:capability/contract-definition`) | no | always |
| The implementation metadata | The operations the product exposes, as implemented, with their annotations | *Proposed:* Product engineering (graph relation "implementation of the documented API"; Product engineer). Open: no recorded row (open question 3) | no | always |
| The documentation tooling | The generators and, where one is maintained, the documentation standard; without one, guide 5 applies (Product Ontology 8) | *Proposed:* API documentation & contract tooling (Technical Team; graph relation). Open: no context-map row carries it here (open question 1) | no | the generators always; the standard when maintained |
| *Proposed.* Explanatory text | The description of an operation, written by AI within set limits | Contracts & MCP tool catalog (graph secondary mode). Open: the limits are not recorded (open question 2) | no | when an operation needs one |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The API documentation | For each operation: purpose, when to use it, inputs and outputs, schemas, return codes, error conditions and a description; human-readable and machine-readable, from the same metadata | Contract and tool curator; Product engineer; MCP catalog generation (`pt:capability/mcp-catalog-generation`) | no |
| *Proposed.* The review afterwards | That the Contract and tool curator has reviewed AI-written text | Contract and tool curator | no |

## Preconditions

1. The operations documented realize approved contracts (scenario "The documentation is kept in step with the contracts"; made true by Contract definition).
2. The product's implementation metadata for its operations is available (scenario "Every API operation is documented completely"; guide 5, "Generate the human and machine interfaces").

## Guarantees

1. Every operation's documentation states its purpose, when to use it, its inputs and outputs, their schemas, its return codes and its error conditions (scenario "Every API operation is documented completely"; guide 5, *Established*).
2. The documentation matches the approved contracts and adds no obligation they do not hold (scenario "The documentation is kept in step with the contracts"; guidelines rule 7, *Established*).
3. Each description is at most eight sentences (scenario "An operation's description stays within eight sentences").
4. *Proposed.* AI-written explanatory text is reviewed by the Contract and tool curator after it is published (scenario "AI-written explanatory text is reviewed after it is published"; graph mode reason; candidate).
5. The human-readable and machine-readable descriptions come from the same metadata, ready for the MCP catalog to be regenerated (guide 5; guidelines rule 8, *Established*). No scenario.
6. Where no Technical Team documentation standard is maintained, the documentation is written to guide 5 and not held back (scenario "Documentation goes on to guide 5 when no Technical standard is maintained"; Product Ontology 8).
7. Documentation out of step with its capability contract or with the OpenAPI document is reported as stale to the team's release decision; it stops a release only if an approved standard, or a check the team adopted into its own pipeline, makes it blocking (scenario "Stale documentation is a finding for the team's release decision"; Product Ontology 8 and 10).
8. The documentation is generated from the implementation metadata (the OpenAPI document) and checked against the approved contracts. Where the two differ, the difference is a finding in the pre-release report from Catalog stewardship & change control, not a stop (third open register, pt3-043.4, 10 December 2026; guide 5; Product Ontology 8, 10 and 11). No scenario beyond the stale-documentation one.

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An operation is to be documented and no approved contract describes it | `pt.not-ready.contract-not-approved` (shared with Contract definition) | It is not documented as realizing a contract | Have the contract approved through Contract definition |
| An operation's documentation lacks a required part | `pt.not-ready.api-documentation-incomplete` | The documentation is not given as complete (guarantee 1) | Complete the annotations in Product engineering and generate again |
| *Proposed.* An operation is looked for and is not documented | `pt.not-found.api-operation-not-found` | Nothing is changed | Check which operation is meant |
| *Proposed.* The documentation tooling cannot be run | `pt.provider-unavailable.api-documentation-tooling-unavailable` | Nothing is published as current | Restore the tooling and generate again |
| An operation's documentation is out of step with its capability contract or the OpenAPI document, including where the implementation and its contract differ | `pt.not-ready.generation-input-stale` | Reported as a finding; nothing is rejected unless a blocking check applies (guarantees 7 and 8) | Bring it into step, or weigh the finding at the release decision |
| A check the team adopted as blocking fails on a difference | `pt.declined.blocking-check-failed` | The release does not go ahead on the documentation as it is (guarantee 7) | Bring the documentation and the contract into step |

## Rules enforced

- Guide 5 and guidelines rules 7 and 8 (*Established*): guarantees 1, 2, 3 and 5. No catalog entry restates them.
- Guidelines rule 14 (*Proposed*): reports only, under guarantee 7; rejection needs an approved standard or the team's own adopted check (Product Ontology 10).
- Guarantee 4 rests on the graph's candidate secondary mode and a @proposed scenario (approval round 5c).
- `tech:catalog/policy/engineering-principles-architecture` (EP-ARC-03): it governs this capability in the graph and the specification; which term it enforces is open.

## Related capabilities

Edges of `pt:journey/feature-delivery` and `pt:journey/contract-change-implementation`, as in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/api-documentation` | requires | `pt:capability/contract-definition` | Precondition 1: the documentation is kept in step with approved contracts, which come only from Contract definition |
| `pt:capability/api-documentation` | precedes | `tech:capability/documentation-and-permissions-checks` | Stage 4 before stage 5 of the contract-change journey: the checks run after the documentation update and before deployment (Technical steward survey, Delivery Practices & Tooling 5) |

## Links

- Capability entry: [`../capabilities/api-documentation.md`](../capabilities/api-documentation.md)
- Specification: [`../specifications/api-documentation.feature`](../specifications/api-documentation.feature)
- Rules: guidelines rules 7, 8 and 14 (`guidelines/product-ontology/README.md`); guide 5 (`guidelines/product-ontology/05-contracts-and-tools.md`); [`engineering-principles-architecture`](../../../technical/knowledge-catalog/policies/engineering-principles-architecture.md) (EP-ARC-03)
- Decisions: steward survey, Product Ontology 8 and 10 (`ontologies/product-team/domain-models/decisions-steward-survey.md`): guarantees 6 and 7. Third open register, pt3-043.4, 10 December 2026: the documentation is generated from the implementation metadata and checked against the contracts; a difference is a finding, not a stop (guarantee 8); `pt.undecided.api-documentation-differs-from-contract` retires with no replacement, and the graph's mode reason is to read "generated from the implementation metadata and checked against the contracts".
- Cross-domain contracts it relies on: none. Whether the documentation travels on [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md) is open (its open question 3).

## Open questions

1. No row carries the Technical Team's documentation tooling into this subdomain (entry, open question 3).
2. The limits on AI-written text and the timing of the review afterwards (entry, open question 4).
3. The implementation metadata comes from Product engineering by no recorded row: the only row between the two runs from Contracts & MCP tool catalog to Product engineering.
