---
id: mgmt:catalog/contract/corporate-purchasing
status: accepted
steward: mgmt:role/corporate-buyer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/corporate-purchasing
graph_nodes: [mgmt:capability/corporate-purchasing]
sources:
  - mgmt:catalog/capability/corporate-purchasing
  - mgmt:catalog/specification/corporate-purchasing
  - mgmt:catalog/policy/corporate-buying-sits-in-procurement
  - mgmt:catalog/policy/workplace-technology-within-security-and-access-policies
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 13)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 15)
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations other 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 18)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-074)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-056)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-065)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-39, mgmt3-079; P-31, mgmt3-075; R-14, R-19)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-037, mgmt4-038, mgmt4-044)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-005, mgmt5-017)
---

# Corporate purchasing: capability contract

Promises a Management Team subdomain that needs something bought for the corporation that an approved order is placed with the supplier and the purchase is passed to Payables for payment, and that no order is placed, and no money committed, without the approval.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a purchase | What is to be bought for the corporation, and for which subdomain. Never a fact about a person ("Personal data stays inside this domain", context map, Human Resources) | The subdomain that has the need: Workplace technology & support (devices and software); Organizational well-being (the benefits, well-being and outplacement providers it chooses, Human Resources 4 and 18); Disputes & claims (outside counsel it instructs, Risk & Compliance 14); Governance (the outside auditor it chooses, Strategy & Governance 8); Capital planning (outside counsel for a financing, instructed through `mgmt:capability/financing-counsel-instruction`, which triggers this capability: mgmt-056); Compliance (the outside investigator of fraud implicating the Financial controller, engaged here and instructed by Compliance through `mgmt:capability/controller-fraud-outside-investigation`: mgmt-065). Rows carry the need from Organizational well-being, Employment & separation, Disputes & claims, Governance and the three Finance & Investor Relations subdomains; Compliance's need (mgmt-065) has no row (open question 1) | no | always |
| The vendor checks' clearance | That the supplier has cleared the security, privacy and sanctions checks (Finance & Investor Relations other 18; Shared Operations 6) | Vendor sourcing and selection (Procurement, same domain) | no | always |
| The engagement of the outside employee relations investigator | That an outside firm is to be engaged because every holder of the employee relations investigator role is the subject of a complaint or named in it; never the complaint, its subject or the findings (fifth open register, mgmt5-017; R-02) | Employment & separation, at stage 2 of `mgmt:journey/management-member-complaint-investigation`, on the row "Employment & separation \| Procurement" | no | when the stage-2 check finds no eligible investigator |
| The chosen supplier | Which supplier the order goes to | Procurement (vendor sourcing and selection, `mgmt:capability/vendor-sourcing-and-selection`) | no | always. Open: whether it is chosen in the same journey stage (entry, open question 2) |
| The recorded capital decision | That spending on the purchase has been decided (Shared Operations 9) | Team budget & profit-share allocation for routine spending; the board through Board reporting for larger items. Both reach Procurement on their context-map rows (Team budget & profit-share allocation; Governance, for the board's decision). Not for the Management Team's own team purchase, which is recorded in Team spending decisions, not here (fifth open register, mgmt5-005) | no | always. Routine: an item in the board-approved annual budget. To the board: anything outside it, any single commitment above 5% of the annual operating budget, and any commitment longer than 12 months (The Board, P-39, mgmt3-079, third open register) |
| The requester's confirmation of receipt | That what was ordered was received | The subdomain that has the need (Shared Operations 9); one row to Payables, "Confirmation of receipt before an invoice is payable", from each Management subdomain that raises a corporate purchase: Workplace technology & support, Organizational well-being, Disputes & claims and Governance, and any subdomain that later raises purchases (mgmt-074, 9 December 2026) | no | before payment |
| *Proposed.* That a contract with the supplier is in force | A fact about the purchase | Open: contract drafting and signature sit with Business Support's Legal and, above delegated limits, Governance (*Buying for the corporation*, stage 3; candidate) | no | Open: when a purchase needs one is not recorded |
| The limit for outside buying | Delegated limits (Management glossary) | Governance | no | Never, for a purchase for the corporation: P-31's team limit (one purchase up to 10% of the team's approved yearly budget, with an upper dollar cap the Management Team sets at the first operating budget, K-18) does not bind the corporation's own purchases; P-39 governs them (fourth open register, mgmt4-037; see the note under precondition 4) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The order | What the corporation orders from the supplier | Suppliers (external party; context map, "Quotes, orders, renewals") | no |
| The purchase for payment | That a purchase has been made for the corporation, to be paid, with the clearance of the vendor checks (Finance & Investor Relations other 18) | Payables (context map, "Purchases for payment") | no |
| That the order is placed | A fact about the need | The subdomain that has the need; for devices and software, Workplace technology & support (context map, "Devices and software") | no |
| *Proposed.* The declined order | That the order was declined at approval | The subdomain that has the need | no |

