---
id: mgmt:catalog/contract/ip-ownership-and-assignment-approval
status: accepted
steward: mgmt:role/portfolio-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/ip-ownership-and-assignment-approval
graph_nodes: [mgmt:capability/ip-ownership-and-assignment-approval]
sources:
  - mgmt:catalog/capability/ip-ownership-and-assignment-approval
  - mgmt:catalog/specification/ip-ownership-and-assignment-approval
  - mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team
  - mgmt:catalog/contract/new-venture-authorization
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 11)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-107)
  - bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval
---

# IP ownership and assignment approval: capability contract

Promises Business Support's Intellectual property support that an assignment or registration it has prepared ends in one decision of the Management Team, approved or declined with the decline recorded, and promises the company that no intellectual property is assigned on anything less than that approval and the signature of a listed signatory. The IP is owned here; the one IP record is kept in Intellectual property support for Product portfolio management, and there is no second register (conflict 11).

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The prepared IP assignment or registration | An assignment of intellectual property into or out of Durion, or a registration, prepared for approval with Legal's advice on what to register (context maps: "IP assignments for approval"; Strategy & Governance 13) | Intellectual property support (Business Support); IP recorder (candidate role) | yes, where the other party is a person: the identity of the party the IP moves from or to; held in the one IP record kept in Intellectual property support | always |
| For a sale's assignment: the decision to sell and the draft IP clauses | That the sale is decided, and the IP clauses as drafted (Strategy & Governance 13) | Product sale and spin-off (Product portfolio management); outside counsel's drafts through Governance | no | for an assignment in a sale |
| *Proposed.* The technical assets the assignment covers | Which technical assets are covered | Chief technology officer (candidate contributing role) | no | Open: when it is needed (entry, open question 7) |
| *Proposed.* The result of the check | What a check of the prepared assignment found | Product portfolio management (this capability) | no | always, before the decision. Open: what is checked |
| The decision of the approver | That the holder of the approving role approves or declines the assignment | Portfolio steward (candidate role) | no | always |
| That an approved assignment has been executed | The fact of execution by a signatory on Governance's list (Strategy & Governance 13) | Governance (Signing authority register; the signatory) | no | before the executed assignment is recorded, and before a filing |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The decision on the assignment or registration | Approved, or declined with the decline recorded | Product portfolio management, which owns the IP; entered in the one IP record kept in Intellectual property support. Back to Intellectual property support on the two-way row "IP assignments and registrations for approval; the decision back" (Business Support `context-map.md` line 331; Management line 342), under the widened cross-domain contract (Q-107): events `mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided` and `mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided` (draft names) | no |
| The approved assignment, for signature | That the assignment is approved and awaits a listed signatory | Governance (a signatory on the list) | yes, where the other party is a person |
| The IP record (the one record; no second register) | Durion's intellectual property, its approved and executed assignments and registrations, and the declines (Strategy & Governance 13; conflict 11) | Intellectual property support (Business Support) keeps it for Product portfolio management, which owns the IP and approves | yes, where the other party is a person |

## Preconditions

1. Intellectual property support has prepared the assignment and handed it over for approval (context maps, "IP assignments for approval"; specification, "A prepared assignment is approved"). In the journey the preparing capability is outside the journey's stages (`bss:capability/ip-assignment-preparation`).
2. Before an assignment stands as approved: the holder of the approving role has approved it (specification, "A prepared assignment is approved").
3. Before an executed assignment is recorded: the assignment was approved (guarantee 2; specification, "An assignment that is not approved does not stand").
4. For an assignment in a sale: the decision to sell has been taken and the draft IP clauses are ready ("A sale's assignments wait for the decision to sell and the draft IP clauses"; Strategy & Governance 13).

## Guarantees

