---
id: mgmt:catalog/contract/device-provisioning-and-lifecycle
status: draft
steward: TBD
version: 0.1.0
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
---

# Device provisioning and lifecycle: capability contract

Promises the joiner setup that a new employee is issued a working workplace device, set up within Business Support's security and access policies, and that a device which has to be bought is bought through Procurement. It covers the issue of a device to a new employee (`mgmt:journey/new-hire-employment`, stage 8) and, since the second confirmation cycle (The Board, C-20, 10 December 2026), the recovery of a leaver's device and a device not returned (`mgmt:journey/workplace-leaver-recovery`, stage 6); maintaining and replacing devices are not in this draft.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for a device for a new employee | Which new employee needs a workplace device. Open: which facts about the person it carries | Joiner and leaver setup (Workplace technology & support) | yes; the employee record stays in Human Resources (Employment & separation) | always |
| A workplace device | A device the corporation holds, or one bought for the purpose | Workplace technology & support; Procurement when it has to be bought | no | always |
| Where the device is to be delivered | The new employee's work location. Open: the data flow is not modelled (entry, open question 1) | Employment & separation; held there | yes | Open |
| The security and access policies for workplace devices | Published policies | Security policy & risk and Identity & access management (Business Support Team). Open: no context-map row carries them to the Management Team | no | always |
| The leaver signal | That a person is leaving, for device and account recovery | Employment & separation (context-map row "Leaver signal (device and account recovery)"; Human Resources 2) | yes | for a recovery |
| The confirmation that the device is returned | That the leaver's device has been received back | Workplace technology administrator (a return stands on the role holder's confirmation; Shared Operations other 18) | yes | for a recovery |
| That the legal hold check has cleared | That no legal hold covers the leaver's device | Business Support's Legal hold handling (context-map row "the legal hold check cleared for a leaver"; Shared Operations 14) | no | before any wipe, local or remote |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That the device is issued | That the new employee has a working workplace device | Joiner and leaver setup (Workplace technology & support) | yes; held in Workplace technology & support |
| The need for a purchase | That a device has to be bought | Procurement | no |
| That the device is recovered | That a leaver's device is back, for the workplace asset register | Workplace technology & support | yes |
| That a leaver's device is not returned | That the device has not come back, so that Employment & separation decides any step with the person (offboarding contract, guarantee 14) | Employment & separation; the workplace asset register. Open: no context-map row carries it from Workplace technology & support to Employment & separation (apply-2 notes) | yes |

## Preconditions

1. The joiner setup has asked for a workplace device for a new employee (`mgmt:capability/joiner-and-leaver-setup`; "A new employee is issued a workplace device").
2. A workplace device is available: one the corporation holds, or one bought through Procurement (`mgmt:capability/corporate-purchasing`; "A device that has to be bought is bought through Procurement").
3. Business Support's security and access policies for workplace devices are published (`mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`; "An issued device is set up within the security and access policies"). Open: their content is not in the repository.
4. For a recovery or a device not returned: the leaver signal has been received from Employment & separation (Human Resources 2; "A leaver's device is recovered and wiped only after the hold check clears").

## Guarantees

