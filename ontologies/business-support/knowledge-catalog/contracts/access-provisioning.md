---
id: bss:catalog/contract/access-provisioning
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/access-provisioning
graph_nodes: [bss:capability/access-provisioning]
sources:
  - bss:catalog/capability/access-provisioning
  - bss:catalog/specification/access-provisioning
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 15)
---

# Access provisioning: capability contract

Promises joiner setup, which triggers it, and whoever asks for a new employee's access, that the person is granted the access the access policy sets and nothing beyond it, that anything outside the policy's rules waits for a role's approval, and that a request that cannot be met is explained with a path within policy. Written for one journey: a new employee getting access (`mgmt:journey/new-hire-employment`, stage 8).

Decided on 4 December 2026 (Business Support domain map, Decisions from review): split. Identity & access management grants, reviews and revokes access under the access policy, which is set in Security policy & risk as before; the Management Team's Workplace technology & support creates the accounts and issues the device as part of joiner setup; joiner setup triggers access provisioning.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The trigger from joiner setup | That joiner setup has triggered access provisioning for a new employee (Decisions from review, 4 December 2026). Open: what it carries; no cross-domain contract is written (open question 1) | Workplace technology & support (Management Team), Joiner and leaver setup | yes | always |
| The access request for a new employee | Which new employee, and which access is asked for. For a new employee's first access the request is the one signal joiner-and-leaver-setup sends (Business Support steward survey, Conflict 1); which role asks for further access stays open (entry, open question 3) | Workplace technology & support (Management Team), Joiner and leaver setup, for the first access; held in Identity & access management | yes | when access is asked for by request; whether further access is by request is as before, not decided |
| *Proposed.* The new employee's role | Which published role the person holds, as the fact the policy's rules are applied to. Open: whether the rules go by published role, by the responsibilities the team allocates, or both | Open; the published role is recorded in Human Resources (Management Team) | yes | always |
| The access policy | The rules for which access a role carries and what counts as privileged | Security policy & risk | no | always |
| The new employee's identity | That an identity exists to which access can be granted | Identity & access management (Identity lifecycle management) | yes | always |
| *Proposed.* The approval of a request outside the rules | That the Access administrator approved it, or did not | Access administrator | yes | when the request is outside the policy's rules or is for privileged access |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The access granted | That the new employee holds the access the policy sets, or the access approved | Joiner and leaver setup (Workplace technology & support, Management Team) for the first access; Open for further access; held in Identity & access management | yes |
| The decline, with the access policy behind it and a path within policy | Which policy stands in the way, and what the requester can do within it | Joiner and leaver setup (Workplace technology & support, Management Team) for the first access; Open for further access | yes |
| The pointer to Workplace technology & support | That emergency access is held there, not here | Joiner and leaver setup (Workplace technology & support, Management Team) for the first access; Open for further access | no |

## Preconditions

1. Joiner setup (`mgmt:capability/joiner-and-leaver-setup`) has triggered access provisioning for a new employee (Decisions from review, 4 December 2026), or access is requested for a new employee, at the journey's stage "Provision of devices and accounts" (`mgmt:journey/new-hire-employment`, stage 8; scenario "A new employee is granted the access the access policy sets"). The joiner signal goes on signing and access follows by rule (Management steward survey, Human Resources 6); whether any access waits for eligibility verification is not recorded (entry, open question 6).
2. The access policy sets the access for the new employee's role (`bss:catalog/policy/access-follows-access-policy`; same scenario, second Given). Not yet true: no access policy is written (entry, open question 5).
3. *Proposed.* The new employee has an identity to which access can be granted (`bss:capability/identity-lifecycle-management`, graph description; entry, open question 4).

## Guarantees

1. The new employee is granted the access the access policy sets ("A new employee is granted the access the access policy sets").
2. No access is granted that the access policy does not set, unless a role has approved it (same scenario; "Access outside the policy's rules, or privileged access, is granted only once a role approves it").
3. *Proposed.* For a request outside the policy's rules or for privileged access, nothing is granted until the Access administrator has approved it ("Access outside the policy's rules, or privileged access, is granted only once a role approves it").
4. A request that is not approved is declined with the access policy behind it named, and the requester is helped to find a path within the policy ("A request that is not approved is explained and a path within policy is offered").
5. Emergency (break-glass) access is never granted here; the requester is pointed to Workplace technology & support ("Emergency access is not granted through access provisioning").
6. For a new joiner, access to payroll, finance or billing systems is granted here only once approved; the standard software bundle joiner setup installs needs no per-joiner approval (Management steward survey, Shared Operations 13; "Payroll, finance or billing access for a new joiner needs approval"). The approval is the owning function's role's, and the Access administrator checks it against the access policy before granting (The Board, 10 December 2026, R-16, confirmed against mgmt-081 as K-08; Identity & access management checks and grants as a separate step). The Workplace technology administrator approves none of it (conflict A3).
7. On a transfer between teams, the receiving team's access is granted while the sending team's is still held, for an overlap; the sending team's access is then revoked through Access revocation (Product Team steward survey, Product Evolution 15; "On a transfer, access is granted for an overlap").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The person is not yet a new employee who may be given access | `bss.not-ready.new-employee-not-confirmed` | Nothing is granted. Open: which fact confirms it | Asks again once the person has been taken on; Open |
| *Proposed.* The person has no identity to grant access to | `bss.not-ready.identity-not-created` | Nothing is granted | Has the identity created in Identity lifecycle management, then asks again |
| *Proposed.* No access policy sets the access for the role | `bss.undecided.access-policy-not-defined` | Nothing is granted by rule. Open: whether a role may approve access in the meantime | Stops and raises the open question (entry, open question 5) |
| A request outside the policy's rules is not approved | `bss.declined.access-outside-policy` | The access is not granted; the policy is named and a path within it is offered (guarantee 4) | Takes the path within policy, or changes the request and asks again |
| Emergency (break-glass) access is asked for | `bss.declined.emergency-access-not-held-here` | Nothing is granted (guarantee 5) | Takes it to Workplace technology & support (Management Team) |

