---
id: mgmt:catalog/contract/offboarding
status: accepted
steward: mgmt:role/employment-and-separation-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/offboarding
graph_nodes: [mgmt:capability/offboarding]
sources:
  - mgmt:catalog/capability/offboarding
  - mgmt:catalog/specification/offboarding
  - mgmt:catalog/invariant/only-management-ends-employment
  - mgmt:catalog/policy/employment-and-payroll-records-kept
  - mgmt:catalog/contract/termination-execution
  - mgmt:catalog/contract/employee-record-keeping
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 15)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 2)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-20)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-05, mgmt4-065; mgmt4-010)
---

# Offboarding: capability contract

Promises a person who leaves, and the team they leave, that the employment is closed out only when a role holder has approved it, with the ending of pay and benefits passed to Payroll & benefits and the recovery of equipment asked of Workplace technology & support; and promises every employee that offboarding never starts on a team's removal alone. It states no law on what is owed to a person who leaves: the RAG holds no source.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A team member's resignation or retirement, passed on for the employment side | That the member has resigned or is retiring (a retirement follows the resignation route; a C-suite member's resignation too). *Proposed:* Open: which further facts | Membership & hiring of the member's own team (Product Team, Business Support Team, Technical Team, Management Team; context-map rows) | yes | when the person leaves by resignation or retirement |
| The person, passed on from termination execution | That the termination has been carried out | Termination execution (Employment & separation) | yes | when the person leaves by termination |
| *Proposed.* That the person has died | A fact about the person. Open: from whom (entry, Exceptions) | Open | yes | when the person has died |
| The employment record | That a record is open for the person | Employee record keeping (Employment & separation); held there | yes | always |
| *Proposed.* That pay and benefits are ended, and that devices are recovered and accounts closed | Reported back. Open: whether the close-out waits for them (entry, open question 8) | Payroll & benefits; Workplace technology & support | yes | Open |
| That a leaver's device is not returned | A fact about the device and the person, so that Employment & separation decides any step with the person (guarantee 14; Board answer C-20, second confirmation cycle, 10 December 2026) | Workplace technology & support (device provisioning and lifecycle, `record-device-not-returned`) | yes | when a leaver's device is not returned: 10 business days after the last working day, if a prepaid return kit was sent and at least two reminders went unanswered; the device is locked remotely at once (third open register, P-45, mgmt3-086, The Board, 10 December 2026; set in Workplace technology & support) |
| The renewed request for a decision on an overdue device | The device id and the overdue flag only (guarantee 14) | Workplace technology & support (workplace asset register, `request-overdue-device-decision`) | no | when a device has stayed "still pending" for more than 30 calendar days after it was recorded as not returned (The Board, P-05, mgmt4-065) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The final pay hand-over, with the ending of the person's benefits | That the employment ends, for settlement of final pay; given by offboarding for every leaver (steward survey Human Resources 2). Open: the date | Payroll & benefits | yes |
| The leaver signal | That the person is leaving; it goes to joiner-and-leaver setup, which sends the one signal to Identity & access management; offboarding sends nothing to Identity & access management directly (steward survey Human Resources 2; conflict 1). It carries only the person reference and the leaving date, never the reason; where the leaver holds the Workplace technology administrator role, it starts the reassignment of emergency access custody in Workplace technology & support (fifth open register, mgmt5-009, settled by consent). *Proposed term.* *Proposed:* Open: when it is given | Workplace technology & support (joiner and leaver setup) | yes |
| The approved close-out | That the person's employment is closed out | Employment & separation (the employment record) | yes |
| The leaver signal, to Governance | That the person is leaving, so that any signing authority is removed at once (Strategy & Governance 8). Context-map row Employment & separation to Governance (Strategy & Governance 8) | Governance | yes |
| *Proposed.* Signals to others that act on a departure | Open: the company-card journey starts from a signal of offboarding; no context-map row | Open (Payables) | Open |
| The decision on a device not returned, as an asset status | Only the device id and its asset status (written off, recovered or still pending): no reason, no deduction, no fact about the person (guarantee 14; third open register, mgmt3-042 option B, on the C-20 row made two-way) | Workplace technology & support (device provisioning and lifecycle) | no |
| Notice of the departure, to the person's team | The fact of the departure only, never the reason, for every way of leaving; the team learns of it from Employment & separation and sends no leaver signal itself. In a termination the notice goes when the member is told, never before, and comes from termination execution (Product Team Management 15) | Membership & hiring of the member's own team | yes |

## Preconditions

1. The person's departure is established: a resignation passed on by the member's team, a termination carried out, a retirement or a death ("The employment of a person who leaves is closed out once a person approves it"; graph description).
2. Where the person leaves by termination: the termination has been decided and carried out (`mgmt:capability/termination-execution`, contract guarantee 4; "A team's removal of a member starts no offboarding").
3. An employment record is open for the person (`mgmt:capability/employee-record-keeping`, contract guarantee 1).

## Guarantees

1. *Proposed.* A person's employment is recorded as closed out only when the accountable role has approved the close-out ("A close-out that has not been approved does not stand"; graph mode reason, candidate).
2. The ending of pay and benefits is passed to Payroll & benefits; offboarding pays and settles nothing itself ("Pay, benefits and equipment are ended and recovered where they sit").
3. The recovery of devices and the closing of accounts are asked of Workplace technology & support; offboarding recovers and closes nothing itself (same scenario).
4. Offboarding starts on no team's removal of a member alone, and ends nobody's employment by decision ("A team's removal of a member starts no offboarding").
5. A resignation reaches offboarding only as passed on by the member's own team, and the team's side of it stays with the team ("A resignation reaches offboarding from the member's own team").
6. Closing out disposes of no record: the employment record of a person who has left is kept ("The employment of a person who leaves is closed out once a person approves it"; records policy).
7. What offboarding holds about the person stays inside Human Resources; what crosses to Workplace technology & support is the leaver signal only, carrying the person reference and the leaving date and never the reason (entry, Rules it depends on; mgmt5-009; no scenario).
8. Offboarding hands final pay to Payroll & benefits for every leaver, once, whatever the way of leaving, and gives the leaver signal through joiner-and-leaver setup (which sends the one signal to Identity & access management); no other capability hands over final pay (steward survey Human Resources 2; "Offboarding hands over final pay for every leaver").
9. A retirement, and a C-suite member's resignation, reach offboarding by the resignation route; for the CEO and CTO founder roles Governance also takes the resignation to the board (steward survey Human Resources 2, as amended; "A retirement follows the resignation route", "A C-suite member's resignation starts in the member's team").
10. Exit feedback is not collected by offboarding; the leaver signal is given only after the person has been asked for voluntary exit feedback (steward survey Human Resources 4; "Exit feedback is asked before access is recovered").
11. Access is revoked when the departure takes effect; neither an unfinished handover nor the hold check delays it. A handover still open then continues from preserved records and break-glass custody. No account is closed, licence released or device wiped until the legal hold check clears, and a sole-held account first goes into break-glass custody in Workplace technology & support (Shared Operations 14; conflict 2). Offboarding asks for these; it carries out none of them (guarantee 3).
12. The leaver signal also goes to Governance, so that the person's signing authority is removed at once (Strategy & Governance 8).
13. The member's team is told of every departure by Employment & separation, the fact only; the team sends no leaver signal. In a termination the team is told when the member is told, never before (Product Team Management 15).
14. When a leaver's device is not returned, Employment & separation decides what follows with the person. A remote lock may follow at once; a remote wipe only after the legal hold check clears. Both are carried out in Workplace technology & support, never here (Board answer C-20, second confirmation cycle, 10 December 2026; Shared Operations 14). The decision goes back to Workplace technology & support as one fact carrying only the device id and its asset status (written off, recovered or still pending), never a reason, a deduction or a fact about the person (third open register, mgmt3-042 option B), as `mgmt:event/offboarding/device-asset-status-decided` on the cross-domain contract [workplace-technology-support-to-employment-separation-device-not-returned](workplace-technology-support-to-employment-separation-device-not-returned.md) (fourth open register, mgmt4-010). A device may stay "still pending" for at most 30 calendar days after it was recorded as not returned; after that Workplace technology & support flags it as overdue and asks Employment & separation again, and the device stays locked remotely; Employment & separation then decides recovered or written off (The Board, P-05, mgmt4-065, 11 December 2026; the write-off in the books is Finance & Investor Relations'; US state wage-deduction law not checked).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Offboarding is asked for a person whose departure is not established | `mgmt.not-ready.departure-not-established` | No offboarding starts | Has the resignation passed on by the team, or waits for the termination to be carried out |
| Offboarding is asked for on a team's removal of a member alone | `mgmt.not-permitted.team-removal-not-a-departure` | No offboarding starts and the person remains an employee (guarantee 4) | Takes the case to the termination decision, if a termination is sought |
| No employment record is open for the person | `mgmt.not-found.employee-record-not-opened` (existing) | Nothing is closed out | Asks employee record keeping |
| *Proposed.* The close-out is to take effect and has not been approved | `mgmt.not-ready.close-out-not-approved` | The employment is not recorded as closed out (guarantee 1) | Takes the close-out to approval |
| *Proposed.* The approver declines the proposed close-out | `mgmt.declined.close-out-not-approved` | The close-out does not stand | Completes what is missing and proposes again |
| *Proposed.* A close-out is asked for while pay, benefits or equipment are outstanding, or equipment is not returned | `mgmt.undecided.close-out-with-items-outstanding` | Nothing is assumed | Stops and raises the open question (entry, open question 8) |
| *Proposed.* When the leaver signal is given is asked (what it carries to Workplace technology & support is settled, mgmt5-009) | `mgmt.undecided.leaver-signal-not-defined` | Nothing beyond the fact that the person is leaving is passed | Stops and raises the open question (entry, open question 2) |
| *Proposed.* What is owed to the person, or to a deceased person's estate or beneficiaries, for the place where the person works is asked | `mgmt.undecided.separation-obligations-by-work-location` | Nothing is assumed | Stops and raises the open question (entry, open question 3) |