## Preconditions

1. A need for a purchase for the corporation has been stated by a Management Team subdomain or the workplace technology plan (trigger of `mgmt:journey/corporate-purchase`; in `mgmt:journey/collective-separation`, the need for an outside outplacement provider, `mgmt:capability/outplacement-support`).
2. The purchase is for the corporation and not a Product Team's own (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`, points 1 and 2).
3. A supplier to order from has been chosen (`mgmt:capability/vendor-sourcing-and-selection`; *Buying for the corporation*, stage 2 before stage 4; specification, first scenario).
4. A capital decision covering the purchase has been recorded: in Team budget & profit-share allocation for routine spending, by the board through Board reporting for larger items (Shared Operations 9; "Nothing is bought before a capital decision is recorded"). Routine spending is an item in the board-approved annual budget; the board decides anything outside it, any single commitment above 5% of the annual operating budget, and any commitment longer than 12 months (The Board, P-39, mgmt3-079; "Spending outside the budget, above 5% or longer than 12 months goes to the board").

   *Note (fourth open register, mgmt4-037; closes conflict C22):* The team limits of P-31 do not apply to purchases for the corporation; P-39 sets when such a purchase goes to the board. A purchase for the corporation is one charged to the corporate lines of the board-approved annual budget (P-39). A purchase the Management Team makes as a team, for its own working needs and from its own team budget, is bound by P-31 as for every team (P-05). The board-approved annual budget is the Management Team's own annual operating budget set in `mgmt:capability/operating-budget-planning` and approved by the board each year; it includes the corporation's own capital spending, and P-39's 5% is taken of its total (mgmt4-044).

## Guarantees

