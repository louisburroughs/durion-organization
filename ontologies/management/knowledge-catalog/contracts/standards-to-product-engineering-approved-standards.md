---
id: mgmt:catalog/contract/standards-to-product-engineering-approved-standards
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/standards
  to: pt:subdomain/product-engineering
  carries: "Standards"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/standards
  - pt:subdomain/product-engineering
  - mgmt:capability/standards-publication-and-versioning
sources:
  - ontologies/management/domain-models/context-map.md (Other Durion teams, Product Teams to Standards, "Standards", out to the team)
  - ontologies/product-team/domain-models/context-map.md (Management Team, Product engineering, "approved standards", into the Product Team; design principle 3; section 2, Management Team to Product Development, conformist)
  - ontologies/management/domain-models/domain-map.md (Standards row)
  - mgmt:catalog/capability/standards-publication-and-versioning
  - mgmt:catalog/contract/standards-publication-and-versioning
---

# Approved standards to Product Teams: cross-domain contract

Every approved standard is made available from Standards to each Product Team in one stable, versioned form. It is a published constraint the team accepts as given; it is not an approval gate.

## Context-map link realized

The two maps word the link differently; both are quoted, neither is chosen.

| Map | Row |
| --- | --- |
| [Management context map](../../domain-models/context-map.md), Other Durion teams | Product Teams · Standards · "Standards" · Out to the team |
| [Product Team context map](../../../product-team/domain-models/context-map.md), Management Team | Product engineering · "approved standards" · Into the Product Team |

The Product Team map sets the pattern: Management Team to Product Development is conformist, "approved standards and security and legal constraints only".

## Owner

Standards subdomain, Shared Operations domain, Management Team: it owns what an approved standard is and which version is in force. The Product Team (Product engineering) is its customer. Source capability: `mgmt:capability/standards-publication-and-versioning`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The approved standard | The standard in one stable, versioned form | no | Once Standards has approved it (capability contract, guarantee 1) |
| A new version | An approved change to a published standard | no | Once the change is approved (guarantee 3) |
| A retirement | That a standard is retired, with any successor | no | Once the retirement is approved (guarantee 4) |

## Required

Nothing. The team does not need to ask for a standard to receive it. A team's request for an exception travels on a separate link (Product Teams to Standards, "Requests for an exception to an approved standard; the decision back").

## Permitted interactions

Kind of interface: a published constraint (Product Team context map, design principle 3: the team accepts as given only Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Standards | Publish approved standards, new versions and retirements | Publish a proposal that is not approved as a standard; use this link to approve or gate a team's work |
| Product engineering | Work within the approved standards; ask Standards for an exception on the separate link | Treat an unapproved proposal or advice as binding (Technical context map: "Proposals that aren't approved stay advice") |

How a team is given time to move to a new version is Open (open question 2).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Approved standard | Management (candidate); Product Team | The Product Team entry notes that the Management glossary may be the better home |
| Exception to an approved standard | Management (candidate); Product Team | Used only to point to the separate link |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A standard is read that is not published | `mgmt.not-found.standard-not-published` | Checks which standard is meant |
| A proposal is presented as a standard before approval | `mgmt.not-ready.standard-not-approved` | Treats it as advice until Standards approves it |
| *Proposed.* How long a team has to move to a new version is needed | `mgmt.undecided.standard-version-and-transition-rules` | Stops and raises the open question |

## Links

- Capability contracts on each side: Standards: [`standards-publication-and-versioning`](standards-publication-and-versioning.md). Product engineering: [`secure-coding`](../../../product-team/knowledge-catalog/contracts/secure-coding.md) and [`feature-implementation`](../../../product-team/knowledge-catalog/contracts/feature-implementation.md) rely on it.
- Specifications: [`../specifications/standards-publication-and-versioning.feature`](../specifications/standards-publication-and-versioning.feature)
- Rules: none in the catalog yet ("Only approved standards bind teams", Management domain map).
- Decisions: Management domain map, Decisions from review, "Does Standards belong with governance or shared services?"

## Open questions

1. The two maps word the link differently ("Standards", other side "Product Teams"; "approved standards", Product engineering). Whether other Product Team subdomains (for example those that report to a reporting standard) receive standards on this link is not stated.
2. How long a team has to move to a new version (Technical journey map, gap).
3. The Technical Team's *Standards publication and guidance* also publishes to Product Teams, with help to meet a standard. Decided (Architecture & Standards 5): Standards publishes the approved text and returns a proposal with its reason; the Technical Team publishes the guidance.
