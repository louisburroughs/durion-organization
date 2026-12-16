---
id: bss:catalog/contract/service-catalog-service-levels-to-purchasing-outside-services-service-catalog
status: accepted
steward: bss:role/service-catalog-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/service-catalog-service-levels
  to: pt:subdomain/purchasing-outside-services
  carries: service catalog, service levels
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md]
graph_nodes: [bss:subdomain/service-catalog-service-levels, pt:subdomain/purchasing-outside-services]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/product-team/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/knowledge-graph/graph.yaml, bss:catalog/capability/service-catalog-publication, bss:catalog/specification/service-catalog-publication, bss:catalog/contract/service-catalog-publication, bss:catalog/policy/usage-is-not-a-basis-for-charging, bss:catalog/capability/delegated-limits-publication, bss:catalog/capability/service-level-definition]
---

# Service catalog & service levels to Purchasing & outside services, service catalog and service levels: cross-domain contract

Promises a Product Team one published service catalog in which it can find Business Support's services and how to request them, with no charge and no approval to use it. Written for the journey *Keeping people-practice materials current*, so it covers the catalog and its listings; the service levels and the published limits cross the same link and are outside this slice.

## Context-map link realized

- Business Support context map, section 4, Product Teams: "Service catalog & service levels | service catalog, service levels | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Product Team context map, Business Support Team: "Purchasing & outside services | service catalog, service levels | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps agree. Neither says what travels from the team to Business Support on this two-way link (open question 1).

## Owner

Service catalog & service levels (Business Support Team, Service Management) owns the service catalog. Purchasing & outside services (Product Team) is its customer. (A subdomain says where the responsibility lives; the accountable role is a separate question.) The pattern is an open host service: "One published catalog and set of service levels for every team. Each team uses it in its own terms." (Business Support context map, section 2).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The published service catalog | The one list of Business Support services, each listing saying what the service is and how to request it | no | Published; as the Service catalog owner last approved it |
| The service levels | What a team can expect of each service | no | Open: no service level has a value yet (`service-level-definition` contract) |
| The published limits | The limits within which a team may buy a service from outside instead (set by the Management Team, published here) | no | Open: the limits have no values yet (`delegated-limits-publication` contract, guarantee 7) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing, to read the catalog | | no | |
| A request for a listed service | That the team wants a service | Open: whether a request names the person who asked is not defined | Only when the team wants the service; taken in by Service request intake (`service-request-intake` contract) |

## Permitted interactions

This is a **published service**: the team reads the catalog and requests what it wants. It is never a routine approval gate, and a team may buy a service from outside within limits (Business Support domain map, Scope decisions, "Buying services from outside").

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Purchasing & outside services (Product Team) | Read the catalog; request a listed service, or not; ask for something the catalog does not list; buy a service from outside within the published limits | Be required to adopt Business Support's internal model to use a service |
| Service catalog & service levels | Publish and change listings once the Service catalog owner has approved the change | State a charge to a team; make a listing a condition or an approval gate; hold, publish or version another domain's materials in the catalog |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Service catalog | Business Support | Proposed entry |
| *Proposed.* Catalog listing | Business Support | Proposed name and entry |
| Request route | Business Support | The graph's wording ("request routes") |
| Service level | Business Support | The domain map's wording |
| Delegated limits | Management | "set by the Management Team and published by Business Support in the service catalog. Their values are not yet defined." |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The team looks for a service the catalog does not list | `bss.not-found.service-not-listed` | Asks Business Support anyway (`bss:journey/unlisted-request-handling`), or buys from outside within the limits |
| *Proposed.* The team reads a limit for outside buying and the limits have no values | `bss.undecided.delegated-limit-values` | Raises the open question |
| *Proposed.* The team expects to be told that the catalog changed | `bss.undecided.catalog-change-announcement` | Reads the published catalog; raises the open question |

## Links

- Capability contracts on each side: [`service-catalog-publication.md`](service-catalog-publication.md), [`delegated-limits-publication.md`](delegated-limits-publication.md), [`service-level-definition.md`](service-level-definition.md). Product Team side: [`product-purchasing.md`](../../../product-team/knowledge-catalog/contracts/product-purchasing.md), which reads the published outside-buying limit (Finance 11).
- Specifications: [`../specifications/service-catalog-publication.feature`](../specifications/service-catalog-publication.feature)
- Rules: [`../policies/usage-is-not-a-basis-for-charging.md`](../policies/usage-is-not-a-basis-for-charging.md)
- Decisions: Business Support domain map, Scope decisions, "Funding" and "Buying services from outside"; Decisions from review, "Who sets the limits for outside buying, delegated signature and team pricing?"

## Open questions

1. What crosses from the team to Business Support on this two-way link is not stated in either map. The graph suggests a request for a service (Service request intake) and feedback on the services requested (Service satisfaction measurement, which sits in Service usage & demand reporting, a different subdomain from the one on this row).
2. The journey this contract was written for hands on to "Every team's Membership & hiring"; the row lands in Purchasing & outside services. Whether a team's Membership & hiring reads the catalog through this link is not recorded.
3. Service levels and the published limits are exposed on the same link. Service level definition and Delegated limits publication now have entries and contracts; whether their terms are added here or left to their own contracts is open.
4. The Technical Team's row ("Packaging & dissemination | service catalog | Two-way") has no cross-domain contract; it also carries the Technical Team's offerings into the catalog and belongs to `bss:journey/technical-offering-listing`.
5. *(Closed.)* The four Business Support terms under Shared meaning are in the Business Support glossary.
