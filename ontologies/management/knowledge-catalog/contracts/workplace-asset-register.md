---
id: mgmt:catalog/contract/workplace-asset-register
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/workplace-asset-register
graph_nodes: [mgmt:capability/workplace-asset-register]
sources:
  - mgmt:catalog/capability/workplace-asset-register
  - mgmt:catalog/specification/workplace-asset-register
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/contract/offboarding
  - mgmt:catalog/contract/joiner-and-leaver-setup
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 18)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-042, P-45)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-05, mgmt4-065)
  - mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned
---

# Workplace asset register: capability contract

Promises whoever recovers a departing employee's technology that the register tells which workplace devices and company software the person holds, and that it shows each one as no longer held by that person once its recovery or release is reported. It records only: it recovers nothing, closes no account and removes no access. It covers the leaver side only (`mgmt:journey/voluntary-separation`, stage 6, "Removal of access, then recovery of devices"); registration on purchase, issue, loss, disposal, planning and the books are not in this draft.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| *Proposed.* The leaver signal | That a person is leaving, so that devices are recovered and accounts closed. *Proposed term.* Open: its content and timing | Employment & separation (Offboarding), on the row Employment & separation to Workplace technology & support, "Leaver signal (device and account recovery)" (Human Resources 2); the employment record stays in Human Resources | yes | always |
| That a device is recovered | Which workplace device has come back from the departing employee, and the state it is now in. *Proposed:* Open: which states exist (entry, open question 2) | Workplace technology & support (Joiner and leaver setup, leaver side). *Proposed:* Open: who reports it in this journey (entry, open question 3) | yes; held in Workplace technology & support | when a device is recovered |
| That company software is released | Which company software the departing employee no longer holds | Workplace technology & support; Procurement where a licence is released (same domain). *Proposed:* Open: who reports it in this journey | yes; held in Workplace technology & support | when software is released |
| That the legal hold check has cleared for the leaver | That no legal hold stops the release of the leaver's company software | Business Support Team, on the row "Notice to suspend disposal and a hold check at disposal; the legal hold check cleared for a leaver". Open: which Business Support subdomain sends it | no | before company software is shown as released |
| That a leaver's device is not returned | That the device counts as not returned (The Board, P-45) | Workplace technology & support (device provisioning and lifecycle, `record-device-not-returned`) | yes | when a device is not returned |
| The asset status of a device not returned | Employment & separation's decision, as the device id and its asset status only: written off, recovered or still pending; no reason, no deduction, no fact about the person (third open register, mgmt3-042) | Employment & separation, on the two-way row with Workplace technology & support (C-20), under `mgmt:catalog/contract/workplace-technology-support-to-employment-separation-device-not-returned` | no | after Employment & separation decides |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| What the departing employee holds | Which workplace devices and company software the register shows as held by the person | Workplace technology & support (Joiner and leaver setup; Workplace technology administrator) | yes; held in Workplace technology & support |
| The register brought up to date | That each recovered device and each released piece of company software is no longer held by the person, with the device's state | Workplace technology & support. *Proposed:* Open: who else is told (entry, open question 6) | yes |
| The renewed request for a decision on an overdue device | That a device has stayed still pending for more than 30 calendar days: the device id and the overdue flag only (P-05, guarantee 9) | Employment & separation, on the two-way row with Workplace technology & support (C-20) | no |

## Preconditions

1. Employment & separation has asked Workplace technology & support to recover the departing employee's devices and close the accounts (`mgmt:capability/offboarding`, contract guarantee 3; "The register tells what a departing employee holds"). Open: when the leaver signal is given and what it carries.
2. The device or company software is in the register, recorded as held by the departing employee ("A recovered device is no longer recorded as held by the person who left"; registration itself is outside this draft).
3. The recovery of the device, or the release of the company software, has been reported (`mgmt:capability/joiner-and-leaver-setup`, leaver side; "The register changes only on what is reported"). Needed for guarantees 2 and 3 only.

## Guarantees

