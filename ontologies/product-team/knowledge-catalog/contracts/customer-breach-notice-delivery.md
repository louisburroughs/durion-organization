---
id: pt:catalog/contract/customer-breach-notice-delivery
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: pt:capability/customer-breach-notice-delivery
graph_nodes: [pt:capability/customer-breach-notice-delivery]
sources:
  - pt:catalog/capability/customer-breach-notice-delivery
  - pt:catalog/specification/customer-breach-notice-delivery
  - pt:catalog/contract/support-request-handling
  - pt:catalog/contract/service-credit-and-refund-decisions
  - bss:catalog/contract/breach-notification
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
---

# Customer breach notice delivery: capability contract

Promises customers affected by a breach that they are told what Privacy & data protection approved, and nothing else; and promises Privacy & data protection (Business Support) that Customer success & accounts adds no wording and decides nothing about notification. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved breach notice | The notice Privacy & data protection approved for the team's customers, with the scope as known | Privacy & data protection (Business Support), on the new row to Customer success & accounts (steward survey, Data Management & Security 7). Open: the row is not yet in both teams' context maps | no | always |
| The affected customers | Which customers the notice is for | Customer success & accounts (shared kernel) | yes (customer contacts) | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved notice, delivered | The notice as approved, delivered to each affected customer | External party: customers, through the Customer success partner and Customer support | yes (addressed to the customer contact) |
| Customers' replies | What customers say in answer | Customer support, Support request handling | yes |
| The record of delivery | That the notice was delivered to each customer | Customer success & accounts. Open: what is kept (open question 3) | yes |

## Preconditions

1. Privacy & data protection has approved the notice (scenario "A notice that is not approved is not delivered").
2. The row from Privacy & data protection has carried the approved notice to Customer success & accounts (scenario "Delivery waits for the row from Privacy & data protection").

## Guarantees

1. An approved notice is delivered to the affected customers through the Customer success partner and Customer support ("An approved breach notice is delivered to the affected customers").
2. The customer is told only what the approved notice says; no wording is added or altered here ("The delivery adds no wording of its own").
3. Nothing is delivered that has not been approved ("A notice that is not approved is not delivered").
4. Customers' replies go to Support request handling (`triggers`; first scenario).
5. Whether a breach is notified is never decided here, and no service credit is decided here (`bss:catalog/contract/breach-notification`, guarantee 2; "Service credits after a breach are not decided by the delivery").

## Error behaviour

New codes are listed in the notes (open register, pt-056); `bss.not-ready.breach-notice-not-approved` exists.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Delivery is asked for and Privacy & data protection has not approved the notice | `bss.not-ready.breach-notice-not-approved` | Nothing is delivered (guarantee 3) | Waits for the approved notice |
| Delivery is asked for and the row from Privacy & data protection is not recorded | `pt.not-ready.breach-notice-row-not-recorded` (*new*) | Nothing is delivered on an unrecorded route | Waits for the row |
| The notice text is to be written or altered here | `pt.not-permitted.breach-notice-wording-added-in-delivery` (*new*) | The approved notice is unchanged (guarantee 2) | Takes the wording to Privacy & data protection |
| The decision whether a breach is notified is asked of this capability | `pt.not-permitted.breach-notification-decision-sits-in-privacy` | Nothing is decided here (guarantee 5) | Takes it to Breach notification, Privacy & data protection |

## Rules enforced

- Guarantee 5 rests on `bss:catalog/contract/breach-notification`, guarantee 2.
- Guarantees 1 to 4 rest on the open register decision pt-056; no catalog rule states them.

## Related capabilities

Proposed edges, in the graph notes (open register, pt-056).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer breach notice delivery | triggers | Support request handling (`pt:capability/support-request-handling`) | Customers' replies |
| Breach notification (`bss:capability/breach-notification`) | precedes | Customer breach notice delivery | The notice is approved before it is delivered |

## Links

- Capability entry: [`../capabilities/customer-breach-notice-delivery.md`](../capabilities/customer-breach-notice-delivery.md)
- Specification: [`../specifications/customer-breach-notice-delivery.feature`](../specifications/customer-breach-notice-delivery.feature)
- Related contracts: [`support-request-handling.md`](support-request-handling.md), [`service-credit-and-refund-decisions.md`](service-credit-and-refund-decisions.md)

## Open questions

1. Who tells the individuals when Durion serves a business customer (Business Support's question).
2. The law that governs telling customers of a breach (US federal and state, then Canada): no source in the RAG.
3. The channel and the record of delivery.
4. The context-map row from Privacy & data protection to Customer success & accounts is required and not yet drawn.
