---
id: pt:catalog/contract/contract-definition
status: accepted
steward: pt:role/contract-and-tool-curator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/contract-definition
graph_nodes: [pt:capability/contract-definition]
sources:
  - pt:catalog/capability/contract-definition
  - pt:catalog/specification/contract-definition
  - pt:catalog/policy/catalog-updated-before-behavior-changes
  - tech:catalog/policy/engineering-principles-delivery
  - pt:catalog/contract/feature-implementation
  - pt:catalog/contract/contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - guidelines/product-ontology/05-contracts-and-tools.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 3)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)
---

# Contract definition: capability contract

Promises the team, and Product engineering in particular, that every capability and cross-domain contract it builds to enforces only approved catalog rules, adds none of its own, follows the catalog when meaning changes, stands only once the Contract and tool curator has approved it, and realizes only links the context maps carry. It sits in **Contracts & MCP tool catalog** (Product Team, Product Ontology). Written for `pt:journey/feature-delivery`, stage 2. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved rules to enforce | The approved catalog entries (rules, scenarios) for a capability or a link | Catalog stewardship & change control (row "rules to enforce"); Catalog steward (graph contributing role) | no | always |
| That approved meaning has changed | The catalog entries changed, and the impact report | Catalog change control and Change impact tracing (`pt:capability/change-impact-tracing`) | no | when an existing contract is maintained |
| The context-map link | The row a cross-domain contract realizes, as both maps state it | The team's context map (and the other team's, when the link crosses teams) | no | for a cross-domain contract |
| The contract template | The form a contract follows | Specification & contract methods (Technical Team). An optional input the team fits to its own choices; it binds only once approved as a standard in Standards (Product Development 3). *Proposed:* Open: the row lands in Catalog stewardship & change control (open question 1) | no | when the team adopts it |
| The approval or decline | That the Contract and tool curator approves or declines a drafted contract | Contract and tool curator | no | always, before a contract stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted contract | A capability or cross-domain contract, not yet standing | Contract and tool curator | no |
| The approved contract | A contract that stands, linked to its capability, scenarios and rules | Product engineering (row "contracts, MCP catalog"; [cross-domain contract](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md)); Contracts & MCP tool catalog (API documentation, permissions, MCP catalog generation) | no |
| *Proposed.* A missing link | That a hand-over between domains has no context-map row | Open: the steward of the team's context map | no |

## Preconditions

1. The rules a contract makes enforceable are approved in the catalog (scenarios "A contract makes approved catalog rules enforceable and adds none of its own" and "A rule not yet approved in the catalog is not made enforceable"; made true by Meaning approval and Catalog change control).
2. When meaning changes: the catalog has been updated before the contract (scenario "A contract follows the catalog when meaning changes"; `pt:catalog/policy/catalog-updated-before-behavior-changes`).
3. *Proposed.* For a cross-domain contract: a context-map link carries what crosses (scenario "A cross-domain contract is written only for a link the context maps carry").

## Guarantees

1. Each obligation in a contract points to an approved rule or scenario, and the contract adds no rule of its own (scenario "A contract makes approved catalog rules enforceable and adds none of its own"; guide 5, *Established*).
2. No contract stands without the Contract and tool curator's approval, and Product engineering does not build to a contract that does not stand (scenario "A contract stands only once the Contract and tool curator has approved it").
3. A proposal or draft rule is never made an obligation (scenario "A rule not yet approved in the catalog is not made enforceable").
4. A contract is updated after the catalog, never before it (scenario "A contract follows the catalog when meaning changes").
5. *Proposed.* No cross-domain contract is written for a link the context maps do not carry; the missing link is raised instead (scenario "A cross-domain contract is written only for a link the context maps carry").
6. It builds no code and imposes no domain's internal model on another: APIs and events realize contracts; they do not define their semantics (guidelines rule 7, *Established*; guide 5). No scenario.

## Error behaviour

