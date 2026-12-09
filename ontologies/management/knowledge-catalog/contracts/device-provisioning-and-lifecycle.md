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
---

# Device provisioning and lifecycle: capability contract

Promises the joiner setup that a new employee is issued a working workplace device, set up within Business Support's security and access policies, and that a device which has to be bought is bought through Procurement. It covers the issue of a device to a new employee only (`mgmt:journey/new-hire-employment`, stage 8); maintaining, replacing and recovering devices are not in this draft.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The request for a device for a new employee | Which new employee needs a workplace device. Open: which facts about the person it carries | Joiner and leaver setup (Workplace technology & support) | yes; the employee record stays in Human Resources (Employment & separation) | always |
| A workplace device | A device the corporation holds, or one bought for the purpose | Workplace technology & support; Procurement when it has to be bought | no | always |
| Where the device is to be delivered | The new employee's work location. Open: the data flow is not modelled (entry, open question 1) | Employment & separation; held there | yes | Open |
| The security and access policies for workplace devices | Published policies | Security policy & risk and Identity & access management (Business Support Team). Open: no context-map row carries them to the Management Team | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That the device is issued | That the new employee has a working workplace device | Joiner and leaver setup (Workplace technology & support) | yes; held in Workplace technology & support |
| The need for a purchase | That a device has to be bought | Procurement | no |

## Preconditions

1. The joiner setup has asked for a workplace device for a new employee (`mgmt:capability/joiner-and-leaver-setup`; "A new employee is issued a workplace device").
2. A workplace device is available: one the corporation holds, or one bought through Procurement (`mgmt:capability/corporate-purchasing`; "A device that has to be bought is bought through Procurement").
3. Business Support's security and access policies for workplace devices are published (`mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`; "An issued device is set up within the security and access policies"). Open: their content is not in the repository.

## Guarantees

1. The new employee has a working workplace device ("A new employee is issued a workplace device").
2. The device is set up within Business Support's security and access policies ("An issued device is set up within the security and access policies").
3. A device that has to be bought is asked of Procurement; no order is placed from Workplace technology & support ("A device that has to be bought is bought through Procurement").
4. The joiner setup is told that the device is issued ("A new employee is issued a workplace device").
5. A device is usual for the first day, not a condition of it: the hand-over to the team does not wait for the device ("A device that has not arrived is not a condition of the first day"; Human Resources 6).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A device is asked for a person for whom there is no joiner signal | `mgmt.not-ready.no-joiner-signal` | No device is issued | Waits for the signal from Talent acquisition |
| No device is available to allocate and a purchase has not arrived | `mgmt.not-ready.no-device-available` | No device is issued; the purchase is asked of Procurement (guarantee 3) | Waits for the device |
| The security and access policies for workplace devices are not published | `mgmt.undecided.security-and-access-policies-not-defined` | Open | Stops and raises the open question (entry, open question 5) |
| The device has to reach a remote worker and no agreed message carries the work location | `mgmt.undecided.device-delivery-location` | Open | Stops and raises the open question (entry, open question 1) |
| The device is not with the new employee by the first day | `mgmt.undecided.not-equipped-by-first-day` | The hand-over to the team does not wait for the device (Human Resources 6). Open: what follows for the device | Raises the open question (entry, open question 2) |
| The hire does not go ahead after the device is issued | `mgmt.withdrawn.selected-person-withdrew` (existing), or `mgmt.declined.published-condition-not-met` (existing), passed on | Open: recovery of the device is not covered by this draft | Open (entry, open question 3) |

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
2. What happens when the device is not there by the first day (entry, open question 2). Decided (Human Resources 6): a device is usual, not a condition, so the hand-over to the team does not wait for it. Recovery for a leaver starts on Offboarding's leaver signal (Human Resources 2); recovery is not in this draft.
3. What the request for a device carries about the new employee, and whether what is issued depends on the published role (entry, open question 4).
4. Whether the record of the device and its holder for the asset register is an output of this capability in this journey (entry, open question 6).
5. The order of the device issue and the joiner setup differs between journeys: one stage here, stages 2 and 3 in *Equipping a new joiner*.
