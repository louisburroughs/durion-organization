---
id: pt:catalog/capability/customer-dispute-referral
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/customer-dispute-referral]
sources:
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/disputes-and-claims-handled-in-disputes-claims
  - bss:catalog/policy/who-may-request-a-legal-hold
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - pt:catalog/policy/team-keeps-its-customer-contract-register
  - mgmt:catalog/contract/lawsuit-and-claim-intake
  - pt:catalog/contract/customer-contract-register
---

# Customer dispute referral

Recognizes when a disagreement with a customer over a contract has become a dispute or claim, passes it to Disputes & claims and supplies the contract and the facts, leaving card chargebacks to central billing. (Graph description; candidate capability, `props.basis: proposal`.)

## Where it sits

Sales & customer contracts subdomain, Go-to-Market domain, Product Team. (A subdomain says where the responsibility lives; it does not act.) The dispute or claim, once referred, is held in Disputes & claims (Risk & Compliance, Management Team), which "covers every claim by or against the company, whoever the other party is" ([policy](../../../management/knowledge-catalog/policies/disputes-and-claims-handled-in-disputes-claims.md), points 1 and 3). Advice on what the contract says sits in Business Support's Contract support. The history of the account and the continuation of the relationship sit in Customer success & accounts. Card chargebacks are handled as routine in Revenue collection & billing operations (Management Team) and reach Disputes & claims only when the third-party billing provider hands one back (policy, point 4). (Graph `relates_to` edges.)

## Roles

Candidates from the graph; none is agreed.

- Accountable: Account executive (`pt:role/account-executive`).
- Contributing: Customer success partner (`pt:role/customer-success-partner`), "account history and continuation of the relationship".
- In the journeys: Contract counsel (`bss:role/contract-counsel`, Business Support Team) at recognition; the Disputes and claims coordinator (`mgmt:role/disputes-and-claims-coordinator`, Management Team) receives the referral; the Billing operations specialist (`mgmt:role/billing-operations-specialist`, Management Team) keeps card chargebacks.

## How it is done

Candidate. Mode: AI-assisted. Provider: in-house. Reason given in the graph: recognizing that a disagreement has become a dispute is a judgement with legal consequences; AI flags signals and assembles the contract and facts. A person makes the referral.

## Starts when

A customer disagreement over the contract cannot be settled in the account relationship, or a legal demand arrives (`pt:journey/customer-dispute-referral`, trigger); or a complaint turns out to be a contractual dispute (`pt:journey/customer-complaint-resolution`, stage 4). What makes a disagreement a dispute to refer is not defined (journey gap; open question 1).

## Ends when

The dispute is held by Disputes & claims with the contract and facts supplied (`pt:journey/customer-dispute-referral`, outcome; `mgmt:journey/customer-dispute-claim`, stage 1). The team keeps the relationship with the customer while Disputes & claims resolves the dispute (`mgmt:journey/customer-dispute-claim`, description).

## Exceptions

Settled by the sources:

- A card chargeback is not referred: it stays with Revenue collection & billing operations, which hands it to Disputes & claims only once the billing provider has handed it back (Management domain map, Decisions from review, "Where do card chargebacks end and disputes begin ...?" and "When does a card chargeback become a legal claim?").
- The referral decides nothing in the dispute: receiving it, directing the defence, instructing outside counsel and settling sit in Disputes & claims (policy, points 1 and 2).
- The team does not request a legal hold itself: only Business Support's Legal domain, Disputes & claims and Compliance may ([who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md)). Under a hold, the team carries it out on the records it holds, including the contract register ([retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).

Not settled; each is an open question:

- The criteria for when a disagreement becomes a dispute.
- A dispute that concerns no contract in the register (for example a legal demand on a self-service customer's standard terms).
- How the team's own need for a legal hold reaches a requester.
- What the team is told of the dispute's progress and outcome.

## Rules it depends on

- [Disputes and claims of the corporation are handled in Disputes & claims](../../../management/knowledge-catalog/policies/disputes-and-claims-handled-in-disputes-claims.md) (Management Team, draft).
- [Who may request a legal hold](../../../business-support/knowledge-catalog/policies/who-may-request-a-legal-hold.md) (Business Support Team, draft).
- [The retention schedule and legal holds reach everything Durion holds](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (Business Support Team, draft).
- [The team keeps its own customer contract register](../policies/team-keeps-its-customer-contract-register.md) (Product Team, draft): the contract supplied comes from the register.
- No law is stated. What US federal law and the law of the states involved (not listed), then Canadian law, require of a party once a dispute is foreseeable is not in the RAG (open question 6).

## Used by

- `pt:journey/customer-dispute-referral` (*Referring a customer contract dispute*), stages 1 ("Recognition that a disagreement is a dispute") and 3 ("Referral with the contract and facts").
- `mgmt:journey/customer-dispute-claim` (*Resolving a customer dispute that has become a claim*), stage 1 ("Referral by the Product Team with the contract and facts").
- `pt:journey/customer-complaint-resolution` (*Resolving a customer complaint*), stage 4 ("Referral of a contractual dispute").
- `pt:journey/ontology-records-request` (*Answering a records request about the ontology's history*), stage 1 ("Receipt of the request or hold").

## Specification

[`../specifications/customer-dispute-referral.feature`](../specifications/customer-dispute-referral.feature)

## Contract

[`../contracts/customer-dispute-referral.md`](../contracts/customer-dispute-referral.md) (draft)

## Open questions

1. The criteria for when a customer disagreement counts as a dispute or claim to refer (gap in `pt:journey/customer-dispute-referral`, stage 1, and `mgmt:journey/customer-dispute-claim`, stage 1). No scenario states it.
2. No context-map row carries the referral from Sales & customer contracts to Disputes & claims, or anything back. The Management context map has rows into Disputes & claims only from Revenue collection & billing operations, Business Support and external legal counsel. `mgmt:catalog/contract/lawsuit-and-claim-intake` records the same gap.
3. What the team is told of the dispute's progress and outcome, and through which link (`mgmt:journey/customer-dispute-claim` outcome: "the team knows the outcome for its relationship with the customer").
4. A dispute over something not in the register: a self-service customer's accepted standard terms (`pt:catalog/contract/customer-contract-register`, open question 5), or a legal demand that names no contract.
5. How a need for a legal hold that arises in the team reaches Disputes & claims, Legal or Compliance (`bss:catalog/policy/who-may-request-a-legal-hold`, open question 4).
6. Which facts are supplied, and what US federal law and the law of the states involved, then Canadian law, require about preserving them or notifying anyone once a dispute is foreseeable. Not in the RAG; no rule is stated.
7. The facts and the contract can name a person (a customer who is an individual, a contact person). No privacy requirement for referrals is published to this subdomain.
8. Whether Business Support's advice on what the contract says is asked before the referral: the Product Team context map lands that advice in Customer success & accounts, not in Sales & customer contracts.