## Rules enforced

- `mgmt:catalog/invariant/only-management-ends-employment`: precondition 2, guarantee 4 and the error `mgmt.not-permitted.team-removal-not-a-departure`.
- `mgmt:catalog/policy/employment-and-payroll-records-kept` (external constraint, draft; US federal and Canada federal): guarantee 6.
- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: guarantee 3 (the recovery and closing sit in Workplace technology & support).
- The resignation decision (Management domain map, Decisions from review; no catalog rule): guarantee 5.
- "Personal data stays inside this domain" (Management domain map; no catalog entry): guarantee 7.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Offboarding | triggers | Payroll processing (`mgmt:capability/payroll-processing`) | Offboarding hands final pay to Payroll & benefits for every leaver (steward survey Human Resources 2); replaces the earlier rows "Payroll processing / Benefits administration `precedes` Offboarding" |
| Offboarding | triggers | Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | Offboarding gives the leaver signal that starts the leaver side of joiner and leaver setup (steward survey Human Resources 2; `mgmt:journey/workplace-leaver-recovery`, stage 1) |
| Offboarding | triggers | Device provisioning and lifecycle (`mgmt:capability/device-provisioning-and-lifecycle`) | Offboarding starts the recovery of the leaver's devices (steward survey Human Resources 2) |

