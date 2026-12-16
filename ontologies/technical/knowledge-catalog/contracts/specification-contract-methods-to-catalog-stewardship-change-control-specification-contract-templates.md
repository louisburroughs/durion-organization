---
id: tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates
status: accepted
steward: tech:role/specification-practice-coach
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/specification-contract-methods
  to: pt:subdomain/catalog-stewardship-change-control
  carries: "specification & contract templates"
  maps: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [tech:subdomain/specification-contract-methods, pt:subdomain/catalog-stewardship-change-control]
sources: [ontologies/technical/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/technical/domain-models/domain-map.md, ontologies/technical/knowledge-graph/graph.yaml, tech:catalog/capability/gherkin-acceptance-criteria-method, tech:catalog/capability/adr-and-ddr-practice, tech:catalog/capability/capability-and-cross-domain-contract-method, tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies, pt:catalog/contract/contract-definition, guidelines/product-ontology/05-contracts-and-tools.md, tech:catalog/capability/story-to-capability-decomposition-method, tech:catalog/contract/story-to-capability-decomposition-method, "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-045)"]
---

# Specification & contract methods to Catalog stewardship & change control, specification and contract templates: cross-domain contract

Promises every Product Team the Technical Team's specification and contract templates (Gherkin acceptance criteria, capability and cross-domain contracts, and the method for turning user stories into capabilities), made available once and taken up by the team for its own catalog; and promises that nothing on this link writes, approves or rejects a team's specifications, contracts or decision records, or requires a team to use a template.

## Context-map link realized

- Technical Team context map, section 4, Product Teams: "Specification & contract methods | specification & contract templates | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Product Team context map, Technical Team: "Catalog stewardship & change control | specification & contract templates | Into the Product Team" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses identically and agree on its direction. The Technical map names no Product Team subdomain; the receiving subdomain is taken from the Product Team map. The graph relates two of the source capabilities to a different Product Team subdomain, **Contracts & MCP tool catalog** (`tech:capability/capability-and-cross-domain-contract-method`, "writing of the product's contracts"; `tech:capability/story-to-capability-decomposition-method`, "application of the templates to the product"); the Product Team's contract for Contract definition raises the same mismatch (its open question 2). Open question 1.

## Owner

Specification & contract methods (Technical Team, Knowledge Engineering) owns the meaning of the templates and practices. Catalog stewardship & change control (Product Team, Product Ontology) is its customer: the team keeps its own catalog, specifications, contracts and decision records. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

Source capabilities written in this run: `tech:capability/gherkin-acceptance-criteria-method`, `tech:capability/adr-and-ddr-practice`, `tech:capability/capability-and-cross-domain-contract-method`. The same subdomain's `tech:capability/story-to-capability-decomposition-method` also crosses on this row.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The Gherkin acceptance criteria practice and templates | How to write a capability's acceptance criteria as Gherkin scenarios that state business outcomes | no | Once the Specification practice coach has approved them (capability contract, precondition 1) |
| The contract method and templates | How capability contracts and cross-domain contracts are written, with the error scheme | no | Once the Specification practice coach has approved them |
| The story-to-capability method | How user stories are organized into capabilities | no | Once the Specification practice coach has approved it (`tech:catalog/contract/story-to-capability-decomposition-method`, precondition 3) |

## Required

Nothing. The link is "Out to the team" in the Technical map and "Into the Product Team" in the Product Team map. A team needs no request to take up a template. No specification, contract or decision record of a team crosses back on this link.

## Permitted interactions

Kind of interface: an **open host service** ("Knowledge Engineering → Product Teams | Open host service | Methods, templates and coaching. Each team stays accountable for its own ontology", Technical context map, section 2). It is never an approval gate (context-map design rules).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Specification & contract methods | Make approved templates and practices available; say which product-ontology guideline each follows | Write, approve or reject a team's specification, contract or decision record; require a team to use a template; offer a draft as a template |
| Catalog stewardship & change control | Take up the templates, or not; write and approve its own specifications, contracts and decision records under its own decision rights | Treat a template as a binding standard: only a standard approved in Standards binds (Technical context map, design principle 2). Whether a template binds is decided: only once Standards approves it (Product Team Product Development 3; open register 2, confirmation 16) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Specification & contract templates | Technical | Existing entry |
| Capability contract | Product Team | |
| Cross-domain contract | Product Team | |
| Architecture decision record | Technical Team | |
| Domain decision record | Technical | Existing entry |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A team relies on a drafted template or practice that the coach has not approved | `tech.not-ready.specification-method-not-approved` | Uses the approved version; waits for the revision |
| *Proposed.* A team asks for a template or practice and none has been approved | `tech.not-found.specification-method-not-found` | Works from the product-ontology guidelines |
| The Technical Team is asked through this link to write, approve or reject a team's specification, contract or decision record, or to require a template | `tech.declined.outside-specification-contract-methods` | Writes and approves its own; Standards for anything binding |
| *Proposed.* A team is to be told that a template or practice changed | `tech.undecided.specification-method-change-notice-not-defined` | Reads the templates again; raises the open question |

## Links

- Capability contracts on the owner's side: [`gherkin-acceptance-criteria-method.md`](gherkin-acceptance-criteria-method.md), [`adr-and-ddr-practice.md`](adr-and-ddr-practice.md), [`capability-and-cross-domain-contract-method.md`](capability-and-cross-domain-contract-method.md), [`story-to-capability-decomposition-method.md`](story-to-capability-decomposition-method.md). Product Team: [`contract-definition.md`](../../../product-team/knowledge-catalog/contracts/contract-definition.md) (draft).
- Specifications: [`../specifications/gherkin-acceptance-criteria-method.feature`](../specifications/gherkin-acceptance-criteria-method.feature), [`../specifications/adr-and-ddr-practice.feature`](../specifications/adr-and-ddr-practice.feature), [`../specifications/capability-and-cross-domain-contract-method.feature`](../specifications/capability-and-cross-domain-contract-method.feature)
- Rules: [`product-teams-stay-accountable-for-their-ontologies`](../policies/product-teams-stay-accountable-for-their-ontologies.md)
- Decisions: Technical domain map, Knowledge Engineering (Specification & contract methods).

## Open questions

1. **Receiving subdomain.** The context maps land the templates in Catalog stewardship & change control; the graph relates the contract and story methods to Contracts & MCP tool catalog. Needs agreement from `pt-product-ontology`.
2. How a team is told that a template or practice changed: no capability covers it (`tech:journey/specification-method-release`, stage 5 offers, but no notice is defined).
3. Settled: the story-to-capability method's contract is written.