## Rules enforced

- `bss:catalog/policy/access-follows-access-policy`: precondition 2; guarantees 1 to 4; the decline.
- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`: guarantee 5 and its error.

## Related capabilities

Edges to capabilities of this journey only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | triggers | Access provisioning (`bss:capability/access-provisioning`) | Row rewritten as the graph edge reads (Management graph; contract-table review U-001). Business Support domain map, Decisions from review, 4 December 2026: Workplace technology & support creates the accounts and issues the device as part of joiner setup, and joiner setup triggers access provisioning. Both are used at stage 8, "Provision of devices and accounts" |
| Access provisioning | parallel_with | Device provisioning and lifecycle (`mgmt:capability/device-provisioning-and-lifecycle`) | Both are used at stage 8; no source orders them |
| Access provisioning | precedes | New member onboarding (`pt:capability/new-member-onboarding`) | Stage 8 comes before stage 9, "Handover to the team for onboarding"; the journey's outcome is a person "equipped, and handed to the team on the first day" |
| Access provisioning | precedes | New member onboarding (`bss:capability/new-member-onboarding`) | As above, for a Business Support Team hire |
| Access provisioning | precedes | New member onboarding (`mgmt:capability/new-member-onboarding`) | As above, for a Management Team hire |
| Access provisioning | precedes | New-hire onboarding (`tech:capability/new-hire-onboarding`) | As above, for a Technical Team hire |

Not reported, because the sources do not show it: an edge from New-hire intake or Employee record keeping to this capability. The journey orders their stages before stage 8, but the trigger comes from joiner setup (Decisions from review, 4 December 2026), no source hands anything from those two capabilities to Identity & access management, and New-hire intake is also used after this stage (stage 9).

## Links

- Capability entry: [`../capabilities/access-provisioning.md`](../capabilities/access-provisioning.md)
- Specification: [`../specifications/access-provisioning.feature`](../specifications/access-provisioning.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md), [`../policies/emergency-access-not-held-in-identity-access-management.md`](../policies/emergency-access-not-held-in-identity-access-management.md)
- Decisions: Business Support domain map, Decisions from review, "Does Identity & access management hold emergency (break-glass) access?" and "Where does granting a new employee's access to company systems sit" (4 December 2026)
- Cross-domain contracts it relies on: none. The link Security policy & risk to Identity & access management ("access policies") is inside one domain, which shares a model. A context-map row for the hand-over from joiner setup (Workplace technology & support, Management Team) to Identity & access management exists (Business Support context map, Management Team, row "Identity & access management"); its cross-domain contract is not written (open question 1).

## Open questions

1. Who asks, and by what hand-over. Settled in part (Decisions from review, 4 December 2026): joiner setup triggers access provisioning. **Next step:** write the cross-domain contract for that hand-over (Workplace technology & support to Identity & access management), (its context-map row exists); until then what the trigger carries is not recorded. Settled further (Business Support steward survey, Conflict 1; confirmed 10 December 2026 under The Board's point 16): for a new employee's first access the request is the one signal joiner-and-leaver-setup sends, so `bss.undecided.access-requester-not-defined` is no longer raised. Still open: which role asks for further access; the Outputs name the requester as Open (entry, open question 3).
2. Answered (Decisions from review, 4 December 2026): split. Identity & access management grants, reviews and revokes access under the access policy; Workplace technology & support creates the accounts and issues the device as part of joiner setup; joiner setup triggers this capability, which replaces the `parallel_with` edge to it. The `parallel_with` edge to Device provisioning and lifecycle is unchanged. The undecided error for the account-or-access split is no longer raised and has been removed from the error vocabulary.
3. Precondition 2 is not yet true: no access policy is written (entry, open question 5).
4. Precondition 3 rests on a capability that is not in this journey's stage 8 (entry, open question 4).
5. Whether the access must be in place before the handover to the team, and what follows if it is not, is not recorded; the `precedes` edges state order only.
6. Settled (Data Management & Security 8): a hire that does not go ahead triggers Access revocation through Joiner and leaver setup.
7. The context-map row "access requests" between Identity & access management and Product Teams (and the Technical Team) has no cross-domain contract. None was written here: in this journey the requester is not shown to be a team's role.
