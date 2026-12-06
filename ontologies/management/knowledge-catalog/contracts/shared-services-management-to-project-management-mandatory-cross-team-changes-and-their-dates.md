---
id: mgmt:catalog/contract/shared-services-management-to-project-management-mandatory-cross-team-changes-and-their-dates
status: draft
steward: TBD
version: 0.1.0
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
  - ontologies/product-team/knowledge-graph/graph.yaml (pt:capability/mandatory-change-planning, candidate)
---

# Mandatory cross-team changes and their dates: cross-domain contract

Shared services management makes each change declared mandatory, with its fixed date, known to every Product Team's Project management, and takes back each team's progress toward the date. It promises nothing about how a team plans or does the work in its own product.

## Context-map link realized

- Management context map, Other Durion teams: "Product Teams | Shared services management | Mandatory cross-team changes and their dates out; progress back | Two-way" (`ontologies/management/domain-models/context-map.md`).
- Product Team context map: "Project management | Mandatory cross-team changes and their dates from the Management Team; progress back | Two-way" (`ontologies/product-team/domain-models/context-map.md`).

The two maps word what crosses the same way, each from its own side, and both show it two-way. The Management map names no Product Team subdomain; the Product Team map names Project management, which this contract uses.

## Owner

Shared services management subdomain, Shared Operations domain, Management Team. It owns the meaning of what is exposed: it declares the change mandatory and tracks it to the date (Management domain map, Decisions from review). Project management (each Product Team) is its customer on this link. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/mandatory-cross-team-change-coordination`. Receiving capability: `pt:capability/mandatory-change-planning` (candidate; "planning a change the Management Team has declared mandatory into the team's own work ... and reporting progress toward the fixed date"). No Product Team capability contract for it is written yet.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The declared mandatory change | That a change is mandatory for every Product Team, and what the change is | no | Once a person has declared it (capability contract, guarantee 1) |
| Its fixed date | The date by which every Product Team must have made and shown the change | no | With the declared change (capability contract, precondition 2) |

A change prepared but not declared is never exposed as mandatory (capability contract, guarantee 1).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The team's progress | How far the team has come toward making and showing the change by the fixed date. Open: what it consists of (open question 2) | no | Open: when and how often a team reports is not recorded |

## Permitted interactions

This is a **published constraint with a service behind it**, not an approval gate: the team plans and does the work itself, and its plan is not approved in the Management Team (capability contract, guarantee 4).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Shared services management | Publish a declared change and its fixed date to every Product Team; record and read each team's progress; know which teams are late | Approve or decline a team's plan; do the work in a product; make the method or the tooling |
| Project management (each Product Team) | Plan the change into its own work, do it in its own product and report progress back | Treat a prepared, undeclared change as mandatory. Open: whether it may ask for a later date or an exception, and where (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Mandatory cross-team change | Technical (draft) | The Technical glossary says the meaning is the Management Team's to define; proposed for the Management glossary in this run's notes. The Technical entry says "every team"; the Management decision says "every Product Team" (open question 1) |
| Fixed date (of a mandatory change) | Technical (draft) | Proposed for the Management glossary in this run's notes |
| Progress (toward the fixed date) | none | Proposed in this run's notes |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A team reports progress on, or asks about, a change that is not recorded | `mgmt.not-found.mandatory-change-not-found` | Checks which change is meant |
| A team is told of a change that no person has declared | `mgmt.not-ready.mandatory-change-not-declared` | Does not treat it as mandatory |
| A team puts its plan for the change for approval | `mgmt.not-permitted.team-plan-approval-for-mandatory-change` | Keeps planning in its own Project management and reports progress |
| A team will miss, or has missed, the fixed date | `mgmt.undecided.missed-fixed-date-handling` | Reports its progress; what follows is open |

## Links

- Capability contracts on each side: Management: [`mandatory-cross-team-change-coordination`](mandatory-cross-team-change-coordination.md). Product Team: none written yet for `pt:capability/mandatory-change-planning`.
- Specifications: [`../specifications/mandatory-cross-team-change-coordination.feature`](../specifications/mandatory-cross-team-change-coordination.feature)
- Rules: [`../policies/mandatory-cross-team-change-declared-in-shared-services-management.md`](../policies/mandatory-cross-team-change-declared-in-shared-services-management.md)
- Decisions: Management domain map, Decisions from review, "Who runs a change that every Product Team must make by a fixed date?".

## Open questions

1. Whether the link carries changes to every Product Team only, or whether Business Support and the Technical Team are bound too; the row names Product Teams only, while the Technical Team's rows speak of "every team".
2. What a team's progress consists of, how often it is reported and what shows the change done. Needs agreement from `pt-management` (the receiving Project management side).
3. Whether a team may ask for a later date or an exception, and where: Standards decides exceptions to approved standards, but a change forced by a shared vendor is not a standard. Not recorded (gap, *Running a mandatory cross-team change*, stage 6).
4. Whether the method and the tooling travel with the change over this link, or reach the team directly from the Technical Team: no row carries them to the Product Teams.
