---
id: mgmt:catalog/contract/workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/responsibilities-tmlus
  to: mgmt:subdomain/workplace-technology-support
  carries: "Request for emergency (break-glass) access to a critical account, from the team's Responsibilities & TMLUs, authorised by a holder of a different role; the record of the use back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/product-team/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/workplace-technology-support
  - pt:subdomain/responsibilities-tmlus
  - mgmt:capability/break-glass-access-custody
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Product Teams to Workplace technology & support, break-glass request)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-17)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-32, mgmt3-041, mgmt3-110)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-039; R-06)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (W row mgmt4-018)
  - mgmt:catalog/contract/break-glass-access-custody
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-008; W row mgmt5-071)
---

# A Product Team's request for emergency access: cross-domain contract

A Product Team asks Workplace technology & support to use emergency (break-glass) access to a critical account the team depends on, when the account's holder is unavailable. The team's own consensus authorises the use, and the Workplace technology administrator carries it out and records it; the record of the use goes back to the team. Written in the fourth open register (work item mgmt4-018) for the row the third open register drew (mgmt3-041). It promises nothing about who in the team holds the recovered account: that stays the team's.

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Product Teams (Responsibilities & TMLUs) | Workplace technology & support | Request for emergency (break-glass) access to a critical account, from the team's Responsibilities & TMLUs, authorised by a holder of a different role; the record of the use back (mgmt3-041) | Two-way |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3, Product Teams table) and mirrored in the Product Team's context map.

## Owner

Workplace technology & support subdomain, Shared Operations domain, Management Team: it holds emergency access and owns the meaning of a request, an authorisation and a use (both domain maps, Decisions from review; The Board, C-17). The request and the team's consensus on it are the Product Team's (`pt:subdomain/responsibilities-tmlus`; owned by `pt-management`). A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capabilities: on the team's side, `pt:capability/responsibility-allocation` (operation `pt:operation/responsibility-allocation/request-emergency-access`, added by `pt-management` in this apply, pt4-039). Receiving capability: `mgmt:capability/break-glass-access-custody` (operation `request-emergency-access-use`; the authorisation in `approve-emergency-access-use`; the use in `record-emergency-access-use`).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The record of the use | That emergency access was used for the team's critical account, that the account was handed to the authorised holder, and that the access was reset afterwards | yes (who used it, who holds the account) | Once the use is recorded and, for the reset, once the access is reset (guarantees 2 to 4 of the capability contract) |
| That emergency access was used | The account id, the date of the use and that the account was handed to an authorised holder; never credentials, never the reason the holder was unavailable (fifth open register, mgmt5-008) | yes (the account id may point to its holder) | Once the use is recorded |

Event back: `mgmt:event/break-glass-access-custody/emergency-access-used`, emitted by `mgmt:operation/break-glass-access-custody/record-emergency-access-use` (fifth open register, mgmt5-008). The full record of the use stays in Workplace technology & support. The team's consuming operation is `pt:operation/responsibility-allocation/record-emergency-access-use` (a Proposal, fifth open register, mgmt5-008).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The request to use emergency access | Which registered critical account, that its holder is unavailable, and who asks: the holder of the team's responsibilities role, `pt:role/tmlu-steward` (R-32; caller of `request-emergency-access-use`) | yes (who asks; who holds the account) | Before emergency access is used |
| The authorisation of the use | That the team agreed the use by consensus, recorded by its consensus facilitator (`pt:role/consensus-facilitator`, caller of `approve-emergency-access-use`), a holder of a role different from the requester's (The Board, C-17, R-32) | yes (who authorises) | Before anything is recovered |

Event: `pt:event/responsibility-allocation/emergency-access-requested`, emitted by `pt:operation/responsibility-allocation/request-emergency-access` and consumed by `mgmt:operation/break-glass-access-custody/request-emergency-access-use` (pt4-039; id confirmed by `mgmt-shared-operations`).

## Permitted interactions

Kind of interface: a service to a Product Team, as a customer. It is not an approval gate on the team: the team decides the use by its own consensus, and Workplace technology & support only carries it out within the access policy.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Product Team (Responsibilities & TMLUs) | Ask for a use of emergency access to a registered critical account it depends on; authorise it by its own consensus, recorded by its consensus facilitator; name the authorised holder | Authorise a request by the same person who made it; use emergency access itself |
| Workplace technology & support | Carry out an authorised use, hand the account to the authorised holder, record the use and reset the access | Use emergency access without a request and an authorisation by two different people; authorise its own request; let an AI agent use it; reallocate the team's responsibilities or arrange cover |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Break-glass access | Management (draft) | Emergency access to a critical account held by one person or one team |
| Critical account | Product Team | What makes an account critical is not decided (`mgmt.undecided.critical-account-not-defined`) |
| Emergency access reset | Management (draft) | What a reset consists of is not decided |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| The account is not registered for emergency access | `mgmt.not-found.critical-account-not-registered` | Registers the account; registration itself has no row yet |
| No authorisation by a holder of a different role is recorded | `mgmt.not-ready.emergency-access-not-authorised` | Has the team's consensus recorded by its consensus facilitator, then asks again |
| The person authorising is the requester | `mgmt.not-permitted.emergency-access-self-authorisation` | A holder of a different role authorises |
| The account's holder has resigned and is still at work | `mgmt.undecided.emergency-access-for-a-departing-holder` | Stops and raises the open question |
| The recovered account has nobody named to hold it | `mgmt.not-ready.authorised-holder-not-named` | Names the authorised holder |

## Links

- Capability contracts on each side: Workplace technology & support: [`break-glass-access-custody`](break-glass-access-custody.md) (preconditions 1, 2 and 5; guarantees 2 to 4, 6 and 9). Product Team: `pt:catalog/contract/responsibility-allocation` (for `pt-management` to add the sending operation and the `emits` entry).
- Decisions: The Board, C-17 (second confirmation cycle); R-32 and mgmt3-041 (third open register); pt4-039 (fourth open register).

## Open questions

1. Decided (fifth open register, mgmt5-008): `mgmt:event/break-glass-access-custody/emergency-access-used` carries the use back. The team's consuming operation is `pt:operation/responsibility-allocation/record-emergency-access-use` (a Proposal, fifth open register, mgmt5-008).
2. What makes an account critical, who names the authorised holder and what a reset consists of stay open (capability contract, open questions 3, 4 and 6).
3. Registering a critical account crosses the same team boundary with no context-map row (capability contract, open question 5).
