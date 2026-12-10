---
id: tech:catalog/capability/capability-and-cross-domain-contract-method
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/capability-and-cross-domain-contract-method]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml (candidate capability, its mode, mode reason, roles and relations to tech:subdomain/api-documentation-contract-tooling and pt:subdomain/contracts-mcp-tool-catalog; none agreed)
  - ontologies/technical/domain-models/domain-map.md (Knowledge Engineering, Specification & contract methods; Delivery Practices & Tooling, API documentation & contract tooling)
  - ontologies/technical/domain-models/context-map.md (design principles 1 and 2; section 1, row "Specification & contract methods | API documentation & contract tooling | capability & cross-domain contracts"; section 2, "Knowledge Engineering → Product Teams, Open host service" and "Knowledge Engineering ... → Delivery Practices & Tooling, Customer–supplier"; section 4, Product Teams row "Specification & contract methods | specification & contract templates | Out to the team")
  - ontologies/product-team/domain-models/context-map.md (Technical Team row "Catalog stewardship & change control | specification & contract templates | Into the Product Team")
  - ontologies/product-team/domain-models/journey-map.md (Building the ontology of an existing product, stages 18 and 19)
  - ontologies/technical/domain-models/journey-map.md (Releasing specification and contract methods, stages 2, 4 and 5)
  - guidelines/product-ontology/05-contracts-and-tools.md (Backend contracts, Established)
  - guidelines/product-ontology/08-how-to-build.md (step 19 and its reference to this repository)
  - ontologies/_templates/contract.md (template status, Proposed)
  - ontologies/_templates/errors.md (template status, Proposed)
  - tech:catalog/policy/product-teams-stay-accountable-for-their-ontologies
  - tech:catalog/contract/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates
  - pt:catalog/capability/contract-definition
  - pt:catalog/contract/contract-definition
---

# Capability and cross-domain contract method

Provides the method and templates for capability contracts and contracts between domains (graph description).

## Where it sits

Subdomain **Specification & contract methods**, in the Technical Team's **Knowledge Engineering** domain: "User stories into capabilities, Gherkin acceptance criteria, capability and cross-domain contracts, ADR and DDR practice" (Technical domain map). The subdomain says where the responsibility sits; it does not act.

Two links carry the method:

- To Product Teams, with the specification and contract templates: "Specification & contract methods | specification & contract templates | Out to the team" (Technical context map, section 4), received in **Catalog stewardship & change control** (Product Team map). Open host service (section 2). The graph instead relates the capability to **Contracts & MCP tool catalog** ("writing of the product's contracts"), where the Product Team's Contract definition sits; its contract raises the same mismatch (open question 2).
- To **API documentation & contract tooling**, in Delivery Practices & Tooling: "Specification & contract methods | API documentation & contract tooling | capability & cross-domain contracts | Contracts become documented APIs" (section 1; graph relation "conversion of contracts into documented APIs"). Customer–supplier between the two domains (section 2). A cross-domain contract for each row is written with this entry.

The method's current draft output is in this repository: the contract and error templates in `ontologies/_templates/` are "Proposed by the Technical Team (Knowledge Engineering, Specification & contract methods); not approved as a standard" (their headers), and guide 8 records that "The Technical Team's agent proposed the method first (a contract template, an error scheme of `<prefix>.<class>.<condition>` codes in seven classes, one error file per team)" (step 19).

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Specification practice coach (`tech:role/specification-practice-coach`).
- **Contributing:** Ontology methodologist (`tech:role/ontology-methodologist`): "Context-mapping rules behind contracts between domains".
- Named at stage 18 of `pt:journey/existing-product-ontology-build`, as users in their own team: the Contract and tool curator, the Catalog steward and the Product engineer (Product Team). At stage 4 of `tech:journey/specification-method-release`, the API contract steward (`tech:role/api-contract-steward`) aligns the method with contract tooling.

## How it is done

Candidate, from the graph: mode **AI-led, human-approved**; provider **in-house**. Reason given there: "AI can draft contract methods and templates; a role holder approves them because contracts between domains bind several teams." An AI agent drafts; a person holding the Specification practice coach role approves or declines before anything is offered.

## Starts when

- In `pt:journey/existing-product-ontology-build` (stage 18, "Writing of contracts from the business side"): a Product Team writes the contracts of its existing product's capabilities and takes up the method to do so.
- In `tech:journey/specification-method-release` (stage 2, "Drafting of templates and guidance"): a need to add or change a contract template is found.