1. An approved order is placed with the supplier for the corporation ("An approved order is placed for the corporation and passed on for payment").
2. No order is placed, and nothing is passed for payment, before the Corporate buyer has approved it; a declined order is not placed ("No order is placed before the Corporate buyer has approved it"). The approval stays beside the recorded capital decision (fourth open register, mgmt4-038).
3. Every order placed is passed to Payables for payment, and Procurement pays nothing itself ("An approved order is placed for the corporation and passed on for payment"; policy, point 3).
4. The subdomain that has the need is told that the order is placed; for devices and software that is Workplace technology & support ("Workplace devices and company software are bought through Procurement").
5. A Product Team's own purchase is never placed here, and neither is the Business Support Team's own purchase, which it places and confirms against its operating budget as a Product Team does (Team Management 12, Business Support; "A Product Team's own purchase is not placed in Procurement"; "The Business Support Team's own purchase is not corporate buying").
6. A need that comes from Human Resources is ordered without any fact about a person passing through Procurement ("An outside outplacement provider is ordered for a collective separation").
7. No order is prepared without a recorded capital decision (precondition 4; Shared Operations 9).
8. A purchase passed to Payables is payable only once the requester has confirmed receipt; invoice matching stays in Payables (Shared Operations 9; "A purchase is payable only after the requester confirms receipt").
9. Anything the corporation or more than one team uses (shared components, AI model accounts, security tests) is bought here and its contract held in Procurement; the Technical Team's build-or-buy outcome is a recommendation, and teams reach a shared component's evaluation by a service request (Shared Operations 7; Go-to-Market 18, Product Team; "Something more than one team uses is bought by Procurement").
10. A licence a joiner needs is bought when joiner and leaver setup asks for it, and set-up waits for it (Shared Operations 13; "A missing licence for a joiner is bought before set-up continues").
11. When an AI agent works with no person present, a person confirms each effect that reaches outside, such as placing an order or a payment; otherwise the agent acts within the limits of the approved offering (Shared Operations 15).
12. The purchase waits on the security, privacy and sanctions checks of the supplier, and the purchase for payment carries their clearance to Payables, which pays only a purchase that has cleared them (Finance & Investor Relations other 18; "A purchase waits on the vendor checks and carries their clearance to Payables").
13. Benefits, well-being and outplacement providers that Organizational well-being chooses are sourced, contracted and held here, and engaged in advance, not at the time of a departure (Human Resources 4 and 18; "Outside providers chosen by Human Resources are engaged in advance").
14. The outside employee relations investigator is engaged through this capability as a corporate purchase when Employment & separation asks for it; the findings go to the deciding role only and never pass through Procurement (fifth open register, mgmt5-017; R-02). Outside counsel that Disputes & claims instructs, for a dispute or an inquiry, is engaged through this capability (Risk & Compliance 14; "Outside counsel is engaged for Disputes & claims").
15. The outside auditor Governance chooses is ordered here; the choice is not made here (Strategy & Governance 8; "The outside auditor Governance chooses is ordered here").
16. Financing counsel is engaged through this capability as a purchase of an outside service, always, and one Finance & Investor Relations subdomain is named and recorded on each engagement as the instructing subdomain: New investor relations (a raise from new investors), Capital planning (a credit facility or other planned capital with no investor audience) or Existing investor relations (matters with existing shareholders); Finance & Investor Relations decides which applies. The instructing role follows the kind of financing: the Investor relations officer for a raise from new investors and for shareholder matters, the Treasurer for a credit facility or other planned capital (The Board, R-14, mgmt3-091); counsel itself holds the candidate role Outside financing counsel, an outside firm engaged through Corporate purchasing (The Board, R-19, mgmt3-096). Finance & Investor Relations decides what counsel is needed; Procurement does not choose the legal strategy or see privileged content; Legal advises and does not instruct; the vendor checks apply in proportion and an urgent engagement is not gated. A financing that becomes a dispute is handed to Disputes & claims, and one that becomes a regulator inquiry is led by Compliance, the instructing subdomain supplying facts and records. The engagement stays on Procurement's Suppliers row; the instructing subdomain's own two-way link to External legal counsel carries the instructions and the advice, drafts and filings, not this capability (leftover L5; conflict 26; open point 5; "Financing counsel is engaged through corporate purchasing and names one instructing subdomain").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An order is asked for and no need has been stated | `mgmt.not-ready.purchase-need-not-stated` | No order is prepared | State the need |
| No supplier has been chosen | `mgmt.not-ready.supplier-not-chosen` | No order is prepared | Have a supplier chosen (vendor sourcing and selection) |
| The order is to be placed and the Corporate buyer has not approved it | `mgmt.not-ready.purchase-order-not-approved` | No order is placed; nothing is passed to Payables | Take the order to approval |
| *Proposed.* The Corporate buyer declines the order | `mgmt.declined.purchase-order-not-accepted` | The order does not stand; no money is committed | Change the need or the order and propose it again |
| The purchase is a Product Team's own, or the Business Support Team's own | `mgmt.not-permitted.product-team-own-purchase` (its meaning names Product Teams only; to be widened to the Business Support Team, Team Management 12) | No order is placed in Procurement | The team places its own order within its limits or operating budget |
| *Proposed.* A need arrives from another domain and no agreed message carries it (no context-map row) | `mgmt.undecided.purchase-need-handover-not-agreed` | Open | Stops and raises the open question (open question 1) |
| No capital decision covering the purchase has been recorded | `mgmt.not-ready.capital-decision-not-recorded` | No order is prepared (guarantee 7) | Waits for the decision in Team budget & profit-share allocation or, for a larger item, the board |
| The supplier has not cleared the security, privacy or sanctions check | `mgmt.not-ready.vendor-checks-not-passed` | No order is placed and nothing is passed to Payables (guarantee 12) | Returns to vendor sourcing and selection |
| Payment is asked for and the requester has not confirmed receipt | `mgmt.not-ready.receipt-not-confirmed` | Nothing is payable (guarantee 8) | The requester confirms receipt |
| *Proposed.* The purchase may need a contract and a signature first, and the delegated signature limits are not defined | `mgmt.undecided.purchase-contract-and-signature` | Open | Stops and raises the open question |
| *Proposed.* Financing counsel is to be engaged and no instructing Finance & Investor Relations subdomain is named on the engagement | `mgmt.not-ready.purchase-need-not-stated` | No order is prepared (guarantee 16) | Finance & Investor Relations names the one instructing subdomain, and states the need |
| *Proposed.* The supplier does not confirm the order, or cannot deliver | `mgmt.provider-unavailable.supplier-order-not-confirmed` | Open | Open (entry, open question 7) |
| *Proposed.* The need is withdrawn | `mgmt.withdrawn.purchase-need-withdrawn` | Before the order is placed: no order is placed. After: Open | Open (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: precondition 2, guarantees 3 and 5, and the not-permitted error.
- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies` (point 3): guarantee 4.
- "Personal data stays inside this domain" (context map, Human Resources; no catalog entry): guarantee 6.

## Related capabilities

Edges to other capabilities in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate purchasing | requires | Vendor sourcing and selection (`mgmt:capability/vendor-sourcing-and-selection`) | Precondition 3: a supplier to order from has been chosen (graph basis: this contract, precondition 3; journey map, *Choosing and renewing the benefits programme*, stages 3 and 4) |
| Corporate purchasing | requires | Corporate capital spending planning (`mgmt:capability/corporate-capital-spending-planning`) | The recorded capital decision is what this capability waits for (graph basis: Shared Operations 9) |
| Outplacement support (`mgmt:capability/outplacement-support`) | requires | Corporate purchasing | Nobody is handed over unless a provider has been contracted through Procurement (graph basis: `mgmt:catalog/contract/outplacement-support`, precondition 2) |
| Supplier invoice processing (`mgmt:capability/supplier-invoice-processing`) | requires | Corporate purchasing | An invoice of the corporation can be matched only to a purchase passed on for payment (graph basis: `procurement-to-payables-purchases-for-payment`) |
| Outside auditor arrangement (`mgmt:capability/outside-auditor-arrangement`) | requires | Corporate purchasing | The outside auditor is ordered through Procurement (graph basis: Strategy & Governance 8) |
| Controller fraud outside investigation (`mgmt:capability/controller-fraud-outside-investigation`) | requires | Corporate purchasing | The investigator is engaged before it is instructed (graph basis: open register, mgmt-065) |
| Outside counsel instruction (`mgmt:capability/outside-counsel-instruction`) | triggers | Corporate purchasing | Counsel is engaged through Corporate purchasing (graph basis: Risk & Compliance 14) |
| Joiner and leaver setup (`mgmt:capability/joiner-and-leaver-setup`) | triggers | Corporate purchasing | A missing licence starts a corporate purchase, and set-up waits for it (graph basis: Shared Operations 13) |
| Financing counsel instruction (`mgmt:capability/financing-counsel-instruction`) | triggers | Corporate purchasing | Financing counsel is engaged through Corporate purchasing (graph basis: open register, mgmt-056) |

Outplacement support (`mgmt:capability/outplacement-support`) starts this capability in stage 7 when an outside provider is needed (graph: "contracting of any outside outplacement provider"). That edge, *Outplacement support requires Corporate purchasing*, starts at the other capability and belongs in its contract; it is reported in this run's notes so that it is not lost. No source shows an order between this capability and Well-being programmes (same stage) or Offboarding (stage 8), so none is reported.

## Links

- Capability entry: [`../capabilities/corporate-purchasing.md`](../capabilities/corporate-purchasing.md)
- Specification: [`../specifications/corporate-purchasing.feature`](../specifications/corporate-purchasing.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md), [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review: "Who runs workplace technology and buys for the corporation?"; "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"
- Cross-domain contracts it relies on: [`procurement-to-payables-purchases-for-payment`](procurement-to-payables-purchases-for-payment.md)

## Open questions

1. Rows carry the need from Organizational well-being, Employment & separation, Disputes & claims, Governance and the three Finance & Investor Relations subdomains; Compliance's need (mgmt-065) has no row. The link to Workplace technology & support is inside Shared Operations and has a row.
2. A recorded capital decision is required before every order (Shared Operations 9). The line between routine and larger spending is set (The Board, P-39, third open register: outside the board-approved annual budget, above 5% of the annual operating budget for one commitment, or longer than 12 months goes to the board). Settled (fourth open register, mgmt4-038): this approval remains beside the recorded capital decision. The capital decision allows the spending; this approval accepts the order and the supplier.
3. How the approval of the outplacement arrangement "for each departure" (Outplacement support, candidate) relates to the approval of the order (entry, open question 3).
4. What the purchase for payment must carry so that Payables can match an invoice (cross-domain contract, open questions). Receipt is confirmed by the requester (Shared Operations 9); whether the confirmation travels with the purchase for payment or on its own is to be agreed with `mgmt-finance-investor-relations`.
5. Settled (fourth open register, mgmt4-038): guarantee 2's approval stays beside the recorded capital decision.
6. The contract covers placing the order only. Renewals, which the Suppliers row also names, sit in renewal and licence tracking and are not covered.
