---
id: bss:catalog/contract/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: cross-domain
context_map_link:
  from: bss:subdomain/intellectual-property-support
  to: mgmt:subdomain/product-portfolio-management
  carries: IP assignments for approval
  maps: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [bss:subdomain/intellectual-property-support, mgmt:subdomain/product-portfolio-management]
sources: [ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/business-support/domain-models/domain-map.md, ontologies/management/domain-models/domain-map.md, bss:catalog/capability/ip-assignment-preparation, bss:catalog/specification/ip-assignment-preparation, mgmt:catalog/contract/ip-ownership-and-assignment-approval, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team]
---

# Intellectual property support to Product portfolio management, IP assignments for approval: cross-domain contract

Promises Product portfolio management (Management Team) that an IP assignment reaches it prepared, checked and ready for its decision, and that nothing is assigned by the hand-over.

## Context-map link realized

- Business Support context map, section 4, Management Team: "Intellectual property support | IP assignments for approval | Out to the team" (`ontologies/business-support/domain-models/context-map.md`).
- Management context map: "Business Support Team | Product portfolio management | IP assignments for approval | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses the same, and both show it one way. Neither shows the decision coming back.

## Owner

Intellectual property support (Business Support Team, Legal) owns the meaning of the prepared assignment that is exposed. Product portfolio management (Management Team) receives it and owns the decision, which is not part of what this link carries. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The prepared IP assignment | An assignment of intellectual property into or out of Durion, drafted by the third-party expert service and approved for hand-over by the IP recorder | yes, where the other party is a person (the party's identity). Open: which subdomain holds it | Once the IP recorder has approved the draft |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The need for an assignment | Which intellectual property is to move, between whom and why | yes, where the other party is a person | Open: the row is one-way and no other row carries the need in (open question 1) |
| The decision on the assignment | Approved, or declined | no | Open: no row carries it back; needed before a declined assignment is prepared again (open question 2) |

## Permitted interactions

This is a **hand-over for a reserved decision of the Management Team** (Management domain map, Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?"). It is not a gate on a Product Team: no Product Team is a party to it.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Intellectual property support | Prepare an assignment and hand it over for approval; prepare a declined one again | Approve, sign or carry out an assignment; prepare a licence of Durion's IP as an assignment |
| Product portfolio management | Check, approve or decline a prepared assignment | Redraft it (the Management contract's guarantee 3: "nothing here redrafts it") |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| IP assignment | Management | |
| Prepared IP assignment | Management | What this link carries |
| Executed IP assignment | Management | Not carried by this link |
| Third-party expert service (legal) | Business Support | Drafts the assignment |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Approval is asked for and no prepared assignment has been handed over | `mgmt.not-ready.ip-assignment-not-prepared` | Has Intellectual property support prepare the assignment |
| A prepared assignment is asked for and the IP recorder has approved none | `bss.not-ready.ip-assignment-draft-not-approved` | Waits; asks the IP recorder |
| The Management Team declines the assignment | `mgmt.declined.ip-assignment-not-approved` | Intellectual property support prepares it again, or the need is dropped |
| The decision is to come back and no agreed message carries it | `bss.undecided.ip-assignment-decision-return-message` | Stops and raises the open question |
| The need for an assignment is to come in and no agreed message carries it | `bss.undecided.ip-assignment-need-message` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`ip-assignment-preparation.md`](ip-assignment-preparation.md); Management side: [`../../../management/knowledge-catalog/contracts/ip-ownership-and-assignment-approval.md`](../../../management/knowledge-catalog/contracts/ip-ownership-and-assignment-approval.md).
- Specifications: [`../specifications/ip-assignment-preparation.feature`](../specifications/ip-assignment-preparation.feature); [`../../../management/knowledge-catalog/specifications/ip-ownership-and-assignment-approval.feature`](../../../management/knowledge-catalog/specifications/ip-ownership-and-assignment-approval.feature)
- Rules: [`../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md); [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md)
- Decisions: Management domain map, Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?"

## Open questions

1. How the need for an assignment reaches Intellectual property support from the Management Team (for a sale or spin-off, from Product portfolio management): no row.
2. How the decision, and the fact that an approved assignment was executed, come back so that Durion's IP record can be updated (`bss:journey/ip-assignment`, stage 4): no row.
3. Whether registrations cross on the same link (the Business Support domain map says "assignments and registrations for Management Team approval"; both rows name assignments only).
4. Privacy requirements for an assignment whose other party is a person are not written (Privacy & data protection).
