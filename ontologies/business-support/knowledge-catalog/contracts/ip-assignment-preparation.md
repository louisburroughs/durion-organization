---
id: bss:catalog/contract/ip-assignment-preparation
status: accepted
steward: bss:role/ip-recorder
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/ip-assignment-preparation
graph_nodes: [bss:capability/ip-assignment-preparation]
sources: [bss:catalog/capability/ip-assignment-preparation, bss:catalog/specification/ip-assignment-preparation, bss:catalog/policy/legal-advice-from-third-party-expert-service, mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team, mgmt:catalog/contract/ip-ownership-and-assignment-approval, mgmt:catalog/contract/product-sale-and-spin-off, ontologies/business-support/domain-models/domain-map.md, ontologies/business-support/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/management/domain-models/journey-map.md, ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 11), "ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 13)", "ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-107)", "ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-037)"]
---

# IP assignment preparation: capability contract

Promises Product portfolio management (Management Team) that an IP assignment reaches it for approval drafted by the third-party expert service and only after the IP recorder has checked and approved it; and promises the company that preparing an assignment never approves it, signs it or moves any intellectual property. It sits in Intellectual property support. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for an assignment | Which intellectual property is to move, into or out of Durion, and why (a sale or spin-off of a product, or another ground) | In `mgmt:journey/product-sale-or-spin-off`: Product portfolio management, Portfolio steward. Open: no context-map row carries it (open question 2) | no | always |
| *Proposed.* The other party to the assignment | Who the intellectual property moves to or from | Open (entry, open question 6) | yes, where the other party is a person. Open: which subdomain holds it (entry, open question 7) | always |
| The IP clauses that decide ownership | The clauses of the contracts concerned | Contract support, Contract counsel (context map, section 1, "IP clauses") | no | when a contract decides who owns what |
| The record of the assets concerned | Which recorded IP assets the assignment must cover | Intellectual property support (`bss:capability/ip-recording`): the one record, kept in Intellectual property support (conflict 11) | no | always |
| The outside service's drafted assignment | The assignment as drafted, in the service's own terms | External party: the third-party expert service | yes, where the other party is a person | always |
| That a handed-over assignment was declined | The Management Team's decision | Product portfolio management, on the two-way row "IP assignments and registrations for approval; the decision back" (Business Support `context-map.md`; Management `context-map.md`; Strategy & Governance 13; second confirmation cycle, Q-107). It arrives as Governance's event `mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided` (third open register, bss3-037); one IP record, no second approval | no | when an assignment is to be prepared again |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The instruction to the outside service | What is to be assigned, between whom, as needed for the drafting | External party: the third-party expert service | Open (entry, open question 7) |
| The prepared IP assignment | An assignment prepared for approval (Management glossary, "Prepared IP assignment") | Product portfolio management (context maps, "IP assignments for approval"; cross-domain contract) | yes, where the other party is a person |
| The record of the IP recorder's approval | That the IP recorder checked and approved the draft before the hand-over | Intellectual property support | no |

## Preconditions

1. A need for an assignment has been stated: which intellectual property is to move and between whom (entry, "Starts when"; scenario "A prepared assignment is handed over for approval").
2. The third-party expert service can be instructed (`bss:catalog/policy/legal-advice-from-third-party-expert-service`). Open: which capability puts the service in place.
3. Before the hand-over for approval: the IP recorder has checked and approved the draft (scenario "An assignment is handed over only after the IP recorder has approved it").
4. Before an assignment is prepared again: the Management Team has declined it and the need still stands (scenario "A declined assignment is prepared again").

## Guarantees

