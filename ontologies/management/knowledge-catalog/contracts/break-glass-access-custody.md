---
id: mgmt:catalog/contract/break-glass-access-custody
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/break-glass-access-custody
graph_nodes: [mgmt:capability/break-glass-access-custody]
sources:
  - mgmt:catalog/capability/break-glass-access-custody
  - mgmt:catalog/specification/break-glass-access-custody
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - tech:catalog/contract/responsibility-cover-planning
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Team Management 5)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-17)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-32, mgmt3-038, mgmt3-041)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-039; mgmt4-056; R-06)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-007, mgmt5-008, mgmt5-009, mgmt5-033)
---

# Break-glass access custody: capability contract

Promises a team whose member holds a critical account alone that emergency access to a registered critical account is held in Workplace technology & support, by people, within the access policy; and that an account recovered with it is handed to an authorised holder, with the use recorded and the access reset. Written for a departing Technical Team member's accounts (`tech:journey/member-resignation`, stage 4). A use needs two people: the team that depends on the account asks, and a holder of a different role authorises; the administrator who carries out the use never authorises their own request (The Board, C-17, 10 December 2026). Which roles ask, authorise and carry out the use is set by The Board (R-32, K-13; see Open questions, 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The registration of a critical account | Which critical account is held by one person or one team alone, and that emergency access to it is to be held. Open: what makes an account critical, and what is lodged (entry, open questions 3 and 4) | *Proposed:* The team that depends on the account. For the Technical Team: Responsibilities & TMLUs (graph relation; TMLU steward in this journey's stage 4). Open: no context-map row carries it | yes (who holds the account); held in the team and, for administrative access, in Business Support's Privileged access register | always |
| That the holder is unavailable | That the person or team holding the critical account cannot use it. Open: whether a member who has resigned and is still at work counts (entry, open question 2) | *Proposed:* Open: the team; in this journey the resignation reaches the team in Membership & hiring | yes | before emergency access is used |
| The request to use emergency access | That the use of emergency access for an account is asked for | The team that depends on the account, through its responsibilities role; for a corporate system, the owning function's role (Shared Operations 12; The Board, C-17 and R-32). For the Product, Business Support and Technical Teams, on one two-way row per team from its Responsibilities & TMLUs to Workplace technology & support (third open register, mgmt3-041); the Management Team's own accounts need no row | yes (who asks) | before emergency access is used |
| The authorisation of the use | That a holder of a role different from the requester's authorised the use: for a team's account, the team's consensus, recorded by its consensus facilitator; for a corporate system, the owning function's role holder (The Board, C-17 and R-32) | Recorded in Workplace technology & support by the authorising person | yes (who authorises) | before emergency access is used |
| The authorised holder | Who is to hold the recovered account from now on | *Proposed:* Open: who names them (entry, open question 5) | yes | before the hand-over |
| The access policy | Published policy | Security policy & risk and Identity & access management (Business Support Team), on the context-map row "Security and access policies" into Workplace technology & support | no | always |
| A sole-held account for custody | An account only a departing person held, to be taken into custody before anything is closed (Shared Operations 14; for a departing Management Team member, the access its handover names as held by nobody else, Team Management 5) | Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`, same subdomain) | no | on a departure |
| The leaver notice | That a person who holds the Workplace technology administrator role is leaving: the person reference and the leaving date only, never the reason (fifth open register, mgmt5-009) | Employment & separation, on the row "Leaver signal (device and account recovery)" (Human Resources 2) | yes (the person reference) | when a holder of the role leaves |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* That emergency access is held | That a registered critical account has emergency access held in Workplace technology & support | The team that registered it. Open: whether the Privileged access register is told | no |
| The recovered account | The critical account, handed to the authorised holder | The authorised holder. Open: how Business Support's Access provisioning takes part (entry, open question 7) | yes |
| The record of the use | That emergency access was used for an account, and that it was reset afterwards | Kept in Workplace technology & support. Back to the requesting team on its two-way row (mgmt3-041) goes only `mgmt:event/break-glass-access-custody/emergency-access-used`: the account id, the date of the use and that the account was handed to an authorised holder, never credentials or the reason the holder was unavailable (fifth open register, mgmt5-008). Open: who else is told (entry, open question 9) | yes |
| The custodian of emergency access | The remaining or new holder of the Workplace technology administrator role, recorded as custodian after a holder leaves (mgmt5-009) | Kept in Workplace technology & support | yes |
| Which critical accounts are held for emergency access | The accounts for which emergency access is held, never the credentials, for corporate continuity planning (fourth open register, mgmt4-056, row 2) | Enterprise risk (`mgmt:capability/corporate-continuity-planning`) | *Proposed:* no (Proposal: no person is named) |

## Preconditions

1. The critical account is registered for emergency access ("Emergency access to a critical account held by one person is held in Workplace technology & support"; Management journey map, *Holding and using emergency access to critical accounts*, stage 1).
2. The holder of the account is unavailable ("A recovered critical account is handed to an authorised holder"; graph description). Needed for guarantees 2 to 4 only.
3. An authorised holder is named to receive the account (same scenario). Needed for guarantee 2 only. Open: who names them.
4. Business Support's access policy is published ("Emergency access works within the access policy"; `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`). Open: its content is not in the repository.
5. For a use: the use was requested by the team that depends on the account (or the owning function) and authorised by a holder of a different role, before anything is recovered (The Board, C-17; "A use of emergency access needs two people").

## Guarantees

1. Emergency access to a registered critical account is held in Workplace technology & support; it is not held in Identity & access management or in the member's own team ("Emergency access to a critical account held by one person is held in Workplace technology & support"; both domain maps, Decisions from review).
2. An account recovered with emergency access is handed to an authorised holder ("A recovered critical account is handed to an authorised holder").
3. Every use of emergency access is recorded (same scenario).
4. After a use the emergency access is reset (same scenario). Open: what a reset consists of.
5. Emergency access is held and used within the access policy ("Emergency access works within the access policy").
6. *Proposed.* Emergency access is used by a person holding the accountable role, never by an AI agent ("Only a person uses emergency access"; graph mode, a candidate).
7. The custody decides no reallocation of responsibilities and arranges no cover: both stay in the member's own team (Management domain map, Decisions from review, key-person dependency; `tech:catalog/contract/responsibility-cover-planning`, guarantee 6).
8. On a departure, an account only the leaver held is taken into custody first, before any account is closed, licence released or device wiped, and while the leaver's access is revoked at once (Shared Operations 14; "A departing person's sole-held account goes into custody first").
9. No use of emergency access is carried out without a request and an authorisation by two different people; the authoriser holds a role different from the requester's, and the Workplace technology administrator who carries out the use never authorises their own request (The Board, C-17, 10 December 2026; "A use of emergency access needs two people"; "Nobody authorises their own request").
10. Emergency access is held by the role `mgmt:role/workplace-technology-administrator`, not by a person. When a holder of that role leaves, the stored emergency credentials of every critical account in custody are changed and the remaining or new holder of the role is recorded as custodian; the leaver loses access when the credentials change (fifth open register, mgmt5-009; operation `hand-over-emergency-access-custody`).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Emergency access is asked about, or to be used, for an account that is not registered | `mgmt.not-found.critical-account-not-registered` | Nothing is recovered; no emergency access is held for the account | Has the account registered by the team that depends on it. What happens when the holder is already gone is Open |
| *Proposed.* Whether an account counts as critical is needed and no rule states it | `mgmt.undecided.critical-account-not-defined` | Open | Stops and raises the open question (entry, open question 3) |
| Emergency access is to be used and no authorisation by a holder of a different role is recorded | `mgmt.not-ready.emergency-access-not-authorised` (new; replaces `mgmt.undecided.emergency-access-request-and-authorisation` here, The Board, C-17) | Nothing is recovered (guarantee 9) | Has the use requested and authorised under the two-person rule, then asks again |
| The person authorising a use is the requester, or the administrator who would carry out their own request | `mgmt.not-permitted.emergency-access-self-authorisation` (new; The Board, C-17) | Nothing is authorised (guarantee 9) | A holder of a different role authorises |
| *Proposed.* Emergency access is to be used for an account whose holder has resigned and is still at work, before the departure | `mgmt.undecided.emergency-access-for-a-departing-holder` | The account is taken into custody on the departure (guarantee 8); its use before then is Open | Stops and raises the open question (entry, open question 2) |
| *Proposed.* An account is recovered and nobody is named to hold it | `mgmt.not-ready.authorised-holder-not-named` | The account is not handed over; the use is recorded (guarantee 3) | Has the authorised holder named. Open: by whom |
| *Proposed.* An AI agent, or a person who does not hold the accountable role, tries to use or record a use of emergency access | `mgmt.not-permitted.emergency-access-only-by-accountable-person` | Nothing is recovered (guarantee 6) | Brings the matter to a person holding the Workplace technology administrator role |
| A holder of the Workplace technology administrator role leaves and no other holder of the role remains | `mgmt.not-ready.emergency-access-custodian-not-named` (new; mgmt5-009) | The credentials are not reassigned to anyone; no custodian is recorded | Has a holder of the role named, then asks again |
| *Proposed.* The access policy is not published | `mgmt.undecided.security-and-access-policies-not-defined` (existing) | Open | Stops and raises the open question |

## Rules enforced

- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management` (Business Support Team; the same decision is in the Management domain map): guarantee 1.
- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies`: precondition 4 and guarantee 5.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Responsibility cover planning (`tech:capability/responsibility-cover-planning`) | precedes | Break-glass access custody (`mgmt:capability/break-glass-access-custody`) | Order of the journey: cover is planned at stage 3 and the access hand-over is at stage 4, where both are listed. The cover-planning contract names "Critical accounts with a single holder" as a fact for Workplace technology & support with what is passed left Open, so no `requires` or `triggers` is reported |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | triggers | Break-glass access custody | A sole-held account goes into custody before any account is closed (Shared Operations 14) |

Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) is in the same stage. Responsibility allocation (stage 3) decides who takes the member's responsibilities; no source says that names the authorised holder, so no edge is reported.

## Links

- Capability entry: [`../capabilities/break-glass-access-custody.md`](../capabilities/break-glass-access-custody.md)
- Specification: [`../specifications/break-glass-access-custody.feature`](../specifications/break-glass-access-custody.feature)
- Rules: [`../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md`](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md); [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review, "Who holds emergency (break-glass) access to critical accounts held by one person or one team?"; "Who holds the company-wide view of key-person dependency?". Business Support domain map, Decisions from review, "Does Identity & access management hold emergency (break-glass) access?".
- Cross-domain contracts it relies on (fourth open register, mgmt4-018): [`workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access`](workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access.md), [`workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access`](workplace-technology-support-to-bss-responsibilities-tmlus-emergency-access.md), [`workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access`](workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access.md) (the request and the record of the use back, one per team). The registration of a critical account (from a team), the hand-over with Identity & access management each cross a team boundary with no context-map row, so no cross-domain contract was written for them. The row to Enterprise risk (mgmt4-056, row 2) needs no cross-domain contract, since both sides sit inside the Management Team (fifth open register, mgmt5-033 (a)).

## Open questions

1. Decided (The Board, C-17, 10 December 2026): the two-person rule (guarantee 9; operations `request-emergency-access-use` and `approve-emergency-access-use`). Decided (The Board, R-32, third open register, 10 December 2026): the team's responsibilities role or the owning function requests; the team's consensus (recorded by its facilitator) or the owning function authorises; the Workplace technology administrator (a Workplace technology & support role) carries out and records the use, not Business Support's Access administrator (The Board, K-13, 10 December 2026). `bss-data-management-security`'s agreement to C-17 is recorded (mgmt3-038). Settled (K-13): the use is carried out and recorded by the capability's own accountable role, in Workplace technology & support.
2. What the custody does in a resignation, where the holder is still available (entry, open question 2). On the departure itself the account goes into custody first (Shared Operations 14).
3. What makes an account critical, and who registers a Technical Team account with what (entry, open questions 3 and 4).
4. Who the authorised holder is and who names them (entry, open question 5).
5. The hand-overs across a team boundary: the request and the record of the use back have one row per team (mgmt3-041) and, since the fourth open register (mgmt4-018), one cross-domain contract per team (see Links). The Product Team's request event (pt4-039: `pt:event/responsibility-allocation/emergency-access-requested`) and the Business Support Team's (`bss:event/responsibility-allocation/emergency-access-requested`; asker `bss:role/bss-tmlu-record-keeper`, The Board, R-06) are named and consumed; the Technical Team's (`tech:event/responsibility-cover-planning/emergency-access-requested`, `tech-team-management`'s Proposal) is now consumed too (mgmt5-071). This capability holds the request; Identity & access management does not (fifth open register, mgmt5-007). The use goes back on `mgmt:event/break-glass-access-custody/emergency-access-used` (mgmt5-008). The registration and the hand-over with Identity & access management have no row.
6. What a reset consists of, and who besides the requesting team is told of a use (entry, open question 9). The requesting team is told (mgmt5-008).
