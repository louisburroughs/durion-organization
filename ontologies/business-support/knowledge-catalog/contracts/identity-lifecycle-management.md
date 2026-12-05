---
id: bss:catalog/contract/identity-lifecycle-management
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: bss:capability/identity-lifecycle-management
graph_nodes: [bss:capability/identity-lifecycle-management]
sources:
  - bss:catalog/capability/identity-lifecycle-management
  - bss:catalog/specification/identity-lifecycle-management
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/contract/access-provisioning
  - bss:catalog/contract/access-revocation
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/management/domain-models/context-map.md
---

# Identity lifecycle management: capability contract

Promises access provisioning, and whoever relies on a person's access being complete, that a new employee has an identity to which access can be granted, that the identity of a person who has left is retired and is granted no access again, and that neither waits for an approval. Written for one journey: a person who joins Durion and later leaves (`bss:journey/person-access-lifecycle`, stages 1 and 6). The identities of services and AI agents are not covered.

Accounts are created in the Management Team's Workplace technology & support, and Identity & access management grants, reviews and revokes access under the access policy (Business Support domain map, Decisions from review, 4 December 2026). Whether an identity is something other than those accounts is open (entry, open question 1).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The joiner signal and the accounts created | That a selected person has been taken on and is being equipped, and that their accounts exist. Open: which facts the signal carries (Management glossary, "Joiner signal") | Workplace technology & support (Management Team), by the context-map row "The joiner signal and the accounts created ..." | yes | when an identity is created |
| That the person has left | That a person who held an identity has left Durion. Open: which fact confirms it and by what hand-over it arrives; no context-map row carries a leaver signal here (open question 2) | Open. The graph names Employment & separation (Management Team) as "source of leaver signals" for Access revocation | yes | when an identity is retired |
| The access the identity still holds | Whether the identity of the person who left still holds access | Identity & access management (Access revocation) | yes | when an identity is retired. Open: whether retirement waits for it (open question 3) |
| Identity requirements for access to restricted records | What an identity must meet before it is given access to restricted records. Open: not written | Records management & retention (Records manager, contributing role in the graph) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The identity created | That the person has an identity to which access can be granted | Identity & access management (Access provisioning); held in Identity & access management | yes |
| The identity retired | That the identity of the person who left is retired and is granted no access | Held in Identity & access management. Open: who is told (entry, open question 8) | yes |
| The record of the retired identity | What is kept of a retired identity. Open: what, and for how long (entry, open question 4) | Held in Identity & access management; the retention schedule reaches it | yes |

## Preconditions

1. For creation: the joiner signal and the accounts created in Workplace technology & support have reached Identity & access management (Business Support context map, Management Team; scenario "A new employee has an identity to which access can be granted", Given). Made true by `mgmt:capability/joiner-and-leaver-setup`.
2. For retirement: a person who held an identity has left Durion (journey trigger; scenario "The identity of a person who has left is retired", Given). Open: which fact confirms it; no hand-over is recorded (open question 2).
3. For retirement: Identity & access management holds an identity for the person (entry, "Ends when").

## Guarantees

1. A new employee for whom precondition 1 holds has an identity, and access can be granted to it in access provisioning ("A new employee has an identity to which access can be granted").
2. Creating an identity grants no access ("Creating an identity grants no access").
3. The identity of a person who has left is retired ("The identity of a person who has left is retired").
4. No access is granted to a retired identity (same scenario).
5. Creation and retirement follow the rule and wait for no role's approval ("Creation and retirement by rule wait for no approval"; graph mode, candidate).
6. No account is created or closed here ("No account is created or closed by identity lifecycle management").
7. Whether a person has an identity, and whether it is retired, can be read afterwards in Identity & access management (Outputs; *Proposed* shape, no scenario covers it).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The joiner signal and the accounts created have not reached Identity & access management | `bss.not-ready.joiner-signal-not-received` | No identity is created | Waits for joiner setup in Workplace technology & support, then asks again |
| It is not decided whether an identity is something other than the accounts created in Workplace technology & support | `bss.undecided.identity-and-account-boundary` | Open | Stops and raises the open question (entry, open question 1) |
| No signal that a person has left is defined for Identity & access management | `bss.undecided.leaver-signal-not-defined` | Nothing is retired on an assumed signal | Stops and raises the open question (entry, open question 2) |
| Retirement is asked for while the identity still holds access | `bss.undecided.identity-retirement-before-access-removed` | Open: whether retirement waits | Stops and raises the open question (entry, open question 3) |
| Identity & access management holds no identity for the person named | `bss.not-found.no-identity-held-for-person` | Nothing is retired | Checks the person named; if no identity is held, nothing is to be done |
| What is kept of a retired identity, and for how long, is asked for | `bss.undecided.retired-identity-record` | Nothing is disposed of on an assumed period | Stops and raises the open question with Records management & retention (entry, open question 4) |

