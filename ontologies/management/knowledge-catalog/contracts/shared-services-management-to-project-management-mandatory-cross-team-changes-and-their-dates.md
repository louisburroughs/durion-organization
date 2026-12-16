---
id: mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates
status: accepted
steward: mgmt:role/shared-services-agreement-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/shared-services-management
  to: pt:subdomain/project-management
  carries: "Mandatory cross-team changes and their dates out; progress back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/shared-services-management
  - pt:subdomain/project-management
  - mgmt:capability/mandatory-cross-team-change-coordination
sources:
  - ontologies/management/domain-models/context-map.md (Other Durion teams, Product Teams and Shared services management)
  - ontologies/product-team/domain-models/context-map.md (Project management, "Mandatory cross-team changes and their dates from the Management Team; progress back")
  - ontologies/management/domain-models/domain-map.md (Decisions from review, "Who runs a change that every Product Team must make by a fixed date?")
  - mgmt:catalog/capability/mandatory-cross-team-change-coordination
  - mgmt:catalog/specification/mandatory-cross-team-change-coordination
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/mandatory-change-planning)
  - pt:catalog/contract/mandatory-change-planning
---

# Mandatory cross-team changes and their dates: cross-domain contract

Each change declared mandatory, with its fixed date, is published from Shared services management to every Product Team's Project management, and each team's progress comes back there. The contract promises nothing about how a team plans or does the work in its own product.

## Context-map link realized

- Management context map, Other Durion teams: "Product Teams | Shared services management | Mandatory cross-team changes and their dates out; progress, with evidence of the change, back | Two-way" (`ontologies/management/domain-models/context-map.md`).
- Product Team context map: "Project management | Mandatory cross-team changes and their dates from the Management Team; progress back | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses the same way, each from its own side, and both show it two-way. The Management map names no Product Team subdomain; the Product Team map names Project management, which this contract uses.

## Owner

Shared services management subdomain, Shared Operations domain, Management Team. It owns the meaning of what is exposed: a change declared mandatory there, or by Compliance on a legal obligation, is published and tracked to the date there (Management domain map; conflict 13). Project management (each Product Team) is its customer on this link. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/mandatory-cross-team-change-coordination`. Receiving capability: `pt:capability/mandatory-change-planning` ("planning a change the Management Team has declared mandatory into the team's own work ... and reporting progress toward the fixed date"), with its contract [`mandatory-change-planning`](../../../product-team/knowledge-catalog/contracts/mandatory-change-planning.md).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The declared mandatory change | That a change is mandatory for every Product Team, and what the change is | no | Once it has been declared: by Management Team consensus on an approved standard or a decision to exit a vendor (Shared Operations 4), or by Compliance on a published legal obligation (conflict 13) |
| Its fixed date | The date by which every Product Team must have made and shown the change | no | With the declared change (capability contract, precondition 2) |

A change prepared but not declared is never exposed as mandatory (capability contract, guarantee 1).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* The team's progress | How far the team has come toward making and showing the change by the fixed date. Open: what it consists of (open question 2) | no | Open: when and how often a team reports is not recorded |
| Evidence the change is done | The check result of the Technical Team's tooling, or the team's own proof; either is accepted, and no team is made to use the tooling | no | When the team shows the change done |

## Permitted interactions

This is a **published constraint with a service behind it**, not an approval gate: the team plans and does the work itself, and its plan is not approved in the Management Team (capability contract, guarantee 4).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Shared services management | Publish a declared change and its fixed date to every Product Team; record and read each team's progress; know which teams are late | Approve or decline a team's plan; do the work in a product; make the method or the tooling |
| Project management (each Product Team) | Plan the change into its own work, do it in its own product and report progress back; ask Shared services management for a later date; for a change forced by an approved standard, ask Standards for an exception (the standard applies meanwhile) | Treat a prepared, undeclared change as mandatory |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Mandatory cross-team change | Management (draft); Technical (draft) | The Technical glossary says the meaning is the Management Team's to define. The Technical entry says "every team"; the Management decision says "every Product Team" (open question 1) |
| Fixed date (of a mandatory change) | Management (draft); Technical (draft) | |
| *Proposed.* Progress (toward the fixed date) | Management (draft) | Proposed term |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A team reports progress on, or asks about, a change that is not recorded | `mgmt.not-found.mandatory-change-not-found` | Checks which change is meant |
| A team is told of a change that no person has declared | `mgmt.not-ready.mandatory-change-not-declared` | Does not treat it as mandatory |
| A team puts its plan for the change for approval | `mgmt.not-permitted.team-plan-approval-for-mandatory-change` | Keeps planning in its own Project management and reports progress |
| *Proposed.* A team will miss, or has missed, the fixed date | `mgmt.undecided.missed-fixed-date-handling` | Reports its progress; what follows is open |

## Links

- Capability contracts on each side: Management: [`mandatory-cross-team-change-coordination`](mandatory-cross-team-change-coordination.md). Product Team: [`mandatory-change-planning`](../../../product-team/knowledge-catalog/contracts/mandatory-change-planning.md).
- Specifications: [`../specifications/mandatory-cross-team-change-coordination.feature`](../specifications/mandatory-cross-team-change-coordination.feature)
- Rules: [`../policies/mandatory-cross-team-change-declared-in-shared-services-management.md`](../policies/mandatory-cross-team-change-declared-in-shared-services-management.md)
- Decisions: Management domain map, Decisions from review, "Who runs a change that every Product Team must make by a fixed date?".

## Open questions

1. Whether the link carries changes to every Product Team only, or whether Business Support and the Technical Team are bound too; the row names Product Teams only, while the Technical Team's rows speak of "every team".
2. What a team's progress consists of, how often it is reported and what shows the change done. Needs agreement from `pt-management` (the receiving Project management side).
3. How a later-date request is decided (`mgmt:catalog/capability/mandatory-cross-team-change-coordination`, open question 7). Where the requests go is settled: a later date to Shared services management, an exception to an approved standard to Standards (conflict 13; Shared Operations 3).
