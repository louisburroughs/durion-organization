---
id: mgmt:catalog/capability/workplace-asset-register
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/workplace-asset-register]
sources:
  - ontologies/management/domain-models/domain-map.md (Shared Operations; Decisions from review, who runs workplace technology and buys for the corporation; where granting a new employee's access sits, 4 December 2026)
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md (Closing out a resignation or retirement, stage 6; Recovering technology from a leaver; Equipping a new joiner; Device from purchase to disposal)
  - ontologies/management/knowledge-graph/graph.yaml
  - mgmt:catalog/capability/joiner-and-leaver-setup
  - mgmt:catalog/contract/offboarding
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations other 18)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-05, mgmt4-065)
---

# Workplace asset register

Keeping the record of the corporation's devices and company software: what exists, who holds it and what state it is in.

**Scope of this draft.** Written for the journey *Closing out a resignation or retirement* (`mgmt:journey/voluntary-separation`), so it covers only the **leaver side: what the register tells about a departing employee's devices and company software, and how it is brought up to date when they are recovered and released**. Registering a device or software when it is bought, recording an issue to a joiner, a loss, a disposal, and the use of the register for planning and for the books belong to other journeys and are not described here.

## Where it sits

Workplace technology & support subdomain, Shared Operations domain, Management Team. (A subdomain says where the responsibility lives; it does not act.)

The register records; it does nothing else. Recovering devices and closing accounts sit in [Joiner and leaver setup](joiner-and-leaver-setup.md), in the same subdomain. Revoking access under the access policy sits in Business Support, in Identity & access management (`bss:capability/access-revocation`; Management domain map, Decisions from review, 4 December 2026). The register holds devices and company software; it is not a record of what an account may reach.

## Roles

- Accountable: Workplace technology administrator (`mgmt:role/workplace-technology-administrator`).
- Contributing: Corporate buyer (`mgmt:role/corporate-buyer`; record of what was bought, with licences and renewals).
- In this journey's stage 6, Business Support's Access administrator (`bss:role/access-administrator`) works beside them on removing access.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic. Provider: in-house. Reason given in the graph: the register can be kept by rule from device-management, purchasing and joiner-leaver records with no judgement.

## Starts when

In this journey: at stage 6, "Removal of access, then recovery of devices" (renamed and renumbered, open register 2, mgmt2-014), once Employment & separation has asked Workplace technology & support to recover a departing employee's devices and close the accounts (Offboarding contract, guarantee 3; the leaver signal, a proposed term). The register is first read for what the departing employee holds.

## Ends when

The register shows each device recovered from the departing employee, and each piece of company software released from them, as no longer held by that person, with the state it is now in. The journey's outcome names it: "equipment and access are recovered"; the outcome of *Recovering technology from a leaver* adds "the asset register is updated".

## Exceptions

Settled by a recorded decision:

- A device's return is a routine confirmation of a fact: it stands on the confirmation of the role holder who received it, with no further agreement (decisions-steward-survey.md, Shared Operations other 18).
- Company software is not released from a leaver, and so not shown as released, until the legal hold check clears (Shared Operations 14).
- A device is not returned. Decided (The Board, C-20, 10 December 2026): Employment & separation decides what follows with the person; a remote lock may follow at once, a remote wipe only after the legal hold check clears; device provisioning and lifecycle records the device as not returned. What the register shows for it is set since (mgmt3-042; P-05, fourth open register: still pending for at most 30 calendar days, then flagged overdue and asked again; open question 1).

Not settled; each is an open question.

- The departing employee holds something the register does not show, or the register shows something the person does not hold.
- The departure does not go ahead after recovery has started (a resignation is withdrawn).

## Rules it depends on