The edges from termination execution and from outplacement support to this capability are in those contracts. Outside this journey: offboarding gives the signal that starts the leaver side of joiner and leaver setup (`mgmt:journey/workplace-leaver-recovery`, stage 1); that edge belongs to that journey's run.

## Links

- Capability entry: [`../capabilities/offboarding.md`](../capabilities/offboarding.md)
- Specification: [`../specifications/offboarding.feature`](../specifications/offboarding.feature)
- Rules: [`../invariants/only-management-ends-employment.md`](../invariants/only-management-ends-employment.md), [`../policies/employment-and-payroll-records-kept.md`](../policies/employment-and-payroll-records-kept.md), [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review: "Who owns employment termination?", "Where is a team member's resignation handled?", the split of accounts and access (4 December 2026)
- Cross-domain contracts it relies on: none written. The four context-map rows that carry a resignation into Employment & separation have no cross-domain contract; the member's team owns what is exposed, so they are not written here. The leaver signal is carried on the rows Employment & separation to Workplace technology & support (Human Resources 2) and Employment & separation to Governance (Strategy & Governance 8); neither has a cross-domain contract yet.

## Open questions

1. Settled by steward survey Human Resources 2 (guarantee 8): offboarding hands over final pay. The journey's stage order and the two `precedes` edges still show the old order until the graph is changed.
2. Hand-overs cross a domain or team boundary with no context-map row: the departure notice to the member's team (Product Team Management 15), and the signal to Payables (company card, still open). Reported, not invented.
3. Guarantee 6 rests on a draft external constraint that covers US federal and Canada federal law only; how long the record is kept is in that policy, not here.
4. Whether the close-out waits for pay, benefits and equipment (Inputs; entry, open question 8). Who decides what follows a device not returned is settled (guarantee 14; Board answer C-20); whether the close-out may be approved while the device is still out is not, and `mgmt.undecided.close-out-with-items-outstanding` stays. The operation `record-device-not-returned-decision` records Employment & separation's decision (D-05) and sends the asset status back (mgmt3-042); the cross-domain contract and the event for the two-way row are to be written with `mgmt-shared-operations` (mgmt3-018).
5. Whether the employment record is "closed" and by which capability (entry, open question 4).
6. Settled (guarantee 13; Product Team Management 15): what the team is told and when. `mgmt.undecided.team-notification-of-departure` is no longer used here.
