---
id: pt:catalog/contract/permissions-catalog-maintenance
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/permissions-catalog-maintenance
graph_nodes: [pt:capability/permissions-catalog-maintenance]
sources:
  - pt:catalog/capability/permissions-catalog-maintenance
  - pt:catalog/specification/permissions-catalog-maintenance
  - pt:catalog/contract/contract-definition
  - pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - bss:catalog/policy/access-follows-access-policy
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Ontology 10)
  - tech:catalog/policy/engineering-principles-security
  - tech:catalog/policy/engineering-principles-delivery
  - tech:catalog/policy/engineering-principles-ai
---

# Permissions catalog maintenance: capability contract

Promises the team, Product engineering and the generation of the MCP tool catalog that `permissions.yaml` lists the permissions every operation of an approved contract requires, each described so a person can review it, that no change stands until the Contract and tool curator approves it, and that the record never grants access. It sits in **Contracts & MCP tool catalog** (Product Team, Product Ontology). Written for `pt:journey/existing-product-ontology-build`, stage 19. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved contracts | Capability and cross-domain contracts that stand, with their operations | Contracts & MCP tool catalog (Contract definition, `pt:capability/contract-definition`) | no | always |
| The operations the product exposes | Each API operation, as documented | *Proposed:* Product engineering and API documentation (`pt:capability/api-documentation`). Open: no row carries operations back from Product engineering (open question 2) | no | for an existing product, always |
| The approval | That the Contract and tool curator approves a derived permission or change | Contract and tool curator (`pt:role/contract-and-tool-curator`) | no | always, before a change stands |
| *Proposed.* The permissions file tooling | The Technical Team's tooling for the permissions file | Technical Team (`tech:capability/permissions-file-tooling`). Open: which row carries it (open question 6) | no | open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A proposed permissions change | The permissions derived for an operation, or a change to them, not yet approved | Contract and tool curator | no |
| The permissions record | `permissions.yaml`: for each operation, the permissions it requires, each with a description a person can review | Contracts & MCP tool catalog, for MCP catalog generation (`pt:capability/mcp-catalog-generation`); Product engineer (`pt:role/product-engineer`), who enforces it in code, on the row "contracts, MCP catalog" (row 74; third open register, pt3-043.7, 10 December 2026) | no |
| Operations lacking an entry | The operations that have no permissions entry, as a finding | Contract and tool curator; the team's release decision (Product Ontology 10) | no |
| Access capabilities | Job-shaped bundles of recorded permissions, kept with the record (Product Ontology 7) | Contracts & MCP tool catalog; Agent tool exposure and Product engineering read them | no |
| The permissions record, for exposure | Which operations have approved entries, so exposure selects only from them | Agent tool exposure (`pt:capability/agent-tool-exposure`; Product Ontology 7) | no |

## Preconditions

1. The contract an operation carries is approved (`pt:capability/contract-definition`, guarantee 2; scenario "The permissions each operation requires are recorded once approved").
2. Before a change stands: the Contract and tool curator has approved it (graph mode reason; scenarios "The permissions each operation requires are recorded once approved" and "A proposed change to the permissions does not stand until it is approved").

## Guarantees

1. For each operation of an approved contract, `permissions.yaml` lists the permissions it requires, each with a description a person can review (scenario "The permissions each operation requires are recorded once approved"; guide 8, step 22).
2. No change to the record stands until the Contract and tool curator approves it, whoever or whatever derived it (scenario "A proposed change to the permissions does not stand until it is approved").
3. An operation with no entry is reported as lacking one and never treated as needing no permission (scenario "An operation with no permissions entry is reported as a gap"; guidelines rule 8, *Established*).
4. When an operation's behaviour, contract or permissions change, its entry is brought into step once approved (scenario "A changed operation has its permission entry brought into step"; guide 5, *Established*).
5. The record grants nobody access; authorization is enforced when an operation runs, and a filtered list of tools is not access control (scenario "Recording a permission grants nobody access"; guidelines rule 9, *Established*).
6. Permissions are recorded before exposure: an operation without an approved entry is not available for exposure to the product's AI agent (scenario "Permissions are recorded before any exposure to the product's AI agent"; Product Ontology 7).
7. Access capabilities are kept with the record, name only permissions it holds, and stand only once the Contract and tool curator approves them (scenario "Access capabilities bundle recorded permissions"; Product Ontology 7).
8. A missing or stale entry is reported to the team's release decision; it stops a release only if an approved standard, or a check the team adopted into its own pipeline, makes it blocking (scenario "A missing entry is a finding for the team's release decision"; Product Ontology 10).

## Error behaviour

