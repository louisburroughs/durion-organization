---
id: mgmt:catalog/contract/device-provisioning-and-lifecycle
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/device-provisioning-and-lifecycle
graph_nodes: [mgmt:capability/device-provisioning-and-lifecycle]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
  - mgmt:catalog/capability/device-provisioning-and-lifecycle
  - mgmt:catalog/specification/device-provisioning-and-lifecycle
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-20)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-25, P-45, mgmt3-018, mgmt3-019, mgmt3-038, mgmt3-042, R-29)
  - mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned
---

# Device provisioning and lifecycle: capability contract

Promises the joiner setup that a new employee is issued a working workplace device, set up within Business Support's security and access policies, and that a device which has to be bought is bought through Procurement. It covers the issue of a device to a new employee (`mgmt:journey/new-hire-employment`, stage 8) and, since the second confirmation cycle (The Board, C-20, 10 December 2026), the recovery of a leaver's device and a device not returned (`mgmt:journey/workplace-leaver-recovery`, stage 6); maintaining and replacing devices are not in this draft.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for a device for a new employee | Which new employee needs a workplace device. *Proposed:* Open: which facts about the person it carries | Joiner and leaver setup (Workplace technology & support) | yes; the employee record stays in Human Resources (Employment & separation) | always |
| A workplace device | A device the corporation holds, or one bought for the purpose | Workplace technology & support; Procurement when it has to be bought | no | always |
| *Proposed.* Where the device is to be delivered | The new employee's work location. Open: the data flow is not modelled (entry, open question 1) | Employment & separation; held there | yes | Open |
| The security and access policies for workplace devices | Published policies | Security policy & risk and Identity & access management (Business Support Team), on the context-map row "Security and access policies" into Workplace technology & support | no | always |
| The leaver signal | That a person is leaving, for device and account recovery | Employment & separation (context-map row "Leaver signal (device and account recovery)"; Human Resources 2) | yes | for a recovery |
| The confirmation that the device is returned | That the leaver's device has been received back | Workplace technology administrator (a return stands on the role holder's confirmation; Shared Operations other 18) | yes | for a recovery |
| That the legal hold check has cleared | That no legal hold covers the leaver's device: the result of `bss:operation/legal-hold-handling/check-legal-hold` (third open register, mgmt3-019, mgmt3-038) | Business Support's Legal hold handling (context-map row "the legal hold check cleared for a leaver"; Shared Operations 14). In the leaver recovery journey the check is held by the Records manager and the Workplace technology administrator (The Board, R-29) | no | before any wipe, local or remote |
| The return kit and reminders sent | That a prepaid return kit was sent to the leaver and at least two reminders went unanswered, and the leaver's last working day (The Board, P-45) | Workplace technology & support | yes | before a device is recorded as not returned |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* That the device is issued | That the new employee has a working workplace device | Joiner and leaver setup (Workplace technology & support) | yes; held in Workplace technology & support |
| The need for a purchase | That a device has to be bought | Procurement | no |
| That the device is recovered | That a leaver's device is back, for the workplace asset register | Workplace technology & support | yes |
| That a leaver's device is not returned | That the device has not come back, so that Employment & separation decides any step with the person (offboarding contract, guarantee 14) | Employment & separation, on the row Workplace technology & support to Employment & separation (C-20), under [`workplace-technology-support-to-employment-separation-device-not-returned`](workplace-technology-support-to-employment-separation-device-not-returned.md) (event `mgmt:event/device-provisioning-and-lifecycle/device-not-returned`; mgmt3-018, mgmt3-042); the workplace asset register | yes |

## Preconditions

1. The joiner setup has asked for a workplace device for a new employee (`mgmt:capability/joiner-and-leaver-setup`; "A new employee is issued a workplace device").
2. A workplace device is available: one the corporation holds, or one bought through Procurement (`mgmt:capability/corporate-purchasing`; "A device that has to be bought is bought through Procurement").
3. Business Support's security and access policies for workplace devices are published (`mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`; "An issued device is set up within the security and access policies"). Open: their content is not in the repository.
4. For a recovery or a device not returned: the leaver signal has been received from Employment & separation (Human Resources 2; "A leaver's device is recovered and wiped only after the hold check clears").
5. For a device not returned: 10 business days have passed since the leaver's last working day, a prepaid return kit was sent, and at least two reminders went unanswered (The Board, P-45, mgmt3-086, third open register, 10 December 2026; "A device counts as not returned only after the return period").