1. The new employee has a working workplace device ("A new employee is issued a workplace device").
2. The device is set up within Business Support's security and access policies ("An issued device is set up within the security and access policies").
3. A device that has to be bought is asked of Procurement; no order is placed from Workplace technology & support ("A device that has to be bought is bought through Procurement").
4. The joiner setup is told that the device is issued ("A new employee is issued a workplace device").
5. A device is usual for the first day, not a condition of it: the hand-over to the team does not wait for the device ("A device that has not arrived is not a condition of the first day"; Human Resources 6).
6. A leaver's device received back is recorded as recovered, on the role holder's confirmation, for the workplace asset register ("A leaver's device is recovered and wiped only after the hold check clears"; Shared Operations other 18).
7. No leaver's device is wiped, locally or remotely, before the legal hold check has cleared (Shared Operations 14; The Board, C-20; same scenario and "A device not returned is decided in Employment & separation").
8. When a leaver's device is not returned, Employment & separation is told and decides what follows with the person; a remote lock may follow at once, and a remote wipe only after the legal hold check clears (The Board, C-20, 10 December 2026; "A device not returned is decided in Employment & separation"). When a device counts as not returned (reminders or days) is policy content, not set (Q-074).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A device is asked for a person for whom there is no joiner signal | `mgmt.not-ready.no-joiner-signal` | No device is issued | Waits for the signal from Talent acquisition |
| No device is available to allocate and a purchase has not arrived | `mgmt.not-ready.no-device-available` | No device is issued; the purchase is asked of Procurement (guarantee 3) | Waits for the device |
| The security and access policies for workplace devices are not published | `mgmt.undecided.security-and-access-policies-not-defined` | Open | Stops and raises the open question (entry, open question 5) |
| The device has to reach a remote worker and no agreed message carries the work location | `mgmt.undecided.device-delivery-location` | Open | Stops and raises the open question (entry, open question 1) |
| The device is not with the new employee by the first day | `mgmt.undecided.not-equipped-by-first-day` | The hand-over to the team does not wait for the device (Human Resources 6). Open: what follows for the device | Raises the open question (entry, open question 2) |
| The hire does not go ahead after the device is issued | `mgmt.withdrawn.selected-person-withdrew` (existing), or `mgmt.declined.published-condition-not-met` (existing), passed on | Open: recovery of a device from a hire that did not go ahead is not covered (recovery here starts on a leaver signal) | Open (entry, open question 3) |
| A leaver's device is to be wiped, locally or remotely, before the legal hold check has cleared | `mgmt.not-ready.legal-hold-check-not-cleared` (existing; widening to this contract proposed, apply-2 notes) | Nothing is wiped (guarantee 7); a remote lock may still follow at once | Waits for the legal hold check |
| It is needed when a leaver's device counts as not returned (reminders or days) | `mgmt.undecided.device-not-returned` (existing; narrowing proposed to this point, apply-2 notes) | The device is recorded as held by the person meanwhile | Stops and raises the open question (policy content, Q-074) |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: precondition 3 and guarantee 2 (within the policies); precondition 2 and guarantee 3 (bought through Procurement).

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | triggers | Device provisioning and lifecycle | The joiner setup asks for the device and then waits for the outcome, so the pair is reported as `triggers`, not a two-way `requires` (graph: the joiner setup is "a fixed checklist of devices and accounts"; journey stage 8) |

Corporate purchasing (`mgmt:capability/corporate-purchasing`) and the Workplace asset register (`mgmt:capability/workplace-asset-register`) are related in *Equipping a new joiner* but are not capabilities of this journey, so no edge is reported.

## Links

- Capability entry: [`../capabilities/device-provisioning-and-lifecycle.md`](../capabilities/device-provisioning-and-lifecycle.md)
- Specification: [`../specifications/device-provisioning-and-lifecycle.feature`](../specifications/device-provisioning-and-lifecycle.feature)
- Rules: [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"
- Cross-domain contracts it relies on: none. Procurement and Workplace technology & support are in one domain (Shared Operations) and may share a model. No context-map row carries the work location from Employment & separation or the security and access policies from Business Support, so no cross-domain contract was written for either.

## Open questions

1. The work location needed to deliver a device crosses from Human Resources to Shared Operations with no context-map row (entry, open question 1).
2. What happens when the device is not there by the first day (entry, open question 2). Decided (Human Resources 6): a device is usual, not a condition, so the hand-over to the team does not wait for it. Recovery for a leaver starts on Offboarding's leaver signal (Human Resources 2) and is in this draft since the second confirmation cycle (guarantees 6 to 8; The Board, C-20).
6. Decided (The Board, C-20, 10 December 2026): Employment & separation decides what follows a device not returned; remote lock at once, remote wipe only after the legal hold check clears. Still open: when a device counts as not returned (policy content, Q-074); the context-map row and cross-domain contract that carry the notice to Employment & separation; and the agreement of `bss-data-management-security`, named in C-20's recommendation and not recorded.
3. What the request for a device carries about the new employee, and whether what is issued depends on the published role (entry, open question 4).
4. Whether the record of the device and its holder for the asset register is an output of this capability in this journey (entry, open question 6).
5. The order of the device issue and the joiner setup differs between journeys: one stage here, stages 2 and 3 in *Equipping a new joiner*.
