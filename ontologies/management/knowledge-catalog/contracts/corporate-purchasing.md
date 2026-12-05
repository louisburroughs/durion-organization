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
---

# Corporate purchasing: capability contract

Promises a Management Team subdomain that needs something bought for the corporation that an approved order is placed with the supplier and the purchase is passed to Payables for payment, and that no order is placed, and no money committed, without the approval.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The need for a purchase | What is to be bought for the corporation, and for which subdomain. Never a fact about a person ("Personal data stays inside this domain", context map, Human Resources) | The subdomain that has the need: Workplace technology & support (devices and software); in the collective separation journey, Employment & separation (an outside outplacement provider; no context-map row carries it, open question 1) | no | always |
| The chosen supplier | Which supplier the order goes to | Procurement (vendor sourcing and selection, `mgmt:capability/vendor-sourcing-and-selection`) | no | always. Open: whether it is chosen in the same journey stage (entry, open question 2) |
| That the need and budget are confirmed | A fact about the purchase | Team budget & profit-share allocation (*Buying for the corporation*, stage 1; candidate) | no | Open (open question 2) |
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

## Guarantees

1. An approved order is placed with the supplier for the corporation ("An approved order is placed for the corporation and passed on for payment").
2. No order is placed, and nothing is passed for payment, before the Corporate buyer has approved it; a declined order is not placed ("No order is placed before the Corporate buyer has approved it"). Rests on the capability's candidate mode.
3. Every order placed is passed to Payables for payment, and Procurement pays nothing itself ("An approved order is placed for the corporation and passed on for payment"; policy, point 3).
4. The subdomain that has the need is told that the order is placed; for devices and software that is Workplace technology & support ("Workplace devices and company software are bought through Procurement").
5. A Product Team's own purchase is never placed here ("A Product Team's own purchase is not placed in Procurement").
6. A need that comes from Human Resources is ordered without any fact about a person passing through Procurement ("An outside outplacement provider is ordered for a collective separation").

## Error behaviour

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| An order is asked for and no need has been stated | `mgmt.not-ready.purchase-need-not-stated` | No order is prepared | State the need |
| No supplier has been chosen | `mgmt.not-ready.supplier-not-chosen` | No order is prepared | Have a supplier chosen (vendor sourcing and selection) |
| The order is to be placed and the Corporate buyer has not approved it | `mgmt.not-ready.purchase-order-not-approved` | No order is placed; nothing is passed to Payables | Take the order to approval |
| The Corporate buyer declines the order | `mgmt.declined.purchase-order-not-accepted` | The order does not stand; no money is committed | Change the need or the order and propose it again |
| The purchase is a Product Team's own | `mgmt.not-permitted.product-team-own-purchase` | No order is placed in Procurement | The Product Team places its own order within its limits |
| A need arrives from another domain and no agreed message carries it (no context-map row) | `mgmt.undecided.purchase-need-handover-not-agreed` | Open | Stops and raises the open question (open question 1) |
| Nobody has confirmed the need and the budget, and no rule says whether that is required | `mgmt.undecided.purchase-without-confirmed-budget` | Open | Stops and raises the open question (open question 2) |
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
2. Whether the confirmation of need and budget (Team budget & profit-share allocation) is required before every order, and whether it and the Corporate buyer's approval are one approval or two (entry, open question 1).
3. How the approval of the outplacement arrangement "for each departure" (Outplacement support, candidate) relates to the approval of the order (entry, open question 3).
4. What the purchase for payment must carry so that Payables can match an invoice and know the goods or services were received (cross-domain contract, open questions).
5. Guarantee 2 rests on a candidate mode whose own reason ends "until buying limits are defined": what replaces it then is not recorded.
6. The contract covers placing the order only. Renewals, which the Suppliers row also names, sit in renewal and licence tracking and are not covered.
