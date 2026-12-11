---
id: mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/workplace-technology-support
  to: mgmt:subdomain/employment-separation
  carries: "A leaver's device not returned, for Employment & separation's decision on any step with the person; the device's asset status back"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/workplace-technology-support
  - mgmt:subdomain/employment-separation
  - mgmt:capability/device-provisioning-and-lifecycle
  - mgmt:capability/workplace-asset-register
  - mgmt:capability/offboarding
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Workplace technology & support to Employment & separation)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-20)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-018, mgmt3-042, P-45)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-05, mgmt4-065)
  - mgmt:catalog/contract/device-provisioning-and-lifecycle
  - mgmt:catalog/contract/workplace-asset-register
  - mgmt:catalog/contract/offboarding
---

# A leaver's device not returned: cross-domain contract

Workplace technology & support tells Employment & separation that a leaver's device is not returned, so that Employment & separation decides any step with the person. Employment & separation sends back only the device id and its asset status, so that the workplace asset register is right. Nothing else about the person crosses back. It promises nothing about what Employment & separation decides with the person. Written in the third open register (work items mgmt3-018 and mgmt3-042, 10 December 2026).

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Workplace technology & support | Employment & separation | A leaver's device not returned, for Employment & separation's decision on any step with the person (a remote lock may follow at once; a remote wipe only after the legal-hold check clears) | Employment & separation decides what follows a device not returned (The Board, C-20) |
| Employment & separation | Workplace technology & support | The device id and its asset status (written off, recovered or still pending); no reason, no deduction, no fact about the person | Disposal of old equipment and the asset register sit in Workplace technology & support (third open register, mgmt3-042: the row becomes two-way) |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team. The row is drawn one way today; making it two-way is for the cartographer (apply-3 notes). "Personal data stays inside this domain" (Human Resources, context map section 2) applies: the facts about the person cross only toward Human Resources.

## Owner

Workplace technology & support subdomain, Shared Operations domain, Management Team: it owns the meaning of "not returned" and of the asset status. Employment & separation (Human Resources domain) owns the decision with the person and keeps every fact about it. A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capabilities: `mgmt:capability/device-provisioning-and-lifecycle` (operation `record-device-not-returned`, event `mgmt:event/device-provisioning-and-lifecycle/device-not-returned`); on the way back, `mgmt:capability/offboarding` (operation `record-device-not-returned-decision`, for `mgmt-human-resources` to give the event). Receiving capabilities: `mgmt:capability/offboarding` (`record-device-not-returned-decision`); on the way back, `mgmt:capability/workplace-asset-register` (`record-device-asset-status`).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| That a leaver's device is not returned | Which leaver's device has not come back, that a prepaid return kit was sent and at least two reminders went unanswered, and that the device was locked remotely | yes | 10 business days after the leaver's last working day, once the kit and two unanswered reminders are on record (The Board, P-45; device contract, precondition 5) |

Event: `mgmt:event/device-provisioning-and-lifecycle/device-not-returned`, emitted by `mgmt:operation/device-provisioning-and-lifecycle/record-device-not-returned`.

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The renewed request for a decision on an overdue device | The device id and the overdue flag only: the device has stayed still pending for more than 30 calendar days | no | 30 calendar days after the device was recorded as not returned, if no written off or recovered status has come back (The Board, P-05, mgmt4-065, fourth open register); then again every 30 calendar days until a decision is recorded or the device is returned (The Board, P-11, fifth open register, mgmt5-034, draft) |

Sent by `mgmt:operation/workplace-asset-register/request-overdue-device-decision`. Event (*Proposal*, fifth open register, stage 2, at `mgmt-human-resources`' request): `mgmt:event/workplace-asset-register/overdue-device-decision-requested`, for `mgmt:operation/offboarding/record-device-not-returned-decision` to consume (its `consumes` entry is `mgmt-human-resources`').

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The asset status of a device not returned | The device id and one status: written off, recovered or still pending (mgmt3-042) | no | Once Employment & separation has decided |

Event (*Proposed* id, for `mgmt-human-resources` to confirm): `mgmt:event/offboarding/device-asset-status-decided`, emitted by `mgmt:operation/offboarding/record-device-not-returned-decision` and consumed by `mgmt:operation/workplace-asset-register/record-device-asset-status`.

## Permitted interactions

Kind of interface: an agreed message between two domains of the Management Team, one each way.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Workplace technology & support | Tell Employment & separation a device is not returned; lock it remotely at once; wipe it remotely only after `check-legal-hold` clears; record the asset status that comes back | Decide any step with the person; record a reason, a deduction or any fact about the person; record a device as not returned before the return period has passed |
| Employment & separation | Decide what follows with the person; send back the device id and its asset status | Send a reason, a deduction or any other fact about the person on this link; lock or wipe a device |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Device not returned | none | 10 business days after the last working day, with a prepaid return kit sent and two unanswered reminders (P-45). *Proposed* glossary term |
| Asset status | none | Written off, recovered or still pending (mgmt3-042). Other asset states are open (`mgmt.undecided.asset-states-not-defined`) |
| Leaver signal | Management (draft) | The trigger for recovery, on the row Employment & separation to Workplace technology & support (Human Resources 2) |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| A device is to be recorded as not returned before the return period has passed, or without the kit and two unanswered reminders | `mgmt.not-ready.device-return-period-not-passed` (new) | Employment & separation is not told; nothing for it to do |
| A remote wipe is asked before the legal hold check clears | `mgmt.not-ready.legal-hold-check-not-cleared` | Nothing; the device is locked, not wiped |
| The status sent back carries a reason or a fact about the person, or is not one of the three statuses | `mgmt.not-permitted.asset-status-carries-personal-detail` (new) | Employment & separation sends the device id and one status only |

## Links

- Capability contracts on each side: Workplace technology & support: [`device-provisioning-and-lifecycle`](device-provisioning-and-lifecycle.md), [`workplace-asset-register`](workplace-asset-register.md). Employment & separation: [`offboarding`](offboarding.md) (for `mgmt-human-resources` to confirm the consumer and name the event back).
- Specifications: [`../specifications/device-provisioning-and-lifecycle.feature`](../specifications/device-provisioning-and-lifecycle.feature) ("A device not returned is decided in Employment & separation"; "Only the device's asset status comes back from Employment & separation"), [`../specifications/workplace-asset-register.feature`](../specifications/workplace-asset-register.feature).
- Decisions: The Board, C-20 (second confirmation cycle); P-45 and mgmt3-042 (third open register).

## Open questions

1. The event back is named here as a Proposal; `mgmt-human-resources` emits it and may name it otherwise.
2. Decided (The Board, P-05, mgmt4-065, fourth open register, draft): a device may stay "still pending" for at most 30 calendar days after it was recorded as not returned; then Workplace technology & support flags it as overdue and asks Employment & separation again; the device stays locked remotely. The request repeats at the same interval, 30 calendar days, until a decision is recorded or the device is returned; each repeat carries only the device id and the overdue flag (The Board, P-11, fifth open register, mgmt5-034 and mgmt5-051, draft; figure not checked against law). Still open: the event id for the renewed request, and Employment & separation's consuming operation (`mgmt-human-resources`).
3. Whether Offboarding's close-out may be approved while a device is still pending is that contract's open question 4.
