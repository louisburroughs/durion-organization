---
id: mgmt:catalog/contract/corporate-purchasing
status: draft
steward: TBD
version: 0.1.0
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
---

# Corporate purchasing: capability contract

Promises a Management Team subdomain that needs something bought for the corporation that an approved order is placed with the supplier and the purchase is passed to Payables for payment, and that no order is placed, and no money committed, without the approval.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a purchase | What is to be bought for the corporation, and for which subdomain. Never a fact about a person ("Personal data stays inside this domain", context map, Human Resources) | The subdomain that has the need: Workplace technology & support (devices and software); in the collective separation journey, Employment & separation (an outside outplacement provider; no context-map row carries it, open question 1) | no | always |
| The chosen supplier | Which supplier the order goes to | Procurement (vendor sourcing and selection, `mgmt:capability/vendor-sourcing-and-selection`) | no | always. Open: whether it is chosen in the same journey stage (entry, open question 2) |
| The recorded capital decision | That spending on the purchase has been decided (Shared Operations 9) | Team budget & profit-share allocation for routine spending; the board through Board reporting for larger items. Open: no context-map row carries either to Procurement | no | always. The amount that separates routine from larger is parked (#659) |
| The requester's confirmation of receipt | That what was ordered was received | The subdomain that has the need (Shared Operations 9) | no | before payment |
| That a contract with the supplier is in force | A fact about the purchase | Open: contract drafting and signature sit with Business Support's Legal and, above delegated limits, Governance (*Buying for the corporation*, stage 3; candidate) | no | Open: when a purchase needs one is not recorded |
| The limit for outside buying | Delegated limits (Management glossary) | Governance | no | Open: not yet defined, and whether it binds the corporation's own purchases is not recorded |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The order | What the corporation orders from the supplier | Suppliers (external party; context map, "Quotes, orders, renewals") | no |
| The purchase for payment | That a purchase has been made for the corporation, to be paid | Payables (context map, "Purchases for payment") | no |
| That the order is placed | A fact about the need | The subdomain that has the need; for devices and software, Workplace technology & support (context map, "Devices and software") | no |
| The declined order | That the order was declined at approval | The subdomain that has the need | no |

## Preconditions

1. A need for a purchase for the corporation has been stated by a Management Team subdomain or the workplace technology plan (trigger of `mgmt:journey/corporate-purchase`; in `mgmt:journey/collective-separation`, the need for an outside outplacement provider, `mgmt:capability/outplacement-support`).
2. The purchase is for the corporation and not a Product Team's own (`mgmt:catalog/policy/corporate-buying-sits-in-procurement`, points 1 and 2).
3. A supplier to order from has been chosen (`mgmt:capability/vendor-sourcing-and-selection`; *Buying for the corporation*, stage 2 before stage 4; specification, first scenario).
4. A capital decision covering the purchase has been recorded: in Team budget & profit-share allocation for routine spending, by the board through Board reporting for larger items (Shared Operations 9; "Nothing is bought before a capital decision is recorded").

## Guarantees

1. An approved order is placed with the supplier for the corporation ("An approved order is placed for the corporation and passed on for payment").
2. No order is placed, and nothing is passed for payment, before the Corporate buyer has approved it; a declined order is not placed ("No order is placed before the Corporate buyer has approved it"). Rests on the capability's candidate mode.
3. Every order placed is passed to Payables for payment, and Procurement pays nothing itself ("An approved order is placed for the corporation and passed on for payment"; policy, point 3).
4. The subdomain that has the need is told that the order is placed; for devices and software that is Workplace technology & support ("Workplace devices and company software are bought through Procurement").
5. A Product Team's own purchase is never placed here ("A Product Team's own purchase is not placed in Procurement").
6. A need that comes from Human Resources is ordered without any fact about a person passing through Procurement ("An outside outplacement provider is ordered for a collective separation").
7. No order is prepared without a recorded capital decision (precondition 4; Shared Operations 9).
8. A purchase passed to Payables is payable only once the requester has confirmed receipt; invoice matching stays in Payables (Shared Operations 9; "A purchase is payable only after the requester confirms receipt").
9. Anything the corporation or more than one team uses (shared components, AI model accounts, security tests) is bought here and its contract held in Procurement; the Technical Team's build-or-buy outcome is a recommendation (Shared Operations 7; "Something more than one team uses is bought by Procurement").
10. A licence a joiner needs is bought when joiner and leaver setup asks for it, and set-up waits for it (Shared Operations 13; "A missing licence for a joiner is bought before set-up continues").
11. When an AI agent works with no person present, a person confirms each effect that reaches outside, such as placing an order or a payment; otherwise the agent acts within the limits of the approved offering (Shared Operations 15).

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An order is asked for and no need has been stated | `mgmt.not-ready.purchase-need-not-stated` | No order is prepared | State the need |
| No supplier has been chosen | `mgmt.not-ready.supplier-not-chosen` | No order is prepared | Have a supplier chosen (vendor sourcing and selection) |
| The order is to be placed and the Corporate buyer has not approved it | `mgmt.not-ready.purchase-order-not-approved` | No order is placed; nothing is passed to Payables | Take the order to approval |
| The Corporate buyer declines the order | `mgmt.declined.purchase-order-not-accepted` | The order does not stand; no money is committed | Change the need or the order and propose it again |
| The purchase is a Product Team's own | `mgmt.not-permitted.product-team-own-purchase` | No order is placed in Procurement | The Product Team places its own order within its limits |
| A need arrives from another domain and no agreed message carries it (no context-map row) | `mgmt.undecided.purchase-need-handover-not-agreed` | Open | Stops and raises the open question (open question 1) |
| No capital decision covering the purchase has been recorded | mgmt.not-ready.capital-decision-not-recorded (new, to be defined in errors.md) | No order is prepared (guarantee 7) | Waits for the decision in Team budget & profit-share allocation or, for a larger item, the board |
| Payment is asked for and the requester has not confirmed receipt | mgmt.not-ready.receipt-not-confirmed (new, to be defined in errors.md) | Nothing is payable (guarantee 8) | The requester confirms receipt |
| It is needed whether a purchase is routine or larger | `mgmt.undecided.purchase-without-confirmed-budget` | No order is prepared without a recorded capital decision (guarantee 7) | Stops and raises the parked question (#659) |
| The purchase may need a contract and a signature first, and the delegated signature limits are not defined | `mgmt.undecided.purchase-contract-and-signature` | Open | Stops and raises the open question |
| It is asked whether the purchase is within the limit for outside buying, or what happens above it | `mgmt.undecided.outside-buying-limit-not-defined` | The order still needs the Corporate buyer's approval (guarantee 2) | Stops and raises the open question with Governance |
| The supplier does not confirm the order, or cannot deliver | `mgmt.provider-unavailable.supplier-order-not-confirmed` | Open | Open (entry, open question 7) |
| The need is withdrawn | `mgmt.withdrawn.purchase-need-withdrawn` | Before the order is placed: no order is placed. After: Open | Open (entry, open question 7) |

## Rules enforced

- `mgmt:catalog/policy/corporate-buying-sits-in-procurement`: precondition 2, guarantees 3 and 5, and the not-permitted error.
- `mgmt:catalog/policy/workplace-technology-within-security-and-access-policies` (point 3): guarantee 4.
- "Personal data stays inside this domain" (context map, Human Resources; no catalog entry): guarantee 6.

## Related capabilities

Edges to other capabilities of `mgmt:journey/collective-separation` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Corporate purchasing | (none from this side) | | |

Outplacement support (`mgmt:capability/outplacement-support`) starts this capability in stage 7 when an outside provider is needed (graph: "contracting of any outside outplacement provider"). That edge, *Outplacement support triggers Corporate purchasing*, starts at the other capability and belongs in its contract; it is reported in this run's notes so that it is not lost. No source shows an order between this capability and Well-being programmes (same stage) or Offboarding (stage 8), so none is reported.

## Links

- Capability entry: [`../capabilities/corporate-purchasing.md`](../capabilities/corporate-purchasing.md)
- Specification: [`../specifications/corporate-purchasing.feature`](../specifications/corporate-purchasing.feature)
- Rules: [`../policies/corporate-buying-sits-in-procurement.md`](../policies/corporate-buying-sits-in-procurement.md), [`../policies/workplace-technology-within-security-and-access-policies.md`](../policies/workplace-technology-within-security-and-access-policies.md)
- Decisions: Management domain map, Decisions from review: "Who runs workplace technology and buys for the corporation?"; "Who holds the contract and owns the relationship with a vendor every product depends on, such as the billing provider?"
- Cross-domain contracts it relies on: [`procurement-to-payables-purchases-for-payment`](procurement-to-payables-purchases-for-payment.md)

## Open questions

1. A need from Employment & separation (outplacement), and from any other Management domain, reaches Procurement with no context-map row. The link to Workplace technology & support is inside Shared Operations and has a row.
2. A recorded capital decision is required before every order (Shared Operations 9). Still open: whether the Corporate buyer's approval remains a second approval, the amount that separates routine from larger spending (parked, #659), and the context-map rows that carry the decision from Team budget & profit-share allocation and from Board reporting to Procurement (entry, open question 1).
3. How the approval of the outplacement arrangement "for each departure" (Outplacement support, candidate) relates to the approval of the order (entry, open question 3).
4. What the purchase for payment must carry so that Payables can match an invoice (cross-domain contract, open questions). Receipt is confirmed by the requester (Shared Operations 9); whether the confirmation travels with the purchase for payment or on its own is to be agreed with `mgmt-finance-investor-relations`.
5. Guarantee 2 rests on a candidate mode whose own reason ends "until buying limits are defined": what replaces it then is not recorded.
6. The contract covers placing the order only. Renewals, which the Suppliers row also names, sit in renewal and licence tracking and are not covered.
