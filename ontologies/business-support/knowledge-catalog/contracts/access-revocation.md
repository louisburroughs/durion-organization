---
id: bss:catalog/contract/access-revocation
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/access-revocation
graph_nodes: [bss:capability/access-revocation]
sources:
  - bss:catalog/capability/access-revocation
  - bss:catalog/specification/access-revocation
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 9)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 2)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 14)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 1)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 2)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-003)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-074)
---

# Access revocation: capability contract

Promises whoever relies on an employee's move between teams being complete that, once access revocation has run for the move, the employee holds no access the access policy does not set for their role in the new team, that access the policy does set is left in place, and that the removal follows the rule without waiting for an approval. Written for one journey: an employee who moves from one team to another (`mgmt:journey/employee-transfer-between-teams`, stage 5). The decisions of 7 December 2026 (Data Management & Security 8 and 9) add what triggers revocation for a leaver, a move and a hire that does not go ahead, the direct use by review findings and system retirement, the order after the team's handover, and the change of shared secrets.

Identity & access management "grants, reviews and revokes access under the access policy", which is set in Security policy & risk; accounts are created in the Management Team's Workplace technology & support (Business Support domain map, Decisions from review, 4 December 2026, taken for a new employee).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The leaver or move signal | That a person leaves, moves from one team to another, or was to be hired and will not be (Data Management & Security 8) | Joiner and leaver setup, Workplace technology & support (Management Team), the one sender; Human Resources publishes to it and has no direct row to Identity & access management (Conflict 1). Carried by the context-map row "Identity & access management" (Business Support map, Management Team section) | yes | for a leaver, a move or a hire that does not go ahead |
| A review finding or a system retirement | That access is to be removed because a review found it, or because the system is being retired | Access review (same subdomain), or the system's retirement | yes where it names a person's access | when revocation runs on one |
| That the team's handover is done | That the team has handed over the person's work, naming sole-held access and shared secrets (Data Management & Security 8, 9) | The person's team (Member departure handover) | yes | for a leaver or a move, unless the departure is already effective (conflict 2) |
| *Proposed.* The employee's role in the new team | Which role the employee holds in the new team, as the fact the policy's rules are applied to. Open: whether the rules go by published role, by the responsibilities the team allocates, or both | Open; the published role is recorded in Human Resources (Management Team) | yes | always |
| The access policy | The rules for which access a role carries | Security policy & risk | no | always |
| The access the employee holds | Which access to Durion systems and data the employee's identity holds | Identity & access management | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The access removed | That the employee no longer holds the access the policy does not set for their role in the new team, and which access was removed | Held in Identity & access management. Open: who is told (entry, open question 8) | yes |
| The access left in place | Which access the employee still holds because the policy sets it for the role in the new team | Held in Identity & access management | yes |
| The pointer to Workplace technology & support | That emergency access is held there, not here | Open: who receives it | no |
| The shared secrets changed | That the shared secrets the team named in its handover have been changed | Held in Identity & access management (Data Management & Security 9) | no |
| That the access is revoked | That the person now holds no access, so that the identity may be retired | Identity lifecycle management (same subdomain) (Data Management & Security 8) | yes |

## Preconditions

1. For a leaver, a move or a hire that does not go ahead: Joiner and leaver setup, the one sender to Identity & access management, has signalled it (Data Management & Security 8; conflict 1; scenario "Joiner and leaver setup triggers revocation for a leaver, a move and a hire that does not go ahead"). For a move, the journey places this stage after the update of role, pay and agreement (stage 2) and of the record and payroll (stage 4). For a review finding or a system retirement: the finding or the retirement is recorded ("Review findings and system retirement use revocation directly").
2. The access policy sets the access for the employee's role in the new team (`bss:catalog/policy/access-follows-access-policy`; scenario "An employee who has moved keeps no access the access policy does not set for the new team", Given). Not yet true: no access policy is written (entry, open question 3).
3. Identity & access management holds which access the employee's identity has (graph description of `bss:capability/identity-lifecycle-management`; scenario "An employee who has moved keeps no access the access policy does not set for the new team", Given).
4. For a leaver or a move: the team's handover is done, unless the departure is already effective (Data Management & Security 8; conflict 2; scenarios "The team's handover comes before revocation" and "A departure that is already effective is not held back by an unfinished handover").

