---
id: bss:catalog/contract/access-review
status: accepted
steward: bss:role/access-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/access-review
graph_nodes: [bss:capability/access-review]
sources: [bss:catalog/capability/access-review, bss:catalog/specification/access-review, bss:catalog/policy/access-follows-access-policy, bss:catalog/policy/emergency-access-not-held-in-identity-access-management, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/business-support/domain-models/journey-map.md, ontologies/management/domain-models/journey-map.md]
---

# Access review: capability contract

Promises whoever relies on a system's access being right that, once a review is confirmed, each access held on it by a person or an agent has been compared with the access policy, it is recorded whether each is still needed, and what is no longer needed has been passed on for removal. It sits in Identity & access management. It reviews; it removes no access, grants none and sets no policy. Written for one journey: a running internal system (`mgmt:journey/internal-system-lifecycle`, stage 5).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The review that is due | Which system or data the review covers, and that it has fallen due or been called for | Identity & access management. Open: how often one is due (open question 3) | no | always |
| The access held | Which access each person's and each agent's identity holds on the system | Identity & access management; the accounts created come from Workplace technology & support (context map, section 4, Management Team). Open: whether that row covers every account at review time (open question 1) | yes | always |
| The access policy | The rules for which access a role carries | Security policy & risk (context map, "access policies"; same domain). Not yet written | no | always |
| *Proposed.* Confirmation of need | That access to data or to the system is still needed, or is not | For data: its owner, through the Data steward (graph). For a system and inside a team: Open (open question 2) | yes | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The confirmed review | For each access held, whether it is still needed | Held in Identity & access management. Open: who else is told (open question 1) | yes |
| The access no longer needed | Which access is to be removed | Access revocation (same subdomain; `bss:capability/access-revocation`) | yes |
| The pointer to Workplace technology & support | That emergency access is held there, not here | Open: who receives it | no |
| *Proposed.* The record of the confirmation | That the Access administrator confirmed the review | Identity & access management | no |

## Preconditions

1. A review has fallen due or been called for, for a named system or data (entry, Starts when). In the journey: the internal system is running with accounts and access in place (`bss:capability/access-provisioning`, `mgmt:capability/company-software-administration`, stage 3).
2. The access policy sets which access a role carries (`bss:catalog/policy/access-follows-access-policy`; specification, Background). Not yet true: no access policy is written.
3. Identity & access management holds which access each identity has on the system (scenario "A review of an internal system's access stands once the Access administrator has confirmed it", Given).

## Guarantees

1. A confirmed review records, for each access a person or an agent holds on the system, whether it is still needed ("A review of an internal system's access stands once the Access administrator has confirmed it").
2. Access found to be no longer needed in a confirmed review is passed on for removal in access revocation (same scenario).
3. *Proposed.* Nothing from a review is passed on for removal until the Access administrator has confirmed it ("A review that is not confirmed changes nothing").
4. The review removes and grants no access itself ("The review itself removes no access").
5. Emergency (break-glass) access is never reviewed here; the matter is pointed to Workplace technology & support ("Emergency access is not reviewed in an access review").
6. *Proposed.* The confirmed review can be read afterwards in Identity & access management (Outputs; *Proposed* shape, no scenario covers it).

## Error behaviour

