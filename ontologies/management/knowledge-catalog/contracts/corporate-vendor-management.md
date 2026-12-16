---
id: mgmt:catalog/contract/corporate-vendor-management
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-vendor-management
graph_nodes: [mgmt:capability/corporate-vendor-management]
sources:
  - mgmt:catalog/capability/corporate-vendor-management
  - mgmt:catalog/specification/corporate-vendor-management
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/corporate-purchasing
  - mgmt:catalog/contract/vendor-sourcing-and-selection
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-18, C-19)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (mgmt3-018, mgmt3-033, mgmt3-037, mgmt3-044)
  - mgmt:catalog/contract/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim
---

# Corporate vendor management: capability contract

Promises the Management Team subdomains that use a vendor of the corporation that the relationship with that vendor is held in Procurement, that its performance is reviewed from the experience they report with a person holding the conversation, that an issue is escalated with the vendor and an exit is decided where The Board placed it (C-18), that a claim's contract facts reach Disputes & claims (C-19), and that vendor management places no order, decides no renewal and holds no fact about an employee.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The chosen supplier | Which supplier was chosen for a need of the corporation | Procurement (vendor sourcing and selection; same subdomain) | no | always |
| *Proposed.* That a contract or an order is in place | A fact about the vendor | Procurement (corporate purchasing); for the contract, Open: no row carries a signed corporate vendor contract to Procurement | no | Open: when a relationship starts (entry, open question 3) |
| *Proposed.* Experience of the vendor's service | How the vendor's service runs day to day. Never a fact about an employee | Workplace technology & support (Workplace technology administrator; graph, contributing role). From another domain that uses the vendor: Open, no context-map row. The billing provider's performance matters pass from Revenue collection & billing operations to Procurement on their context-map row (Shared Operations 8) | no | when a performance review is prepared |
| *Proposed.* What was agreed with the vendor | What the vendor's service is measured against | Open: nothing records where the agreed terms are read from, or what is measured (entry, open question 4) | no | Open |
| *Proposed.* The renewal dates | When the vendor's contract comes up for renewal | Procurement (renewal and licence tracking; same subdomain) | no | Open |
| The subdomains that use the vendor | Whether only one Management subdomain uses the vendor, or the corporation or more than one subdomain or team does | Procurement (the vendor record) | no | for an exit |
| The exit decision | That the exit is decided: for a vendor only one Management subdomain uses, by that subdomain with the Corporate buyer; for any vendor used more widely, by Management Team consensus (The Board, C-18) | The subdomain that has the need, or the Management Team's consensus (Consensus decisions & escalation) | no | before an exit is recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| That the vendor is managed | That the relationship with the vendor is held in Procurement | Corporate buyer; the subdomain that uses the vendor | no |
| *Proposed.* The performance review | How the vendor performed, as reviewed | Corporate buyer; for a renewal, the review of use and performance (*Renewing or ending a subscription or licence*, stage 2) | no |
| Contract facts for a vendor claim | The contract, its terms and the record of the issue, when a vendor issue becomes a claim; Procurement decides nothing about the claim (The Board, C-19) | Disputes & claims, on the context-map row Procurement to Disputes & claims, "Contract facts for a vendor claim", under `procurement-to-disputes-claims-contract-facts-for-a-vendor-claim` | no (never a fact about an employee; whether a vendor's contact person is named is open, entry, open question 8) |
| The escalation and its outcome | A performance or contract issue raised with the vendor, and its answer | Corporate buyer; the subdomain that has the need | no |
| The proposed exit, and that the vendor is exited | An exit prepared for decision, then recorded once decided | The decider (C-18); every subdomain that used the vendor | no |
| That the vendor is not managed here | That the vendor is a Product Team's own | Whoever put it to Procurement | no |

## Preconditions

1. The vendor is the corporation's own, not a Product Team's (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`, points 1 and 2).
2. A supplier has been chosen for a need of the corporation ("The relationship with a vendor of the corporation is held in Procurement"; vendor sourcing and selection contract, guarantee 1). Open: whether a contract or an order must also be in place.
3. *Proposed.* For a performance review: experience of the vendor's service has been reported ("A vendor's performance is reviewed from the experience reported and discussed by a person"). Needed for guarantee 2 only.
4. For an exit to be recorded: the exit is decided where it sits (guarantee 7; "A vendor only one subdomain uses is exited by that subdomain with the Corporate buyer"; "A vendor used more widely is exited by Management Team consensus").

## Guarantees

1. The relationship with each vendor of the corporation is held in Procurement, and the Corporate buyer answers for it ("The relationship with a vendor of the corporation is held in Procurement").
2. *Proposed.* A performance review is prepared from the experience reported, and a person holding the accountable role holds the conversation with the vendor ("A vendor's performance is reviewed from the experience reported and discussed by a person"). Rests on the capability's candidate mode.
3. Vendor management places no order and renews, renegotiates and ends no contract ("Managing a vendor places no order and decides no renewal").
4. The vendor record holds no fact about an employee, and nothing about an employee passes through Procurement to a vendor ("A vendor engaged for Human Resources is managed without facts about any employee").
5. A Product Team's own vendor is never managed here ("A Product Team's own vendor is not managed in Procurement").
6. The contract with a benefits, well-being or outplacement provider that Organizational well-being has chosen is held in Procurement, and the provider is engaged in advance; the choice is not made here (Human Resources 4 and 18).
7. Escalating with, or exiting, a vendor of the corporation is decided by the subdomain that has the need, with the Corporate buyer, for a vendor only that one Management subdomain uses, and by Management Team consensus for any vendor the corporation or more than one subdomain or team uses; no new gate is put on a Product Team (The Board, C-18, 10 December 2026; scenarios "A vendor only one subdomain uses is exited by that subdomain with the Corporate buyer" and "A vendor used more widely is exited by Management Team consensus"). A vendor every product depends on follows Shared Operations 5 (shared vendor contract ownership).
8. When a vendor issue becomes a claim, the Corporate buyer hands the contract facts (the contract, its terms and the record of the issue) to Disputes & claims; Procurement decides nothing about the claim (The Board, C-19, 10 December 2026; Risk & Compliance 13 and 14; "Contract facts for a vendor claim go to Disputes & claims"). They cross under [`procurement-to-disputes-claims-contract-facts-for-a-vendor-claim`](procurement-to-disputes-claims-contract-facts-for-a-vendor-claim.md) (third open register, mgmt3-018). When a vendor issue becomes a claim is not defined (mgmt3-044).
9. An escalation with a vendor every product depends on, or any vendor used more widely, is decided by Management Team consensus; the Corporate buyer prepares it and the CTO takes part. Nothing is recorded as escalated before that decision (C-18, extended by the third open register, mgmt3-037, 10 December 2026; "An escalation with a vendor every product depends on is decided by Management Team consensus"). The CTO's part needs `durion-cto`'s consent, not yet given.

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A vendor is to be taken into management and no supplier has been chosen for the need | `mgmt.not-ready.supplier-choice-not-approved` | No relationship is recorded | Has the supplier chosen (vendor sourcing and selection) |
| *Proposed.* A review is to be prepared and no experience of the vendor's service has been reported | `mgmt.not-ready.vendor-experience-not-reported` | No review is prepared from nothing | Has the experience reported by those who use the vendor |
| A vendor is asked about, or experience is reported, and the vendor is not managed here | `mgmt.not-found.vendor-not-managed` | Nothing is changed | Checks whether the vendor is the corporation's own; a team's own vendor is in its own vendor management |
| The vendor is a Product Team's own | `mgmt.not-permitted.product-team-own-vendor` | The vendor is not managed in Procurement (guarantee 5) | The Product Team manages its own vendor within its limits |
| Vendor management is asked to place an order or to renew, renegotiate or end a contract | `mgmt.not-permitted.vendor-management-places-no-order` | Nothing is ordered, renewed or ended (guarantee 3) | Takes the need to corporate purchasing, or the renewal to the decision where it sits |
| What is reported, or what is to be passed to the vendor, holds a fact about an employee | `mgmt.not-permitted.personal-data-in-vendor-management` | The fact is not recorded and not passed on (guarantee 4) | Takes the matter to the Human Resources subdomain that holds it |
| *Proposed.* The vendor is an outside expert provider other than a benefits, well-being or outplacement provider (those are settled by guarantee 6), or the day-to-day contact for one of those is in question, and it is not settled which subdomain holds it | `mgmt.undecided.outside-provider-relationship-owner` | Open | Stops and raises the open question (entry, open question 1) |
| *Proposed.* It is needed what the vendor's performance is measured against, or what a review leads to | `mgmt.undecided.vendor-performance-measures` | Open | Stops and raises the open question (entry, open question 4) |
| An exit is to be recorded and it has not been decided where it sits (guarantee 7) | `mgmt.not-ready.vendor-exit-not-decided` (existing) | Nothing is exited | Takes the exit to the subdomain that has the need with the Corporate buyer, or to the Management Team's consensus |
| An escalation with a vendor every product depends on, or used more widely, is to be recorded before the Management Team's consensus (guarantee 9) | `mgmt.not-ready.vendor-escalation-not-decided` (new; mgmt3-037) | Nothing is recorded as escalated | The Corporate buyer prepares the escalation for the Management Team's consensus, with the CTO taking part |
| *Proposed.* The vendor is one every product depends on and it is needed which capability handles the matter | `mgmt.undecided.shared-vendor-work-division` | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* A matter with the vendor concerns one person | `mgmt.undecided.vendor-matter-about-a-person` | No personal data enters Procurement meanwhile (guarantee 4) | Stops and raises the open question (entry, open question 7) |
| *Proposed.* The vendor is exited and it is needed how Durion's data comes back or is destroyed | `mgmt.undecided.vendor-exit-data-return` | Open | Stops and raises the open question (gap, *Managing a corporate vendor from selection to exit*, stage 5) |
| *Proposed.* The vendor does not answer | `mgmt.provider-unavailable.vendor-does-not-respond` | Open | Open |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement` (points 1 and 2): precondition 1, guarantees 1, 3 and 5.
- "Personal data stays inside this domain" (Management context map, Human Resources; no catalog entry): guarantee 4.
- Management domain map, Decisions from review, on disputes and claims against suppliers (no catalog entry), and The Board's C-19: the output for a claim and guarantee 8.
- The Board's C-18 (10 December 2026): precondition 4 and guarantee 7.
- External parties connect through an anti-corruption layer (Management context map; no catalog rule): every exchange with a vendor.

## Related capabilities

Edges to other capabilities in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Vendor sourcing and selection (`mgmt:capability/vendor-sourcing-and-selection`) | precedes | Corporate vendor management | Stage 3, then stage 4. Precondition 2 rests on the chosen supplier, but whether a contract or an order must also be in place is open, so `precedes` and not `requires` is reported. The edge starts at the other capability; reported from its contract too, one edge |
| Corporate vendor management | precedes | Benefits administration (`mgmt:capability/benefits-administration`) | Order of the journey only (stage 4, then stages 5 and 6) |
| Corporate vendor management | precedes | Vendor selection guidance (`bss:capability/vendor-selection-guidance`) | `pt:journey/outside-service-contracting` stage 1 before stage 2 |

Corporate purchasing (`mgmt:capability/corporate-purchasing`) and renewal and licence tracking (`mgmt:capability/renewal-and-licence-tracking`) are in the same stage. No source shows their order or that they run side by side for one provider, and what this capability does in that stage is open (entry, open question 2), so no edge is reported.

## Links

- Capability entry: [`../capabilities/corporate-vendor-management.md`](../capabilities/corporate-vendor-management.md)
- Specification: [`../specifications/corporate-vendor-management.feature`](../specifications/corporate-vendor-management.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review: "Who runs workplace technology and buys for the corporation?"; "Who owns disputes and litigation: receiving lawsuits and claims, directing the defence, instructing outside counsel and pursuing claims against suppliers?"
- Cross-domain contracts it relies on: [`procurement-to-disputes-claims-contract-facts-for-a-vendor-claim`](procurement-to-disputes-claims-contract-facts-for-a-vendor-claim.md) (draft; third open register, mgmt3-018). Suppliers connect to Procurement as an external party ("Quotes, orders, renewals"); no contract for that link exists. Everything between Procurement and Workplace technology & support stays inside Shared Operations.

## Open questions

1. Which subdomain holds the relationship with a benefits provider (entry, open question 1). Needs agreement from `mgmt-human-resources`.
2. Two hand-overs have no context-map row: experience of a vendor's service from a domain outside Shared Operations; and Contract support's work on the corporation's own vendor contracts. The contract facts for a claim go on the row Procurement to Disputes & claims (C-19), under that cross-domain contract.
3. Guarantee 2 rests on a candidate mode, not on a recorded decision, and nothing says what performance is measured against.
4. Precondition 2 leaves open whether a contract or an order must be in place; guarantee 1 leaves open when the relationship ends.
5. Decided (The Board, C-18 and C-19, 10 December 2026): escalation and exit (guarantee 7) and the hand-over of contract facts for a claim (guarantee 8). Still open: how Durion's data comes back or is destroyed on an exit (`mgmt.undecided.vendor-exit-data-return`), and contract closure itself.
