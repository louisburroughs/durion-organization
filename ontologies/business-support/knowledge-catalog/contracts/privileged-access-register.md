---
id: bss:catalog/contract/privileged-access-register
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/privileged-access-register
graph_nodes: [bss:capability/privileged-access-register]
sources:
  - bss:catalog/capability/privileged-access-register
  - bss:catalog/specification/privileged-access-register
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - bss:catalog/contract/access-provisioning
  - bss:catalog/contract/access-revocation
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 9)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (bss-058)
---

# Privileged access register: capability contract

Promises whoever relies on knowing who can reach Durion's critical systems that the register shows who holds administrative access to them, that access held by a single person or a single team is flagged, that a person who has left is no longer shown as a holder, and that the register itself changes no access. Written for one journey: a person who gains privileged access and later leaves (`bss:journey/person-access-lifecycle`, stages 4 and 6).

The access policy for privileged accounts is set in Security policy & risk and is not written; emergency (break-glass) access is held in the Management Team's Workplace technology & support (Business Support domain map, Decisions from review).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The administrative access held | Which person or team holds administrative access to which critical system, account or shared secret. Open: what counts as each (open question 1) | Identity & access management (the access granted in Access provisioning and removed in Access revocation; the graph: "generated from access systems") | yes | always |
| *Proposed.* The declaration of accounts a team holds | The production and vendor admin accounts a Product Team holds (graph relation, candidate). Open: no context-map row carries it, and nothing is recorded for the other teams (open question 2) | DevOps (Product Team), per the graph | yes | Open |
| *Proposed.* The access policy for privileged accounts | The rules for privileged accounts. Not written | Security policy & risk | no | Open |
| That a holder has left and their access is removed | That a person shown as a holder has left Durion and no longer holds the access | Identity & access management (Access revocation) | yes | at stage 6 |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The register | Who holds administrative access to each critical system, account or shared secret | Held in Identity & access management; readable by the holding team for what it holds and by Workplace technology & support for break-glass (Data Management & Security 9) | yes |
| The single-holder flags | Which critical systems, accounts or shared secrets are held by a single person or a single team | The holding team's Membership & hiring, not Enterprise risk (Data Management & Security 9; open register bss-058), on the rows "Single-holder flags, to Membership & hiring" for the Product Team, the Technical Team and the Management Team (Business Support context map) | yes |
| The pointer to Workplace technology & support | That emergency access is held there, not here | Open: who receives it | no |

## Preconditions

1. Identity & access management holds which administrative access each person or team has (Inputs; scenario "Administrative access a person holds is shown in the register", Given). Made true by `bss:capability/access-provisioning` for access it grants. Open for access it cannot see (open question 2).
2. *Proposed.* It is defined what counts as administrative access, a critical system and a shared secret (entry, open question 1). Not yet true.
3. For stage 6: the access of the person who left has been removed (scenario "A person who has left is no longer shown as a holder", Given). Made true by `bss:capability/access-revocation`.

## Guarantees

