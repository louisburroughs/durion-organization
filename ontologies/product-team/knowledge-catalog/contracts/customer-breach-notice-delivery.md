---
id: pt:catalog/contract/customer-breach-notice-delivery
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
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
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-001)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019)
---

# Customer breach notice delivery: capability contract

Promises customers affected by a breach that they are told what Privacy & data protection approved, and nothing else; and promises Privacy & data protection (Business Support) that Customer success & accounts adds no wording, decides nothing about notification, and reports back, per customer, that the notice was delivered or that a delivery failed. It states no law. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The approved breach notice | The notice Privacy & data protection approved for the team's customers, with its id and version and the scope as known | Privacy & data protection (Business Support), on the context-map row to Customer success & accounts, "Breach decision for customers" (steward survey, Data Management & Security 7) | no | always |
| The affected customers | Which customers the notice is for | Customer success & accounts (shared kernel) | yes (customer contacts) | always |
| The customers' notice contacts | Each affected customer's notice contact, and the account's other recorded contacts, as recorded in the customer contract register | Sales & customer contracts (customer contract register), read (open register 2, pt2-019) | yes (customer contacts) | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The approved notice, delivered | The notice as approved, delivered in writing to each affected customer's notice contact, sent by the Customer success partner | External party: customers, through the Customer success partner | yes (addressed to the customer contact) |
| The approved notice, posted | The same text, posted to the customer's open support channel | External party: customers, through Customer support | yes (addressed to the customer contact) |
| Customers' replies | What customers say in answer | Customer support, Support request handling | yes |
| The record of delivery | Per customer: the notice id and version, the contact, the channel, the time sent, and delivered or failed | Held in Customer success & accounts | yes |
| Notice delivered | For each customer, that the notice was delivered, for the breach record | Privacy & data protection (Business Support), `bss:capability/breach-notification` | no (names the customer, not a contact; the record of delivery stays in Customer success & accounts) |
| A failed delivery | That a delivery to a customer failed, and the retry on the account's other recorded contact | Privacy & data protection (Business Support), `bss:capability/breach-notification` | no (as above) |

## Preconditions

1. Privacy & data protection has approved the notice (scenario "A notice that is not approved is not delivered").
2. The row from Privacy & data protection has carried the approved notice to Customer success & accounts (scenario "Delivery waits for the row from Privacy & data protection").

## Guarantees

1. An approved notice is delivered to the affected customers through the Customer success partner and Customer support ("An approved breach notice is delivered to the affected customers").
2. The customer is told only what the approved notice says; no wording is added or altered here ("The delivery adds no wording of its own").
3. Nothing is delivered that has not been approved ("A notice that is not approved is not delivered").
4. Customers' replies go to Support request handling (`triggers`; first scenario).
5. Whether a breach is notified is never decided here, and no service credit is decided here (`bss:catalog/contract/breach-notification`, guarantee 2; "Service credits after a breach are not decided by the delivery").
6. The notice is delivered in writing to each affected customer's notice contact recorded in the customer contract register, sent by the Customer success partner, and the same text is posted to the customer's open support channel so that replies reach Support request handling ("The notice goes in writing to the recorded notice contact and to the open support channel").
7. A record of delivery is kept in Customer success & accounts holding, per customer, the notice id and version, the contact, the channel, the time sent, and delivered or failed ("The record of delivery is kept per customer").
8. A failed delivery is retried on the account's other recorded contact and reported to Privacy & data protection ("A failed delivery is retried and reported").
9. For each customer, "notice delivered" is returned to Privacy & data protection for the breach record ("Notice delivered is returned for the breach record").

It promises nothing about who tells individuals under a business customer's contract, or about the law that governs telling customers (open questions 1 and 2). The record of delivery falls under the retention schedule and legal holds by the existing policy (`bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`).

## Error behaviour

New codes are listed in the notes (open register, pt-056); `bss.not-ready.breach-notice-not-approved` exists. A failed delivery is an outcome (guarantee 8), not an error.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| Delivery is asked for and Privacy & data protection has not approved the notice | `bss.not-ready.breach-notice-not-approved` | Nothing is delivered (guarantee 3) | Waits for the approved notice |
| *Proposed.* Delivery is asked for and the row from Privacy & data protection is not recorded | `pt.not-ready.breach-notice-row-not-recorded` | Nothing is delivered on an unrecorded route | Waits for the row |
| The notice text is to be written or altered here | `pt.not-permitted.breach-notice-wording-added-in-delivery` | The approved notice is unchanged (guarantee 2) | Takes the wording to Privacy & data protection |
| The decision whether a breach is notified is asked of this capability | `pt.not-permitted.breach-notification-decision-sits-in-privacy` | Nothing is decided here (guarantee 5) | Takes it to Breach notification, Privacy & data protection |

## Rules enforced

- Guarantee 5 rests on `bss:catalog/contract/breach-notification`, guarantee 2.
- Guarantees 1 to 4 rest on the open register decision pt-056; guarantees 6 to 9 on the second open register decision pt2-019 (with the condition of `bss-data-management-security`, guarantee 9); no catalog rule states them.
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything`: the record of delivery.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Customer breach notice delivery | triggers | Support request handling (`pt:capability/support-request-handling`) | Customers' replies |
| Customer breach notice delivery | requires | Breach notification (`bss:capability/breach-notification`) | Precondition 1: delivery rests on the notice Privacy & data protection approved, carried on the row to Customer success & accounts (open register 2, pt2-001) |

No `relates_to` to the Customer Experience domain or to `bss:subdomain/privacy-data-protection` (open register 2, pt2-001).

## Links

- Capability entry: [`../capabilities/customer-breach-notice-delivery.md`](../capabilities/customer-breach-notice-delivery.md)
- Specification: [`../specifications/customer-breach-notice-delivery.feature`](../specifications/customer-breach-notice-delivery.feature)
- Related contracts: [`support-request-handling.md`](support-request-handling.md), [`service-credit-and-refund-decisions.md`](service-credit-and-refund-decisions.md)

## Open questions

1. Who tells the individuals when Durion serves a business customer: waits on the law (open register 2, pt2-020, evidence) and stays with Business Support (`bss-data-management-security`).
2. The law that governs telling customers of a breach (US federal and state, then Canada): no source in the RAG (pt2-020). If it sets a required channel or timing, it overrides guarantees 6 to 8.
3. Settled (open register 2, pt2-019): the channel and the record of delivery (guarantees 6 to 9).
4. Settled (open register 2, pt2-019): the two-way row between Privacy & data protection and Customer success & accounts is drawn in both teams' context maps, carrying the approved notice in and "notice delivered", or a failed delivery, back.
