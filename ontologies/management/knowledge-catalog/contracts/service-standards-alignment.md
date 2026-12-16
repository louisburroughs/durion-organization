---
id: mgmt:catalog/contract/service-standards-alignment
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/service-standards-alignment
graph_nodes: [mgmt:capability/service-standards-alignment]
sources:
  - mgmt:catalog/capability/service-standards-alignment
  - mgmt:catalog/specification/service-standards-alignment
  - mgmt:catalog/contract/service-agreement-management
  - mgmt:catalog/contract/standards-publication-and-versioning
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 5)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-036)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-039, mgmt4-053)
---

# Service standards alignment: capability contract

Promises Service agreement management, and through it both sides of a service agreement, that the agreement for a new Business Support service is compared with the approved, published service standards, and that any amendment to bring it in step passes on only once the Shared services agreement owner has approved it. Written for `bss:journey/new-service-introduction`, stage 5, and the follow-up check after a realignment (mgmt3-036).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The decision to offer the new service | That Business Support has decided by consensus to offer the service, and recorded it | Business Support (Team Management, Team decision log; journey stage 2) | no | always |
| The service agreement to check | The draft first agreement for the new service, or the agreement in force | Shared services management (Service agreement management; a first agreement is drafted by `propose-service-agreement`, Q-111) | no | always |
| *Proposed.* The described service and its service level | The service, its request route and its service level as Business Support defined them | Business Support (Service catalog & service levels; journey stages 3 and 4) | no | Open: whether the check needs them beyond the agreement (entry, open question 3) |
| The published service standards | The approved standards, with their versions, that shared services must meet | Standards (Standards publication and versioning, guarantee 5; Standards steward) | no | always |
| The agreement owner's approval | That the Shared services agreement owner approves or declines a drafted alignment amendment | Shared services agreement owner | no | when an amendment is drafted |

No fact about a person is an input or an output.

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The standards alignment result | Whether the agreement meets each applicable published service standard, and the gaps where it does not | Shared services agreement owner | no |
| The drafted alignment amendment | A proposed change to the agreement that would close the gaps | Shared services agreement owner, for approval | no |
| The approved alignment amendment | The amendment as the Shared services agreement owner approved it | Shared services management (Service agreement management), to be agreed by both sides | no |

## Preconditions

1. Business Support has decided by consensus to offer the new service and recorded the decision (journey stage 2 before stage 5; scenario "Alignment waits for Business Support's decision to offer the service").
2. The agreement for the service is in Shared services management, as a draft first agreement or the agreement in force (scenarios "A new service's agreement is brought in step with the service standards", "An agreement already in step is not amended", Given). A first agreement is drafted in service agreement management (Q-111, 10 December 2026).
3. Every standard applied is approved and published by Standards publication and versioning (its guarantee 5; domain map, "Only approved standards bind teams"; scenario "Only approved service standards are applied").
4. For approving or declining: an alignment amendment has been drafted from the standards alignment result (scenario "A new service's agreement is brought in step with the service standards").

## Guarantees

1. The agreement is compared with every published service standard that applies to the service, and the standards alignment result shows it in step or names each gap ("A new service's agreement is brought in step with the service standards"; "An agreement already in step is not amended"). Which standards apply is open (entry, open question 3).
2. An agreement found in step has no alignment amendment drafted and is left as it is ("An agreement already in step is not amended").
3. A standard Standards has not approved is never applied, and no agreement is amended on it ("Only approved service standards are applied").
4. An alignment amendment passes to Service agreement management only once the Shared services agreement owner has approved it; *Proposed:* a drafted or declined amendment changes nothing ("An amendment the agreement owner has not approved changes nothing"; graph mode reason).
5. An approved alignment amendment is not part of the service agreement in force until both sides have agreed it in Service agreement management ("A new service's agreement is brought in step with the service standards"; `mgmt:catalog/contract/service-agreement-management`, guarantee 4).
6. No agreement is checked or amended for a service Business Support has not decided to offer ("Alignment waits for Business Support's decision to offer the service").
7. The capability approves, changes or retires no standard, decides no exception, sets no service level and publishes no catalog entry (entry, Where it sits; domain map, Standards row).
8. For a new Business Support service, the check is finished before the service agreement is made: no first agreement is made while the check is unfinished (Service Management 5; "The check is finished before a new service's agreement is made").
9. After an agreement is realigned to a changed service standard (`record-agreement-realignment` in service agreement management; The Board, C-22), the realigned agreement is checked here as a follow-up. The realignment never waits on the check. A realigned agreement that makes an unapproved method binding through a service standard is named in the result and raised (open register 3, mgmt3-036; "A realigned agreement is checked afterwards and never held up").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Alignment is asked for a service Business Support has not decided by consensus to offer and recorded | `mgmt.not-ready.new-service-not-decided` (new) | Nothing is checked or amended (guarantee 6) | Take the service through Business Support's consensus first |
| No agreement, drafted or in force, is in Shared services management for the service | `mgmt.not-found.service-agreement-not-found` (existing) | Nothing is checked or amended | Check which service is meant; a first agreement is drafted in service agreement management |
| A standard to be applied is not published | `mgmt.not-found.standard-not-published` (existing) | It is not applied | Check which standard is meant |
| A standard to be applied has not been approved by Standards | `mgmt.not-ready.standard-not-approved` (existing) | It is not applied; nothing is amended on it (guarantee 3) | Take it through Standards; until then it is advice |
| *Proposed.* An alignment amendment is to pass on before the Shared services agreement owner has approved it | `mgmt.not-ready.alignment-amendment-not-approved` (new) | Nothing passes on; the agreement is unchanged (guarantee 4) | Put the drafted amendment to the Shared services agreement owner |
| *Proposed.* The Shared services agreement owner declines the drafted amendment | `mgmt.declined.alignment-amendment-declined` (new) | Nothing passes on; the agreement is unchanged (guarantee 4) | Redraft from the standards alignment result, or raise the gap (open question 2) |
| *Proposed.* The new service cannot meet an applicable service standard however its agreement is worded, or the agreement is to be agreed with a gap still open | `mgmt.undecided.service-standard-cannot-be-met` | Nothing is amended or passed on for that gap. Open: what follows | Stop and raise the open question (entry, open question 2) |
| The agreement is to be agreed before the check is finished | `mgmt.not-ready.service-standards-check-not-finished` (existing; replaces `mgmt.undecided.standards-check-before-first-agreement`, Service Management 5) | No first agreement is made (guarantee 8) | Finish the check |
| A realigned agreement makes a method binding through a service standard that Standards has not approved | `mgmt.not-permitted.unapproved-method-made-binding-by-service-standard` (existing; raised here too, mgmt3-036) | The realignment already recorded stands; the finding is in the result (guarantee 9) | The Shared services agreement owner takes the finding to Standards and to the other side of the agreement |

