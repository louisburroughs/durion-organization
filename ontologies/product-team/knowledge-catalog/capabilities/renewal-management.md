---
id: pt:catalog/capability/renewal-management
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/renewal-management]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer success & accounts; Decisions from review, customer credit and non-payment)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/customer-terms-negotiation
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
---

# Renewal management

Preparing and carrying out customer renewals, including the renewal conversation and review with the customer. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Customer success & accounts subdomain, Customer Experience domain, Product Team: "Keeping customers successful, renewals and expansion" (domain map). (A subdomain says where the responsibility lives; it does not act.) The terms and the contract of a renewal are agreed in Sales & customer contracts, on the plans and prices set in Pricing & subscriptions (graph edges).

## Roles

- Accountable: Customer success partner (`pt:role/customer-success-partner`).
- Contributing: Account executive (`pt:role/account-executive`): "Renewal terms and contract in the contract register".

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: the renewal conversation rests on trust between people and on commitments a person must stand behind; AI prepares the material.

## Starts when

A customer's subscription approaches its renewal (*Renewing a customer*, trigger; stage 2, "Renewal conversation with the customer"). In `bss:journey/contract-renewal-renegotiation-termination` it is stage 1, "Notice of the upcoming decision", for a customer contract. How far ahead a renewal "approaches" is not recorded.

## Ends when

The outcome of the renewal conversation is recorded, in one of two ways (*Renewing a customer*, outcome):

- the customer wishes to renew, and the renewal is brought to Sales & customer contracts to be agreed (*Amending a customer contract for renewal or expansion*, trigger and stage 1, "Intake of the renewal or expansion request"); or
- the customer does not renew, the non-renewal is recorded and customer off-boarding begins.

Renewal signals go to Customer feedback & discovery (context map, section 1: "renewal & expansion signals").

## Exceptions

Settled by a recorded rule or decision:

- The renewal conversation agrees no terms. Terms are agreed in [Customer terms negotiation](customer-terms-negotiation.md), and agreed terms bind nobody until the contract is signed under the right authority ([contract signature rule](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md)).
- The subscription is renewed in [Subscription order handling](subscription-order-handling.md), as the plan's rules say, not here (*Renewing a customer*, stage 4).
- The current terms and promised service levels are read from the customer contract register; this capability keeps no record of its own of what was promised ([register rule](../policies/team-keeps-its-customer-contract-register.md)).
- No customer credit is offered at renewal: subscription fees are paid by card on file or prepayment ([payment rule](../policies/subscription-fees-by-card-on-file-or-prepayment.md)).
- **When the team changes a price, a plan or a sales channel,** existing customers keep their terms until renewal. They are told of the change, and moved to the new terms at renewal, in Customer success & accounts; the subscription change is made in Pricing & subscriptions (steward survey, Go-to-Market 14).

Not settled; each is an open question:

- A subscription that renews under the plan's rules with no conversation: whether this capability is used at all.
- The team, not the customer, wishes not to renew.
- The customer changes its mind after the outcome is recorded.
- A renewal on changed prices: whether the price to an existing customer is a pricing decision of the team or a term the Account executive agrees.

## Rules it depends on

- [Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- [The team keeps its own customer contract register, with the service levels promised to each customer](../policies/team-keeps-its-customer-contract-register.md) (draft).
- [The team sets its own prices and plans, within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (draft).
- [Subscription fees are paid by card on file or prepayment](../policies/subscription-fees-by-card-on-file-or-prepayment.md) (draft).
- That a person holds the renewal conversation rests on the graph's candidate mode only; no rule in a catalog states it.

## Used by

- `bss:journey/contract-renewal-renegotiation-termination`, stage 1, "Notice of the upcoming decision".
- `pt:journey/customer-renewal` (*Renewing a customer*), stage 2, "Renewal conversation with the customer".
- `pt:journey/contract-amendment` (*Amending a customer contract for renewal or expansion*), stage 1, "Intake of the renewal or expansion request".

## Specification

[`../specifications/renewal-management.feature`](../specifications/renewal-management.feature)

## Contract

[`../contracts/renewal-management.md`](../contracts/renewal-management.md) (draft)

## Open questions

1. How far ahead of its renewal a subscription "approaches" it, and what notice of a renewal a customer is owed. No period is recorded. Any law on notice of a renewal or on automatic renewal of a subscription (US federal and the customers' states, which are not listed; then Canada, federal and provincial) is not in the RAG, and no legal point is stated here.
2. Whether a subscription that renews under the plan's rules without a conversation passes through this capability.
3. No context-map row carries a renewal from Customer success & accounts to Sales & customer contracts, the subscription's renewal date from Pricing & subscriptions, or the register's terms to Customer success & accounts. The graph edges are the only source.
4. Who decides, for the team, not to renew a customer, and whether that needs the team's consensus.
5. Stage 2 of `bss:journey/contract-renewal-renegotiation-termination` carries the gap "No Business Support capability advises on customer renewals; renewal advice is framed for vendors only". Whether the team may ask for advice on a customer renewal is not decided.
6. Whether a price change at renewal is set under Price setting or agreed as a term (entry for Customer terms negotiation, open question 1).
7. Personal data: the account relationship names contact persons at the customer; no privacy requirement is published to this subdomain (the context-map row for privacy requirements ends in Knowledge acquisition & practitioner research).
