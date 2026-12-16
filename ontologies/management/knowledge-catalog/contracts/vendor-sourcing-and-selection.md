---
id: mgmt:catalog/contract/vendor-sourcing-and-selection
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/vendor-sourcing-and-selection
graph_nodes: [mgmt:capability/vendor-sourcing-and-selection]
sources:
  - mgmt:catalog/capability/vendor-sourcing-and-selection
  - mgmt:catalog/specification/vendor-sourcing-and-selection
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/contract/corporate-purchasing
  - mgmt:catalog/contract/benefits-programme-design
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 17)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 12)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 22)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-073)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Vendor sourcing and selection: capability contract

Promises a Management Team subdomain with a need of the corporation that a supplier stands as chosen for it only when the Corporate buyer has approved a choice made from compared quotes and proposals, and that choosing a supplier places no order, signs no contract and commits no money.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a purchase | What the corporation needs a supplier for, and for which subdomain (Management glossary, "Need for a purchase"). Never a fact about a person | The subdomain that has the need: Workplace technology & support (same domain); in the benefits journey, Organizational well-being, on the row "Choice of benefits, well-being and outplacement providers" (Human Resources 4 and 18) | no | always |
| The requirements | What the supplier must offer | For workplace technology, the Workplace technology planner (graph, contributing role); otherwise the subdomain that has the need | no | *Proposed:* Open: what a need must state before sourcing starts (for an internal system or device, the owning function states and accepts the requirements before sourcing, Shared Operations 12) |
| Quotes and proposals | What each supplier offers, on what terms | Suppliers (external party; context map, "Quotes, orders, renewals") | *Proposed:* Open: a supplier's contact may be a person (entry, open question 8) | always |
| The technical judgement on candidate suppliers | A judgement on suppliers of technology | Chief technology officer (graph, contributing role) | no | when technology is sourced. *Proposed:* Open: whether it binds the choice |
| The vendor checks | The result of the security, privacy, supplier-risk and sanctions checks made during the vendor assessment; the result only, not the underlying personal data (Shared Operations 6 and other 17) | Sanctions screening: Compliance, on the row "Proposed supplier for sanctions screening; result back" (Shared Operations 6). Security: Business Support's Security policy & risk; privacy: Business Support's Privacy & data protection (two links into Procurement as advice before the buying choice, not an approval gate; decided 9 December 2026, mgmt-073) | no | always, before signature (Shared Operations 6) |
| *Proposed.* That the need and budget are confirmed | A fact about the need | Team budget & profit-share allocation (*Buying for the corporation*, stage 1; candidate) | no | Open (entry, open question 6) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The request for quotes or proposals | What the corporation asks suppliers to offer for | Suppliers (external party) | no |
| The chosen supplier | Which supplier is chosen for the need | Procurement (corporate purchasing, its precondition 3; corporate vendor management); the subdomain that has the need | no |
| The proposed supplier, for screening | Which supplier is proposed from Procurement | Compliance, on the row "Proposed supplier for sanctions screening; result back" (Shared Operations 6; trigger of *Screening a party against sanctions and export restrictions*) | no |
| *Proposed.* The declined choice | That the proposed choice was declined at approval | The subdomain that has the need | no |

## Preconditions

