---
id: pt:catalog/policy/team-carries-out-customer-off-boarding
status: draft
steward: TBD
version: 0.1.0
supersedes:
graph_nodes: [pt:capability/customer-off-boarding, pt:subdomain/customer-success-accounts]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
---

# The team carries out customer off-boarding, by the process Business Support develops and with the tools the Technical Team builds

The end of a customer's subscription is carried out by the customer's own Product Team. The process it follows and the tools that automate it come from the other two teams.

## Statement

1. Business Support develops the customer off-boarding process, the Product Team carries it out, and the Technical Team builds the tools that automate it.
2. In the Product Team, off-boarding is carried out in Customer success & accounts, with DevOps closing the customer's environment and Pricing & subscriptions ending the subscription.
3. In Business Support, Contract support develops the process and Records management & retention supplies the data rules: what is returned, kept or deleted.
4. In the Technical Team, Automation & agent tooling builds the tools. The Technical Team runs nothing for the team: the team runs the tools on its own product.

## Where it comes from

- Product Team domain map, Decisions from review: "Who owns the end of a customer subscription (off-boarding)? **Business Support develops the process, the Product Team carries it out, and the Technical Team builds the tools that automate it.**" (`ontologies/product-team/domain-models/domain-map.md`).
- Same table: "Which subdomains hold customer off-boarding in each team? Product Team: **Customer success & accounts** carries it out, with DevOps closing the customer's environment and Pricing & subscriptions ending the subscription. Technical Team: **Automation & agent tooling** builds the tools. Business Support: **Contract support** develops the process, with Records management & retention supplying the data rules."
- Domain map, Customer Experience, Customer success & accounts: "... and carrying out customer off-boarding."
- Context map, section 4, Business Support Team: "Customer success & accounts | The customer off-boarding process the team carries out | Into the Product Team" and "Customer success & accounts | Data rules for customer off-boarding (what is returned, kept or deleted) | Into the Product Team". Technical Team: "Customer success & accounts | Tools that automate customer off-boarding | Into the Product Team". The Business Support and Technical context maps show the same links from their side.
- Statement 4's second sentence: context map, section 4, Technical Team: "The Technical Team runs nothing for the team."
- The graph places it as the candidate capability `pt:capability/customer-off-boarding` (`props.basis: map`).

## Standing of this entry

Draft. A policy, not an invariant: a choice about where a responsibility sits, which a recorded decision could change. The domain maps cited are themselves `status: draft`.

## What this entry does not say

- What the off-boarding process holds: it is Business Support's to develop and is not in the repository.
- What the data rules are, or any retention period. The retention schedule and legal holds reach customer data inside a product ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)); no rule or period is written.
- How the steps pass inside the team: no context-map row links Customer success & accounts with DevOps or Pricing & subscriptions for off-boarding.
- Where the stopping of billing on an ended subscription is asked for. The graph relates the capability to Revenue collection & billing operations (Management Team); no context-map row carries it.
- When a subscription stopped for non-payment passes to off-boarding (gap in `mgmt:journey/non-payment-stop-and-resume`, stage 5).
- Any law on ending a subscription or on returning or deleting a customer's data (US or Canada): none is in the RAG.

## Governs

- [`../capabilities/customer-off-boarding.md`](../capabilities/customer-off-boarding.md)
