---
id: mgmt:catalog/capability/standards-publication-and-versioning
status: accepted
steward: mgmt:role/standards-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/standards-publication-and-versioning]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Standards; Decisions from review, "Does Standards belong with governance or shared services?" and "Who proposes retiring an approved standard, and who decides an exception to one?")
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 10)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Architecture & Standards 5)
---

# Standards publication and versioning

Publishes approved standards in one stable, versioned form to the Product Teams, the Technical Team and shared services.

## Where it sits

Standards subdomain, Shared Operations domain, Management Team (domain map: Standards approves the technical standards the Technical Team proposes, turns regulatory requirements into working standards, approves the retirement of a standard and decides exceptions; "Only approved standards bind teams"). A subdomain says where the responsibility lives; it does not act.

It publishes what has been approved elsewhere in Standards; it approves nothing itself. The approvals are in Technical standards approval (`mgmt:capability/technical-standards-approval`) and its sibling capabilities (`mgmt:capability/regulatory-requirements-translation`, `mgmt:capability/product-ontology-guideline-approval`, `mgmt:capability/ai-agent-standards-approval`, `mgmt:capability/backup-and-recovery-requirements-approval`). The Technical Team has a publication capability of its own, with guidance to help teams meet a standard (*Standards publication and guidance*). The boundary is decided (Architecture & Standards 5): Standards publishes the approved text; the Technical Team publishes guidance naming the testable checks, and marks its advice for a proposal Standards returned "returned", with the reason.

The graph relates it to the Product Team's Product Development domain ("work within the approved standards") and to Shared services management ("destination of service standards"; context map: Standards to Shared services management, "Service standards").

## Roles

- Accountable: Standards steward (`mgmt:role/standards-steward`).
- Contributing: Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`), hand-on of the published service standards to the service agreements.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: once a standard is approved, publishing and versioning it follows fixed rules that code can carry out.

## Starts when

Standards has approved a standard, a change to one, or its retirement.

In `bss:journey/reporting-standard-lifecycle`, stage 4 ("Approval of the standard where required"), it is used only for a reporting standard needed for company-wide reporting, once Standards has approved it (Marketing & Analytics Enablement 10).

## Ends when

The approved standard, the new version or the retirement is published in one stable, versioned form to the Product Teams, the Technical Team and shared services, and service standards have passed to Shared services management.

## Exceptions

Settled by a recorded decision:

- A reporting standard that Business Support publishes as a shared definition teams adopt by choice is not published here and binds no team; only one needed for company-wide reporting goes to Standards for approval, binds once approved, and is then published here (Marketing & Analytics Enablement 10).
- Standards returns a proposal it does not approve, with its reason; nothing is published as a standard, and the Technical Team marks its advice for that proposal "returned" with the reason (Architecture & Standards 5).

Open:

- Who decides that a reporting standard is company-wide is not recorded.
- A team needs time to move to a revised standard (Technical journey map, gap: "How teams are given time to move to a revised standard is not decided").

## Rules it depends on

No catalog rule yet. Recorded in the domain and context maps, not yet as catalog entries:

- "Only approved standards bind teams" (Management domain map, Standards row). The Product Team and Technical Team context maps say the same: a team accepts as given only Management-approved standards; proposals that are not approved stay advice.
- Strategy & Governance to Shared Operations is conformist: Shared Operations adopts approved standards as published, without translation (Management context map, section 2).
- Shared Operations to the Business Support and Technical Teams is an open host service with an anti-corruption layer at each team boundary (same section).

## Used by

- `bss:journey/reporting-standard-lifecycle`, stage 4, "Approval of the standard where required".
- Management journey map: translation into working standards (stage 5); publication of an approved standard (stage 5); publication of an approved guideline (stage 4); approval and publication (stage 4); recording and review of an exception (stage 6); publication of a retirement and any successor (stage 6).
- Product Team, Technical Team journey maps: reviewing approved standards, a guideline change notice, receipt of a mandatory change, publication of guidelines and requirements, release of a new version with updated checks, testable standards.

## Specification

[`../specifications/standards-publication-and-versioning.feature`](../specifications/standards-publication-and-versioning.feature)

## Contract

[`../contracts/standards-publication-and-versioning.md`](../contracts/standards-publication-and-versioning.md) (draft). Cross-domain: [`../contracts/standards-to-product-engineering-approved-standards.md`](../contracts/standards-to-product-engineering-approved-standards.md) (draft).

## Open questions

1. **Reporting standards.** Decided (Marketing & Analytics Enablement 10): only those needed for company-wide reporting are Management-approved standards; this capability publishes them once approved. Still open: who decides that a reporting standard is company-wide.
2. No context-map row carries a published standard from Standards to Business Support (the Management map has Standards rows to Product Teams and the Technical Team only). Whether Business Support receives approved standards, and by which link, is open.
3. **Boundary with the Technical Team's *Standards publication and guidance*.** Decided (Architecture & Standards 5): Standards publishes the approved text and returns a proposal with its reason; the Technical Team publishes the guidance.
4. What counts as a new version, and how teams are given time to move to a revised standard.
5. Whether a granted exception is published with the standard (the register of exceptions is the record kept in Standards exception and non-conformance handling, mgmt-068).
6. Where the published standards are kept (the knowledge catalog is named for versioned obligations, not for standards).
7. The Management and Product Team context maps word the link to Product Teams differently ("Standards" and "approved standards"; the Product Team side names Product engineering).
