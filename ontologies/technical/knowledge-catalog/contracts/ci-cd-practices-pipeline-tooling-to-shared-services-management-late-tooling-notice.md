---
id: tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-late-tooling-notice
status: accepted
steward: tech:role/pipeline-tooling-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/ci-cd-practices-pipeline-tooling
  to: mgmt:subdomain/shared-services-management
  carries: "Notice that the tooling for a declared mandatory change cannot be ready by its fixed date; what gives way, back"
  maps:
    - ontologies/technical/domain-models/context-map.md
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - tech:subdomain/ci-cd-practices-pipeline-tooling
  - mgmt:subdomain/shared-services-management
  - tech:capability/mandatory-change-tooling
sources:
  - "ontologies/technical/domain-models/context-map.md (Management Team: the two-way late-notice row from CI/CD practices & pipeline tooling)"
  - ontologies/management/domain-models/context-map.md
  - tech:catalog/capability/mandatory-change-tooling
  - tech:catalog/contract/mandatory-change-tooling
  - tech:catalog/contract/ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change
  - mgmt:catalog/contract/mandatory-cross-team-change-coordination
  - mgmt:catalog/policy/mandatory-cross-team-change-declared-in-shared-services-management
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-078)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-040, A1, tech3-016)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (tech4-059)
---

# Late tooling for a mandatory change: cross-domain contract

When the tooling for a declared mandatory change cannot be ready by its fixed date, CI/CD practices & pipeline tooling tells Shared services management, and Shared services management sends back what gives way, which the Management Team decides by consensus. This contract fixes the shape of both facts. It promises nothing about the decision itself, and it carries no events: both sides take what crosses as facts (fourth open register, tech4-059, agreed by `tech-delivery-practices-tooling` and `mgmt-shared-operations`).

## Context-map link realized

- Technical context map, Other Durion teams, Management Team: the two-way row that starts in CI/CD practices & pipeline tooling and carries the late-tooling notice out and what gives way back (third open register, mgmt3-040 option B and A1, tech3-016) (`ontologies/technical/domain-models/context-map.md`).
- Management context map, Other Durion teams: its mirror, Technical Team to Shared services management (`ontologies/management/domain-models/context-map.md`).

This row is separate from the row that carries the tooling itself and the declared change ([`ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change`](ci-cd-practices-pipeline-tooling-to-shared-services-management-tooling-for-a-mandatory-change.md)); neither contract stands in for the other.

## Owner

CI/CD practices & pipeline tooling subdomain, Delivery Practices & Tooling domain, Technical Team, owns the meaning of the notice. Shared services management (Management Team) owns the meaning of what gives way. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `tech:capability/mandatory-change-tooling` (operation `issue-late-tooling-notice`; what gives way is taken in by `propose-change-tooling`). Receiving capability: `mgmt:capability/mandatory-cross-team-change-coordination` (its operation `record-what-gives-way` records the Management Team's decision).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| Notice that the tooling cannot be ready by the fixed date | An output fact: which tooling is late, for which declared change, and by how much | no | *Proposed:* As soon as a Pipeline tooling engineer has approved the notice (capability contract, guarantee 9; open register, tech-078) |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| What gives way | An input fact: the Management Team's consensus decision on one of three things: the date moves (never a date set by law); the scope narrows; or teams proceed with their own method or proof (The Board, C-16) | no | After a late-tooling notice, before the tooling is drafted again for the changed date or scope (`propose-change-tooling`, conditional input) |

No event ids are named on either side (tech4-059).

## Permitted interactions

This is a **service** between two teams, not an approval gate in either direction.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| CI/CD practices & pipeline tooling | Tell Shared services management that the tooling will be late, and by how much; take in what gives way and redraft the tooling to it | Make unapproved tooling available to save time; decide what gives way; move a fixed date; make the change in any product |
| Shared services management | Receive the notice; send back what the Management Team decided gives way | Approve or decline the tooling on the Technical Team's behalf; move a date set by law (C-16) |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Mandatory cross-team change | Management (draft); Technical (draft) | The meaning is the Management Team's to define |
| Fixed date (of a mandatory change) | Management (draft); Technical (draft) | |
| *Proposed.* What gives way | none | The three outcomes of C-16; not yet in a glossary |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The tooling cannot be ready by the fixed date | `tech.not-ready.mandatory-change-tooling-late` | Shared services management takes the notice to the Management Team, which decides what gives way by consensus (C-16) |
| A notice is asked for a change that has not been declared mandatory | `tech.not-ready.mandatory-change-not-declared` | Declares the change first, or does not treat it as mandatory |

## Links

- Capability contracts on each side: Technical: [`mandatory-change-tooling`](mandatory-change-tooling.md). Management: [`mandatory-cross-team-change-coordination`](../../../management/knowledge-catalog/contracts/mandatory-cross-team-change-coordination.md).
- Specification: [`../specifications/mandatory-change-tooling.feature`](../specifications/mandatory-change-tooling.feature)
- Rules: [`mandatory-cross-team-change-declared-in-shared-services-management`](../../../management/knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md)
- Decisions: open register, tech-078; third open register, mgmt3-040 option B and A1; The Board, C-16; fourth open register, tech4-059 and tech4-040.

## Open questions

1. *Closed*: the Management tool design (`mandatory-cross-team-change-coordination`, `record-what-gives-way`) names this contract and the Management context map carries the mirror row.
2. "What gives way" is not a glossary term yet.