## Guarantees

1. Access the employee holds that the access policy does not set for their role in the new team is removed ("An employee who has moved keeps no access the access policy does not set for the new team").
2. Access the access policy sets for the employee's role in the new team is not removed ("Access the access policy sets for the new team is not removed").
3. *Proposed.* The removal follows the rule of the access policy and waits for no role's approval ("Removal by rule waits for no approval"; graph mode, candidate).
4. Emergency (break-glass) access is never changed here; the matter is pointed to Workplace technology & support ("Emergency access is not removed through access revocation").
5. No account is closed here; access is removed from what the accounts may reach ("The employee's accounts are not closed by access revocation").
6. *Proposed.* What was removed and what was left in place can be read afterwards in Identity & access management (Outputs; *Proposed* shape, no scenario covers it).
7. For a leaver, a move or a hire that does not go ahead, revocation runs on Joiner and leaver setup's signal; for a review finding or a system retirement it runs directly ("Joiner and leaver setup triggers revocation ..."; "Review findings and system retirement use revocation directly"; Data Management & Security 8).
8. For a move, or a leaver whose departure is not yet effective, no access is removed before the team's handover is done ("The team's handover comes before revocation"). Once the departure is effective, access is revoked whether or not the handover is done, which then continues from preserved records and break-glass custody ("A departure that is already effective is not held back by an unfinished handover"; conflict 2).
9. Shared secrets the team named in its handover are changed at revocation ("Shared secrets are changed at revocation"; Data Management & Security 9).
10. Revocation reallocates no responsibility and records no membership change: the team does both, by consensus and in Membership & hiring ("Responsibilities and membership stay with the team"; Data Management & Security 8).
11. On a transfer, the former team's access is revoked only when the overlap ends, after the new team's access is granted in Access provisioning ("On a transfer, the former team's access is revoked after the overlap"; Product Team steward survey, Product Evolution 15).
12. On a departure, revocation is not held back by the legal hold check: access is revoked at once, while closing accounts, releasing licences and wiping devices wait for the hold check to clear; a sole-held account goes into break-glass custody in Workplace technology & support first ("On a departure access is revoked at once and the hold check waits only for accounts, licences and devices"; Shared Operations 14). The leaver signal is the one Offboarding sends through Joiner and leaver setup (Human Resources 2).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Joiner and leaver setup has not signalled the leaver, move or hire that does not go ahead | `bss.not-ready.team-move-not-confirmed` | Nothing is removed | Asks again once the signal has come |
| Revocation is asked for a move, or a leaver whose departure is not yet effective, before the team's handover is done | `bss.not-ready.handover-not-done` (*new*) | Nothing is removed (guarantee 8) | Waits for the team's handover |
| *Proposed.* No access policy sets the access for the role in the new team | `bss.undecided.access-policy-not-defined` (existing) | Nothing is removed by rule | Stops and raises the open question with Security policy & risk (entry, open question 3) |
| *Proposed.* The move is a member exchange and it is not known whether access is to be removed | `bss.undecided.access-on-member-exchange` | Open | Stops and raises the open question (entry, open question 6) |
| *Proposed.* Identity & access management holds no access for the person named | `bss.not-found.no-access-held-for-person` | Nothing is removed | Checks the person named; if nothing is held, nothing is to be done |
| Removal of emergency (break-glass) access is asked for | `bss.declined.emergency-access-not-held-here` (existing) | Nothing is changed (guarantee 4) | Takes it to Workplace technology & support (Management Team) |

## Rules enforced

