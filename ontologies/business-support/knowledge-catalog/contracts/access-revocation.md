---
id: bss:catalog/contract/access-revocation
status: draft
steward: TBD
version: 0.1.0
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
---

# Access revocation: capability contract

Promises whoever relies on an employee's move between teams being complete that, once access revocation has run for the move, the employee holds no access the access policy does not set for their role in the new team, that access the policy does set is left in place, and that the removal follows the rule without waiting for an approval. Written for one journey: an employee who moves from one team to another (`mgmt:journey/employee-transfer-between-teams`, stage 5). A person who leaves and a risk that is found are not covered.

Identity & access management "grants, reviews and revokes access under the access policy", which is set in Security policy & risk; accounts are created in the Management Team's Workplace technology & support (Business Support domain map, Decisions from review, 4 December 2026, taken for a new employee).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The agreed move | That two teams have agreed that an employee moves from one to the other, which employee, and from which team to which. Open: which fact confirms it and by what hand-over it arrives (open questions 1 and 2) | Open. No context-map row carries a move to Identity & access management | yes | always |
| The employee's role in the new team | Which role the employee holds in the new team, as the fact the policy's rules are applied to. Open: whether the rules go by published role, by the responsibilities the team allocates, or both | Open; the published role is recorded in Human Resources (Management Team) | yes | always |
| The access policy | The rules for which access a role carries | Security policy & risk | no | always |
| The access the employee holds | Which access to Durion systems and data the employee's identity holds | Identity & access management | yes | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The access removed | That the employee no longer holds the access the policy does not set for their role in the new team, and which access was removed | Held in Identity & access management. Open: who is told (entry, open question 8) | yes |
| The access left in place | Which access the employee still holds because the policy sets it for the role in the new team | Held in Identity & access management | yes |
| The pointer to Workplace technology & support | That emergency access is held there, not here | Open: who receives it | no |

## Preconditions

1. Two teams have agreed that an employee moves from one to the other (trigger of `mgmt:journey/employee-transfer-between-teams`; specification, Background). Open: which fact confirms the move for this capability; the journey places this stage after the update of role, pay and agreement (stage 2) and of the record and payroll (stage 4) (entry, open question 2).
2. The access policy sets the access for the employee's role in the new team (`bss:catalog/policy/access-follows-access-policy`; specification, Background). Not yet true: no access policy is written (entry, open question 3).
3. Identity & access management holds which access the employee's identity has (graph description of `bss:capability/identity-lifecycle-management`; scenario "An employee who has moved keeps no access the access policy does not set for the new team", Given).

## Guarantees

1. Access the employee holds that the access policy does not set for their role in the new team is removed ("An employee who has moved keeps no access the access policy does not set for the new team").
2. Access the access policy sets for the employee's role in the new team is not removed ("Access the access policy sets for the new team is not removed").
3. The removal follows the rule of the access policy and waits for no role's approval ("Removal by rule waits for no approval"; graph mode, candidate).
4. Emergency (break-glass) access is never changed here; the matter is pointed to Workplace technology & support ("Emergency access is not removed through access revocation").
5. No account is closed here; access is removed from what the accounts may reach ("The employee's accounts are not closed by access revocation").
6. What was removed and what was left in place can be read afterwards in Identity & access management (Outputs; *Proposed* shape, no scenario covers it).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The move is not yet one for which access may be removed | `bss.not-ready.team-move-not-confirmed` | Nothing is removed. Open: which fact confirms it | Asks again once the move is confirmed; Open |
| No signal for a move is defined, or it is not decided whether the role or subdomain giving it may start the removal | `bss.undecided.team-move-signal-not-defined` | Open | Stops and raises the open question (entry, open question 1) |
| No access policy sets the access for the role in the new team | `bss.undecided.access-policy-not-defined` (existing) | Nothing is removed by rule | Stops and raises the open question with Security policy & risk (entry, open question 3) |
| The removal would run before the new team's access is granted, or the reverse, and the order matters to the caller | `bss.undecided.access-change-order-on-move` | Open | Stops and raises the open question (entry, open question 5) |
| The move is a member exchange and it is not known whether access is to be removed | `bss.undecided.access-on-member-exchange` | Open | Stops and raises the open question (entry, open question 6) |
| Identity & access management holds no access for the person named | `bss.not-found.no-access-held-for-person` | Nothing is removed | Checks the person named; if nothing is held, nothing is to be done |
| Removal of emergency (break-glass) access is asked for | `bss.declined.emergency-access-not-held-here` (existing) | Nothing is changed (guarantee 4) | Takes it to Workplace technology & support (Management Team) |

## Rules enforced

- `bss:catalog/policy/access-follows-access-policy`: precondition 2; guarantees 1 to 3.
- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`: guarantee 4 and its error.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Access revocation | parallel_with | Access provisioning (`bss:capability/access-provisioning`) | Both are used at stage 5, "Change of access for the new team"; no source orders them (open question 3) |
| Access revocation | parallel_with | Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | Both are used at stage 5; no source orders them or says that one triggers the other on a move |
| Employee record keeping (`mgmt:capability/employee-record-keeping`) | precedes | Access revocation | Order of the journey only: the record is updated at stage 4, access is changed at stage 5 |
| Payroll processing (`mgmt:capability/payroll-processing`) | precedes | Access revocation | Order of the journey only, as above |

Not reported, because the sources do not show it: a `triggers` edge from Joiner and leaver setup (the decision of 4 December 2026 has joiner setup trigger access provisioning for a new employee, and says nothing of a move), and any edge from the stage 1 capabilities (Member transfer handover, Technical Team member selection, Member exchange, Membership change handling): the Business Support journey records that no signal from a team to Identity & access management is described.

## Links

- Capability entry: [`../capabilities/access-revocation.md`](../capabilities/access-revocation.md)
- Specification: [`../specifications/access-revocation.feature`](../specifications/access-revocation.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/emergency-access-not-held-in-identity-access-management.md`](../policies/emergency-access-not-held-in-identity-access-management.md)
- Decisions: Business Support domain map, Decisions from review, "Does Identity & access management hold emergency (break-glass) access?" and "Where does granting a new employee's access to company systems sit" (4 December 2026)
- Cross-domain contracts it relies on: none. The link Security policy & risk to Identity & access management ("access policies") is inside one domain, which shares a model. No context-map row carries a move between teams to Identity & access management, so no cross-domain contract was written (open question 1).

## Open questions

1. What starts the removal and by what hand-over: no context-map row carries a move to Identity & access management, so the input "The agreed move" has no source and no cross-domain contract can be written (entry, open questions 1 and 4).
2. Which fact confirms the move (entry, open question 2). Precondition 1 cannot be checked until it is decided.
3. The order with Access provisioning, and whether the access of both teams may be held for a time (entry, open question 5). The `parallel_with` edge states only that no order is recorded.
4. Precondition 2 is not yet true: no access policy is written, and "promptly" has no period (entry, open question 3).
5. Who is told that access was removed, and whether the journey's end waits for it (entry, open question 8).
6. Member exchange, and a move that does not go ahead or is reversed (entry, open questions 6 and 11).
7. Guarantee 5 rests on the decision of 4 December 2026 as the Management catalog reads it (accounts and their administration in Workplace technology & support); what Joiner and leaver setup does on a move is not written (entry, open question 4).
8. The existing code `bss.declined.emergency-access-not-held-here` is worded for a request to be granted emergency access; it is reused here for a request to remove it. Whether one code serves both is for the main session.
