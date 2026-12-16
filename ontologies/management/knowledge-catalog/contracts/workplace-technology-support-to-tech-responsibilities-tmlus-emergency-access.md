---
id: mgmt:catalog/contract/workplace-technology-support-to-tech-responsibilities-tmlus-emergency-access
status: accepted
steward: mgmt:role/workplace-technology-administrator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: tech:subdomain/responsibilities-tmlus
  to: mgmt:subdomain/workplace-technology-support
  carries: "Request for emergency (break-glass) access to a critical account, from the team's Responsibilities & TMLUs, authorised by a holder of a different role; the record of the use back"
  maps:
    - ontologies/management/domain-models/context-map.md
    - ontologies/technical/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/workplace-technology-support
  - tech:subdomain/responsibilities-tmlus
  - mgmt:capability/break-glass-access-custody
  - tech:capability/responsibility-cover-planning
sources:
  - ontologies/management/domain-models/context-map.md (section 3, Technical Team to Workplace technology & support, break-glass request)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-17)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (R-32, mgmt3-041, mgmt3-110)
  - ontologies/management/domain-models/reviews/open-register-4/README.md (W rows mgmt4-018, tech4-024)
  - mgmt:catalog/contract/break-glass-access-custody
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-008; W row mgmt5-071)
  - tech:catalog/contract/responsibility-cover-planning
---

# The Technical Team's request for emergency access: cross-domain contract

The Technical Team asks Workplace technology & support to use emergency (break-glass) access to a critical account it depends on, when the account's holder is unavailable, *Proposed:* for example a departing member who held it alone (`tech:journey/member-resignation`, stage 4). The team's own consensus authorises the use, and the Workplace technology administrator carries it out and records it; the record of the use goes back to the team. Written in the fourth open register (work item mgmt4-018) for the row the third open register drew (mgmt3-041), in the same form as the Product Team's ([`workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access`](workplace-technology-support-to-pt-responsibilities-tmlus-emergency-access.md)).

## Context-map link realized

| Team | Subdomain | What flows | Direction |
| --- | --- | --- | --- |
| Technical Team (Responsibilities & TMLUs) | Workplace technology & support | Request for emergency (break-glass) access to a critical account, from the team's Responsibilities & TMLUs, authorised by a holder of a different role; the record of the use back (mgmt3-041) | Two-way |

Shown in [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 3, Technical Team table) and mirrored in the Technical Team's context map.

## Owner

Workplace technology & support subdomain, Shared Operations domain, Management Team: it holds emergency access and owns the meaning of a request, an authorisation and a use (The Board, C-17). The request and the team's consensus on it are the Technical Team's (`tech:subdomain/responsibilities-tmlus`; owned by `tech-team-management`). A subdomain says where the responsibility lives; the accountable role is a separate question.

Source capability: on the team's side, `tech:capability/responsibility-cover-planning` (operation `tech:operation/responsibility-cover-planning/request-emergency-access`, tech4-024, written by `tech-team-management`). Receiving capability: `mgmt:capability/break-glass-access-custody` (operations `request-emergency-access-use`, `approve-emergency-access-use`, `record-emergency-access-use`).

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| That emergency access was used | The account id, the date of the use and that the account was handed to an authorised holder; never credentials, never the reason the holder was unavailable (fifth open register, mgmt5-008) | yes (the account id may point to its holder) | Once the use is recorded |

Event back: `mgmt:event/break-glass-access-custody/emergency-access-used`, emitted by `mgmt:operation/break-glass-access-custody/record-emergency-access-use` (fifth open register, mgmt5-008). The full record of the use stays in Workplace technology & support. *Proposed:* The team's consuming operation is `tech:operation/responsibility-cover-planning/record-emergency-access-use` (*Proposal*, `tech-team-management`; fifth open register, mgmt5-008).

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The request to use emergency access | Which registered critical account, that its holder is unavailable, and who asks: the holder of the team's responsibilities role, `tech:role/tmlu-steward` (R-32; caller of `request-emergency-access-use`) | yes (who asks; who holds the account) | Before emergency access is used |
| The authorisation of the use | That the team agreed the use by consensus, recorded by its consensus facilitator (`tech:role/consensus-facilitator`, caller of `approve-emergency-access-use`), a holder of a role different from the requester's (The Board, C-17, R-32) | yes (who authorises) | Before anything is recovered |

*Proposed:* Event (*Proposal*, `tech-team-management`; mgmt5-071): `tech:event/responsibility-cover-planning/emergency-access-requested`, emitted by `tech:operation/responsibility-cover-planning/request-emergency-access` and consumed by `mgmt:operation/break-glass-access-custody/request-emergency-access-use`.

## Permitted interactions

Kind of interface: a service to a team, as a customer; not an approval gate. The team decides the use by its own consensus, and Workplace technology & support only carries it out within the access policy.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Technical Team (Responsibilities & TMLUs) | Ask for a use of emergency access to a registered critical account it depends on; authorise it by its own consensus, recorded by its consensus facilitator; *Proposed:* name the authorised holder | Authorise a request by the same person who made it; use emergency access itself |
| Workplace technology & support | Carry out an authorised use, hand the account to the authorised holder, record the use and *Proposed:* reset the access | Use emergency access without a request and an authorisation by two different people; authorise its own request; *Proposed:* let an AI agent use it; reallocate the team's responsibilities or arrange cover |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Break-glass access | Management (draft) | Emergency access to a critical account held by one person or one team |
| Single-holder dependency | Technical Team | The team's own term for a responsibility or account one person holds |
| *Proposed.* Emergency access reset | Management (draft) | What a reset consists of is not decided |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The account is not registered for emergency access | `mgmt.not-found.critical-account-not-registered` | Registers the account; registration itself has no row yet |
| No authorisation by a holder of a different role is recorded | `mgmt.not-ready.emergency-access-not-authorised` | Has the team's consensus recorded by its consensus facilitator, then asks again |
| The person authorising is the requester | `mgmt.not-permitted.emergency-access-self-authorisation` | A holder of a different role authorises |
| *Proposed.* The account's holder has resigned and is still at work | `mgmt.undecided.emergency-access-for-a-departing-holder` | Stops and raises the open question |
| *Proposed.* The recovered account has nobody named to hold it | `mgmt.not-ready.authorised-holder-not-named` | Names the authorised holder |

## Links

- Capability contracts on each side: Workplace technology & support: [`break-glass-access-custody`](break-glass-access-custody.md) (preconditions 1, 2 and 5; guarantees 2 to 4, 6 and 9). Technical Team: [`responsibility-cover-planning`](../../../technical/knowledge-catalog/contracts/responsibility-cover-planning.md) (tech4-024).
- Decisions: The Board, C-17; R-32 and mgmt3-041 (third open register).

## Open questions

1. Decided (fifth open register, mgmt5-008): `mgmt:event/break-glass-access-custody/emergency-access-used` carries the use back. The request event is `tech:event/responsibility-cover-planning/emergency-access-requested` and the team's consuming operation is `tech:operation/responsibility-cover-planning/record-emergency-access-use`, both `tech-team-management`'s Proposals (mgmt5-071).
2. What makes an account critical, who names the authorised holder and what a reset consists of stay open (capability contract, open questions 3, 4 and 6).