New codes are proposed in this run; the others exist in `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* A review is to be made and no access policy sets the access for the roles concerned | `bss.undecided.access-policy-not-defined` (existing) | Nothing is proposed for removal on an assumed rule (precondition 2) | Stops and raises the open question with Security policy & risk |
| *Proposed.* A review is asked for a system and Identity & access management holds no access for it | `bss.not-found.no-access-held-on-system` (new) | Nothing is reviewed on a guess (precondition 3) | Checks the system named; where its accounts are held elsewhere, raises open question 1 |
| *Proposed.* A review's result is to be relied on and the Access administrator has not confirmed it | `bss.not-ready.access-review-not-confirmed` (new) | Nothing is passed on for removal (guarantee 3) | Waits for the confirmation |
| *Proposed.* The Access administrator declines a proposed review | `bss.declined.access-review-result-not-accepted` (new) | Nothing is passed on for removal. Open: what happens beyond a new review | Has the access compared again |
| *Proposed.* A confirmed review is asked for and none is recorded for the system | `bss.not-found.no-access-review-recorded` (new) | No result is stated that has not been confirmed | Asks whether a review is due |
| Emergency access is put to the review | `bss.declined.emergency-access-not-held-here` (existing) | Emergency access is unchanged and unreviewed here (guarantee 5) | Takes the matter to Workplace technology & support |
| *Proposed.* It cannot be told who confirms that access is still needed, or need is neither confirmed nor denied | `bss.undecided.access-need-confirmer` (new) | Open | Stops and raises the open question (entry, open questions 2 and 4) |
| *Proposed.* It is asked whether a review is due | `bss.undecided.access-review-period` (new) | Open | Stops and raises the open question (entry, open question 3) |
| *Proposed.* The accounts on a system, or the result of a review, are to pass between Identity & access management and Workplace technology & support beyond what the one context-map row carries | `bss.undecided.access-review-handover-message` (new) | Open | Stops and raises the open question (open question 1) |

## Rules enforced

- `bss:catalog/policy/access-follows-access-policy`: precondition 2.
- `bss:catalog/policy/emergency-access-not-held-in-identity-access-management`: guarantee 5.
- *Proposed.* Graph mode reason ("a role confirms each review"; candidate): guarantee 3 and the two confirmation errors. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `mgmt:journey/internal-system-lifecycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/access-review` | requires | `bss:capability/access-provisioning` | Precondition 3: the access reviewed is the access granted at stage 3 |
| `bss:capability/access-review` | parallel_with | `mgmt:capability/company-software-administration` | Both at stage 5 (running and periodic access review); no source orders them |
| `mgmt:capability/hr-payroll-system-configuration` | precedes | `bss:capability/access-review` | Stage 4 before stage 5 |
| `mgmt:capability/finance-system-configuration` | precedes | `bss:capability/access-review` | Stage 4 before stage 5 |
| `bss:capability/access-review` | precedes | `bss:capability/records-disposal` | Stage 5 before stage 6 |

## Links

- Capability entry: [`../capabilities/access-review.md`](../capabilities/access-review.md)
- Specification: [`../specifications/access-review.feature`](../specifications/access-review.feature)
- Rules: [`../policies/access-follows-access-policy.md`](../policies/access-follows-access-policy.md); [`../policies/emergency-access-not-held-in-identity-access-management.md`](../policies/emergency-access-not-held-in-identity-access-management.md)
- Decisions: Business Support domain map, Decisions from review: where granting a new employee's access sits (4 December 2026, "grants, reviews and revokes access under the access policy"); "Does Identity & access management hold emergency (break-glass) access?".
- Cross-domain contracts it relies on: none written here. The row from Workplace technology & support ("the joiner signal and the accounts created") is owned on the Management Team's side.

## Open questions

1. No context-map row carries the accounts on a system at review time, or the result of a review, between Identity & access management and Workplace technology & support, beyond "the joiner signal and the accounts created" (entry, open question 1). Needs agreement from `mgmt-shared-operations`.
2. Who confirms that access is still needed, and what happens when nobody does (entry, open questions 2 and 4). The "Confirmation of need" input is Open for that reason.
3. How often a review is due, and for which systems (entry, open question 3).
4. No access policy is written, so precondition 2 cannot hold today.
5. Whether a system's administrator access held in Workplace technology & support is inside the review (entry, open question 5).
6. How an AI agent's access is reviewed (entry, open question 6).
7. Whether usage may be read for a review, and what privacy requirement bears on it (entry, open question 7).
8. Outside law and standards: whether any law (United States federal and the states involved, which are not listed; then Canada, federal and provincial), industry standard or customer commitment obliges Durion to review access, and how often. The RAG holds nothing on it.
