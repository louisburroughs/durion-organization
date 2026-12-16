---
id: mgmt:catalog/contract/procurement-to-purchasing-outside-services-contracts-with-shared-vendors
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/procurement
  to: pt:subdomain/purchasing-outside-services
  carries: "Contracts with vendors every product depends on"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/procurement
  - pt:subdomain/purchasing-outside-services
  - mgmt:capability/shared-vendor-contract-ownership
sources:
  - ontologies/management/domain-models/context-map.md (Other Durion teams, Product Teams and Procurement)
  - ontologies/product-team/domain-models/context-map.md (Purchasing & outside services, "Contracts with vendors every product depends on")
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?")
  - mgmt:catalog/capability/shared-vendor-contract-ownership
  - mgmt:catalog/specification/shared-vendor-contract-ownership
  - mgmt:catalog/contract/shared-vendor-contract-ownership
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-028)
---

# Contracts with vendors every product depends on: cross-domain contract

Procurement makes the contract it holds with a vendor every product depends on known to each Product Team, so that the team can rely on the vendor without contracting it itself. It promises nothing about how the vendor's service runs inside a product.

## Context-map link realized

- Management context map, Other Durion teams: "Product Teams | Procurement | Contracts with vendors every product depends on, and the published list of shared vendors; a team orders under a shared vendor's contract through Procurement and holds no separate contract with that vendor for what it covers (no approval gate added) | Two-way" (`ontologies/management/domain-models/context-map.md`).
- Product Team context map: "Purchasing & outside services | Contracts with vendors every product depends on, and the published list of shared vendors; the team orders under a shared vendor's contract through Procurement and holds no separate contract with that vendor for what it covers (no approval gate added) | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses the same, and both show it two-way: the team's order under the shared contract goes to Procurement (pt-085).

## Owner

Procurement subdomain, Shared Operations domain, Management Team. It owns the meaning of the contract that is exposed: it holds the contract and owns the relationship with the vendor (Management domain map, Decisions from review). Purchasing & outside services (Product Team, Finance) is its customer on this link. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/shared-vendor-contract-ownership`. Receiving capability: *Proposed:* Open. The Product Team graph uses this capability in `pt:journey/outside-service-contracting`, stage 1; no Product Team capability contract names it yet.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The contract with a vendor every product depends on | That a signed contract with the vendor is held in Procurement. *Proposed:* Open: what of the contract a team receives beyond that (open question 1) | no. *Proposed:* Open: a signed contract may name a signatory; nothing says a team receives that | Once the signed contract is held (shared vendor contract ownership contract, guarantee 1) |
| The list of shared vendors | A provider Procurement has added to its published list of shared vendors: the vendor and the kind of service (The Board, P-16; fifth open register, mgmt5-028) | no | Once a second team uses the provider or asks to use it |

Event: `mgmt:event/shared-vendor-contract-ownership/shared-vendor-listed`, emitted by `mgmt:operation/shared-vendor-contract-ownership/record-shared-vendor-listing` (mgmt5-028). The Product Team's consuming operation is not named.

A contract that is not signed is never exposed as a contract in force (same contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's order under a shared vendor's contract (pt-085) | *Proposed:* Open: what the order carries is not recorded (open question 2) | no | When a team orders under the shared contract |

## Permitted interactions

This is a **published constraint with a service behind it**, not an approval gate: a Product Team does not ask leave to use a vendor every product depends on.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Procurement | Hold the contract, own the relationship and make the contract known to the teams | Run the vendor's service inside a product, or take over a team's own vendors |
| Purchasing & outside services (Product Team) | Rely on the contract Procurement holds; order under it through Procurement, with no approval gate added; buy from another vendor, or what the shared contract does not cover, as its own purchase within its limits (pt-085) | Change, renew or end the contract Procurement holds; hold a separate contract with the shared vendor for what the shared contract covers (pt-085). *Proposed:* Open: whether a team may deal with the vendor directly on day-to-day matters (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Shared vendor | Management (draft) | A vendor every product depends on (domain-map wording); what makes a vendor one is not recorded |
| Supplier | Management | The glossary records that "supplier" and "vendor" may mean the same parties |
| Delegated limits | Management | Values not yet defined |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A team asks for the contract with a shared vendor and none is held | `mgmt.not-found.shared-vendor-contract-not-held` | Checks whether the vendor is a shared vendor; a team's own vendor is in its own vendor management |
| A team puts to Procurement the contract of its own vendor, which is not listed as shared | `mgmt.not-permitted.team-own-vendor-contract` | Keeps the contract in its own vendor management until the vendor is listed as shared |
| *Proposed.* It is needed what of the contract a team receives | `mgmt.undecided.shared-vendor-contract-content-for-teams` | Stop and raise the open question |
| *Proposed.* It is needed whether a vendor is one every product depends on | `mgmt.undecided.shared-vendor-not-defined` | Stop and raise the open question |

## Links

- Capability contracts on each side: Procurement: [`shared-vendor-contract-ownership`](shared-vendor-contract-ownership.md). Product Team: none written yet that receives it.
- Specifications: [`../specifications/shared-vendor-contract-ownership.feature`](../specifications/shared-vendor-contract-ownership.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?".

## Open questions

1. What a Product Team receives: the whole contract, the terms it must keep to when using the vendor's service, or only that the contract is in force. Needs agreement from `pt-finance`.
2. The team's order under the shared contract crosses to Procurement (pt-085); what it carries, and whether Procurement needs anything else back from a team on this link (for example its experience of the vendor's service), is not recorded.
3. Whether a Product Team deals with the shared vendor directly on day-to-day matters. The graph relates the capability to the Product Team's DevOps ("running of the vendor's service inside the product"), while the Product Team context map receives the row in Purchasing & outside services.
4. Whether the Business Support and Technical Teams, which also depend on some vendors, receive the contract: the row names Product Teams only.