## Rules enforced

No catalog rule yet. From the domain map, Standards row ("Only approved standards bind teams"): precondition 3 and guarantee 3. From the context map, Standards to Shared services management ("Shared services are run to the standards"): guarantee 1. From the graph's mode reason (a role holder approves each change to an agreement): guarantee 4.

## Related capabilities

Edges to other capabilities in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team decision log (`bss:capability/team-decision-log`) | precedes | Service standards alignment | Stage 2 then stage 5; precondition 1 needs the decision recorded. Not `requires`: the recorded decision is an input fact, not a result made for this capability |
| Service catalog publication (`bss:capability/service-catalog-publication`) | precedes | Service standards alignment | Stage 3 then stage 5 (journey order; the described service is an input whose need is open) |
| Service level definition (`bss:capability/service-level-definition`) | precedes | Service standards alignment | Stage 4 then stage 5 (journey order; the service level is an input whose need is open) |
| Service standards alignment | precedes | Service agreement management (`mgmt:capability/service-agreement-management`) | The check precedes the agreement for a new service, as in the Management lifecycle journey (Service Management 5; guarantee 8). Replaces the earlier `parallel_with` |
| Service standards alignment | precedes | Team capacity planning (`bss:capability/team-capacity-planning`) | Stage 5 then stage 6 (journey order only) |
| Technical service offering (`tech:capability/technical-service-offering`) | precedes | Service standards alignment | Stage 2 then stage 3; order only (Technical graph; basis: `tech:catalog/contract/technical-service-offering`) |

## Links

- Capability entry: [`../capabilities/service-standards-alignment.md`](../capabilities/service-standards-alignment.md)
- Specification: [`../specifications/service-standards-alignment.feature`](../specifications/service-standards-alignment.feature)
- Rules: none in the catalog yet.
- Decisions: Management domain map, Decisions from review, "Does Standards belong with governance or shared services?" (Standards and Shared services management in one domain).
- Cross-domain contracts it relies on: none of its own. The agreement reaches Business Support through [`shared-services-management-to-service-catalog-service-levels-service-agreements`](shared-services-management-to-service-catalog-service-levels-service-agreements.md) (draft). Standards is in the same domain.

## Open questions

1. Decided (Service Management 5): the check is finished before the agreement for a new service is made. Whether it may be agreed with a gap open is part of open question 2. Splitting stage 5 of `bss:journey/new-service-introduction` into a check and an agreement is a graph change for the steward.
2. What follows when a new service cannot meet an applicable service standard (entry, open question 2). For the steward: it changes this specification's outcome and may add a stage (an exception request in Standards).
3. Which service standards apply to which service (entry, open question 3).
4. Whether Business Support sees the standards alignment result, and over which row (entry, open question 4).
5. Technical Team services and other uses (entry, open questions 5 and 6).
6. Decided (open register 3, mgmt3-036): a realigned agreement is checked afterwards (guarantee 9). Decided (fourth open register, mgmt4-039): the realignment arrives as an event, `mgmt:event/service-agreement-management/agreement-realigned` (Proposed id; agreement id, version and the service standard that caused it), emitted by `record-agreement-realignment` and consumed by `check-realigned-agreement`; the realignment never waits on the check. The edge `service-standards-alignment` `precedes` `service-agreement-management` stays, and no reverse edge is drawn (mgmt4-053).
