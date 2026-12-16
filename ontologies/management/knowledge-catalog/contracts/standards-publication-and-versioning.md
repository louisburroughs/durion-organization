---
id: mgmt:catalog/contract/standards-publication-and-versioning
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/standards-publication-and-versioning
graph_nodes: [mgmt:capability/standards-publication-and-versioning]
sources:
  - mgmt:catalog/capability/standards-publication-and-versioning
  - mgmt:catalog/specification/standards-publication-and-versioning
  - bss:catalog/contract/reporting-standards-definition
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)
---

# Standards publication and versioning: capability contract

Promises the Product Teams, the Technical Team and shared services that every standard Standards has approved, every approved change and every approved retirement is published in one stable, versioned form, and that nothing unapproved is published as a standard.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved standard, change or retirement | A standard, a change to it, or its retirement (with any successor), as Standards approved it | Standards (the approving capabilities; Standards steward) | no | always |
| Whether the standard is one shared services must meet | That the standard is a service standard | Standards | no | when it applies to shared services |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The published standard | The approved standard in one stable, versioned form, or its retirement | Product Teams (Product engineering, per the Product Team context map); Technical Team; shared services | no |
| The published service standard | A standard shared services must meet | Shared services management | no |
| *Proposed.* The standards in force | Which approved standards and versions are published, and which are retired | Anyone who asks | no |

## Preconditions

1. Standards has approved the standard, the change or the retirement (`mgmt:capability/technical-standards-approval` or a sibling approving capability; scenario "A proposal that is not approved is not published as a standard").
2. For a change: the standard is already published (scenario "An approved change is published as a new version", Given).
3. For a retirement: the standard is already published (scenario "An approved retirement is published", Given).

## Guarantees

1. An approved standard is available in one stable, versioned form to the Product Teams, the Technical Team and shared services ("An approved standard is published to every team that works within it").
2. Nothing Standards has not approved is published as a standard, and publishing it would bind no team ("A proposal that is not approved is not published as a standard"; domain map, "Only approved standards bind teams").
3. An approved change is published as a new version ("An approved change is published as a new version").
4. An approved retirement is published, with any successor it names ("An approved retirement is published").
5. A standard shared services must meet passes to Shared services management ("Service standards pass to Shared services management"; context map, Standards to Shared services management).
6. Publication changes no standard's content and approves nothing (entry, Where it sits).
7. A reporting standard is published here only if it is needed for company-wide reporting and Standards has approved it; a reporting standard teams adopt by choice is not published here (Marketing & Analytics Enablement 10).
8. The approved text is published from Standards; a proposal not approved in Standards is returned with its reason, and the Technical Team's advice for it is marked "returned" with that reason (Architecture & Standards 5).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Publication is asked for a standard, change or retirement Standards has not approved | `mgmt.not-ready.standard-not-approved` (new) | Nothing is published (guarantee 2) | Takes it through Standards for approval |
| A change or retirement is asked for a standard that is not published, or a standard is read that is not | `mgmt.not-found.standard-not-published` (new) | Nothing is published or shown | Checks which standard is meant |
| *Proposed.* It must be decided whether a change is a new version, or how long teams have to move to it | `mgmt.undecided.standard-version-and-transition-rules` (new) | The change is not published on an assumed rule | Stops and raises the open question (entry, open question 4) |
| *Proposed.* A published standard is to go to Business Support and no context-map row carries it | `mgmt.undecided.standards-route-to-business-support` (new) | Open | Stops and raises the open question (entry, open question 2) |

## Rules enforced

No catalog rule yet. From the domain map, Standards row ("Only approved standards bind teams"): precondition 1 and guarantee 2. From the context map, section 2 (Strategy & Governance to Shared Operations, conformist): guarantee 6.

## Related capabilities

Only edges to capabilities of `bss:journey/reporting-standard-lifecycle`; each applies only to a reporting standard needed for company-wide reporting, once Standards has approved it (Marketing & Analytics Enablement 10); who decides that a standard is company-wide is open.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Reporting standards definition (`bss:capability/reporting-standards-definition`) | precedes | Standards publication and versioning | Stage 3 (drafting and consultation) before stage 4 |
| Standards publication and versioning | precedes | Analytics method library (`bss:capability/analytics-method-library`) | Stage 4 before stage 5 (publication of the standard by Business Support) |

## Links

- Capability entry: [`../capabilities/standards-publication-and-versioning.md`](../capabilities/standards-publication-and-versioning.md)
- Specification: [`../specifications/standards-publication-and-versioning.feature`](../specifications/standards-publication-and-versioning.feature)
- Rules: none in the catalog yet.
- Decisions: Management domain map, Decisions from review, "Does Standards belong with governance or shared services?"; "Who proposes retiring an approved standard, and who decides an exception to one?"
- Cross-domain contracts: [`standards-to-product-engineering-approved-standards`](standards-to-product-engineering-approved-standards.md). The Technical Team row ("Technical standards", out to the team) has no cross-domain contract yet. Shared services management is in the same domain.

## Open questions

1. Who decides that a reporting standard is company-wide (entry, open question 1; the rest is decided, Marketing & Analytics Enablement 10).
2. No context-map row from Standards to Business Support (entry, open question 2).
3. Decided (Architecture & Standards 5, guarantee 8): the boundary with the Technical Team's publication with guidance. `mgmt.undecided.standards-publication-boundary-with-technical-team` and `bss.undecided.reporting-standard-agreement-route` are no longer used here.
4. Version and transition rules (entry, open question 4).
5. Whether granted exceptions are published (entry, open question 5).
