---
id: pt:catalog/capability/customer-breach-notice-delivery
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/customer-breach-notice-delivery]
sources:
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-056)
  - ontologies/management/domain-models/reviews/open-register/round-1/pt-customer-experience.md (pt-056)
  - ontologies/management/domain-models/reviews/open-register/round-2/pt-customer-experience.md (pt-056)
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer success & accounts)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 4)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Data Management & Security 7)
  - ontologies/business-support/domain-models/journey-map.md (Notifying a personal data breach, stage 3)
  - bss:catalog/capability/breach-notification
  - bss:catalog/contract/breach-notification
  - pt:catalog/capability/support-request-handling
  - pt:catalog/capability/service-credit-and-refund-decisions
  - ontologies/management/domain-models/reviews/open-register/CONFIRMATIONS.md (point 16)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-001)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-019)
---

# Customer breach notice delivery

Delivering to the team's customers the breach notice that Privacy & data protection (Business Support) has approved. (Proposed description; candidate capability added by the open register, pt-056; `props.basis: proposal`.)

## Where it sits

Customer success & accounts subdomain, Customer Experience domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) Whether a breach is notified, and the notice itself, are decided and approved in Breach notification, Privacy & data protection (Business Support) (`bss:catalog/capability/breach-notification`). The decision reaches Customer success & accounts on the context-map row from Privacy & data protection, "Breach decision for customers" (steward survey, Data Management & Security 7). In the graph this capability `requires` `bss:capability/breach-notification` (open register 2, pt2-001).

## Roles

Accountable role confirmed by The Board on 9 December 2026 (point 16); no role is agreed otherwise.

- Accountable: Customer success partner (`pt:role/customer-success-partner`).
- Contributing: Support specialist (`pt:role/support-specialist`), who delivers through Customer support and handles customers' replies.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Mode: AI-led and human-approved. Provider: in-house. Mode, provider and accountable role confirmed by The Board on 9 December 2026 (point 16); realization left to Component sourcing. Reason: AI can prepare the delivery to each affected customer; a person approves that the approved notice goes out as approved, because a wrong or altered notice has legal and customer consequences.

## Starts when

Privacy & data protection has approved a notice for the team's customers and the new row has carried the decision and the approved notice, with the scope as known, to Customer success & accounts.

## Ends when

The approved notice has been delivered to the affected customers through the Customer success partner and Customer support, the record of delivery is kept, "notice delivered" (or a failed delivery) has been returned to Privacy & data protection for each customer, and the customers' replies have gone to Support request handling.

## Exceptions

Settled by the decision (open register, pt-056):

- **It adds no wording of its own.** It tells a customer only what the approved notice says; it writes and alters no notice text.
- **It delivers only through the Customer success partner and Customer support.**
- **It `requires` Breach notification** (`bss:capability/breach-notification`; the approved notice, carried on the row from Privacy & data protection; open register 2, pt2-001) and `triggers` `pt:capability/support-request-handling` for customer replies. It has no `relates_to` to the Customer Experience domain or to Privacy & data protection.

Settled by the second open register (pt2-019):

- **Channel.** The approved notice is delivered in writing to each affected customer's notice contact recorded in the customer contract register (Sales & customer contracts, read), sent by the Customer success partner, and the same text is posted to the customer's open support channel so that replies reach Support request handling.
- **Record of delivery.** Kept in Customer success & accounts; per customer it holds the notice id and version, the contact, the channel, the time sent, and delivered or failed. It falls under the retention schedule and legal holds by the existing policy.
- **A failed delivery** is retried on the account's other recorded contact and reported to Privacy & data protection.
- **Notice delivered** is returned for each customer to Privacy & data protection for the breach record.

- **Service credits after a breach are not decided here**: `pt:capability/service-credit-and-refund-decisions` decides them within the team pricing limit, and a credit above the limit goes to the Management Team.
- Approving the notice stays in Business Support; nothing here moves that.

Not settled; each is an open question:

- Who tells the individuals when Durion serves a business customer (Data Management & Security 7; Business Support's question): waits on the law (open register 2, pt2-020).
- Which law governs telling customers of a breach (US federal law and the US states involved, which are not listed; then Canada, federal and provincial): no source in the RAG. If it sets a required channel or timing, it overrides the channel and record settled above.

## Rules it depends on

- `bss:catalog/contract/breach-notification`, guarantee 2: the decision whether a breach is notified is Business Support's.
- No catalog rule of this team states the delivery; it rests on the open register decision (pt-056) and the second open register decision (pt2-019).
- `bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything` (Business Support, draft): the record of delivery.

## Used by

- `bss:journey/personal-data-breach-notification` (*Notifying a personal data breach*), stage 3, "Notification of customers whose data it is" (open register, pt-056).
- `pt:journey/security-incident-product-side`, stage 6, "Customer and regulator notice", beside Breach notification, with the Customer success partner added to the stage's roles (The Board's answer C-30, item 1, 10 December 2026; open register 2, Q-137). The graph change is the Product Team steward's.

## Specification

[`../specifications/customer-breach-notice-delivery.feature`](../specifications/customer-breach-notice-delivery.feature)

## Contract

[`../contracts/customer-breach-notice-delivery.md`](../contracts/customer-breach-notice-delivery.md) (draft).

## Open questions

1. Who tells the individuals when Durion serves a business customer (Business Support's question; open register 2, pt2-020).
2. The law that governs telling customers of a breach, and its timing (evidence question, E; pt2-020).
3. Settled (open register 2, pt2-019): the channel and the record of delivery.
4. The row from Privacy & data protection to Customer success & accounts is in both teams' maps; the way back (notice delivered, a failed delivery) is listed for the context maps in the notes (pt2-019).
