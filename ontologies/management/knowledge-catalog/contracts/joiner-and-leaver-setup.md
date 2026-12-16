---
id: mgmt:catalog/contract/joiner-and-leaver-setup
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/joiner-and-leaver-setup
graph_nodes: [mgmt:capability/joiner-and-leaver-setup]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-095)
  - mgmt:catalog/capability/joiner-and-leaver-setup
  - mgmt:catalog/specification/joiner-and-leaver-setup
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - mgmt:catalog/contract/device-provisioning-and-lifecycle
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 25)
  - ontologies/management/domain-models/reviews/open-register-2/register-management.md (mgmt2-051)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 15)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-23)
---

# Joiner and leaver setup: capability contract

Promises that, on the signal that a selected person has been taken on, the new employee is equipped to work: a working workplace device, the company software and accounts with the access their role needs, all within Business Support's security and access policies. The setup creates the accounts and issues the device; the access is granted in Business Support's Identity & access management, which the setup triggers (decided 4 December 2026). It covers the joiner side (`mgmt:journey/new-hire-employment`, stage 8). Of the leaver side it covers only the order of steps that Shared Operations 14 sets (guarantee 6); the rest of the leaver side is not in this draft.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The joiner signal | That a selected person has been taken on; given on signing (Human Resources 6). Open: which facts about the person it carries (entry, open question 1) | Talent acquisition (New-hire intake); the record stays in Human Resources | yes | always |
| The security and access policies | Published policies | Security policy & risk and Identity & access management (Business Support Team), on the context-map row "Security and access policies" into Workplace technology & support | no | always |
| That the device is issued | That the new employee has a working workplace device | Device provisioning and lifecycle (Workplace technology & support) | yes; held in Workplace technology & support | before the setup is complete |
| That the access is granted | That the new employee holds the access asked for | Identity & access management (Business Support Team; `bss:capability/access-provisioning`), which grants, reviews and revokes access under the access policy; the accounts themselves are created in this capability (decided 4 December 2026) | yes; held in Identity & access management | before the setup is complete |
| The approval of payroll, finance or billing access | That access to the payroll, finance or billing system is approved; no other access needs a per-joiner approval (Shared Operations 13) | Identity & access management (Business Support Team), where it is granted | yes; held in Identity & access management | only for payroll, finance or billing access |
| That a missing licence is bought | That the licence the standard bundle needs has been bought | Corporate purchasing (Procurement, same domain) (Shared Operations 13) | no | when a licence is missing |
| The person's identity | That the identity the accounts are linked to exists (Data Management & Security 2) | Identity & access management (Business Support Team; `bss:capability/identity-lifecycle-management`) | yes; held in Identity & access management | before any account is created |
| The leaver signal | That a person is leaving | Offboarding (`mgmt:capability/offboarding`, Employment & separation) (Human Resources 2) | yes | for a departure |
| That a move or a hire not going ahead calls for revocation | That a person moves between teams, or that a hire does not go ahead after the setup has started (Data Management & Security 8) | *Proposed:* Open: which subdomain signals it | yes | for a move or a hire that does not go ahead |
| Access nobody else holds | Access a departing Management Team member holds that nobody else holds (Team Management 5) | Member departure handover (`mgmt:capability/member-departure-handover`, Responsibilities & TMLUs), on the context-map row "Access a departing member holds that nobody else holds" (Team Management 5) | no | when the handover names such access |
| That the legal hold check has cleared | That no legal hold stops accounts being closed, licences released or the device wiped (Shared Operations 14) | Records management & retention (Business Support Team; `bss:capability/legal-hold-handling`, as in the equipment disposal contract) | no | for a departure, before closing, releasing or wiping |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The request for a device for a new employee | Which new employee needs a workplace device | Device provisioning and lifecycle (Workplace technology & support) | yes |
| The request for access for a new employee | Which new employee needs access. *Proposed:* Open: what it says about the access needed (entry, open question 5) | Identity & access management (Business Support Team). Open: no cross-domain contract yet (open question 3) | yes |
| *Proposed.* That the new employee is equipped | That the device, the company software and the accounts are in place | Open: who is told (entry, open question 6) | yes |
| The need for a purchase of a missing licence | Which licence the standard bundle lacks; never a fact about the joiner | Corporate purchasing (Procurement, same domain) (Shared Operations 13) | no |
| The request to revoke a leaver's access | That the access of a leaver, of a person moving between teams, or of a hire that does not go ahead is to be revoked (Shared Operations 14; Data Management & Security 8); for a leaver, at once | Access revocation (`bss:capability/access-revocation`, Identity & access management, Business Support Team). Open: no cross-domain contract | yes |
| A sole-held account for custody | An account only the leaver held, to be taken into break-glass custody (Shared Operations 14) | Break-glass access custody (Workplace technology & support, same subdomain) | no |
| That a leaver's accounts are closed | That the accounts made for a leaver in this capability are closed, after revocation, preservation and the legal hold check, with holds checked again when the closure takes effect, and approved by the Workplace technology administrator before it takes effect (guarantees 6, 11 and 12) | Workplace technology administrator (Workplace technology & support) | yes |

