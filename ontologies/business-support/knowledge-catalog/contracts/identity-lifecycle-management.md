---
id: bss:catalog/contract/identity-lifecycle-management
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 2)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 3)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 8)
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 1)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-003)
---

# Identity lifecycle management: capability contract

Promises access provisioning, and whoever relies on a person's access being complete, that a new employee has an identity to which access can be granted, that the identity of a person who has left is retired once their access is revoked and is granted no access again, that an AI agent's identity is suspended once triage confirms an incident, and that creation and retirement wait for no approval. Written for one journey: a person who joins Durion and later leaves (`bss:journey/person-access-lifecycle`, stages 1 and 6), with the suspension of an AI agent's identity (Data Management & Security 3). Persons, AI agents and services share one specification (Data Management & Security 2).

Accounts are created in the Management Team's Workplace technology & support, and Identity & access management grants, reviews and revokes access under the access policy (Business Support domain map, Decisions from review, 4 December 2026). An identity is something other than those accounts: the one durable record of who or what acts, created and retired here, with the accounts linked to it, created at or before the new-hire account stage (Data Management & Security 2; needs agreement from `mgmt-shared-operations`).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The joiner signal | That a selected person has been taken on. The accounts are linked to the identity afterwards, at or before the new-hire account stage (Data Management & Security 2). Open: which facts the signal carries (Management glossary, "Joiner signal") | Workplace technology & support (Management Team), by the context-map row "The joiner signal and the accounts created ..." | yes | when an identity is created |
| That the person has left, and that their access is revoked | That a person who held an identity has left Durion and that access revocation has removed their access. Revocation for a leaver is triggered by Joiner and leaver setup (Data Management & Security 8), which sends the one signal (Conflict 1) on the Workplace technology & support row that carries its leaver, move and hire-not-going-ahead signal (Business Support context map) | Identity & access management (Access revocation), triggered from Workplace technology & support (Management Team) | yes | when an identity is retired |
| That triage confirms a security incident involving an AI agent | That the agent, already stopped by its owning team's halt control, is involved in a confirmed incident | Security operations & incident response (Security incident response, same domain) | no | when an agent's identity is suspended |
| The Security incident responder's agreement to restore | That the owning team may restore the agent | Security incident responder (`bss:role/security-incident-responder`) | no | when a suspension ends |
| *Proposed.* Identity requirements for access to restricted records | What an identity must meet before it is given access to restricted records. Open: not written | Records management & retention (Records manager, contributing role in the graph) | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The identity created | That the person has an identity to which access can be granted | Identity & access management (Access provisioning); held in Identity & access management | yes |
| The identity retired | That the identity of the person who left is retired and is granted no access | Held in Identity & access management. Open: who is told (entry, open question 8) | yes |
| *Proposed.* The record of the retired identity | What is kept of a retired identity. Open: what, and for how long (entry, open question 4) | Held in Identity & access management; the retention schedule reaches it | yes |
| The agent's identity suspended | That the AI agent's identity acts nowhere until the owning team restores it with the Security incident responder's agreement | The owning team; Security incident response; held in Identity & access management | no |

## Preconditions

1. For creation: the joiner signal from Workplace technology & support has reached Identity & access management (Business Support context map, Management Team; scenario "A new employee has an identity to which access can be granted", Given). Made true by `mgmt:capability/joiner-and-leaver-setup`. The accounts are not a precondition: they are linked to the identity at or before the new-hire account stage (Data Management & Security 2).
2. For retirement: a person who held an identity has left Durion and access revocation has removed their access (Data Management & Security 8; scenario "The identity of a person who has left is retired after their access is revoked", Given).
3. For retirement or suspension: Identity & access management holds an identity for the person or agent (entry, "Ends when").
4. For suspension: the owning team's halt control has stopped the agent and triage has confirmed a security incident involving it (Data Management & Security 3; scenario "An AI agent's identity is suspended once triage confirms an incident").
5. For ending a suspension: the owning team restores the agent and the Security incident responder has agreed (scenario "A suspended agent is restored by its owning team once the Security incident responder agrees").

## Guarantees

