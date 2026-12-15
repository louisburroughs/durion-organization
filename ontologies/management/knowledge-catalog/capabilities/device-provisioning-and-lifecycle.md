---
id: mgmt:catalog/capability/device-provisioning-and-lifecycle
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/device-provisioning-and-lifecycle]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, who runs workplace technology and buys for the corporation)
  - ontologies/management/domain-models/context-map.md (section 1, Procurement to Workplace technology & support)
  - ontologies/management/domain-models/journey-map.md (Employing a person a team has selected, stage 8; Equipping a new joiner, stage 2)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 6)
---

# Device provisioning and lifecycle

Issuing, maintaining, replacing and recovering the workplace devices of a remote workforce.

**Scope of this draft.** Written for the journey *Employing a person a team has selected* (`mgmt:journey/new-hire-employment`), so it covers only the **issue of a device to a new employee**. Maintaining, replacing and recovering devices belong to other journeys (a leaver, a lost or stolen device, a long absence, a health and safety report, a device from purchase to disposal) and are not described here, except the recovery of a leaver's device and a device not returned, added to the specification, contract and tool design by the second confirmation cycle (The Board, C-20, 10 December 2026).

## Where it sits

Workplace technology & support subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The purchase of devices sits in Procurement, in the same domain.

## Roles

- Accountable: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`).
- Contributing: Corporate buyer (`mgmt:role/corporate-buyer`; purchase of the devices); Workplace support agent (`mgmt:role/workplace-support-agent`; day-to-day repair and replacement requests from users, outside this journey).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with an AI-autonomous secondary mode. Provider: in-house. Reason given in the graph: device enrolment, configuration, refresh and recovery follow set rules in device-management tooling; AI can handle the routine exceptions.

## Starts when

In this journey: the joiner setup asks for a device for a new employee (stage 8, "Provision of devices and accounts"; in *Equipping a new joiner*, stage 2, "Purchase or allocation of a device", after Talent acquisition signals that a selected person has been taken on).

## Ends when

In this journey: the new employee has a working workplace device, set up within Business Support's security and access policies. The journey's outcome is that the person is "equipped, and handed to the team on the first day".

## Exceptions

None of these is settled by a recorded decision; each is an open question.

- No device is available to allocate, and the purchase has not arrived.
- The device has to reach a remote worker: delivery uses work-location data held in Employment & separation, and that data flow is not modelled (gap in *Equipping a new joiner*, stage 2).
- The device is not with the new employee by the first day: what follows for the device is open, but the team still receives the hire on the first day (below).
- The hire does not go ahead after a device has been issued.

Settled by the maps:

- A device that has to be bought is bought through Procurement (Management context map).

Settled by a recorded decision:

- A device is usual for the first day, not a condition of it: the team receives the hire on the first day after eligibility is verified, whether or not the device has arrived (decisions-steward-survey.md, Human Resources 6). The joiner signal goes on signing.
- Device recovery for a leaver is triggered by Offboarding's leaver signal, for every leaver (Human Resources 2).
- A leaver's device is not returned: Employment & separation decides what follows with the person; a remote lock may follow at once, a remote wipe only after the legal hold check clears (The Board, C-20, 10 December 2026; Shared Operations 14). It counts as not returned 10 business days after the last working day, once a prepaid return kit was sent and at least two reminders went unanswered, and it is locked remotely at once (The Board, P-45, third open register, 10 December 2026). Employment & separation's decision comes back as the device id and its asset status only: written off, recovered or still pending (mgmt3-042). Every remote wipe step names Business Support's `check-legal-hold` (mgmt3-019, mgmt3-038).
- Every new device carries the standard software bundle, by kind with no product names (The Board, P-25, mgmt3-069; contract guarantee 9).

## Rules it depends on

- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft).

## Used by

- `mgmt:journey/new-hire-employment`, stage 8, "Provision of devices and accounts".
- Also, per the graph, and not covered by this draft: `mgmt:journey/workplace-joiner-equipping` (stage 2), `mgmt:journey/workplace-leaver-recovery` (stage 5), `mgmt:journey/lost-or-stolen-device` (stages 2 and 4), `mgmt:journey/device-lifecycle-and-disposal` (stages 2 and 3), `mgmt:journey/long-absence` (stage 6), `mgmt:journey/health-and-safety-report` (stage 3), and Business Support's onboarding of its own new member (stage 1).

## Specification

[`../specifications/device-provisioning-and-lifecycle.feature`](../specifications/device-provisioning-and-lifecycle.feature)

## Contract

[`../contracts/device-provisioning-and-lifecycle.md`](../contracts/device-provisioning-and-lifecycle.md) (draft)

## Open questions

1. How a device reaches a remote worker: which work-location fact crosses from Employment & separation (Human Resources) to Workplace technology & support, and under which agreed message. No context-map row carries it, and "personal data stays inside this domain" (Human Resources) applies.
2. What happens when the device is not with the new employee by the first day. Decided (Human Resources 6): the hand-over to the team does not wait for it.
3. What happens to an issued device when the hire does not go ahead (the selected person withdraws, or employment eligibility is not verified). Recovery is the leaver side of this capability and is not covered here.
4. Whether what is issued depends on the published role, and whether a person may work on a device the corporation does not own. No source says. The software on every new device is set (P-25).
5. The content of Business Support's security and access policies for workplace devices is not in the repository.
6. Recording the device and its holder in the asset register (`mgmt:capability/workplace-asset-register`) is a stage of *Equipping a new joiner* but is not listed in stage 8 of this journey.
7. Outside evidence is missing: no RAG source covers what an employer must provide or reimburse for remote work equipment (US federal and the states involved, which are not listed; then Canada), so no rule on it is stated.
8. The maintaining and replacing parts of this capability have no specification or contract yet. Recovery for a leaver starts on Offboarding's leaver signal (Human Resources 2) and, with a device not returned, is now specified (The Board, C-20); a lost or stolen device outside a departure is not.