- `bss:catalog/policy/access-follows-access-policy`: precondition 2; guarantees 1 to 3.
- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`: guarantee 4 and its error.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Access revocation | parallel_with | Access provisioning (`bss:capability/access-provisioning`) | Both are used at stage 5, "Change of access for the new team". On a transfer the new team's access is granted first and the former team's is revoked when the overlap ends (Product Team steward survey, Product Evolution 15). Open: whether the graph edge becomes `precedes` (provisioning before revocation) |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | triggers | Access revocation | Precondition 1: joiner and leaver setup triggers revocation for a leaver, a move and a hire that does not go ahead (Data Management & Security 8); replaces the earlier `parallel_with` |
| Employee record keeping (`mgmt:capability/employee-record-keeping`) | precedes | Access revocation | Order of the journey only: the record is updated at stage 4, access is changed at stage 5 |
| Payroll processing (`mgmt:capability/payroll-processing`) | precedes | Access revocation | Order of the journey only, as above |
| Member departure handover (`bss:capability/member-departure-handover`) | precedes | Access revocation | Precondition 4: the team's handover comes first (Data Management & Security 8) |
| Access review (`bss:capability/access-review`) | triggers | Access revocation | Review findings use revocation directly (Data Management & Security 8) |
| Identity lifecycle management (`bss:capability/identity-lifecycle-management`) | requires | Access revocation | Identity retirement requires revocation (Data Management & Security 8) |

Not reported: an edge from the stage 1 capabilities of the transfer journey (Member transfer handover, Technical Team member selection, Member exchange, Membership change handling); the signal now comes from Joiner and leaver setup, and which of those capabilities feeds it is the Management side's to write.

## Links

- Capability entry: [`../capabilities/access-revocation.md`](../capabilities/access-revocation.md)
- Specification: [`../specifications/access-revocation.feature`](../specifications/access-revocation.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/emergency-access-not-held-in-identity-access-management.md`](../policies/emergency-access-not-held-in-identity-access-management.md)
- Decisions: Business Support domain map, Decisions from review, "Does Identity & access management hold emergency (break-glass) access?" and "Where does granting a new employee's access to company systems sit" (4 December 2026); Business Support decisions from the steward survey, Data Management & Security 8 and 9 (7 December 2026)
- Cross-domain contracts it relies on: none yet. The link Security policy & risk to Identity & access management ("access policies") is inside one domain, which shares a model. The leaver and move signal from Joiner and leaver setup is decided and the context-map row that carries it exists (open register bss-003); no cross-domain contract has been written for it yet.

## Open questions

1. Closed (open register bss-003, decided 9 December 2026, following Conflicts 1 and 2): Human Resources publishes to Joiner and leaver setup, which sends the one leaver, move and hire-not-going-ahead signal to Identity & access management; the context-map row that carries it exists. Access is revoked when the departure takes effect (Conflict 2). "Promptly" is now set (The Board, 10 December 2026, P-10): no later than the moment a departure takes effect; within one working day on a role change; within one hour of the signal when a risk is found or the departure is involuntary.
2. Which of the journey's facts Joiner and leaver setup acts on for a move (entry, open question 2).
3. The order with Access provisioning is decided (Product Team steward survey, Product Evolution 15): both teams' access is held for an overlap, then the former team's is revoked (guarantee 11). So `bss.undecided.access-change-order-on-move` is no longer raised (confirmed 10 December 2026 under The Board's point 16; listed doubtful by the steward because the decision sits in the Product Team's table). The `parallel_with` edge in the graph still states that no order is recorded; the length of the overlap is not recorded.
4. Precondition 2 is not yet true: no access policy is written (entry, open question 3). The periods for "promptly" are set by P-10 (open question 1) as policy content, draft; no scenario tests them yet.
5. Who is told that access was removed, and whether the journey's end waits for it (entry, open question 8).
6. Member exchange, and a move that is reversed (entry, open questions 6 and 11). A hire that does not go ahead is decided (guarantee 7).
7. Guarantee 5 rests on the decision of 4 December 2026 as the Management catalog reads it (accounts and their administration in Workplace technology & support); what Joiner and leaver setup does on a move is not written (entry, open question 4).
8. The existing code `bss.declined.emergency-access-not-held-here` is worded for a request to be granted emergency access; it is reused here for a request to remove it. Whether one code serves both is for the main session.
