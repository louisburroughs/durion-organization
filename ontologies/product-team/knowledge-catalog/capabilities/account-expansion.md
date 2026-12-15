---
id: pt:catalog/capability/account-expansion
status: accepted
steward: pt:role/customer-success-partner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/account-expansion]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Customer Experience, Customer success & accounts)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/customer-terms-negotiation
  - pt:catalog/contract/subscription-order-handling
  - pt:catalog/contract/customer-analysis
  - pt:catalog/policy/prices-and-plans-within-the-team-pricing-limit
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 15)
  - ontologies/management/domain-models/reviews/open-register/register-product-team.md (pt-079)
---

# Account expansion

Identifying and pursuing opportunities for an existing customer to use more of the product. (Graph description; candidate capability, `props.basis: map`.)

## Where it sits

Customer success & accounts subdomain, Customer Experience domain, Product Team: "Keeping customers successful, renewals and expansion" (domain map). (A subdomain says where the responsibility lives; it does not act.) The terms of an expanded contract are agreed in Sales & customer contracts (graph edge).

## Roles

- Accountable: Customer success partner (`pt:role/customer-success-partner`).
- Contributing: Account executive (`pt:role/account-executive`): "Terms of the expanded contract".
- In *Expanding an existing customer account*, stage 1, the Business analyst (`pt:role/business-analyst`) works alongside through Customer analysis; the graph gives that role no edge to this capability.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: AI can identify opportunities from usage, but pursuing them with a customer is a relationship and judgement held by a person.

## Starts when

An account review, a usage pattern or a customer request shows an opportunity for the customer to use more of the product (*Expanding an existing customer account*, trigger; stage 1, "Identification of the expansion opportunity").

## Ends when

In one of two ways (*Expanding an existing customer account*, outcome and stage 2, "Proposal to the customer"):

- the customer accepts a proposal, and the expansion is brought to Sales & customer contracts to be agreed (*Amending a customer contract for renewal or expansion*, trigger and stage 1, "Intake of the renewal or expansion request"); or
- the opportunity is closed, because the Customer success partner decides not to pursue it or the customer declines.

Expansion signals go to Customer feedback & discovery (context map, section 1: "renewal & expansion signals").

## Exceptions

Settled by a recorded rule or decision:

- A proposal to the customer agrees no terms. Terms are agreed in [Customer terms negotiation](customer-terms-negotiation.md), and agreed terms bind nobody until the contract is signed under the right authority ([contract signature rule](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md)).
- The subscription is changed in [Subscription order handling](subscription-order-handling.md), as the plan's rules say, not here (*Expanding an existing customer account*, stage 5 after the reorder of open register pt-079; setup is agreed first).
- An expansion is proposed on the plans and prices the team has set ([pricing rule](../policies/prices-and-plans-within-the-team-pricing-limit.md)); this capability sets no price and designs no plan.
- Findings from [Customer analysis](customer-analysis.md) are evidence and decide nothing (that contract's promise): an opportunity is pursued only by a person's decision.
- **Setup for an expansion.** Only an expansion that needs new configuration, data migration or integration goes through setup. It is asked for in Customer success & accounts, and the scope is confirmed in Customer onboarding & education; the setup is agreed before the subscription changes (steward survey, Go-to-Market 15); training follows the customer's acceptance of the setup, as for a new customer (Decisions from review, steward survey, Customer Experience 2). An expansion that needs none is not set up, and the customer stays with Customer success & accounts throughout.
- **A self-service upgrade within the plan's rules** goes straight to Subscription order handling; it does not pass through this capability (steward survey, Go-to-Market 15).
- **A negotiated expansion is one request with any renewal.** An expansion that falls at a renewal is brought to Sales & customer contracts as one request together with the renewal (Go-to-Market 15).
- **The opportunity ends** on signature and the subscription change, or on failure. Pursuing an expansion that commits the team's capacity needs the team's consensus (Go-to-Market 15).

Not settled; each is an open question:

- An opportunity that needs something no set plan offers.
- The customer accepts and then withdraws before terms are agreed.
- What use of a customer's usage data to propose an expansion is permitted.

## Rules it depends on

- [Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them](../../../business-support/knowledge-catalog/policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft).
- [The team sets its own prices and plans, within the team pricing limit](../policies/prices-and-plans-within-the-team-pricing-limit.md) (draft).
- That a person decides to pursue an opportunity and puts the proposal to the customer rests on the graph's candidate mode only; no rule in a catalog states it.

## Used by

- `pt:journey/contract-amendment` (*Amending a customer contract for renewal or expansion*), stage 1, "Intake of the renewal or expansion request".
- `pt:journey/account-expansion` (*Expanding an existing customer account*), stage 1, "Identification of the expansion opportunity", and stage 2, "Proposal to the customer".

## Specification

[`../specifications/account-expansion.feature`](../specifications/account-expansion.feature)

## Contract

[`../contracts/account-expansion.md`](../contracts/account-expansion.md) (draft)

## Open questions

1. No context-map row carries an expansion from Customer success & accounts to Sales & customer contracts, or usage and customer analysis from Business analytics to Customer success & accounts. The graph edge and the journeys are the only source.
2. Settled (steward survey, Go-to-Market 15): an upgrade a customer makes by itself under the plan's rules goes straight to Subscription order handling and does not pass through this capability.
3. What happens to an opportunity that needs something no set plan offers: a matter for Plan and subscription design, a non-standard term, or closed.
4. What use of a customer's usage data to propose an expansion is permitted, and what the customer must be told. Any privacy or marketing law on it (US federal and the customers' states, which are not listed; then Canada, federal and provincial) is not in the RAG, and no legal point is stated here. No privacy requirement is published to this subdomain.
5. Settled (steward survey, Go-to-Market 15): pursuing an expansion that commits the team's capacity needs the team's consensus. Still open: which expansions commit capacity, and where the consensus is recorded (in *Expanding an existing customer account* the additional setup is now stage 4, the change of the subscription stage 5 and training stage 6, as Go-to-Market 15 fixes; open register, pt-079).
6. What follows when a customer accepts a proposal and then withdraws.
7. Settled (steward survey, Go-to-Market 15): an expansion that falls at a renewal is one request with the renewal, through Sales & customer contracts.
