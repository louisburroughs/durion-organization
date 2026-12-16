---
id: bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval
status: accepted
steward: bss:role/ip-recorder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/intellectual-property-support
  to: mgmt:subdomain/product-portfolio-management
  carries: IP assignments and registrations for approval; the decision back
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/intellectual-property-support, mgmt:subdomain/product-portfolio-management]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/ip-assignment-preparation, bss:catalog/specification/ip-assignment-preparation, bss:catalog/capability/ip-registration-preparation, bss:catalog/specification/ip-registration-preparation, mgmt:catalog/contract/ip-ownership-and-assignment-approval, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, "ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)", "ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 11)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-107)", "ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-051)"]
---

# Intellectual property support to Product portfolio management, IP assignments and registrations for approval: cross-domain contract

Promises Product portfolio management (Management Team) that an IP assignment or a prepared registration application reaches it prepared, checked and ready for its decision, and that nothing is assigned or filed by the hand-over; and promises Intellectual property support that the decision, approved or declined, comes back on the same link. The id is kept from the first version, which carried assignments only; it was widened to registrations and the decision back in the second confirmation cycle (10 December 2026, Q-107: `bss-legal` and `mgmt-strategy-governance`).

## Context-map link realized

- Business Support context map, Management Team table: "Intellectual property support | IP assignments and registrations for approval; the decision back | Two-way" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map: the mirror row into Product portfolio management, two-way (`ontologies/management/domain-models/context-map.md`).

One row, one contract: a prepared assignment and a prepared registration application are two messages out, and the decision back is one message for both (Strategy & Governance 13; conflict 11).

## Owner

