---
id: tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/ci-cd-practices-pipeline-tooling
  to: mgmt:subdomain/shared-services-management
  carries: "The tooling for a mandatory change every team must make by a fixed date"
  maps:
    - ontologies/technical/domain-models/context-map.md
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - tech:subdomain/ci-cd-practices-pipeline-tooling
  - mgmt:subdomain/shared-services-management
  - tech:capability/mandatory-change-tooling
sources:
  - "ontologies/technical/domain-models/context-map.md (Management Team: CI/CD practices & pipeline tooling, \"The tooling for a mandatory change every team must make by a fixed date\", Out to the team)"
  - "ontologies/management/domain-models/context-map.md (Other Durion teams: Technical Team | Shared services management | The tooling for a mandatory change every team must make by a fixed date | Into the Management Team)"
  - ontologies/technical/domain-models/domain-map.md (Decisions from review, "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?")
  - tech:catalog/capability/mandatory-change-tooling
  - tech:catalog/specification/mandatory-change-tooling
  - tech:catalog/contract/mandatory-change-tooling
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
---

# The tooling for a mandatory change: cross-domain contract

CI/CD practices & pipeline tooling makes the approved tooling for each declared mandatory cross-team change available to Shared services management, which tracks the change to its fixed date. It promises nothing about how any team makes the change or about the tracking itself.

## Context-map link realized

- Technical context map, Other Durion teams, Management Team: "CI/CD practices & pipeline tooling | The tooling for a mandatory change every team must make by a fixed date | Out to the team" (`ontologies/technical/domain-models/context-map.md`).
- Management context map, Other Durion teams: "Technical Team | Shared services management | The tooling for a mandatory change every team must make by a fixed date | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses the same way, and both show it one-way, into the Management Team. The Technical map names no Management subdomain; the Management map names Shared services management, which this contract uses.

## Owner

CI/CD practices & pipeline tooling subdomain, Delivery Practices & Tooling domain, Technical Team. It owns the meaning of what is exposed: it supplies the tooling for a mandatory change (Technical domain map, Decisions from review). Shared services management is its customer on this link. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `tech:capability/mandatory-change-tooling`. Receiving capability: `mgmt:capability/mandatory-cross-team-change-coordination` (its contract lists "The tooling for the change" as an input after declaration).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The tooling for the mandatory change | Approved pipeline tooling with which a team makes the declared change in its own product and shows that it is done | no | Once a person has approved it (capability contract, guarantees 2 and 3) |

Drafted tooling that has not been approved is never exposed (capability contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The declared mandatory change and its fixed date | That a change is mandatory, what it is and by when | no | Before the tooling is drafted (capability contract, precondition 1). Open: this row carries nothing back to the Technical Team, and no other row does (open question 2) |

## Permitted interactions

This is a **service** from the Technical Team to the Management Team, not an approval gate in either direction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| CI/CD practices & pipeline tooling | Make approved tooling for a declared change available; say which change it is for | Make the change in any product; run anything in production; track any team to the date; expose unapproved tooling |
| Shared services management | Receive the tooling and use it in tracking the change to the date | Approve or decline the tooling on the Technical Team's behalf. Open: whether it passes the tooling on to the Product Teams (open question 3) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Mandatory cross-team change | Technical (draft) | The Technical glossary says the meaning is the Management Team's to define. "Every team" (the row) against "every Product Team" (Management decision) is open (open question 4) |
| Fixed date (of a mandatory change) | Technical (draft) | |
| Mandatory change tooling | none | Proposed in this run's notes |
| Completion evidence (of a mandatory change) | none | Proposed in this run's notes; what it consists of is open (open question 1) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Tooling is asked for a change that has not been declared mandatory | `tech.not-ready.mandatory-change-not-declared` | Declares the change first, or does not treat it as mandatory |
| Tooling is asked before it has been approved | `tech.not-ready.mandatory-change-tooling-not-approved` | Waits for the approved tooling |
| Tooling is asked for a change for which none is recorded | `tech.not-found.mandatory-change-tooling-not-found` | Checks which change is meant |
| The Technical Team is asked to make the change in a product or to cover a team | `tech.not-permitted.mandatory-change-run-by-technical-team` | Arranges cover in the Management Team; the Product Team makes the change |
| It is needed what evidence a team gives that it is done, and how it arrives | `tech.undecided.mandatory-change-completion-evidence` | Tracks from what teams report under its own contract; what counts as evidence is open |

## Links

- Capability contracts on each side: Technical: [`mandatory-change-tooling`](mandatory-change-tooling.md). Management: [`mandatory-cross-team-change-coordination`](../../../management/knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md).
- Specifications: [`../specifications/mandatory-change-tooling.feature`](../specifications/mandatory-change-tooling.feature)
- Rules: [`../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md)
- Decisions: Technical domain map, Decisions from review, "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?"

## Open questions

1. What counts as evidence that a team is done, and how it reaches Shared services management: with the tooling over this link, from each team's own pipeline, or with the team's progress over the Project management link (gap, *Supplying tooling for a mandatory cross-team change*, stage 3).
2. How the declared change and its fixed date reach CI/CD practices & pipeline tooling: this row is one-way into the Management Team and no row runs back.
3. Whether the Product Teams receive the tooling from Shared services management or directly from the Technical Team (row "pipeline tooling, CI checks" into DevOps). Needs agreement from `mgmt-shared-operations`.
4. Whether the tooling serves every team or every Product Team only.