1. A need for a purchase for the corporation has been stated ("A supplier is chosen for a need of the corporation from quotes and proposals"; trigger of *Managing a corporate vendor from selection to exit*).
2. The need is the corporation's: not a Product Team's own purchase (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`, points 1 and 2). For a vendor every product depends on, the Technical Team has evaluated the vendor and recommended it (conflict 22; guarantee 5).
3. For a supplier to stand as chosen: suppliers have given quotes or proposals for the need ("A supplier is chosen for a need of the corporation from quotes and proposals"; graph description).

## Guarantees

1. The chosen supplier for a need is one the Corporate buyer approved, from quotes and proposals that were compared ("A supplier is chosen for a need of the corporation from quotes and proposals").
2. *Proposed.* No supplier stands as chosen before the Corporate buyer has approved the choice, and a declined choice does not stand ("No supplier stands as chosen before the Corporate buyer has approved the choice").
3. Choosing a supplier places no order, signs no contract and commits no money (same two scenarios; the order is corporate purchasing).
4. A need that comes from Human Resources is sourced without any fact about a person passing through Procurement or to a supplier ("Providers for a benefits programme are sourced without facts about any employee").
5. For a vendor every product depends on, the Technical Team recommends the vendor and its choice binds on technical fit; confirming the vendor checks (the supplier risk assessment and exit plan), contracting, holding the contract and signing it sit in Procurement, and Legal drafts; its confirmation is of the checks, not of the Technical Team's choice; a vendor that fails the checks returns to the Technical Team, and so does a wish for another vendor; no contract skips the vendor checks (conflict 22; open point 4; "A vendor every product depends on is selected only among those the Technical Team has evaluated"). This does not apply to a Product Team's own vendor choices, and "selects" stays the verb for the corporation's own purchases.
6. A Product Team's own supplier is never chosen here ("A Product Team's own supplier is not chosen in Procurement").
7. The vendor checks run during the assessment and each records only its result; a chosen supplier is contracted only once every check has passed, supplier risk is among the results recorded in Procurement for a vendor contract of the corporation's own or of a vendor every product depends on, and Signature routing checks only that the results that apply to that route are on record, without judging them (conflict 12; open point 2; Legal does not judge them; a Product Team's own vendor contract needs no Procurement result), and a failed check or an unsigned contract returns the need to selection, with nothing integrated or added to the reusable set before signature (Shared Operations 6 and other 17; "The vendor checks run during the assessment and record only their result"; "A supplier whose check failed returns to selection").
8. A need for something the corporation or more than one team uses is sourced here, and the Technical Team's build-or-buy outcome is taken as a recommendation (Shared Operations 7; "Something more than one team uses is sourced in Procurement").9. Where a recorded decision gives the choice of an outside provider to the domain that has the need, the choice is that domain's and sourcing, contracting and holding the contract sit in Procurement: Organizational well-being chooses benefits, well-being and outplacement providers (Human Resources 18); the outside auditor is chosen in Governance and ordered through Procurement (Strategy & Governance 8). Otherwise the corporation's supplier is chosen here (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`). Settles `mgmt.undecided.outside-provider-choice-owner`, no longer used here (confirm-apply, point 16, 10 December 2026).
9. Where a recorded decision gives the choice of an outside provider to the domain that has the need, the choice is that domain's and Procurement sources, contracts and holds the contract: Organizational well-being chooses benefits, well-being and outplacement providers (Human Resources 18); the outside auditor is chosen in Governance and ordered through Procurement (Strategy & Governance 8). Otherwise the corporation's supplier is chosen here (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`). Settles `mgmt.undecided.outside-provider-choice-owner`, no longer used here (confirm-apply, point 16, 10 December 2026).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A supplier is to be sourced and no need has been stated | `mgmt.not-ready.purchase-need-not-stated` | Nothing is asked of any supplier | State the need |
| A choice is to be proposed and no supplier has given a quote or proposal | `mgmt.not-ready.no-quote-or-proposal-received` | No choice is proposed | Asks suppliers for quotes or proposals, or waits for them |
| *Proposed.* The chosen supplier is asked for and the Corporate buyer has approved no choice | `mgmt.not-ready.supplier-choice-not-approved` | No supplier is the chosen supplier (guarantee 2) | Takes the proposed choice to approval |
| *Proposed.* The Corporate buyer declines the proposed choice | `mgmt.declined.supplier-choice-not-accepted` | The choice does not stand; no supplier is chosen | Changes the proposal, or asks for further quotes, and proposes again |
| The purchase is a Product Team's own | `mgmt.not-permitted.product-team-own-purchase` | No supplier is chosen in Procurement (guarantee 6) | The Product Team chooses its own supplier within its limits |
| The vendor is one every product depends on and the Technical Team has not evaluated and recommended it | `mgmt.not-permitted.shared-vendor-not-evaluated-by-technical-team` (replaces `mgmt.not-permitted.shared-vendor-selected-in-technical-team`) | No supplier is chosen in Procurement (guarantee 5) | Takes the need to the Technical Team's Component sourcing for evaluation |
| *Proposed.* A choice is asked about and none has been proposed for the need | `mgmt.not-found.supplier-choice-not-found` | Nothing is returned | Checks the need asked about |
| *Proposed.* A need arrives from another domain and no agreed message carries it | `mgmt.undecided.purchase-need-handover-not-agreed` | Open | Stops and raises the open question (open question 1) |
| A chosen supplier is to be contracted and a vendor check has not been made or has failed | `mgmt.not-ready.vendor-checks-not-passed` | Nothing is signed, integrated or added to the reusable set; the need returns to selection (guarantee 7) | Makes the missing check, or chooses another supplier |
| *Proposed.* It is needed what a choice is measured against, or how many quotes are required | `mgmt.undecided.supplier-selection-criteria` | Open | Stops and raises the open question (entry, open question 5) |
| *Proposed.* Nobody has confirmed the need and the budget, and no rule says whether that is required before sourcing | `mgmt.undecided.purchase-without-confirmed-budget` | Open | Stops and raises the open question |
| *Proposed.* No supplier answers, or none can meet the need | `mgmt.provider-unavailable.no-supplier-offer` | No supplier is chosen | Open |
| *Proposed.* The need is withdrawn | `mgmt.withdrawn.purchase-need-withdrawn` | No supplier is chosen for it; a choice already approved: Open | Open |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement` (points 1 and 2): precondition 2, guarantee 6 and the first not-permitted error.
- Management domain map, Decisions from review, "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?" (no catalog entry): guarantee 5.
- "Personal data stays inside this domain" (Management context map, Human Resources; no catalog entry): guarantee 4.
- External parties connect through an anti-corruption layer (Management context map; no catalog rule): the supplier rows in Inputs and Outputs.

## Related capabilities

Edges to other capabilities of `mgmt:journey/benefits-programme-renewal` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate purchasing (`mgmt:capability/corporate-purchasing`) | requires | Vendor sourcing and selection | Its precondition 3 ("A supplier to order from has been chosen") holds only because this capability produced the chosen supplier (corporate purchasing contract; stage 3 before stage 4). The edge starts at corporate purchasing; reported in this run's notes |
| Obligations register publication (`mgmt:capability/obligations-register-publication`) | precedes | Vendor sourcing and selection | Order of the journey only (stage 2, then stage 3). No source makes the published obligations a condition of a choice |
| Vendor sourcing and selection | precedes | Corporate vendor management (`mgmt:capability/corporate-vendor-management`) | Order of the journey (stage 3, then stage 4); when the vendor relationship starts is open, so no `requires` is reported |
| Vendor sourcing and selection | requires | Workplace technology planning (`mgmt:capability/workplace-technology-planning`) | Outside this journey (*Introducing, running and retiring an internal system*): Shared Operations 12, the owning function states and accepts an internal system's or device's requirements before sourcing (Management `decisions-steward-survey.md`; graph edge) |

Benefits programme design (`mgmt:capability/benefits-programme-design`) is in the same stage. No source shows whether the two run side by side or one follows the other, the provider is chosen in Organizational well-being (Human Resources 18); no source orders the two capabilities, so no edge is reported.

## Links

- Capability entry: [`../capabilities/vendor-sourcing-and-selection.md`](../capabilities/vendor-sourcing-and-selection.md)
- Specification: [`../specifications/vendor-sourcing-and-selection.feature`](../specifications/vendor-sourcing-and-selection.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md)
- Decisions: Management domain map, Decisions from review: "Who runs workplace technology and buys for the corporation?"; "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"
- Cross-domain contracts it relies on: none. Suppliers connect to Procurement as an external party ("Quotes, orders, renewals"); no contract for that link exists. The Technical Team's row "Selection of vendors every product depends on" is the Technical Team's to write.

## Open questions

1. A need from any other Management domain reaches Procurement with no context-map row.
2. The checks are decided to be conditions of signature (Shared Operations 6; needs agreement from `bss-data-management-security`, `bss-procurement-advisory` and `bss-legal`). The proposed supplier reaches Compliance, and the sanctions result comes back, on the row "Proposed supplier for sanctions screening; result back"; the security and privacy results come as advice (mgmt-073).
3. Decided (Human Resources 18): Organizational well-being chooses a benefits, well-being or outplacement provider, and Procurement sources, contracts and holds the contract (guarantee 9). Still open: what the Corporate buyer's approval of a choice means for a provider another domain chooses (whether it is only a record of that domain's choice), and how the need reaches Procurement (open question 1). Needs agreement from `mgmt-human-resources`.
4. Guarantee 2 rests on a proposed scenario, not on a recorded decision; whether the approval of the choice and of the order are one approval or two is open (entry, open question 6).
5. What follows when no supplier answers, or the need is withdrawn after a choice was approved: no rule is recorded.
6. Answered (conflict 22; open points 2 and 4): the Technical Team recommends the vendor and Procurement confirms the vendor checks and contracts with it (guarantee 5); supplier risk covers the corporation's own purchases and the vendors every product depends on, and Procurement produces the result (guarantee 7).