Codes marked *new* are reported in the run's notes for the team's `errors.md`; the others exist there.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Permissions are to be recorded for a contract that has not been approved | `pt.not-ready.contract-not-approved` | Nothing is recorded for it (precondition 1) | Take the contract to the Contract and tool curator |
| *Proposed.* An operation is looked for and is not documented | `pt.not-found.api-operation-not-found` | Nothing is recorded for it | Check which operation is meant |
| A derived permission or change is to stand and has not been approved | `pt.not-ready.permissions-change-not-approved` (*new*) | The record is unchanged (guarantee 2) | Take it to the Contract and tool curator |
| The Contract and tool curator declines a proposed change | `pt.declined.permissions-change-not-accepted` (*new*) | The record is unchanged | Correct the proposal and propose it again |
| An operation has no entry in the record | `pt.not-ready.operation-permission-entry-missing` (*new*) | The operation is reported, not treated as needing no permission (guarantee 3) | Derive and propose its entry |
| The record is to be used to grant access, or a filtered tool list is offered as access control | `pt.not-permitted.permission-record-grants-no-access` (*new*) | No access is granted by the record (guarantee 5) | Enforce authorization when the operation runs; grants follow the access policy |
| An access capability names a permission the record does not hold | `pt.not-ready.access-capability-permission-not-recorded` | The access capability does not stand (guarantee 7) | Record the permission first, or correct the bundle |

## Rules enforced

- `pt:catalog/policy/catalog-updated-before-behavior-changes`: precondition 1 (permissions follow approved contracts, which follow the catalog).
- `bss:catalog/policy/access-follows-access-policy`: guarantee 5 (the record grants nothing; grants rest on access policy).
- Engineering principles EP-SEC-05, EP-SEC-06, EP-OPS-06, EP-AI-03 and EP-AI-12 (approved standards, 15 December 2026; `tech:catalog/policy/engineering-principles-security`, `tech:catalog/policy/engineering-principles-delivery`, `tech:catalog/policy/engineering-principles-ai`).

Recorded statements the contract shows, without adding a rule: guidelines rules 8 and 9 and guide 5 (*Established*), guarantees 3 to 5; graph mode reason, guarantee 2.

## Related capabilities

Edges within `pt:journey/existing-product-ontology-build` only. All five are typed edges in the graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/permissions-catalog-maintenance` | requires | `pt:capability/contract-definition` | Precondition 1: permissions are recorded only for operations of an approved contract (graph mode reason, "derive required permissions from the contracts"; stage 18 before 19) |
| `pt:capability/permissions-catalog-maintenance` | parallel_with | `pt:capability/api-documentation` | Both at stage 19 with no order given |
| `pt:capability/permissions-catalog-maintenance` | parallel_with | `tech:capability/permissions-file-tooling` | Both at stage 19 with no order given; the tooling's row is open (open question 6) |
| `pt:capability/mcp-catalog-generation` | requires | `pt:capability/permissions-catalog-maintenance` | The MCP catalog is generated from `OpenAPI.yaml` and `permissions.yaml` (guide 5, *Established*; Product Ontology 7); stage 19 before 20 |
| `pt:capability/agent-tool-exposure` | requires | `pt:capability/permissions-catalog-maintenance` | Guarantee 6: permissions come first (Product Ontology 7) |

## Links

- Capability entry: [`../capabilities/permissions-catalog-maintenance.md`](../capabilities/permissions-catalog-maintenance.md)
- Specification: [`../specifications/permissions-catalog-maintenance.feature`](../specifications/permissions-catalog-maintenance.feature)
- Rules: [`../policies/catalog-updated-before-behavior-changes.md`](../policies/catalog-updated-before-behavior-changes.md); [`access-follows-access-policy`](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md)
- Decisions: steward survey, Product Ontology 7 and 10 (`ontologies/product-team/domain-models/decisions-steward-survey.md`).
- Cross-domain contracts it relies on: [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md), which carries the record (open question 2, decided). No row links this subdomain with Business Support's Identity & access management.

## Open questions

1. *Decided* (Product Ontology 7): access capabilities sit here (guarantee 7); the lexicon sits in MCP catalog generation. No tool operation records an access capability yet.
2. *Decided* for the first half (third open register, pt3-043.7, 10 December 2026): `permissions.yaml` travels to Product engineering on row 74, "contracts, MCP catalog"; it is part of what the code is built to, and the MCP catalog is generated from it after implementation (Product Ontology 7). `pt.undecided.permissions-record-route-to-product-engineering` retires with no replacement. Still open: whether operations come back from Product engineering by any row.
3. No context-map row links Contracts & MCP tool catalog with Identity & access management, although Business Support's journey on scoping an agent's access uses this record.
4. Whether permissions are derived from the contracts or from the implementation, and which wins for an existing product when they differ.
5. Whether a permission that touches personal data needs a review by Data Management & Security before approval.
6. Which Technical Team row carries the permissions file tooling.