## Preconditions

1. Talent acquisition has signalled, on signing, that a selected person has been taken on (`mgmt:capability/new-hire-intake`; Human Resources 6; "Equipping starts on the signal that a selected person has been taken on").
2. Business Support's security and access policies for workplace technology are published (`mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`; "The joiner setup stays within the security and access policies"). Open: their content is not in the repository.
3. Before an account is created, the person's identity exists in Identity & access management; the accounts are linked to it (Data Management & Security 2; "No account is created before the identity exists").

## Guarantees

1. On the joiner signal the setup starts for the new employee and a workplace device is asked for ("Equipping starts on the signal that a selected person has been taken on").
2. When the setup is complete the new employee has a working workplace device, the company software and accounts, created in the joiner setup, with the access their role needs, granted in Identity & access management ("A new employee is equipped to work").
3. The device, the company software and the accounts are set up within Business Support's security and access policies ("The joiner setup stays within the security and access policies").
4. A standard software bundle is installed with no per-joiner approval; only payroll, finance or billing access needs an approval, and it is granted in Identity & access management (Shared Operations 13; "The standard bundle is installed with no per-joiner approval").
5. When a licence the bundle needs is missing, a corporate purchase is started for it and the set-up waits for it (Shared Operations 13; "A missing licence starts a corporate purchase and set-up waits").
6. On a departure, the leaver's access is revoked when the departure takes effect; no account is closed, licence released or device wiped until the legal hold check has cleared; and an account only the leaver held goes into break-glass custody first (Shared Operations 14; conflict 2; "On a departure access is revoked at once and nothing is closed before the legal hold check clears"). The leaver steps start on the leaver signal from Offboarding (Human Resources 2); the team's handover is planned within the notice period and does not delay them (guarantee 10).
7. For a move between teams, and for a hire that does not go ahead after the setup has started, access revocation is triggered in Identity & access management (Data Management & Security 8; "A move or a hire that does not go ahead triggers access revocation").
8. Access a departing Management Team member's handover names as held by nobody else is taken in here and treated as a sole-held account under guarantee 6 (Team Management 5; "Access nobody else holds is taken into custody").
9. The request to revoke access reaches Identity & access management from this capability alone: Human Resources publishes the leaver fact here, this capability sends the one signal, and no other sender is drawn for the same request. The identity-before-accounts order is kept (conflict 1; "The one signal to Identity & access management comes from the leaver setup").
10. Neither the team's handover nor the legal hold check delays revocation. The handover is planned to finish before the departure; if it is unfinished then, revocation still runs and the team continues from preserved records and break-glass custody (conflict 2; "An unfinished handover does not delay revocation").
11. On a departure the order is: revocation first and it does not move; then preservation of the records on the equipment, then the legal hold check, then each disposal. Each disposal (account closure, licence release, device wipe) checks holds again when it takes effect (conflict 25; "Each disposal checks holds again when it takes effect").
12. Closing a leaver's account counts as irreversible: the Workplace technology administrator approves the closure before it takes effect (The Board, C-23, 10 December 2026; Shared Operations 15; "Closing a leaver's account is approved before it takes effect").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A setup is asked for a person for whom Talent acquisition has given no signal | `mgmt.not-ready.no-joiner-signal` | No setup is started | Waits for the signal from Talent acquisition |
| *Proposed.* When the signal is given, or what it carries, is needed and no rule states it | `mgmt.undecided.joiner-signal-not-defined` | Open | Stops and raises the open question (entry, open questions 1 and 2) |
| *Proposed.* The security and access policies are not published | `mgmt.undecided.security-and-access-policies-not-defined` | Open | Stops and raises the open question |
| The device is not issued yet | `mgmt.not-ready.no-device-available`, or another code of the device contract, passed on | The setup is not complete | See the [device contract](device-provisioning-and-lifecycle.md) |
| The access asked for is not granted yet | `mgmt.not-ready.access-not-granted` | The setup is not complete. *Proposed:* Open: what follows when access is refused | Waits for Identity & access management; see Business Support's access provisioning contract for its own codes |
| *Proposed.* The new employee is not equipped by the first day | `mgmt.undecided.not-equipped-by-first-day` | Open | Stops and raises the open question (entry, open question 7) |
| A licence the standard bundle needs is missing | `mgmt.not-ready.licence-not-bought` | The set-up waits; a corporate purchase has been started (guarantee 5) | Waits for corporate purchasing |
| Leaver steps are asked for a person for whom no leaver signal has been given | `mgmt.not-ready.no-leaver-signal` (existing) | Nothing is revoked or taken into custody | Waits for the leaver signal |
| An account is to be closed, a licence released or a device wiped for a leaver and the legal hold check has not cleared | `mgmt.not-ready.legal-hold-check-not-cleared` | Nothing is closed, released or wiped; access stays revoked (guarantees 6 and 11) | Waits for the legal hold check |
| The hire does not go ahead after the setup has started | `mgmt.withdrawn.selected-person-withdrew` (existing), or `mgmt.declined.published-condition-not-met` (existing), passed on | Access revocation is triggered in Identity & access management (guarantee 7). *Proposed:* Open: what happens to the device and the accounts already created | Open (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: precondition 2 and guarantee 3.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New-hire intake (`mgmt:capability/new-hire-intake`) | triggers | Joiner and leaver setup | Talent acquisition gives the "signal of new hires to equip" (graph); *Equipping a new joiner*, trigger and stage 1 |
| Joiner and leaver setup | triggers | Device provisioning and lifecycle (`mgmt:capability/device-provisioning-and-lifecycle`) | The setup asks for the device and waits for its outcome (graph: "a fixed checklist of devices and accounts"; stage 8) |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | triggers | Access provisioning (`bss:capability/access-provisioning`) | "Joiner setup triggers access provisioning" (Management domain map, Decisions from review, 4 December 2026; the graph holds the edge): the setup creates the accounts, and Identity & access management grants, reviews and revokes access under the access policy. Access is granted "on request, in line with access policy" (Business Support graph); the setup then waits for the outcome |
| Employee record keeping (`mgmt:capability/employee-record-keeping`) | precedes | Joiner and leaver setup | Order of the journey only: the record is opened at stage 6, devices and accounts are provided at stage 8 |
| Joiner and leaver setup | triggers | Corporate purchasing (`mgmt:capability/corporate-purchasing`) | Shared Operations 13: a missing licence starts a corporate purchase and set-up waits for it (Management `decisions-steward-survey.md`; graph edge) |
| Joiner and leaver setup | triggers | Break-glass access custody (`mgmt:capability/break-glass-access-custody`) | Shared Operations 14: on a departure, a sole-held account goes into break-glass custody first (Management `decisions-steward-survey.md`; graph edge) |
| Joiner and leaver setup | requires | Legal hold handling (`bss:capability/legal-hold-handling`, Business Support) | Shared Operations 14: no account is closed, licence released or device wiped until the legal hold check clears (Management `decisions-steward-survey.md`; graph edge) |
| Joiner and leaver setup | precedes | New member onboarding (`bss:capability/new-member-onboarding`) | Devices and accounts (stage 8) come before the handover for onboarding (stage 9); no source makes it a condition (graph basis: Management journey map, new-hire-employment stages 8 and 9; Business Support journey map, onboarding stages 1 and 2) |
| Joiner and leaver setup | precedes | New member onboarding (`mgmt:capability/new-member-onboarding`) | Stage 8 before stage 9; whether onboarding waits for the set-up is open (graph basis: Management journey map, new-hire-employment stages 8 and 9) |
| Joiner and leaver setup | precedes | New member onboarding (`pt:capability/new-member-onboarding`) | Order only, no source makes it a condition (graph basis: Management journey map, stages 8 and 9; Product Team journey map, new-member-integration stages 1 and 2) |
| Joiner and leaver setup | precedes | New hire onboarding (`tech:capability/new-hire-onboarding`) | Order only (graph basis: Management journey map, new-hire-employment stages 8 and 9; Technical journey map, new-hire-onboarding-and-assessment stages 2 and 3) |
| Joiner and leaver setup | precedes | Sandbox provisioning (`tech:capability/sandbox-provisioning`) | Order only: stage 2 before stage 3 (graph basis: Technical journey map, same journey) |
| Joiner and leaver setup | triggers | Access revocation (`bss:capability/access-revocation`) | Revocation for a leaver, a move and a hire that does not go ahead (graph basis: Data Management & Security 8; guarantee 7) |
| Offboarding (`mgmt:capability/offboarding`) | triggers | Joiner and leaver setup | Offboarding gives the leaver signal that starts the leaver steps (graph basis: Human Resources 2) |
| Workplace asset register (`mgmt:capability/workplace-asset-register`) | requires | Joiner and leaver setup | The register shows a device as recovered only because the leaver side recovered and reported it (graph basis: Management journey map, voluntary separation stage 5) |
| Company software administration (`mgmt:capability/company-software-administration`) | requires | Joiner and leaver setup | The software set-up starts only once the joiner setup has started and created the accounts (graph basis: Management journey map, *Equipping a new joiner* stages 3 and 4; guarantee 1) |
| Identity lifecycle management (`bss:capability/identity-lifecycle-management`) | requires | Joiner and leaver setup | An identity is created once the joiner signal and the accounts created here have reached Identity & access management (Business Support graph; basis: the Identity & access management row in both teams' context maps) |

Stage 9 uses New-hire intake again for the hand-over to the team; no edge back to intake is reported, because no source says the hand-over waits for the setup.

## Links

- Capability entry: [`../capabilities/joiner-and-leaver-setup.md`](../capabilities/joiner-and-leaver-setup.md)
- Specification: [`../specifications/joiner-and-leaver-setup.feature`](../specifications/joiner-and-leaver-setup.feature)
- Rules: [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?"; "Where does granting a new employee's access to company systems sit" (4 December 2026: split).
- Cross-domain contracts it relies on: none. The joiner signal, the access hand-over with Identity & access management, the security and access policies, the leaver signal, the sole-held access and the legal hold clearance each have a context-map row; no cross-domain contract is written for any of them yet.

## Open questions

1. When the joiner signal is given and what it carries (entry, open question 1). It decides whether a new employee can be equipped by the first day.
2. Answered on 4 December 2026 (Management domain map, Decisions from review): split. This capability creates the accounts and issues the device; Business Support's Identity & access management grants, reviews and revokes access under the access policy; joiner setup triggers access provisioning. Still open: what the request says about the access needed (entry, open question 5).
3. The hand-overs across a domain or team boundary (see Links). Next step: write the cross-domain contract for the access hand-over between Workplace technology & support and Identity & access management, its context-map row is drawn.
4. Who is told that the new employee is equipped, and whether the hand-over to the team waits for it (entry, open question 6).
5. How "personal data stays inside this domain" (Human Resources) fits a joiner signal that names a person to Shared Operations and, from there, to Business Support. Runs into the parked point in the Management domain map, open question 8, second item.
6. The leaver side (Shared Operations 14): the cross-domain contract for revoking access. Decided: the leaver signal comes from Offboarding (Human Resources 2); revocation is triggered for a leaver, a move and a hire that does not go ahead (Data Management & Security 8). Still open: which subdomain signals a move or a hire that does not go ahead. Needs `bss-data-management-security` and `mgmt-human-resources`.
