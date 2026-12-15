---
id: pt:catalog/policy/team-keeps-its-customer-contract-register
status: accepted
steward: pt:role/account-executive
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/customer-contract-register, pt:subdomain/sales-customer-contracts]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# The team keeps its own customer contract register, with the service levels promised to each customer

What a Product Team owes a customer after a contract is signed is the team's own, and the record of it is the team's contract register.

## Statement

1. What the team owes a customer after a contract is signed (the register of signed contracts, the promised service levels, service credits and refunds) belongs to the Product Team itself, within delegated limits.
2. The record of the service levels promised to customers is kept in Sales & customer contracts, as part of the contract register.
3. SRE and Pricing & subscriptions read the promised service levels from the register; they keep no record of their own of what was promised.

## Where it comes from

- Product Team domain map, Decisions from review: "Who owns what the team owes a customer after a contract is signed (the register of signed contracts, promised service levels, service credits and refunds)? **The Product Team itself**, within delegated limits. The Management Team issues the credit or refund through central billing, and Business Support advises." (`ontologies/product-team/domain-models/domain-map.md`). The Management domain map records the same decision.
- Same table: "Which Product Team subdomain keeps the record of service levels promised to customers? **Sales & customer contracts**, as part of the contract register. SRE and Pricing & subscriptions read from it."
- Domain map, Go-to-Market, Sales & customer contracts: "The contract register includes the service levels promised to each customer."
- Context map, section 1: "Sales & customer contracts | SRE | Service levels promised to each customer" and "Sales & customer contracts | Pricing & subscriptions | Service levels promised to each customer".
- The graph places it as the candidate capability `pt:capability/customer-contract-register` (`props.basis: map`).

## Standing of this entry

A policy, not an invariant: a choice about where a responsibility and a record sit, which a recorded decision could change. The domain maps cited are themselves `status: draft`. Point 3's second half ("they keep no record of their own") is a reading of "read from it", marked *Proposed*.

## What this entry does not say

- What a register entry holds, or what a "service level" consists of. Neither is recorded.
- Who decides a service credit or refund: that is Customer success & accounts, under the team pricing limit (separate decisions in the same table).
- How long a contract record is kept. The retention schedule and legal holds reach the register, and the team carries them out ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)); no period is written.
- Where signed partner contracts are kept: no register is named for them (gap in `bss:journey/contract-request-to-signature`, stage 8).
- Any law on keeping contract records (US or Canada): none is in the RAG.

## Governs

- [`../capabilities/customer-contract-register.md`](../capabilities/customer-contract-register.md)