1. A new employee for whom precondition 1 holds has an identity, and access can be granted to it in access provisioning ("A new employee has an identity to which access can be granted").
2. Creating an identity grants no access ("Creating an identity grants no access").
3. The identity of a person who has left is retired ("The identity of a person who has left is retired").
4. No access is granted to a retired identity (same scenario).
5. *Proposed.* Creation and retirement follow the rule and wait for no role's approval ("Creation and retirement by rule wait for no approval"; graph mode, candidate).
6. No account is created or closed here ("No account is created or closed by identity lifecycle management").
7. *Proposed.* Whether a person has an identity, and whether it is retired, can be read afterwards in Identity & access management (Outputs; *Proposed* shape, no scenario covers it).
8. The identity exists at or before the new-hire account stage, and the accounts Workplace technology & support creates are linked to it ("The identity comes before the accounts linked to it"; Data Management & Security 2).
9. Persons, AI agents and services have identities under the same rules ("Persons, AI agents and services have identities under one specification").
10. An identity that still holds access is not retired ("An identity that still holds access is not retired"; Data Management & Security 8).
11. An AI agent's identity is suspended once triage confirms a security incident involving it, and only then; corporate agents are treated as Product Team agents ("An AI agent's identity is suspended once triage confirms an incident"; "A halted agent whose incident is not confirmed keeps its identity"; Data Management & Security 3).
12. A suspension is not lifted before the Security incident responder agrees to the owning team's restoration ("A suspended agent is restored by its owning team once the Security incident responder agrees").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The joiner signal has not reached Identity & access management | `bss.not-ready.joiner-signal-not-received` | No identity is created | Waits for joiner setup in Workplace technology & support, then asks again |
| Retirement is asked for while the identity still holds access | `bss.not-ready.identity-still-holds-access` (new) | The identity is not retired | Waits for access revocation, then asks again |
| Suspension is asked for before triage confirms an incident | `bss.not-ready.incident-not-confirmed` (new) | The agent's identity is not suspended; the owning team's halt stays in force | Waits for triage |
| Restoration is asked for without the Security incident responder's agreement | `bss.not-ready.restoration-not-agreed` (new) | The suspension stays in force | Asks the Security incident responder |
| *Proposed.* Identity & access management holds no identity for the person named | `bss.not-found.no-identity-held-for-person` | Nothing is retired | Checks the person named; if no identity is held, nothing is to be done |
| *Proposed.* What is kept of a retired identity, and for how long, is asked for | `bss.undecided.retired-identity-record` | Nothing is disposed of on an assumed period | Stops and raises the open question with Records management & retention (entry, open question 4) |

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
| Identity lifecycle management | requires | Access revocation (`bss:capability/access-revocation`) | Precondition 2: identity retirement requires revocation (Data Management & Security 8); replaces the earlier `precedes` edge |
| Security incident response (`bss:capability/security-incident-response`) | triggers | Identity lifecycle management | Precondition 4: triage's confirmation of an incident involving an AI agent starts the suspension (Data Management & Security 3) |
| Identity lifecycle management | parallel_with | Privileged access register (`bss:capability/privileged-access-register`) | Both are used at stage 6; no source orders them |
| Identity lifecycle management | parallel_with | Member departure handover (`bss:capability/member-departure-handover`) | Both are used at stage 6, "Retirement of the identity and handover of shared secrets"; no source orders them |
| Identity lifecycle management | parallel_with | Member departure handover (`mgmt:capability/member-departure-handover`) | As above |

Not reported, because the sources do not show it: an edge from New-hire intake (its signal goes to joiner setup, per the Management catalog), and an edge from Offboarding or Termination execution (no leaver signal to Identity & access management is recorded).

## Links

- Capability entry: [`../capabilities/identity-lifecycle-management.md`](../capabilities/identity-lifecycle-management.md)
- Specification: [`../specifications/identity-lifecycle-management.feature`](../specifications/identity-lifecycle-management.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/retention-schedule-and-legal-holds-reach-everything.md`](../policies/retention-schedule-and-legal-holds-reach-everything.md)
- Decisions: Business Support domain map, Decisions from review, "Where does granting a new employee's access to company systems sit" (4 December 2026); Business Support decisions from the steward survey, Data Management & Security 2, 3 and 8 (7 December 2026)
- Cross-domain contracts it relies on: none written. The context-map row "The joiner signal and the accounts created ..." (Management Team into Identity & access management) has no cross-domain contract yet; what it exposes is owned on the Management side (Workplace technology & support), so it is not written here. The link Identity & access management to Records management & retention ("access to restricted records") is inside one domain, which shares a model.

## Open questions

1. Decided (Data Management & Security 2): an identity is something other than an account. Settled by Conflict 1 (The Board, 9 December 2026): the identity-before-accounts order is kept, and the context-map row is reworded.
2. Decided (Data Management & Security 8) that Joiner and leaver setup triggers revocation for a leaver and that retirement requires it; Human Resources publishes the fact to joiner-and-leaver-setup, which sends the one signal (Conflict 1), and the Workplace technology & support row in the Business Support context map now carries the leaver signal. `bss.undecided.leaver-signal-not-defined` is no longer raised (confirmed 10 December 2026 under The Board's point 16). Still open: which facts the leaver signal carries (no cross-domain contract; Management side).
3. Decided (Data Management & Security 8): retirement waits for access revocation (guarantee 10).
4. What is kept of a retired identity and for how long (entry, open question 4).
5. The cross-domain contract for the joiner signal and the accounts created is for the Management side to write (`mgmt-shared-operations`); which facts the signal carries is not decided.
6. Who is told that an identity was created or retired (entry, open question 8).