1. A prepared assignment the approver approves stands as approved by the Management Team, and the decision is on record in the one IP record, kept in Intellectual property support for Product portfolio management ("A prepared assignment is approved"; Strategy & Governance 13; conflict 11).
2. An assignment that has not been approved never stands as approved, and a check is never an approval ("An assignment that is not approved does not stand").
3. A declined assignment does not stand, the decline is recorded, and preparing it again stays with Intellectual property support: nothing here redrafts it ("A declined assignment goes back to be prepared again").
4. No intellectual property is assigned by a team's own agreement: an assignment stands only with the Management Team's approval ("A team does not assign intellectual property"; `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`).
5. A licence of Durion's intellectual property to others is never approved here ("Licensing is not approved here"; policy, point 5).
6. *Proposed.* It promises nothing about the validity of an assignment in law, or about which listed signatory signs it (entry, open questions 1 and 8; no scenario).
7. Approval ends at "approved"; the assignment is signed afterwards by a signatory on Governance's list, outside this capability ("Approval ends at approved and a listed signatory signs").
8. A registration is approved here, on Legal's advice, and shown in the one IP record ("A registration is approved on Legal's advice"). A prepared registration application the approver declines does not go forward, the decline is recorded with its reason, and preparing it again stays with Intellectual property support; approval ends at "approved", and nothing is filed by it ("A declined registration goes back to be prepared again"; Q-107).
9. A filing waits for an executed assignment ("A filing waits for an executed assignment"), and a venture's hand-over waits for the assignment of IP from outside Durion ("A venture's hand-over waits for the assignment of IP from outside Durion").
10. Every decision on a prepared assignment or registration goes back to Intellectual property support on the two-way row, as one decision event; no separate report of the IP record is sent, the one record being read where it is kept ("The decision goes back to Intellectual property support"; Q-107; Legal 16).

## Error behaviour

`mgmt.undecided.ip-record-holder` and `mgmt.undecided.ip-registration-approval` are no longer used (Strategy & Governance 13). `mgmt.not-ready.ip-assignment-not-executed` and `mgmt.not-ready.sale-decision-or-ip-clauses-missing` are new with the decisions of 7 December 2026.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Approval is asked for and no prepared assignment has been handed over | `mgmt.not-ready.ip-assignment-not-prepared` | Nothing is checked or approved | Have Intellectual property support prepare the assignment |
| An assignment is relied on as approved, or is to be recorded as executed, and it has not been approved | `mgmt.not-ready.ip-assignment-not-approved` | It does not stand as approved (guarantee 2); nothing is recorded as executed | Take the assignment to approval |
| The approver declines the assignment | `mgmt.declined.ip-assignment-not-approved` | The assignment does not stand (guarantee 3) | Intellectual property support prepares it again, or the need is dropped |
| *Proposed.* A decision is asked for an assignment the portfolio's record does not hold | `mgmt.not-found.ip-assignment-not-found` | Nothing is returned as a decision | Check with Intellectual property support whether it was handed over |
| A team, or anyone without the Management Team's approval, assigns or purports to assign IP | `mgmt.not-permitted.ip-assignment-outside-management-team` | No IP is assigned by it (guarantee 4) | Have the assignment prepared and put to approval |
| A licence of Durion's IP to others is put forward | `mgmt.not-permitted.ip-licensing-out-of-scope` | Nothing is approved (guarantee 5) | None here: out of scope for now (Management domain map, Decisions from review) |
| *Proposed.* The assignment is to be signed and Governance's list names no signatory for it | `mgmt.undecided.ip-assignment-signatory` | Open | Stops and raises the open question with Governance (entry, open question 1) |
| A filing, or a venture's hand-over, is to go ahead and the assignment it waits for has not been executed | `mgmt.not-ready.ip-assignment-not-executed` | Nothing is filed and the hand-over does not take place (guarantee 9) | Has the approved assignment signed by a listed signatory |
| An assignment in a sale is handed over for approval before the decision to sell or without the draft IP clauses | `mgmt.not-ready.sale-decision-or-ip-clauses-missing` | It is not approved (precondition 4) | Waits for the decision to sell and the draft IP clauses |
| *Proposed.* What the approver must check, or what the law requires of the assignment, is needed | `mgmt.undecided.ip-assignment-approval-criteria` | Open | Stops and raises the open question (entry, open questions 7 and 8) |
| *Proposed.* The approver has a personal stake in the assignment | `mgmt.undecided.ip-approver-personal-stake` | Open | Stops and raises the open question with Governance, which sets the conflict-of-interest rule |
| *Proposed.* A registration decision is asked for and no prepared registration application has been handed over | `mgmt.not-ready.ip-registration-not-prepared` (*new*, second confirmation cycle notes) | Nothing is approved | Have Intellectual property support prepare the application |
| The approver declines a prepared registration application | `mgmt.declined.ip-registration-not-approved` (*new*, second confirmation cycle notes) | It does not go forward; the decline is recorded (guarantee 8) | Intellectual property support prepares it again, or the need is dropped |

