---
id: pt:catalog/contract/purchasing-outside-services-to-payables-purchases-for-payment
status: accepted
steward: pt:role/team-purchasing-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: pt:subdomain/purchasing-outside-services
  to: mgmt:subdomain/payables
  carries: purchases for payment
  maps: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md]
graph_nodes: [pt:subdomain/purchasing-outside-services, mgmt:subdomain/payables]
sources: [ontologies/product-team/domain-models/context-map.md, ontologies/management/domain-models/context-map.md, ontologies/product-team/domain-models/domain-map.md, pt:catalog/capability/purchase-submission-for-payment, pt:catalog/specification/purchase-submission-for-payment, mgmt:catalog/contract/team-purchase-payment, mgmt:catalog/policy/corporate-buying-sits-in-procurement, ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-15), ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-024)]
---

# Purchasing & outside services to Payables, purchases for payment: cross-domain contract

Promises Payables that a purchase a Product Team passes on is one the team made within its limits and has confirmed as received, so that the supplier can be paid; and promises the team that what it passes on is paid as bought, not weighed again.

## Context-map link realized

- Product Team context map, Management Team: "Purchasing & outside services | purchases for payment | Out to the Management Team" (`ontologies/product-team/domain-models/context-map.md`).
- Management context map, Product Teams: "Product Teams | Payables | Purchases the team has made within its limits, or above them with the Management Team's recorded decision, for payment (Q-024) | Into the Management Team" (`ontologies/management/domain-models/context-map.md`).

The two maps word what crosses differently. The front matter copies the Product Team's row; neither wording is chosen over the other (open question 1).

## Owner

Purchasing & outside services (Product Team, Finance) owns the meaning of what is exposed: the purchase the team made and received. Payables (Management Team, Finance & Investor Relations) receives it and pays. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The purchase for payment | That the team made a purchase within its limits, or above them with the Management Team's recorded decision (Q-024; C-15): from which supplier, for what amount, for which team | *Proposed:* no by kind; yes where the supplier is an individual. Held in Purchasing & outside services, and in Payables once handed over | When receipt is confirmed (`pt:catalog/contract/purchase-submission-for-payment`, precondition 2). *Proposed:* Open: payment due before receipt (question 3) |
| *Proposed.* That what was ordered was received | The confirmation of receipt | no | With the purchase |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| *Proposed.* What became of the purchase | Whether it is waiting, paid or stopped | no | Open: both maps show the link one-way; Payables' contract proposes this output with no row behind it (question 2) |
| *Proposed.* The supplier's invoice, where the team is to match it | The invoice for the purchase | as the purchase | Open: the Management context map has invoices arrive in Payables (question 4) |

## Permitted interactions

This is an **agreed message**: the team passes on what it has bought, and the Management Team pays. It is not an approval gate: paying never weighs the team's purchase (`mgmt:catalog/contract/team-purchase-payment`, guarantee 2).

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Purchasing & outside services (Product Team) | Pass on a purchase the team made within its limits and has confirmed as received | Pay a supplier itself; pass on a purchase whose receipt is not confirmed |
| Payables (Management Team) | Pay the supplier from an approved and released payment run, once the purchase has cleared its checks, and record the payment in the team's books; check the purchase against the team's limit | Approve or refuse the purchase on any ground other than the team's limits; choose the supplier or what is bought; place or change an order |

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| *Proposed.* Purchase for payment | Management | The Management glossary defines it as the fact Procurement passes to Payables for the corporation's own purchases. Whether the term also names what a Product Team passes on is not recorded (open question 5) |
| Outside-buying limit | Business Support | "Within its limits" in the Management row. No value is defined |
| Supplier | Management | The Product Team maps say "vendors" and "outside service providers"; whether the words mean the same parties is not recorded |
| Receipt confirmation | Product Team | In the glossary (proposed name); who may confirm is not defined |

## Error behaviour

| When | Code | What the other side does next |
| --- | --- | --- |
| Receipt of what was ordered is not confirmed | `pt.not-ready.receipt-not-confirmed` | Nothing: nothing is passed on |
| *Proposed.* Payment is due before anything is received | `pt.undecided.payment-before-receipt` | Nothing until the open question is answered |
| *Proposed.* Payables looks for a purchase the team has not passed on | `mgmt.not-found.team-purchase-not-passed-for-payment` | Asks the team whether it made the purchase |
| The purchase passed on is above the team's limit and no recorded decision of the Management Team comes with it | `mgmt.not-ready.above-limit-purchase-not-decided` (replaces the retired `mgmt.undecided.team-purchase-above-limit`; open register 2, Q-024, 10 December 2026) | Payables does not pay it and does not weigh the purchase; the team passes it on again with Governance's recorded decision (`mgmt:capability/above-limit-purchase-decision`, The Board's answer C-15) |
| *Proposed.* The limit has no value | `mgmt.undecided.outside-buying-limit-not-defined` | Stops and raises the open question |
| *Proposed.* The supplier's invoice differs from the purchase passed on | `mgmt.undecided.invoice-differs-from-team-purchase` | Stops and raises the open question |

## Links

- Capability contracts on each side: [`purchase-submission-for-payment.md`](purchase-submission-for-payment.md); Management side: [`team-purchase-payment.md`](../../../management/knowledge-catalog/contracts/team-purchase-payment.md).
- Specifications: [`../specifications/purchase-submission-for-payment.feature`](../specifications/purchase-submission-for-payment.feature)
- Rules: [`corporate-buying-sits-in-procurement`](../../../management/knowledge-catalog/policies/corporate-buying-sits-in-procurement.md)
- Decisions: Product Team domain map, Decisions from review, "Who places a team's orders and manages its vendors?"; Management domain map, Decisions from review, "Who runs workplace technology and buys for the corporation?".

## Open questions

1. The two context maps word what crosses differently; which wording stands is not chosen here.
2. Both maps show the link one-way. Whether the team is told that the supplier was paid, or that a payment was stopped, has no row.
3. Whether a purchase may cross before anything is received.
4. Where the supplier's invoice is matched, and so whether it is part of what crosses.
5. Whether "Purchase for payment" has one meaning for Procurement's and a Product Team's purchases.
6. The Management row names "Product Teams" as a whole; whether the Business Support and Technical Teams' own purchases cross under the same contract is open in Payables' contract.
7. Privacy requirements for a supplier who is an individual crossing this link are not written (Business Support, Privacy & data protection).