## Guarantees

1. The new employee has a working workplace device ("A new employee is issued a workplace device").
2. The device is set up within Business Support's security and access policies ("An issued device is set up within the security and access policies").
3. A device that has to be bought is asked of Procurement; no order is placed from Workplace technology & support ("A device that has to be bought is bought through Procurement").
4. *Proposed.* The joiner setup is told that the device is issued ("A new employee is issued a workplace device").
5. A device is usual for the first day, not a condition of it: the hand-over to the team does not wait for the device ("A device that has not arrived is not a condition of the first day"; Human Resources 6).
6. A leaver's device received back is recorded as recovered, on the role holder's confirmation, for the workplace asset register ("A leaver's device is recovered and wiped only after the hold check clears"; Shared Operations other 18).
7. No leaver's device is wiped, locally or remotely, before the legal hold check has cleared (Shared Operations 14; The Board, C-20; same scenario and "A device not returned is decided in Employment & separation").
8. When a leaver's device is not returned, Employment & separation is told and decides what follows with the person; the device is locked remotely at once, and a remote wipe follows only after the legal hold check clears (The Board, C-20, 10 December 2026; P-45; "A device not returned is decided in Employment & separation"). Employment & separation's decision comes back to the workplace asset register as the device id and its asset status only (written off, recovered or still pending), with no reason, no deduction and no fact about the person (third open register, mgmt3-042).
9. Every new device is set up with the standard software bundle, listed by kind with no product names: an operating system with updates and disk encryption, an endpoint protection agent, a password manager with a second factor, email, calendar and documents, chat and video, a browser, and the self-service HR/payroll and expense tools (The Board, P-25, mgmt3-069, third open register; "A new device carries the standard software bundle").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A device is asked for a person for whom there is no joiner signal | `mgmt.not-ready.no-joiner-signal` | No device is issued | Waits for the signal from Talent acquisition |
| No device is available to allocate and a purchase has not arrived | `mgmt.not-ready.no-device-available` | No device is issued; the purchase is asked of Procurement (guarantee 3) | Waits for the device |
| *Proposed.* The security and access policies for workplace devices are not published | `mgmt.undecided.security-and-access-policies-not-defined` | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* The device has to reach a remote worker and no agreed message carries the work location | `mgmt.undecided.device-delivery-location` | Open | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The device is not with the new employee by the first day | `mgmt.undecided.not-equipped-by-first-day` | The hand-over to the team does not wait for the device (Human Resources 6). Open: what follows for the device | Raises the open question (entry, open question 2) |
| *Proposed.* The hire does not go ahead after the device is issued | `mgmt.withdrawn.selected-person-withdrew` (existing), or `mgmt.declined.published-condition-not-met` (existing), passed on | Open: recovery of a device from a hire that did not go ahead is not covered (recovery here starts on a leaver signal) | Open (entry, open question 3) |
| A leaver's device is to be wiped, locally or remotely, before the legal hold check has cleared | `mgmt.not-ready.legal-hold-check-not-cleared` (existing) | Nothing is wiped (guarantee 7); a remote lock may still follow at once | Waits for the result of `check-legal-hold` |
| A leaver's device is to be recorded as not returned before 10 business days have passed since the last working day, or without a prepaid return kit sent and two unanswered reminders | `mgmt.not-ready.device-return-period-not-passed` (new; P-45) | Nothing is recorded as not returned and Employment & separation is not told; the device is still shown as held by the person | Sends the return kit or the reminders, and waits for the period to pass |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: precondition 3 and guarantee 2 (within the policies); precondition 2 and guarantee 3 (bought through Procurement).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | triggers | Device provisioning and lifecycle | The joiner setup asks for the device and then waits for the outcome, so the pair is reported as `triggers`, not a two-way `requires` (graph: the joiner setup is "a fixed checklist of devices and accounts"; journey stage 8) |
| Device provisioning and lifecycle | triggers | Offboarding (`mgmt:capability/offboarding`) | A leaver's device not returned after the return period is passed to Employment & separation, and only the device id and its asset status come back (open register 3, `FINAL-SET.md`, mgmt3-042 option B; cross-domain contract `mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned`; graph edge) |
| Device provisioning and lifecycle | precedes | New hire onboarding (`tech:capability/new-hire-onboarding`) | Order only: devices at stage 8 before the hand-over for onboarding at stage 9 (graph basis: Management journey map, new-hire-employment stages 8 and 9; Technical journey map stages 2 and 3) |
| Device provisioning and lifecycle | precedes | Sandbox provisioning (`tech:capability/sandbox-provisioning`) | Order only: stage 2 before stage 3 (graph basis: Technical journey map, same journey) |
| Workplace health and safety (`mgmt:capability/workplace-health-and-safety`) | parallel_with | Device provisioning and lifecycle | Both in the same stage; no source orders them (graph basis: Management journey map, `mgmt:journey/long-absence` stage 6; `mgmt:journey/health-and-safety-report` stage 3) |
| Offboarding (`mgmt:capability/offboarding`) | triggers | Device provisioning and lifecycle | Offboarding starts the recovery of the leaver's devices (graph basis: Human Resources 2) |
| Access provisioning (`bss:capability/access-provisioning`) | parallel_with | Device provisioning and lifecycle | Both used at stage 8; no source orders them (Business Support graph; basis: Management journey map, stage 8) |

