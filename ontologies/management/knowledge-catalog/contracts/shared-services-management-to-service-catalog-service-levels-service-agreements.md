---
id: mgmt:catalog/contract/shared-services-management-to-service-catalog-service-levels-service-agreements
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/shared-services-management
  to: bss:subdomain/service-catalog-service-levels
  carries: "Service agreements"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/business-support/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/shared-services-management
  - bss:subdomain/service-catalog-service-levels
  - mgmt:capability/service-agreement-management
sources:
  - ontologies/management/domain-models/context-map.md (Other Durion teams, Business Support Team and Shared services management)
  - ontologies/business-support/domain-models/context-map.md (Management Team, Service catalog & service levels, "service agreements")
  - ontologies/management/domain-models/domain-map.md (Shared services management row)
  - mgmt:catalog/capability/service-agreement-management
  - mgmt:catalog/specification/service-agreement-management
  - mgmt:catalog/contract/service-agreement-management
  - bss:catalog/contract/service-level-definition
---

# Service agreements: cross-domain contract

The service agreement in force for each Business Support service, and every change or withdrawal both sides have agreed, is made available from Shared services management to Business Support's Service catalog & service levels; Business Support brings to it the changes it has decided to its services. The contract promises nothing about how Business Support sets its service levels or publishes its catalog.

## Context-map link realized

- Management context map, Other Durion teams: "Business Support Team | Shared services management | Service agreements | Two-way" (`ontologies/management/domain-models/context-map.md`).
- Business Support context map, Management Team: "Service catalog & service levels | service agreements | Two-way" (`ontologies/business-support/domain-models/context-map.md`).

The two maps word what crosses the same way and both show it two-way. The Management map names no Business Support subdomain; the Business Support map names Service catalog & service levels, which this contract uses.

## Owner

Shared services management subdomain, Shared Operations domain, Management Team. It owns the meaning of what is exposed: the service agreements with the Business Support and Technical Teams sit there (Management domain map; Business Support glossary, "Service agreement"). Service catalog & service levels is the other side of each agreement and the customer of this link. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/service-agreement-management`. Receiving capabilities: `bss:capability/service-level-definition` (keeps levels "in step with the service agreements"; the receiving operation of a changed agreement is `bss:operation/service-level-definition/propose-service-level`, second confirmation cycle, Q-051 item 5) and `bss:capability/service-catalog-publication`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The service agreement in force | The last agreement both sides agreed for a service, including a first agreement for a new service (event `mgmt:event/service-agreement-management/service-agreement-made`; second confirmation cycle, 10 December 2026, Q-111) | no | Once agreed (capability contract, guarantees 4 and 12) |
| The changed service agreement | The agreement as both sides agreed it after a decided change (event `mgmt:event/service-agreement-management/service-agreement-changed`; Q-051 (5)) | no | Once both sides have agreed the change (guarantee 1) |
| The withdrawn service agreement | That the agreement for the service has ended by agreement (event `mgmt:event/service-agreement-management/service-agreement-changed`; Q-051 (5)) | no | Once both sides have agreed the withdrawal (guarantee 2) |

A draft, or a change only one side has agreed, is never exposed as the agreement in force (guarantee 4).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The decided service change | That Business Support decided by consensus to change or end a service, and what the change is | no | Before a change or withdrawal (capability contract, precondition 2) |
| Service catalog owner's agreement | That the providing side agrees the changed or withdrawn agreement | no | Before it is recorded (precondition 4) |

## Permitted interactions

This is an **agreed message between two parties to an agreement**, published by Shared services management in its own terms; Business Support translates it at its boundary (Management context map, section 2, open host service with an ACL at the team boundary). It is not a Product Team interface. If the Shared services agreement owner does not accept a change or withdrawal Business Support has decided, the current agreement stays in force and nothing is withdrawn; a Coaching & Advice member with no part in the service helps the two sides agree (K-01); if they still disagree, the Management Team's own route applies (E-1): the CEO or the CTO, whose answer is direction, then the board of directors (Business Support Service Management 6; mgmt4-036).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Shared services management | Hold the agreements; draft a changed or withdrawn agreement; record it once both sides agree; make the agreement in force available | Set or publish Business Support's service levels or catalog; decide Business Support's services for it; *Proposed:* handle open requests |
| Service catalog & service levels (Business Support) | Bring a decided change or ending; agree or not agree the changed agreement; read the agreement in force | Treat a draft or a one-sided change as the agreement in force |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Service agreement | Management (draft); Business Support (draft) | Business Support's entry calls it "Business Support's term for the Management concept" |
| *Proposed.* Service level | Business Support | Kept in step with the agreement; whether the agreement states levels itself is open (open question 1) |
| Service catalog | Business Support | |
| *Proposed.* Service standard | Management (candidate) | A new service's agreement waits for the check (Service Management 5); an agreement changes at once when a service standard changes (C-22); whether a change the providing team proposes is checked again is open (open question 2) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A change or withdrawal is asked for a service with no agreement recorded | `mgmt.not-found.service-agreement-not-found` | Checks which service is meant |
| A change is brought that Business Support has not decided and recorded | `mgmt.not-ready.service-change-not-decided` | Takes it through its own consensus first |
| A change is to be recorded with only one side's agreement | `mgmt.not-ready.service-agreement-not-agreed-by-both-sides` | Continues the agreement |
| *Proposed.* The withdrawal or change would move a responsibility a decision from review assigned | `mgmt.undecided.service-withdrawal-moves-responsibility` | Waits for the user's decision |
| The agreement owner does not agree to a decided change | `mgmt.declined.service-agreement-change-not-agreed` (renamed, mgmt5-029) | Keeps the listing and the service level as last published: the current agreement stays in force; a Coaching & Advice member with no part in the service helps the two sides agree (K-01); if they still disagree, the Management Team's own route (E-1): the CEO or the CTO, then the board of directors (Service Management 6; mgmt4-036) |

## Links

- Capability contracts on each side: Management: [`service-agreement-management`](service-agreement-management.md). Business Support: `bss:catalog/contract/service-level-definition`, `bss:catalog/contract/service-catalog-publication`.
- Specifications: [`../specifications/service-agreement-management.feature`](../specifications/service-agreement-management.feature)
- Rules: none in the catalog yet.
- Decisions: Business Support Service Management 5 and 6; Management Shared Operations 10 and 11; Q-111, C-21, C-22 (10 December 2026); mgmt4-036, mgmt4-039, P-06 (fourth open register).

## Open questions

1. What an agreement contains, and whether it states the service levels or refers to the published ones (entry, open question 6; `bss:catalog/capability/service-level-definition`, open question 3).
2. Whether a change is checked against service standards first (entry, open question 3). Answered for an existing agreement by The Board's C-22 (10 December 2026): it changes at once when a service standard changes, on `tech-experimentation-innovation`'s condition; the check for a first agreement is `mgmt.not-ready.service-standards-check-not-finished`.
3. Whether usage, performance and satisfaction reports reach Shared services management over this row: the Business Support graph sends them to Shared services management from Service Management subdomains with no row of their own (Business Support review notes for capacity-shortfall-response and people-practice-materials-upkeep).