Intellectual property support (Business Support Team, Legal) owns the meaning of the prepared assignment and the prepared registration application. Product portfolio management (Management Team) owns the decision on each, and the meaning of the decision that comes back. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The prepared IP assignment | An assignment of intellectual property into or out of Durion, drafted by the third-party expert service and approved for hand-over by the IP recorder | yes, where the other party is a person (the party's identity). Open: which subdomain holds it | Once the IP recorder has approved the draft |
| The prepared IP registration application | An application to register a recorded IP asset (patent, trademark or similar), prepared by the third-party expert service and approved by the IP recorder before it is put forward | no. Open: whether an application identifies a person (an inventor) | Once the IP recorder has approved the application |
| The decision back (exposed by Product portfolio management) | Approved, or declined, for one prepared assignment or application | no | Once Product portfolio management has decided |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* The need for an assignment | Which intellectual property is to move, between whom and why | yes, where the other party is a person | Open: no row carries the need in (open question 1) |
| The decision on an assignment or a registration | Approved, or declined | no | Before a declined assignment is prepared again, and before an approved application is filed |

## Permitted interactions

This is a **hand-over for a reserved decision of the Management Team** (Management domain map, Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?"; Strategy & Governance 13). It is not a gate on a Product Team: no Product Team is a party to it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Intellectual property support | Prepare an assignment or a registration application and hand it over for approval; prepare a declined one again; *Proposed:* file an approved application with the offices, once any assignment it needs has been executed | Approve, sign or carry out an assignment; approve a registration for the corporation; file before approval; prepare a licence of Durion's IP as an assignment |
| Product portfolio management | Check, approve or decline a prepared assignment or application, and send the decision back | Redraft it (the Management contract's guarantee 3: "nothing here redrafts it") |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| IP assignment | Management | |
| Prepared IP assignment | Management | Carried by this link |
| Executed IP assignment | Management | Not carried by this link |
| Third-party expert service (legal) | Business Support | Drafts the assignment and prepares the application |
| Prepared IP registration application | Business Support | Carried by this link |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Approval is asked for and no prepared assignment has been handed over | `mgmt.not-ready.ip-assignment-not-prepared` | Has Intellectual property support prepare the assignment |
| A prepared assignment is asked for and the IP recorder has approved none | `bss.not-ready.ip-assignment-draft-not-approved` | Waits; asks the IP recorder |
| A prepared application is asked for and the IP recorder has approved none | `bss.not-ready.ip-registration-application-not-approved` | Waits; asks the IP recorder |
| The Management Team declines the assignment | `mgmt.declined.ip-assignment-not-approved` | Intellectual property support prepares it again, or the need is dropped |
| The Management Team declines a prepared registration application | `mgmt.declined.ip-registration-not-approved` | Intellectual property support prepares it again, or the need is dropped |
| An application is to be filed and the Management Team has not approved it | `bss.not-ready.ip-registration-not-approved-by-management` | Intellectual property support waits for the decision |
| *Proposed.* The need for an assignment is to come in and no agreed message carries it | `bss.undecided.ip-assignment-need-message` | Stops and raises the open question |

`bss.undecided.ip-assignment-decision-return-message` is retired with no replacement (second confirmation cycle, Q-107): the decision comes back on this link.

## Events

| Event | Emitted by | Consumed by |
| --- | --- | --- |
| *Proposed.* `bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval` | `bss:operation/ip-assignment-preparation/approve-prepared-ip-assignment` | `mgmt:operation/ip-ownership-and-assignment-approval/propose-ip-assignment-check` |
| *Proposed.* `bss:event/ip-registration-preparation/prepared-ip-registration-for-approval` | `bss:operation/ip-registration-preparation/approve-prepared-ip-registration-application` | `mgmt:operation/ip-ownership-and-assignment-approval/approve-ip-registration` (Q-107) |
| `mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided` | `mgmt:operation/ip-ownership-and-assignment-approval/approve-ip-assignment`; `.../decline-ip-assignment` | `bss:operation/ip-assignment-preparation/propose-prepared-ip-assignment` (a declined assignment is prepared again) (third open register, bss3-037) |
| `mgmt:event/ip-ownership-and-assignment-approval/ip-registration-decided` | `mgmt:operation/ip-ownership-and-assignment-approval/approve-ip-registration`; `.../decline-ip-registration` | `bss:operation/ip-registration-preparation/hand-over-ip-registration-filing` (an approved application is filed) (third open register, bss3-037) |

One IP record and no second approval: Intellectual property support acts on the decision and approves nothing again (bss3-037).

## Links

- Capability contracts on each side: [`ip-assignment-preparation.md`](ip-assignment-preparation.md); [`ip-registration-preparation.md`](ip-registration-preparation.md); Management side: [`../../../management/knowledge-catalog/contracts/ip-ownership-and-assignment-approval.md`](../../../management/knowledge-catalog/contracts/ip-ownership-and-assignment-approval.md).
- Specifications: [`../specifications/ip-assignment-preparation.feature`](../specifications/ip-assignment-preparation.feature); [`../specifications/ip-registration-preparation.feature`](../specifications/ip-registration-preparation.feature); [`../../../management/knowledge-catalog/specifications/ip-ownership-and-assignment-approval.feature`](../../../management/knowledge-catalog/specifications/ip-ownership-and-assignment-approval.feature)
- Rules: [`../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Management domain map, Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?"; Strategy & Governance 13; conflict 11; Q-107 (second confirmation cycle).

## Open questions

1. How the need for an assignment reaches Intellectual property support from the Management Team (for a sale or spin-off, from Product portfolio management): no row.
2. *Closed (Q-107):* the decision comes back on this link. The decision events are named (`ip-assignment-decided`, `ip-registration-decided`; third open register, bss3-037). Still open: the fact that an approved assignment was executed (recorded in the one IP record, conflict 11) is Governance's to name, if it is to cross.
3. *Closed (Q-107):* registrations cross on the same link; this contract is widened to them, keeping its id.
4. *Closed (fourth open register, bss4-051, 11 December 2026, agreed with `mgmt-strategy-governance`):* `mgmt.declined.ip-registration-not-approved` is in the error table above, after the assignment row.
5. Privacy requirements for an assignment whose other party is a person, or an application that names an inventor, are not written (Privacy & data protection).
