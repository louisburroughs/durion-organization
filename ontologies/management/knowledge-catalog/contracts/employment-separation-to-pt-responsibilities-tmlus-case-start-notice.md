---
id: mgmt:catalog/contract/employment-separation-to-pt-responsibilities-tmlus-case-start-notice
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/employment-separation
  to: pt:subdomain/responsibilities-tmlus
  carries: "Notice, to the team's Responsibilities & TMLUs, that a termination case under the TMLU procedures concerning a member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/employment-separation
  - pt:subdomain/responsibilities-tmlus
  - mgmt:capability/termination-decision
sources:
  - "ontologies/management/domain-models/context-map.md (section 3, Other Durion teams: Product Teams and Employment & separation, case-start notice; Board answer C-01)"
  - "ontologies/product-team/domain-models/context-map.md (Management Team: Responsibilities & TMLUs, notice from Employment & separation, into the Product Team)"
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-01, D-05)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-015, pt3-013)
  - mgmt:catalog/capability/termination-decision
  - mgmt:catalog/contract/termination-decision
  - mgmt:catalog/contract/employment-separation-to-responsibilities-tmlus-case-start-notice
---

# Case-start notice to a Product Team's Responsibilities & TMLUs: cross-domain contract

Tells a Product Team's Responsibilities & TMLUs, after the member concerned has been told, that a termination case under the TMLU procedures concerning one of its members has started, and that the member's original TMLU is to be handed to Governance. It never carries the grounds and is its own message, separate from the departure notice (Board answer C-01; D-05). It is the Product Team copy of [`employment-separation-to-responsibilities-tmlus-case-start-notice`](employment-separation-to-responsibilities-tmlus-case-start-notice.md): the same event, only the receiver changed (third open register, mgmt3-015, pt3-013).

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Product Teams | Employment & separation | Notice, to the team's Responsibilities & TMLUs, that a termination case under the TMLU procedures concerning a member has started, sent after the member has been told, and that the original TMLU is to be handed to Governance; never the grounds; its own message, separate from the departure notice (Board answer C-01; Q-036, round 3) | Out to the team |

Mirrored in the Product Team map (Management Team: Responsibilities & TMLUs, notice from Employment & separation, into the Product Team).

## Owner

Employment & separation (Human Resources, Management Team) owns the meaning of the notice. Responsibilities & TMLUs (Management domain, Product Team) is its customer and acts on it by handing the original TMLU to Governance (Product Team map: Responsibilities & TMLUs, the original TMLU to Governance). A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: `mgmt:capability/termination-decision` (operation `notify-team-of-case-start`, event `mgmt:event/termination-decision/case-start-notified`). Receiving operation, named by `pt-management`: `pt:operation/tmlu-record-keeping/hand-over-tmlu-original` (which consumes the event).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| That a termination case under the TMLU procedures concerning the member has started | A fact about the member; which member, and nothing about why | yes; held in Employment & separation | Only after the member has been told that the case has started (termination decision contract, precondition 4 and guarantee 8) |
| That the original TMLU is to be handed to Governance | An instruction about the record | no | With the notice |

Never exposed: the grounds of the case, the findings of any investigation, or the decision.

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| Nothing is required from Responsibilities & TMLUs on this link | The original reaches Governance on its own row | | |

## Permitted interactions

Kind of interface: a published fact (a notice), not a request for approval and not an approval gate on the team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Employment & separation | Send the notice once the member has been told | Send it before the member is told; say anything about the grounds; use it as the departure notice |
| Responsibilities & TMLUs (Product Team) | Hand the original TMLU to Governance; keep its own records | Ask for the grounds on this link; take the notice as a decision on the member's employment or membership |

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
- Invariant: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md)

## Open questions

1. What the team is told of the decision itself, beyond the departure notice termination execution gives (termination decision contract, open question 6).
