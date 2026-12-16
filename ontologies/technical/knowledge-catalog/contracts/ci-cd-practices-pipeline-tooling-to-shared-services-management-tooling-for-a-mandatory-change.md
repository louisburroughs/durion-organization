---
id: tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/ci-cd-practices-pipeline-tooling
  to: mgmt:subdomain/shared-services-management
  carries: "The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back"
  maps:
    - ontologies/technical/domain-models/context-map.md
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - tech:subdomain/ci-cd-practices-pipeline-tooling
  - mgmt:subdomain/shared-services-management
  - tech:capability/mandatory-change-tooling
sources:
  - "ontologies/technical/domain-models/context-map.md (Management Team: CI/CD practices & pipeline tooling, \"The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back (fourth open register, tech4-060 part 2)\", Two-way)"
  - "ontologies/management/domain-models/context-map.md (Other Durion teams: Technical Team | Shared services management | The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back (fourth open register, tech4-060 part 2) | Two-way)"
  - ontologies/technical/domain-models/domain-map.md (Decisions from review, "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?")
  - tech:catalog/capability/mandatory-change-tooling
  - tech:catalog/specification/mandatory-change-tooling
  - tech:catalog/contract/mandatory-change-tooling
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - "ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 4)"
  - "ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 6)"
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-078)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-040, A1, tech3-016)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-059, tech4-060)
---

# The tooling for a mandatory change: cross-domain contract

CI/CD practices & pipeline tooling makes the approved tooling for each declared mandatory cross-team change available to Shared services management, which tracks the change to its fixed date. It promises nothing about how any team makes the change or about the tracking itself.

## Context-map link realized

- Technical context map, Other Durion teams, Management Team: "CI/CD practices & pipeline tooling | The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back (fourth open register, tech4-060 part 2) | Two-way" (`ontologies/technical/domain-models/context-map.md`).
- Management context map, Other Durion teams: "Technical Team | Shared services management | The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back (fourth open register, tech4-060 part 2) | Two-way" (`ontologies/management/domain-models/context-map.md`).

The sending subdomain is **CI/CD practices & pipeline tooling**, confirmed as written (fourth open register, tech4-060 part 1). The row is widened to **two-way** (tech4-060 part 2, accepted by `mgmt-shared-operations` with the Management mirror): "The declared mandatory change that starts the tooling, from Shared services management; the tooling for a mandatory change every team must make by a fixed date, back". The Management map names Shared services management, which this contract uses.

## Owner

CI/CD practices & pipeline tooling subdomain, Delivery Practices & Tooling domain, Technical Team. It owns the meaning of what is exposed: it supplies the tooling for a mandatory change (Technical domain map, Decisions from review). Shared services management is its customer on this link. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `tech:capability/mandatory-change-tooling`. Receiving capability: `mgmt:capability/mandatory-cross-team-change-coordination` (its contract lists "The tooling for the change" as an input after declaration).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The tooling for the mandatory change | Approved pipeline tooling with which a team may make the declared change in its own product and show that it is done; its use is optional (decision, Delivery Practices & Tooling 6) | no | Once a Pipeline tooling engineer other than its builder has approved it (capability contract, guarantees 2, 3 and 7; decision, Delivery Practices & Tooling 4) |
| What counts as evidence | That the tooling's check result is accepted evidence that a team has made the change, and that a team which does not use the tooling declares the change with its own proof; either reaches Shared services management from the team (decision, Delivery Practices & Tooling 6) | no | With the tooling |

Drafted tooling that has not been approved is never exposed (capability contract, guarantee 2).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The declared mandatory change and its fixed date | That a change is mandatory, what it is and by when; it starts the tooling | no | Before the tooling is drafted (capability contract, precondition 1). From Shared services management on this row, now two-way (fourth open register, tech4-060 part 2). An input fact; no event id is named |

## Permitted interactions

