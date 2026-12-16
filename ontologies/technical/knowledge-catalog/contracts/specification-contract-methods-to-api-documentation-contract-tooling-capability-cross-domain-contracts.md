---
id: tech:catalog/contract/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts
status: accepted
steward: tech:role/specification-practice-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/specification-contract-methods
  to: tech:subdomain/api-documentation-contract-tooling
  carries: "capability & cross-domain contracts"
  maps: [ontologies/technical/domain-models/context-map.md]
graph_nodes: [tech:subdomain/specification-contract-methods, tech:subdomain/api-documentation-contract-tooling]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/technical/knowledge-graph/graph.yaml, ontologies/technical/domain-models/journey-map.md, tech:catalog/capability/capability-and-cross-domain-contract-method, tech:catalog/contract/capability-and-cross-domain-contract-method, tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies, guidelines/product-ontology/05-contracts-and-tools.md]
---

# Specification & contract methods to API documentation & contract tooling, capability and cross-domain contracts: cross-domain contract

Promises API documentation & contract tooling the approved method and templates for capability and cross-domain contracts, so that the tooling that turns contracts into documented APIs and checks their compatibility works from the same form that Product Teams write their contracts in; and promises that nothing on this link hands over a product's contracts, which stay with each Product Team.

## Context-map link realized

- Technical Team context map, section 1: "Specification & contract methods | API documentation & contract tooling | capability & cross-domain contracts | Contracts become documented APIs" (`ontologies/technical/domain-models/context-map.md`).

The link is inside the Technical Team, between two domains (Knowledge Engineering and Delivery Practices & Tooling), so it appears in one map. Section 2 gives the coupling: "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling | Customer–supplier | Ontology checks, contracts, MCP generation and standards all end up as pipeline tooling". The graph relation is "conversion of contracts into documented APIs" (`tech:capability/capability-and-cross-domain-contract-method` to `tech:subdomain/api-documentation-contract-tooling`).

## Owner

Specification & contract methods (Technical Team, Knowledge Engineering) owns the meaning of the contract method and templates. API documentation & contract tooling (Technical Team, Delivery Practices & Tooling) is its customer: it owns the upkeep of the approved API documentation standard (EP-OPS-06), with its template and examples, the generation of `OpenAPI.yaml` and the contract compatibility checks (Technical domain map). (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capability: `tech:capability/capability-and-cross-domain-contract-method`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The contract method and templates | How capability contracts and cross-domain contracts are written, with the error scheme | no | Once the Specification practice coach has approved them (capability contract, precondition 1) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* What contract tooling needs to read | What the tooling must find in a contract to document and check it | no | Open: `tech:journey/specification-method-release`, stage 4 ("Alignment with contract tooling") names the API contract steward with the coach, but the context-map row runs one way |

## Permitted interactions

Kind of interface: an **agreed message** between two domains in a customer–supplier relationship (Technical context map, section 2; design principle 4, "Between domains, only agreed messages cross").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Specification & contract methods | Make the approved method and templates available to the tooling; say which guideline each follows | Hand over or change a product's contracts (each Product Team holds its own); set OpenAPI documentation standards or compatibility rules |
| API documentation & contract tooling | Build its documentation and compatibility tooling to read contracts in the approved form | Treat a draft as the method; change the method or templates |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Capability contract | Product Team | |
| Cross-domain contract | Product Team | |
| Contract method | Technical | Existing entry |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The tooling relies on a drafted method the coach has not approved | `tech.not-ready.specification-method-not-approved` | Works from the approved method; waits for the revision |
| *Proposed.* The tooling asks for the method and none has been approved | `tech.not-found.specification-method-not-found` | Works from guide 5 |
| *Proposed.* The tooling is to be told that the method changed | `tech.undecided.specification-method-change-notice-not-defined` | Reads the method again; raises the open question |

## Links

- Capability contracts on each side: [`capability-and-cross-domain-contract-method.md`](capability-and-cross-domain-contract-method.md); API documentation & contract tooling: [`openapi-specification-generation.md`](openapi-specification-generation.md); [`contract-compatibility-checking`](contract-compatibility-checking.md) (input "The approved contract method").
- Specifications: [`../specifications/capability-and-cross-domain-contract-method.feature`](../specifications/capability-and-cross-domain-contract-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Knowledge Engineering (Specification & contract methods) and Delivery Practices & Tooling (API documentation & contract tooling).

## Open questions

1. **What crosses.** The row's wording is "capability & cross-domain contracts" and its reason "Contracts become documented APIs", but the Technical Team holds no product's contracts: product contracts become documented APIs in each Product Team's own work and pipeline. This contract reads the row as carrying the method and templates. Needs agreement from `tech-delivery-practices-tooling`.
2. **What the tooling needs back.** Stage 4 of `tech:journey/specification-method-release` aligns the method with contract tooling; no row carries anything the other way.
3. How the tooling is told that the method changed.