- [Workplace technology stays within Business Support's security and access policies](../policies/workplace-technology-within-security-and-access-policies.md) (Management Team, draft). The register is part of the workplace technology run within those policies; their content is not in the repository.
- "Personal data stays inside this domain" (Management domain map, Human Resources). Recorded, with no catalog entry. The register names who holds an asset, a fact about a person held in Workplace technology & support; the leaver signal carries a further fact about a person out of Human Resources. See Open questions.
- No rule of its own is recorded for the register (what it must hold, which states an asset may be in, how long a past holder stays recorded). None is written here.

## Used by

- `mgmt:journey/voluntary-separation`, stage 6, "Removal of access, then recovery of devices".
- Also, per the graph, and not covered by this draft: `mgmt:journey/workplace-leaver-recovery` (stage 6), `mgmt:journey/workplace-joiner-equipping` (stage 5), `mgmt:journey/lost-or-stolen-device` (stage 5), `mgmt:journey/device-lifecycle-and-disposal` (stage 1), `mgmt:journey/workplace-technology-planning-cycle` (stage 2), and the purchasing, vendor-review and fixed-asset stages listed in the Management journey map.

## Specification

[`../specifications/workplace-asset-register.feature`](../specifications/workplace-asset-register.feature)

## Contract

[`../contracts/workplace-asset-register.md`](../contracts/workplace-asset-register.md) (draft)

## Open questions

1. **A device that is not returned.** Who decides and when a remote wipe may follow are decided (The Board, C-20, 10 December 2026: Employment & separation decides; remote lock at once, remote wipe only after the legal hold check clears). Decided since (third open register, 10 December 2026): a device counts as not returned 10 business days after the last working day, once a prepaid return kit was sent and two reminders went unanswered (The Board, P-45); the register shows it as still pending, then with the asset status Employment & separation's decision gives (written off, recovered or still pending), as the device id and status only (mgmt3-042; contract guarantee 8). Decided since (fourth open register, 11 December 2026, The Board, P-05, draft): a device may stay still pending for at most 30 calendar days after it was recorded as not returned; after that the register flags it as overdue and Employment & separation is asked again for a decision; the device stays locked remotely the whole time (contract guarantee 9; the figure is internal and not checked against any law). The request repeats at the same interval, 30 calendar days, until a decision is recorded or the device is returned; each repeat carries only the device id and the overdue flag (The Board, P-11, fifth open register, mgmt5-034 and mgmt5-051, draft; figure not checked against law). Whether Offboarding's close-out waits for equipment is open there too (Offboarding contract, open question 4).
2. **What the register holds and which states an asset may be in.** The graph says "what exists, who holds it and what state it is in"; the journeys name recovered, wiped, reassigned, lost and disposed of, and licences released. No list of states is recorded.
3. **Who reports a recovery to the register in this journey.** Stage 6 lists Joiner and leaver setup, whose specification and contract now cover the leaver side (accounts closed only after the legal hold check clears, Shared Operations 14). *Recovering technology from a leaver* places the recovery itself in Device provisioning and lifecycle and the release of licences in Renewal and licence tracking (Procurement), neither of which is listed in stage 6 of this journey.
4. **The leaver signal.** When it is given and which facts about the person it carries are not decided; it travels on the row Employment & separation to Workplace technology & support (Human Resources 2) (Offboarding contract, open question 2).
5. **How long a past holder stays recorded.** The register links a person to assets. Whether that link is kept after the person has left, and for how long, is not stated; retention schedules sit in Business Support (Records management & retention).
6. **Who is told that the register is up to date.** Offboarding lists "that devices are recovered and accounts closed" as reported back, with no context-map row; whether the register, or Joiner and leaver setup, reports it is open.
7. **Company software and access.** "Company software ... who holds it" (graph) and the accounts a person has are close; where the line runs between a software licence recorded here and access recorded in Identity & access management is not stated.
8. A withdrawn resignation after recovery has started: whether and how the register is put back is open.
9. The other sides of this capability (registration on purchase, issue, loss, disposal, planning, the books) have no specification or contract yet.