This is a **service** from the Technical Team to the Management Team, not an approval gate in either direction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| CI/CD practices & pipeline tooling | Make approved tooling for a declared change available; say which change it is for | Make the change in any product; run anything in production; track any team to the date; expose unapproved tooling |
| Shared services management | Receive the tooling and use it in tracking the change to the date; accept a team's check result or its own declared proof as evidence (decision, Delivery Practices & Tooling 6) | Approve or decline the tooling on the Technical Team's behalf; require a team to use the tooling (decision, Delivery Practices & Tooling 6) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Mandatory cross-team change | Management (draft); Technical (draft) | The Technical glossary says the meaning is the Management Team's to define. *Proposed:* "Every team" (the row) against "every Product Team" (Management decision) is open (open question 4) |
| Fixed date (of a mandatory change) | Management (draft); Technical (draft) | |
| *Proposed.* Mandatory change tooling | Technical (draft) | Proposed in this run's notes |
| *Proposed.* Completion evidence (of a mandatory change) | Technical (draft) | The tooling's check result, or the team's own declared proof (decision, Delivery Practices & Tooling 6) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Tooling is asked for a change that has not been declared mandatory | `tech.not-ready.mandatory-change-not-declared` | Declares the change first, or does not treat it as mandatory |
| Tooling is asked before it has been approved | `tech.not-ready.mandatory-change-tooling-not-approved` | Waits for the approved tooling |
| *Proposed.* Tooling is asked for a change for which none is recorded | `tech.not-found.mandatory-change-tooling-not-found` | Checks which change is meant |
| The tooling cannot be ready by the fixed date | `tech.not-ready.mandatory-change-tooling-late` | Has been told from CI/CD practices & pipeline tooling on the separate two-way late-notice row, which brings what gives way back (open register, tech-078; third open register, mgmt3-040 option B and A1); decides what gives way by Management Team consensus (C-16) |
| *Proposed.* The Technical Team is asked to make the change in a product or to cover a team | `tech.not-permitted.mandatory-change-run-by-technical-team` | Arranges cover in the Management Team; the Product Team makes the change |

## Links

- Capability contracts on each side: Technical: [`mandatory-change-tooling`](mandatory-change-tooling.md). Management: [`mandatory-cross-team-change-coordination`](../../../management/knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md).
- Specifications: [`../specifications/mandatory-change-tooling.feature`](../specifications/mandatory-change-tooling.feature)
- Rules: [`../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md)
- Decisions: Technical domain map, Decisions from review, "Which Technical Team subdomain supplies the method and tooling for a mandatory change that every team must make by a fixed date?"

## Open questions

1. *Closed* (Delivery Practices & Tooling 6): the tooling's check result is accepted evidence, or the team declares the change with its own proof; either goes from the team to Shared services management, not over this link. The Management row now reads "Mandatory cross-team changes and their dates out; progress, with evidence of the change, back" (Product Teams to Shared services management; `ontologies/management/domain-models/context-map.md`).
2. *Closed* (fourth open register, tech4-060, 11 December 2026): the declared change and its fixed date reach CI/CD practices & pipeline tooling on this row, widened to two-way; `tech.undecided.mandatory-change-tooling-route` is retired, with no replacement. The method for the change comes on a Technical-internal row from Technology portability & migration methods (tech4-060 part 3, the same row as tech4-073 link 3).
3. *Closed* (Delivery Practices & Tooling 4): the Product Teams receive the tooling directly on the row "pipeline tooling, CI checks" into DevOps. Confirmed by the fifth open register (mgmt5-026, 11 December 2026): Shared services management does not pass the tooling on; it keeps the declared change, the late-tooling notice and readiness tracking (`record-readiness-notice`), and this row carries the tooling there for tracking only.
4. Whether the tooling serves every team or every Product Team only.
5. The late-tooling notice and what gives way travel on a separate two-way row that starts in CI/CD practices & pipeline tooling at both ends (third open register, mgmt3-040 option B, A1, tech3-016). Its own cross-domain contract is [`ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice`](ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice.md) (fourth open register, tech4-059); this contract does not stand in for it.