`bss.not-ready.identity-not-created` (existing) is raised by access provisioning when it finds no identity; this capability is what clears it.

## Rules enforced

- `bss:catalog/policy/access-follows-access-policy`: guarantee 2 (granting is under the access policy, in access provisioning).
- The split of 4 December 2026 (Business Support domain map, Decisions from review): guarantee 6. A recorded decision, not a catalog rule of its own.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: the record of a retired identity (Outputs); no precondition or guarantee states a period.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Identity lifecycle management | requires | Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | Precondition 1: the joiner signal and the accounts created come from joiner setup (context-map row in both teams' maps) |
| Access provisioning (`bss:capability/access-provisioning`) | requires | Identity lifecycle management | Access provisioning's precondition 3: the person has an identity to which access can be granted (guarantee 1 here) |
| Access revocation (`bss:capability/access-revocation`) | precedes | Identity lifecycle management | Order of the journey only: access is removed at stage 5, the identity is retired at stage 6; no source says retirement needs the removal (open question 3) |
| Identity lifecycle management | parallel_with | Privileged access register (`bss:capability/privileged-access-register`) | Both are used at stage 6; no source orders them |
| Identity lifecycle management | parallel_with | Member departure handover (`bss:capability/member-departure-handover`) | Both are used at stage 6, "Retirement of the identity and handover of shared secrets"; no source orders them |
| Identity lifecycle management | parallel_with | Member departure handover (`mgmt:capability/member-departure-handover`) | As above |

Not reported, because the sources do not show it: an edge from New-hire intake (its signal goes to joiner setup, per the Management catalog), and an edge from Offboarding or Termination execution (no leaver signal to Identity & access management is recorded).

## Links

- Capability entry: [`../capabilities/identity-lifecycle-management.md`](../capabilities/identity-lifecycle-management.md)
- Specification: [`../specifications/identity-lifecycle-management.feature`](../specifications/identity-lifecycle-management.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support domain map, Decisions from review, "Where does granting a new employee's access to company systems sit" (4 December 2026)
- Cross-domain contracts it relies on: none written. The context-map row "The joiner signal and the accounts created ..." (Management Team into Identity & access management) has no cross-domain contract yet; what it exposes is owned on the Management side (Workplace technology & support), so it is not written here. The link Identity & access management to Records management & retention ("access to restricted records") is inside one domain, which shares a model.

## Open questions

1. Whether an identity is something other than the accounts created in Workplace technology & support (entry, open question 1). Guarantees 1 and 6 assume it is; if it is not, creation does not sit here.
2. What starts retirement and by what hand-over: no context-map row carries a leaver signal to Identity & access management (entry, open question 2). Precondition 2 cannot be checked until it is decided.
3. Whether retirement waits for access revocation (entry, open question 3). The `precedes` edge states the journey's order only.
4. What is kept of a retired identity and for how long (entry, open question 4).
5. The cross-domain contract for the joiner signal and the accounts created is for the Management side to write (`mgmt-shared-operations`); which facts the signal carries is not decided.
6. Who is told that an identity was created or retired (entry, open question 8).