## Rules enforced

- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: preconditions 1 and 2, guarantees 3, 4 and 5, and the errors `mgmt.not-permitted.ip-assignment-outside-management-team` and `mgmt.not-permitted.ip-licensing-out-of-scope`.

## Related capabilities

Edges inside `mgmt:journey/new-venture-to-running-team` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| New venture authorization (`mgmt:capability/new-venture-authorization`) | precedes | IP ownership and assignment approval | Order only: journey stage 3 before stage 6. No source makes the authorization a condition of approving an assignment |
| Authorized venture handover (`pt:capability/authorized-venture-handover`) | requires | IP ownership and assignment approval | Guarantee 9: the hand-over waits for the assignment of IP from outside Durion (Strategy & Governance 13) |

Edges in other journeys implied by Strategy & Governance 13:

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| IP ownership and assignment approval | requires | Product sale and spin-off (`mgmt:capability/product-sale-and-spin-off`) | In `mgmt:journey/product-sale-or-spin-off`, a sale's assignments wait for the decision to sell and the draft IP clauses (Strategy & Governance 13; the graph's edge) |

In `bss:journey/ip-registration`, the filing `requires` this capability (reported in the survey knock-on notes). The preparing capability, `bss:capability/ip-assignment-preparation`, which precondition 1 rests on, is not used by this journey.

## Links

- Capability entry: [`../capabilities/ip-ownership-and-assignment-approval.md`](../capabilities/ip-ownership-and-assignment-approval.md)
- Specification: [`../specifications/ip-ownership-and-assignment-approval.feature`](../specifications/ip-ownership-and-assignment-approval.feature)
- Rules: [`../policies/ip-assignment-reserved-to-the-management-team.md`](../policies/ip-assignment-reserved-to-the-management-team.md)
- Decisions: Management domain map, Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?" and "Who owns licensing Durion's intellectual property to others, and running a strategic partner once a partnership is agreed?"
- Cross-domain contracts it relies on: `bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval`, Business Support's (Intellectual property support owns the prepared assignment), widened to registrations and the decision back with its id kept (Q-107; `bss-legal` agrees).

## Open questions

1. *Settled* (Q-107, confirmed by The Board in the second confirmation cycle): the decision goes back on the two-way row "IP assignments and registrations for approval; the decision back" (Strategy & Governance 13) under the widened cross-domain contract. The two event ids are draft names, Governance's to give; Intellectual property support's consuming operations are `bss-legal`'s.
2. Settled on 7 December 2026 (Strategy & Governance 13): signing sits with a listed signatory in Governance, after approval. Which signatory is open.
3. Settled on 9 December 2026 (conflict 11): one IP record, no second register; Product portfolio management owns the IP and approves, Intellectual property support keeps the record (`bss:capability/ip-recording`). `mgmt.undecided.ip-record-holder` stays retired.
4. Settled on 7 December 2026 (Strategy & Governance 13): registrations are approved here.
5. Partly settled (Strategy & Governance 13): stage 6 waits for the assignment of IP from outside Durion; whether it needs any other assignment is not recorded.
6. The law on assignments, US and Canada, is not in the RAG (entry, open question 8).