Every code is defined in the team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A rule to be made enforceable is not approved in the catalog, or the catalog has not been updated for a change | `pt.not-ready.contract-rule-not-approved` | It is not made an obligation (guarantees 3 and 4) | Take it to Meaning approval and Catalog change control |
| A drafted contract is to stand, or be built to, and has not been approved | `pt.not-ready.contract-not-approved` | It does not stand (guarantee 2) | Take it to the Contract and tool curator |
| The Contract and tool curator declines a drafted contract | `pt.declined.contract-not-accepted` | It does not stand | Change it and propose it again |
| *Proposed.* A contract is looked for and none exists | `pt.not-found.contract-not-found` | Nothing is changed | Check which capability or link is meant, or have one drafted |
| A contract is to state a rule the catalog does not hold | `pt.not-permitted.contract-adds-no-rule` | No rule is added (guarantee 1) | Take the rule to the catalog first |
| *Proposed.* A cross-domain contract is asked for a hand-over no context-map row carries | `pt.undecided.cross-domain-link-not-in-context-map` | None is written (guarantee 5) | Stop and raise the open question with the owners of the maps |
| *Proposed.* A contract change is incompatible with what Product engineering has built | `pt.undecided.incompatible-contract-change` | The change stands as approved; nothing else is assumed | Stop and raise the open question (open question 2) |

## Rules enforced

- `pt:catalog/policy/catalog-updated-before-behavior-changes`: preconditions 1 and 2, guarantees 3 and 4.
- Guide 5, "Backend contracts", and guidelines rule 7 (*Established*): guarantees 1 and 6. No catalog entry restates them.
- Context-map design rule "between domains, only agreed messages cross" (`CLAUDE.md`): precondition 3 and guarantee 5.
- Guarantee 2 rests on the specification's scenario "A contract stands only once the Contract and tool curator has approved it" (decided, approval round 5c), not on a catalog rule.
- `tech:catalog/policy/engineering-principles-delivery` (EP-OPS-01, EP-OPS-02, EP-OPS-03): they govern this capability in the graph and the specification; which term each enforces is open.

## Related capabilities

Edges within `pt:journey/feature-delivery` only, as in the Product Team graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/catalog-change-control` | precedes | `pt:capability/contract-definition` | Same stage; guide 3 orders the catalog before the contracts (reported also in the Catalog change control contract) |
| `pt:capability/feature-implementation` | requires | `pt:capability/contract-definition` | Feature implementation's precondition 2: behaviour is built only once the approved contracts describe it, and approved contracts come only from this capability |
| `pt:capability/api-documentation` | requires | `pt:capability/contract-definition` | API documentation is kept in step with the approved contracts (reported in its contract) |

## Links

- Capability entry: [`../capabilities/contract-definition.md`](../capabilities/contract-definition.md)
- Specification: [`../specifications/contract-definition.feature`](../specifications/contract-definition.feature)
- Rules: [`../policies/catalog-updated-before-behavior-changes.md`](../policies/catalog-updated-before-behavior-changes.md); guidelines rules 2 and 7 (`guidelines/product-ontology/README.md`); [`engineering-principles-delivery`](../../../technical/knowledge-catalog/policies/engineering-principles-delivery.md) (EP-OPS-01, EP-OPS-02, EP-OPS-03)
- Decisions: steward survey, Product Development 3 (confirmations of 10 December 2026, point 16): the Technical Team's contract template is an optional input the team fits to its own choices; it binds only once approved as a standard in Standards. Nothing is required on the template's own authority, and `pt.undecided.contract-template-binding` is no longer raised.
- Cross-domain contracts it relies on: [`contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog`](contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md) (owned by this subdomain).

## Open questions

1. The template's route: graph to this capability, context-map row to Catalog stewardship & change control (entry, open question 2).
2. What follows an incompatible contract change (entry, open question 3).
3. Whether a contract binding another domain needs more than the curator's approval (entry, open question 4).
4. How a missing context-map link is raised and to whom (entry, open question 5).
