---
id: mgmt:catalog/capability/service-standards-alignment
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/service-standards-alignment]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations, Standards and Shared services management rows)
  - ontologies/management/domain-models/context-map.md (section 1, Standards to Shared services management, "Service standards"; section 2, open host service with an ACL at the team boundary)
  - ontologies/business-support/domain-models/journey-map.md (Introducing a new Business Support service, stages 2 to 6)
  - ontologies/management/domain-models/journey-map.md (Agreeing and renewing a shared-service agreement, stages 3 and 4; Approving a technical standard, stage 7; Retiring an approved standard, stage 4)
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and mode)
  - mgmt:catalog/capability/service-agreement-management
  - mgmt:catalog/contract/service-agreement-management
  - mgmt:catalog/capability/standards-publication-and-versioning
  - mgmt:catalog/contract/standards-publication-and-versioning
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 5)
---

# Service standards alignment

Keeps the service agreements in step with the approved service standards that shared services must meet.

This entry is written for what `bss:journey/new-service-introduction` uses of it (stage 5, "Check of the service against the service standards"): checking the agreement for a new Business Support service against the published service standards, and drafting and approving any amendment that brings it in step. Re-aligning agreements when a service standard changes or is retired (`mgmt:journey/technical-standard-approval`, stage 7; `mgmt:journey/standard-retirement`, stage 4) and the check before a renewal (`mgmt:journey/service-agreement-lifecycle`, stage 3) are not specified here (open question 6).

## Where it sits

Shared services management subdomain, Shared Operations domain, Management Team (domain map: "The service agreements with the Business Support and Technical Teams for the services they provide"). A subdomain says where the responsibility lives; it does not act.

The graph relates it to the Standards subdomain as "source of the service standards". Inside Shared Operations, Standards passes service standards to Shared services management ("Service standards | Shared services are run to the standards", Management context map, section 1); the published service standard reaches here from Standards publication and versioning (`mgmt:catalog/contract/standards-publication-and-versioning`, guarantee 5). Both subdomains are in one domain, so no cross-domain contract is needed between them.

It checks and aligns agreements only. It approves, changes or retires no standard and decides no exception (those sit in Standards: domain map, Standards row). It does not agree the agreement itself: an agreement is reached by both sides in Service agreement management (`mgmt:catalog/capability/service-agreement-management`). It sets no service level and publishes no catalog entry (Business Support, Service catalog & service levels).

## Roles

- Accountable: Shared services agreement owner (`mgmt:role/shared-services-agreement-owner`).
- Contributing: Standards steward (`mgmt:role/standards-steward`), "supply of the current approved service standards and their versions".
- The journey names Business Support's Service catalog owner (`bss:role/service-catalog-owner`) at stage 5, as the other side of the agreement; it takes part in agreeing the agreement (Service agreement management), not in this check.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-led and human-approved. Provider: in-house. Reason given in the graph: AI can compare agreements with approved standards and draft the amendments; a role holder approves each change to an agreement.

So AI may compare the agreement with the service standards and draft an alignment amendment; nothing passes on as an amendment until the Shared services agreement owner has approved it. *Proposed:* the "role holder" of the mode reason is read as the accountable role above.

## Starts when

Business Support has decided by consensus to offer a new service and recorded the decision (journey stage 2), has described it and its request route (stage 3) and has defined its service level (stage 4), and the agreement for the service is in Shared services management to be checked (stage 5). A first agreement for a new service is drafted in service agreement management (`propose-service-agreement`; Q-111, second confirmation cycle, 10 December 2026).

## Ends when

Either the agreement is found to be in step with every applicable published service standard and is left as it is, or an alignment amendment approved by the Shared services agreement owner has passed to Service agreement management, where both sides agree the agreement (journey stage 5; journey outcome "it is covered by the service agreements").

## Exceptions

Settled by the sources:

- Business Support has not decided to offer the service: no agreement is aligned for it (journey order, stage 2 before stage 5).
- A standard that is not approved is never applied to an agreement (domain map, Standards row: "Only approved standards bind teams").
- The agreement already meets every applicable service standard: no amendment is drafted (graph description, "keeping ... in step").
- The Shared services agreement owner has not approved, or declines, a drafted amendment: nothing passes on and the agreement is not amended on it (mode reason).

Settled by a recorded decision:

- The check is finished before the service agreement for a new Business Support service is made (check precedes agreement, as in the Management lifecycle journey) (Business Support decisions, Service Management 5).

Not settled; each is an open question:

- The new service cannot meet an applicable service standard however its agreement is worded.
- Which published service standards apply to which service.

## Rules it depends on

No catalog rule yet. Recorded in the maps, not yet as catalog entries:

- "Only approved standards bind teams" (Management domain map, Standards row).
- Shared services are run to the standards (Management context map, Standards to Shared services management, "Service standards").
- Shared Operations to the Business Support and Technical Teams is an open host service, with an anti-corruption layer at each team boundary (Management context map, section 2).

## Used by

- `bss:journey/new-service-introduction`, stage 5, "Check of the service against the service standards" (Service agreement management follows at stage 6).
- Also, per the journey maps and the graph: `mgmt:journey/service-agreement-lifecycle`, stage 3; `mgmt:journey/technical-standard-approval`, stage 7; `mgmt:journey/standard-retirement`, stage 4; `tech:journey/knowledge-engineering-service-description`, stage 4.

## Specification

[`../specifications/service-standards-alignment.feature`](../specifications/service-standards-alignment.feature)

## Contract

[`../contracts/service-standards-alignment.md`](../contracts/service-standards-alignment.md) (draft). It relies on no cross-domain contract of its own; the agreement reaches Business Support through [`shared-services-management-to-service-catalog-service-levels-service-agreements`](../contracts/shared-services-management-to-service-catalog-service-levels-service-agreements.md) (draft).

## Open questions

1. **Order within stage 5.** Decided (Service Management 5): the check precedes the agreement for a new service. Whether an agreement may be made with a gap still open belongs to open question 2.
2. **A standard the service cannot meet.** What follows when a new service cannot meet an applicable service standard by amending its agreement: Business Support changes the service, asks Standards for an exception (the domain map says Standards decides "a team's request for an exception"), or the service is not offered. Not recorded.
3. **Which standards apply.** Standards publication and versioning passes on "whether the standard is one shared services must meet", but nothing says which service standard applies to which service or team, and no service standard is recorded yet.
4. **Business Support's view of the result.** The check's result is not among what the "Service agreements" cross-domain contract exposes; whether Business Support sees it before agreeing, and over that row, is not recorded.
5. **Technical Team services.** The Technical Team row has its cross-domain contract (`shared-services-management-to-packaging-dissemination-service-agreements`); this entry covers Business Support's services only.
6. **Other uses.** When a service standard changes, an agreement in force changes at once (The Board, C-22, 10 December 2026); the change is recorded in service agreement management (`record-agreement-realignment`). Decided (open register 3, mgmt3-036): this capability checks the realigned agreement afterwards, as a follow-up the realignment never waits on, and raises `mgmt.not-permitted.unapproved-method-made-binding-by-service-standard` (contract guarantee 9). What follows a standard's retirement, and the check before a renewal (renewal is on a fixed term, C-21) are not specified.