1. The register shows each person who holds administrative access to a critical system, account or shared secret ("Administrative access a person holds is shown in the register").
2. Access held by a single person or a single team is flagged ("Access held by a single person or a single team is flagged").
3. A person who has left and whose access has been removed is no longer shown as a holder, and access that is now held by a single person or team is flagged ("A person who has left is no longer shown as a holder").
4. The register grants and removes no access ("The register grants and removes no access").
5. Emergency (break-glass) access is never arranged here; the matter is pointed to Workplace technology & support ("Emergency access for a flagged account is not arranged in the register").
6. *Proposed.* The register is brought up to date by rule and waits for no role's approval (graph mode and reason, candidate; no scenario of its own).
7. A single-holder flag goes to the holding team and is not reported to Enterprise risk ("A single-holder flag goes to the holding team, not to Enterprise risk"; Data Management & Security 9).
8. Sole-held access a leaver's team named in its handover is not removed until the team has a second holder ("Sole-held access is not removed until the team has a second holder"; Data Management & Security 9).
9. Outside Identity & access management, only the holding team (for what it holds) and Workplace technology & support (for break-glass) read the register ("Only the holding team and Workplace technology & support read the register outside Identity & access management").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* It is not defined what counts as administrative access, a critical system or a shared secret | `bss.undecided.privileged-access-not-defined` | Nothing is recorded on an assumed definition | Stops and raises the open question with Security policy & risk (entry, open question 1) |
| *Proposed.* A team's accounts that the register cannot see have not been declared | `bss.not-ready.privileged-accounts-not-declared` | The register shows only what Identity & access management holds; it is not reported as complete for that team | Open: how a declaration is made (entry, open question 2) |
| Sole-held access is to be removed and the team has no second holder yet | `bss.not-ready.second-holder-not-found` (*new*) | The access is not removed (guarantee 8) | The team finds a second holder |
| Someone other than the holding team or Workplace technology & support asks to read the register | `bss.not-permitted.privileged-access-register-read` (*new*) | Nothing is returned (guarantee 9) | Asks the holding team |
| *Proposed.* The register holds nothing for the person, team or system named | `bss.not-found.no-privileged-access-recorded` | Nothing is returned | Checks what was named; if nothing is recorded, nothing is to be done |
| Emergency (break-glass) access is asked for | `bss.declined.emergency-access-not-held-here` (existing) | Nothing is changed (guarantee 5) | Takes it to Workplace technology & support (Management Team) |

## Rules enforced

- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`: guarantee 5 and its error.
- `bss:catalog/policy/access-follows-access-policy`: guarantee 4 (access is granted and removed under the access policy, in other capabilities); precondition 2 waits on the policy.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Privileged access register | requires | Access provisioning (`bss:capability/access-provisioning`) | Precondition 1: the register shows access that access provisioning granted (stages 2 and 3 before stage 4) |
| Privileged access register | requires | Access revocation (`bss:capability/access-revocation`) | Precondition 3: at stage 6 the leaver's access has been removed (stage 5) |
| Privileged access register | parallel_with | Member departure handover (`bss:capability/member-departure-handover`) | Both are used at stage 6, "Retirement of the identity and handover of shared secrets"; no source orders them |
| Privileged access register | parallel_with | Member departure handover (`mgmt:capability/member-departure-handover`) | As above |

The `parallel_with` edge to Identity lifecycle management at stage 6 is reported in that capability's contract.

## Links

- Capability entry: [`../capabilities/privileged-access-register.md`](../capabilities/privileged-access-register.md)
- Specification: [`../specifications/privileged-access-register.feature`](../specifications/privileged-access-register.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/emergency-access-not-held-in-identity-access-management.md`](../policies/emergency-access-not-held-in-identity-access-management.md)
- Decisions: Business Support domain map, Decisions from review, "Does Identity & access management hold emergency (break-glass) access?" and "Who holds the company-wide view of key-person dependency?"; Business Support decisions from the steward survey, Data Management & Security 9 (7 December 2026)
- Cross-domain contracts it relies on: none. No context-map row carries a declaration of accounts into Identity & access management (open question 2). The rows carrying flags to each team's Membership & hiring and the register read by Workplace technology & support are drawn, but no cross-domain contract is written for them (open question 3).

## Open questions

1. What the register covers: precondition 2 is not yet true (entry, open question 1).
2. How access the register cannot see is declared, for every team (entry, open question 2).
3. Settled (Data Management & Security 9; open register bss-058; confirmed 10 December 2026 under The Board's point 16): the flag goes to the holding team's Membership & hiring, and the rows that carry it, and Workplace technology & support's read of the register, are drawn in the Business Support context map, so `bss.undecided.single-holder-flag-handover-message` is no longer raised. Still open: no cross-domain contract is written for those rows (entry, open question 3).
4. Settled (Data Management & Security 9): flags go only to the holding team.
5. Settled (Data Management & Security 9): the team names shared secrets and sole-held access in its handover and finds a second holder; Identity & access management changes shared secrets at revocation.
6. Settled (Data Management & Security 9): the holding team and Workplace technology & support may read the register; which roles in the holding team is not recorded.
7. The existing code `bss.declined.emergency-access-not-held-here` is worded for a request to be granted emergency access; it is reused here for a request made of the register.