1. A prepared IP assignment is handed to Product portfolio management for approval (scenario "A prepared assignment is handed over for approval"), including the assignments the sale or spin-off of a product needs (scenario "The assignments a product's sale or spin-off needs are prepared").
2. The assignment is the one the third-party expert service drafted, and nothing is handed over until the IP recorder has checked and approved it (scenario "An assignment is handed over only after the IP recorder has approved it").
3. Preparing assigns nothing: no intellectual property moves, and this capability never approves or signs an assignment for the corporation (scenario "Preparing an assignment assigns nothing"; Management policy, points 2 to 4).
4. A declined assignment does not stand and is prepared again here while the need stands (scenario "A declined assignment is prepared again").
5. A licence of Durion's intellectual property to others is never prepared as an assignment (entry, Exceptions; Management policy, point 5; no scenario).
6. *Proposed.* It promises nothing about the validity of an assignment in law: that judgement is the outside service's, and no source is in the RAG (entry, Evidence; no scenario).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The intellectual property to move, or the parties, are not stated | `bss.not-ready.ip-to-assign-not-stated` | Nothing is handed to the outside service. *Proposed shape:* no scenario covers it | States what is to move and between whom, then asks again |
| A prepared assignment is asked for and the IP recorder has approved none | `bss.not-ready.ip-assignment-draft-not-approved` | Nothing has been handed over (guarantee 2) | Waits; asks the IP recorder |
| *Proposed.* The IP recorder does not accept the draft | `bss.declined.ip-assignment-draft-not-accepted` | The draft does not stand and is not handed over. Open: what happens next | The IP recorder has it drafted again or goes back to the service |
| This capability is asked to approve, sign or carry out an assignment | `mgmt.not-permitted.ip-assignment-outside-management-team` | No intellectual property is assigned by it (guarantee 3) | Takes the prepared assignment to approval |
| A licence of Durion's IP to others is asked for | `mgmt.not-permitted.ip-licensing-out-of-scope` | Nothing is prepared (guarantee 5) | None here: out of scope for now |
| *Proposed.* The outside service does not deliver the draft | `bss.provider-unavailable.legal-expert-service-not-delivered` | Nothing is handed over, and no draft is written in its place (guarantee 2). Open: what happens next | Open (entry, open question 8) |
| *Proposed.* The need for an assignment comes from another domain and no agreed message carries it | `bss.undecided.ip-assignment-need-message` | Open | Stops and raises the open question (open question 2) |
| *Proposed.* The instruction would carry a person's identity to the outside service | `bss.undecided.personal-data-to-legal-expert-service` | Nothing that identifies a person is handed over on an assumption | Stops and raises the open question (entry, open question 7) |

## Rules enforced

- `bss:catalog/policy/legal-advice-from-third-party-expert-service`: precondition 2, guarantee 2 and the provider-unavailable error.
- `mgmt:catalog/policy/ip-assignment-reserved-to-the-management-team`: guarantees 3, 4 and 5 and the two `mgmt.not-permitted` errors.
- No external constraint is enforced: the law on assignments (US federal and the states involved; Canada) is not in the RAG.

## Related capabilities

Only edges to capabilities of `mgmt:journey/product-sale-or-spin-off`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/ip-ownership-and-assignment-approval` | requires | `bss:capability/ip-assignment-preparation` | The approval's precondition 1 ("Intellectual property support has prepared the assignment and handed it over for approval") holds only because this capability produced the prepared assignment (guarantee 1). Both are in stage 2 |
| `mgmt:capability/product-sale-and-spin-off` | precedes | `bss:capability/ip-assignment-preparation` | Stage 1 before stage 2. Not `requires`: whether preparation waits for a recorded decision is open, and the capability is used where no sale exists |
| `bss:capability/ip-assignment-preparation` | precedes | `bss:capability/contract-drafting` | Stage 2 before stage 3. Order only, and questioned: the IP clauses of the contracts are an input here (entry, open question 3) |
| `bss:capability/ip-assignment-preparation` | precedes | `bss:capability/contract-negotiation-support` | Stage 2 before stage 3. Order only |

No edge is reported to `bss:capability/contract-ending-and-transfer-support`: the Management journey puts this capability a stage earlier, the Business Support journey puts the two in one stage, and no source says which holds.

## Links

- Capability entry: [`../capabilities/ip-assignment-preparation.md`](../capabilities/ip-assignment-preparation.md)
- Specification: [`../specifications/ip-assignment-preparation.feature`](../specifications/ip-assignment-preparation.feature)
- Rules: [`../policies/legal-advice-from-third-party-expert-service.md`](../policies/legal-advice-from-third-party-expert-service.md); [`../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md`](../../../management/knowledge-catalog/policies/ip-assignment-reserved-to-the-management-team.md)
- Decisions: Management domain map, Decisions from review, "Who approves IP assignments and owns Durion's intellectual property?"; Business Support domain map, Decisions from review, "Is legal advice given in-house or by an outside expert service?"
- Cross-domain contracts it relies on: [`intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md`](intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md) (written with this contract). No contract covers the link to the third-party expert service.

## Open questions

1. Whether the third-party expert service is the context map's "External law firms" party (entry, open question 1).
2. No context-map row carries the need for an assignment from Product portfolio management (or from any other domain) to Intellectual property support; the row "IP assignments for approval" runs one way, out.
3. *Closed (second confirmation cycle, 10 December 2026, Q-107):* the decision comes back on the two-way row "IP assignments and registrations for approval; the decision back", and the cross-domain contract is widened to carry it; `bss.undecided.ip-assignment-decision-return-message` is retired with no replacement. The event is `mgmt:event/ip-ownership-and-assignment-approval/ip-assignment-decided`, consumed by `propose-prepared-ip-assignment` (third open register, bss3-037).
4. Whether preparation waits for a recorded decision to sell, and whether it comes before or after the transaction contracts (entry, open questions 2 and 3).
5. Personal data where the other party is a person: which subdomain holds it and what may go to the outside service (entry, open question 7).
6. What the IP recorder's approval covers (entry, open question 9); guarantee 2 says only that it comes first.
7. What happens when the service cannot deliver, the draft is not accepted or the need falls away.