Corporate purchasing (`mgmt:capability/corporate-purchasing`) and the Workplace asset register (`mgmt:capability/workplace-asset-register`) are related in *Equipping a new joiner* but are not capabilities of this journey, so no edge is reported.

## Links

- Capability entry: [`../capabilities/device-provisioning-and-lifecycle.md`](../capabilities/device-provisioning-and-lifecycle.md)
- Specification: [`../specifications/device-provisioning-and-lifecycle.feature`](../specifications/device-provisioning-and-lifecycle.feature)
- Rules: [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"
- Cross-domain contracts it relies on: [`workplace-technology-support-to-employment-separation-device-not-returned`](workplace-technology-support-to-employment-separation-device-not-returned.md) (draft; third open register, mgmt3-018 and mgmt3-042). Procurement and Workplace technology & support are in one domain (Shared Operations) and may share a model. No context-map row carries the work location from Employment & separation, so no cross-domain contract was written for it; the security and access policies have a row and no cross-domain contract.

## Open questions

1. The work location needed to deliver a device crosses from Human Resources to Shared Operations with no context-map row (entry, open question 1).
2. What happens when the device is not there by the first day (entry, open question 2). Decided (Human Resources 6): a device is usual, not a condition, so the hand-over to the team does not wait for it. Recovery for a leaver starts on Offboarding's leaver signal (Human Resources 2) and is in this draft since the second confirmation cycle (guarantees 6 to 8; The Board, C-20).
3. Decided (The Board, C-20, 10 December 2026): Employment & separation decides what follows a device not returned; remote lock at once, remote wipe only after the legal hold check clears. Decided since (third open register, 10 December 2026): when a device counts as not returned (P-45, precondition 5); the cross-domain contract on the C-20 row, made two-way with the asset status back (mgmt3-018, mgmt3-042); `bss-data-management-security`'s agreement to C-20, with its condition that the wipe step names `check-legal-hold` (mgmt3-038), which it now does. Still open: whether the asset status may be "still pending" indefinitely.
4. What the request for a device carries about the new employee, and whether what is issued depends on the published role (entry, open question 4).
5. Whether the record of the device and its holder for the asset register is an output of this capability in this journey (entry, open question 6).
6. The order of the device issue and the joiner setup differs between journeys: one stage here, stages 2 and 3 in *Equipping a new joiner*.
