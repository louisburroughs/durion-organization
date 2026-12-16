---
id: mgmt:catalog/contract/employment-separation-to-responsibilities-tmlus-case-start-notice
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/employment-separation
  to: mgmt:subdomain/responsibilities-tmlus
  carries: "Notice that a termination case under the TMLU procedures concerning a Management Team member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/employment-separation
  - mgmt:subdomain/responsibilities-tmlus
  - mgmt:capability/termination-decision
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Employment & separation to Responsibilities & TMLUs, case-start notice; Board answer C-01; D-08)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01, D-05, D-08)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-015)
  - mgmt:catalog/capability/termination-decision
  - mgmt:catalog/contract/termination-decision
  - mgmt:catalog/contract/governance-to-employment-separation-original-tmlus
---

# Case-start notice to the Management Team's Responsibilities & TMLUs: cross-domain contract

Tells the Management Team's own Responsibilities & TMLUs, after the member concerned has been told, that a termination case under the TMLU procedures concerning one of its members has started, and that the member's original TMLU is to be handed to Governance. It never carries the grounds. It is its own message, separate from the departure notice (Board answer C-01; D-05 added the operation; D-08 named the receiving subdomain). The link runs between two Management Team domains (Human Resources and Team Management), not between teams. The same event goes to the other teams' Responsibilities & TMLUs under their own contracts (third open register, mgmt3-015, pt3-013, bss3-015, tech3-015).

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Employment & separation | Responsibilities & TMLUs | Notice that a termination case under the TMLU procedures concerning a Management Team member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds; its own message, separate from the departure notice | Management `context-map.md`, section 1 (Board answer C-01; D-08) |

## Owner

Employment & separation (Human Resources, Management Team) owns the meaning of the notice. Responsibilities & TMLUs (Team Management, Management Team) is its customer and acts on it by handing the original TMLU record to Governance (Management context map: Responsibilities & TMLUs to Governance, open register 2, mgmt2-065). A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/termination-decision` (operation `notify-team-of-case-start`, event `mgmt:event/termination-decision/case-start-notified`). Receiving operation: `mgmt:operation/member-tmlu-record-keeping/hand-over-member-tmlu-original`.

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| That a termination case under the TMLU procedures concerning the member has started | A fact about the member; which member, and nothing about why | yes; held in Employment & separation | Only after the member has been told that the case has started (termination decision contract, precondition 4 and guarantee 8) |
| That the original TMLU is to be handed to Governance | An instruction about the record | no | With the notice |

Never exposed: the grounds of the case, the findings of any investigation, or the decision.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required from Responsibilities & TMLUs on this link | The original reaches Governance on its own row, and Governance supplies it to the case under [`governance-to-employment-separation-original-tmlus`](governance-to-employment-separation-original-tmlus.md) | | |

## Permitted interactions

Kind of interface: a published fact (a notice), not a request for approval. Nothing waits for the team's agreement.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Employment & separation | Send the notice once the member has been told | Send it before the member is told; say anything about the grounds; use it as the departure notice |
| Responsibilities & TMLUs (Management Team) | Hand the original TMLU record to Governance; *Proposed:* keep its copy | Ask Employment & separation for the grounds on this link; take the notice as a decision on the member's employment |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| TMLU (Team Member Letter of Understanding) | Product Team | The member agreement; never "PMLU" |
| TMLU procedures | Management | Content not recorded |
| Termination case | Management | Decided by the Management Team only |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The notice is asked for before the case is prepared | `mgmt.not-ready.termination-case-not-prepared` | Nothing is sent; the team waits |

## Links

- Capability contract on the Management side: [termination-decision](termination-decision.md).
- Same notice to other teams: [`employment-separation-to-pt-responsibilities-tmlus-case-start-notice`](employment-separation-to-pt-responsibilities-tmlus-case-start-notice.md), [`employment-separation-to-bss-responsibilities-tmlus-case-start-notice`](employment-separation-to-bss-responsibilities-tmlus-case-start-notice.md), [`employment-separation-to-tech-responsibilities-tmlus-case-start-notice`](employment-separation-to-tech-responsibilities-tmlus-case-start-notice.md).
- Invariant: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)

## Open questions

1. What the team is told of the decision itself, beyond the departure notice termination execution gives (termination decision contract, open question 6).
2. Settled: receiving operation: `mgmt:operation/member-tmlu-record-keeping/hand-over-member-tmlu-original`.
