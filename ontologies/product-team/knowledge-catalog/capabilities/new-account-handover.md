---
id: pt:catalog/capability/new-account-handover
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/new-account-handover]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Go-to-Market; Customer Experience)
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/contract/customer-contract-register
  - pt:catalog/contract/opportunity-management
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 3)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-134, confirmed by The Board on 10 December 2026)
---

# New account handover

Passes a won customer and its agreed terms to customer success to start the relationship. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Sales & customer contracts subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) The new account goes to Customer success & accounts, in the Customer Experience domain (context map, section 1: "Sales & customer contracts | Customer success & accounts | new accounts | A sale starts a customer relationship"). The graph also relates the capability to Customer onboarding & education ("onboarding of the new customer"); no context-map row carries anything there from Sales & customer contracts (open question 2).

## Roles

- Accountable: Account executive (`pt:role/account-executive`).
- Contributing: Customer success partner (`pt:role/customer-success-partner`): "Receipt of the new account and its agreed terms".
- In *Winning a customer*, stage 8, the Onboarding specialist (`pt:role/onboarding-specialist`) is also named.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI can assemble the won customer's terms into a handover on a fixed trigger; customer success reviews outcomes afterwards. The fixed trigger is not named (open question 1).

## Starts when

A customer has been won. In *Winning a customer* the handover is stage 8, after the contract is signed (stage 5), entered in the register with its promised service levels (stage 6) and the subscription activated (stage 7).

## Ends when

The new account and its agreed terms have been passed to Customer success & accounts (journey outcome: "the account is handed over"). The Customer Experience journey that follows starts with "Receipt of the new account and its terms".

## Exceptions

Settled by a recorded rule:

- The handover agrees nothing and changes no term. Terms are agreed in [Customer terms negotiation](customer-terms-negotiation.md); what the team owes the customer after signature is what the [contract register](customer-contract-register.md) holds ([the team keeps its own customer contract register](../policies/team-keeps-its-customer-contract-register.md)).
- A failed activation does not stop the handover: the order stays taken and not active, the customer is still won, and Customer success & accounts is told (steward survey, Go-to-Market 3). The handover does not wait for an active subscription.
- A customer is won when its contract is signed (within the delegated limit through Contract signature routing, or above it by the Management Team) and recorded in the customer contract register (second open register, Q-134, confirmed by The Board on 10 December 2026; [Opportunity management](opportunity-management.md)).

Not settled; each is an open question:

- The fixed trigger that starts the handover once the customer is won.
- A self-service customer, who has no signed contract in the register.
- A handover that customer success finds wrong or incomplete when it reviews it.

## Rules it depends on

- [The team keeps its own customer contract register, with the service levels promised to each customer](../policies/team-keeps-its-customer-contract-register.md) (Product Team, draft): the agreed terms handed over are the ones the register holds.
- Context map, section 1: "new accounts". A recorded link, realized in the [cross-domain contract](../contracts/sales-customer-contracts-to-customer-success-accounts-new-accounts.md).

## Used by

- `pt:journey/lead-to-signed-contract` (*Winning a customer*), stage 8, "Handover of the new account".
- Product Team journey map, Customer Experience: the journey that starts with "Receipt of the new account and its terms" (stage 1).

## Specification

[`../specifications/new-account-handover.feature`](../specifications/new-account-handover.feature)

## Contract

[`../contracts/new-account-handover.md`](../contracts/new-account-handover.md) (draft)

## Open questions

1. What starts the handover: agreed terms, a signed contract or a confirmed register entry. Settled in part (steward survey, Go-to-Market 3): an active subscription is not a condition, since a customer whose activation failed is still won. A customer is won when its signed contract is recorded in the register (second open register, Q-134), so the handover can start no earlier; which fixed trigger starts it after that is not named.
2. Whether the handover also goes to Customer onboarding & education. The graph relates the two and the journey names the Onboarding specialist; no context-map row carries it.
3. What a handover holds beyond "the won customer and its agreed terms", and whether it names contact persons at the customer (personal data).
4. How a self-service customer reaches Customer success & accounts: it has standard terms and no register entry of a signed contract.
5. What customer success reviews afterwards, and what follows when it finds a fault.