1. The register tells which workplace devices and which company software the departing employee holds ("The register tells what a departing employee holds").
2. A device whose recovery is reported is shown as no longer held by that person, with the state it is now in ("A recovered device is no longer recorded as held by the person who left").
3. Company software whose release from the person is reported is shown as no longer held by that person ("Released company software is no longer recorded as held by the person who left").
4. The register changes only on what is reported: a device with no reported recovery stays shown as held by the person ("The register changes only on what is reported"; graph mode reason, candidate).
5. The register recovers no device, closes no account and removes no access (same scenario; entry, Where it sits).
6. A device's return is shown on the confirmation of the role holder who received it alone; no further agreement is asked (Shared Operations other 18; "A returned device is shown on the role holder's confirmation alone").
7. Company software is shown as released only once the legal hold check has cleared, since no licence is released before then (Shared Operations 14).
8. A device not returned is shown as still pending once it counts as not returned, and then with the asset status Employment & separation's decision gives (written off, recovered or still pending); the register records the device id and the status only, never a reason, a deduction or any fact about the person (third open register, mgmt3-042; "A device not returned shows the asset status that comes back").
9. A device stays "still pending" for at most 30 calendar days after it was recorded as not returned. After that, the register flags it as overdue and Employment & separation is asked again for a decision, with the device id and the overdue flag only. The device stays locked remotely the whole time (The Board, P-05, mgmt4-065, fourth open register, draft; the figure is internal and not checked against any law; "A device still pending after 30 days is flagged overdue and the decision is asked for again"). The request repeats at the same interval, 30 calendar days, until a decision is recorded or the device is returned; each repeat carries only the device id and the overdue flag (The Board, P-11, fifth open register, mgmt5-034 and mgmt5-051, draft; figure not checked against law; "The overdue request repeats until a decision is recorded or the device is returned").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The register is to be changed for a departure, or read for one, and no leaver signal has been given for the person | `mgmt.not-ready.no-leaver-signal` | Nothing is changed and nothing about the person is shown | Waits for the signal from Employment & separation |
| *Proposed.* When the leaver signal is given, or what it carries, is needed and no rule states it | `mgmt.undecided.leaver-signal-not-defined` (existing) | Open | Stops and raises the open question (entry, open question 4) |
| A recovery or release is reported for a device or software the register does not hold, or does not show as held by the person | `mgmt.not-found.asset-not-in-register` | Nothing is changed | Checks what was reported; registration is outside this draft |
| The register is asked to show a device as recovered, or software as released, with no report of it | `mgmt.not-ready.asset-change-not-reported` | The register still shows the asset as held by the person (guarantee 4) | Has the recovery or release reported where it sits |
| The asset status that comes back for a device not returned is not one of written off, recovered or still pending, or carries a reason or a fact about the person | `mgmt.not-permitted.asset-status-carries-personal-detail` (new; mgmt3-042) | Nothing is recorded from it; the device stays shown as still pending | Employment & separation sends the device id and one of the three statuses only |
| *Proposed.* The state to record for a recovered device is one no rule names | `mgmt.undecided.asset-states-not-defined` | Open | Stops and raises the open question (entry, open question 2) |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: the register is kept within the workplace technology that policy covers; it shows in no precondition or guarantee, because the policies' content is not in the repository.
- The split of accounts and access (Management domain map, Decisions from review, 4 December 2026; no catalog rule): guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Workplace asset register (`mgmt:capability/workplace-asset-register`) | requires | Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | Precondition 3 holds only because the leaver side of the setup recovered the device ("recovering devices and closing accounts when they leave", graph; same stage 6; graph mode reason: the register is kept "from device-management, purchasing and joiner-leaver records") |
| Offboarding (`mgmt:capability/offboarding`) | precedes | Workplace asset register | Order of the journey (stage 2, then stage 6); the request itself goes to Joiner and leaver setup, so no `requires` is reported |

Access revocation (`bss:capability/access-revocation`) is in the same stage; no source relates it to the register, so no edge is reported.

## Links

- Capability entry: [`../capabilities/workplace-asset-register.md`](../capabilities/workplace-asset-register.md)
- Specification: [`../specifications/workplace-asset-register.feature`](../specifications/workplace-asset-register.feature)
- Rules: [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"; "Where does granting a new employee's access to company systems sit" (4 December 2026: split).
- Cross-domain contracts it relies on: [`workplace-technology-support-to-employment-separation-device-not-returned`](workplace-technology-support-to-employment-separation-device-not-returned.md) (draft; the asset status back, mgmt3-042). The leaver signal's row (Employment & separation to Workplace technology & support, Human Resources 2) has no cross-domain contract yet. The reports of recovery and release stay inside Shared Operations.

## Open questions

1. A device that is not returned (entry, open question 1). Decided: who decides what follows (Employment & separation) and when a remote wipe may follow (The Board, C-20); when it counts as not returned (P-45); what the register shows: the asset status that comes back, written off, recovered or still pending (third open register, mgmt3-042; guarantee 8). How long a status may stay "still pending" is decided (The Board, P-05, mgmt4-065, fourth open register: at most 30 calendar days, then flagged overdue and asked again; guarantee 9). Whether money may be deducted from final pay for a device is Employment & separation's question and depends on US state wage law (evidence row mgmt4-077, still open; The Board, E-03: its hosts are kept listed to be read later).
2. Which states an asset may be in (entry, open question 2).
3. Who reports a recovery and a release in this journey: the leaver side of Joiner and leaver setup has no contract, and Device provisioning and lifecycle and Renewal and licence tracking are not listed in stage 6 (entry, open question 3).
4. When the leaver signal is given and what it carries; precondition 1 rests on it (entry, open question 4). Its row is Employment & separation to Workplace technology & support, "Leaver signal (device and account recovery)" (Human Resources 2).
5. Who is told that the register is up to date, and whether Offboarding's close-out waits for it (entry, open question 6).
6. How long the register keeps a past holder recorded against an asset (entry, open question 5).