## Ends when

*Proposed* boundary, drawn from the candidate journeys and not from a decision: the Specification practice coach has approved or declined a drafted method or template, and an approved one is available to Product Teams and to API documentation & contract tooling. Writing a product's contracts is not this capability: it sits in the Product Team's Contract definition. Turning contracts into documented APIs and checking their compatibility sits in API documentation & contract tooling.

## Exceptions

Settled by the guidelines, a domain map, a context map or a catalog rule:

- **What the method follows.** Capability contracts, normally one per capability, define inputs and outputs, preconditions, guarantees and error behavior; cross-domain contracts define what is exposed and required, the owning domain, permitted interactions and shared semantics; each contract links to its capability, its Gherkin scenarios, the catalog rules it enforces and any ADRs or DDRs; business meaning stays authoritative in the catalog (guide 5, *Established*).
- **Cross-domain contracts follow the context map.** A cross-domain contract is written for a link the context maps carry (Product Team glossary, "Cross-domain contract"; contract template). The method writes no link that is not on a map.
- **A draft is not the method.** A drafted method or template is offered only once the Specification practice coach has approved it; a declined draft does not stand (graph mode reason; candidate).
- **The team writes and approves its own contracts.** The method writes no product's contract and approves none; the templates stay *Proposed* until Standards approves them, and only an approved standard binds a team ([policy](../policies/product-teams-stay-accountable-for-their-ontologies.md), points 1 to 3; template headers).

Not settled; each is an open question:

- Whether a team must follow the template (open question 1).
- The receiving Product Team subdomain (open question 2).
- How teams and contract tooling learn that the method changed (open question 3).

## Rules it depends on

- [Product Teams stay accountable for their own ontologies; Knowledge Engineering supplies methods and tooling](../policies/product-teams-stay-accountable-for-their-ontologies.md) (Technical Team, draft).

## Used by

- `pt:journey/existing-product-ontology-build`, "Building the ontology of an existing product", stage 18, Writing of contracts from the business side. The specification and contract are written for this journey.
- Also, in the graphs: `pt:journey/initial-ontology-establishment` (stage 16), `tech:journey/specification-method-release` (2), `tech:journey/contract-compatibility-check-lifecycle` (1), `tech:journey/new-product-ontology-start` (6).

## Specification

[`../specifications/capability-and-cross-domain-contract-method.feature`](../specifications/capability-and-cross-domain-contract-method.feature)

## Contract

[`../contracts/capability-and-cross-domain-contract-method.md`](../contracts/capability-and-cross-domain-contract-method.md) (draft), and the cross-domain contracts for the two rows, written with this entry: [`../contracts/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md`](../contracts/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md) and [`../contracts/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts.md`](../contracts/specification-contract-methods-to-api-documentation-contract-tooling-capability-cross-domain-contracts.md) (draft).

## Personal data

None in the method. The contract template asks that personal data be named only by the kind of fact, never a value, and flagged with the subdomain that holds it (template header, "Personal data: never in a contract").

## Jurisdiction

No legal point arises: the method is internal practice. Nothing here states a law for the US, Canada or elsewhere.

## Open questions

1. **Does the template bind?** The Product Team's Contract definition asks "Whether the Technical Team's contract template binds the team" (`pt:catalog/contract/contract-definition`, open question 1). *Decided (Product Team Product Development 3; open register 2, confirmation 16):* a Technical Team practice is an optional input, and the template binds only once it is approved in Standards (policy, point 3; template headers). Needs agreement from `pt-product-ontology` and, for the standards path, `mgmt-shared-operations`.
2. **Receiving subdomain.** The context maps land the templates in Catalog stewardship & change control; the graph relates this capability to Contracts & MCP tool catalog. Needs agreement from `pt-product-ontology`.
3. **Notice of a changed method.** No capability tells teams, or API documentation & contract tooling, that the method changed; `tech.undecided.specification-method-change-notice-not-defined`.
4. **What crosses to contract tooling.** The row "capability & cross-domain contracts" says "Contracts become documented APIs", but the Technical Team holds no product's contracts; what it can expose is the method and templates the tooling works from. Whether the row means more is open. Needs agreement from `tech-delivery-practices-tooling`.
5. **Role question, parked:** who holds the Specification practice coach role belongs in the Management domain map's open questions.
