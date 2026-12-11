---
id: pt:catalog/capability/customer-environment-closure
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/customer-environment-closure]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-carries-out-customer-off-boarding
  - pt:catalog/contract/customer-off-boarding
  - pt:catalog/contract/product-retirement-execution
  - pt:catalog/contract/production-infrastructure-operation
  - bss:catalog/policy/retention-schedule-and-legal-holds-reach-everything
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/contract/subscription-end-data-handling
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 9)
---

# Customer environment closure

Carrying out the production side of customer off-boarding: closing the customer's environment and access and returning or deleting its data in the product. In the journey "Retiring a product" it is done for each customer of the product (stage 4, "Off-boarding of each customer").

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`). The decision: "Which subdomains hold customer off-boarding in each team? Product Team: **Customer success & accounts** carries it out, with DevOps closing the customer's environment and Pricing & subscriptions ending the subscription. Technical Team: **Automation & agent tooling** builds the tools. Business Support: **Contract support** develops the process, with Records management & retention supplying the data rules" (domain map, Decisions from review).

The graph relates the capability to five other subdomains:

- **Customer success & accounts** (Product Team, Customer Experience): carrying out of the off-boarding; call for the environment to be closed.
- **Pricing & subscriptions** (Product Team, Go-to-Market): ending of the subscription.
- **Records management & retention** (Business Support Team): source of the data rules for off-boarding.
- **Contract support** (Business Support Team): development of the off-boarding process.
- **Automation & agent tooling** (Technical Team): building of the tools that automate off-boarding.

No context-map row ends in DevOps for any of the five. The three rows on off-boarding that enter the Product Team (the process, the data rules, the tools) all end in Customer success & accounts (open question 1).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Delivery engineer (`pt:role/delivery-engineer`).
- **Contributing:** Retirement coordinator (`pt:role/retirement-coordinator`): coordination of data return or deletion when the whole product is switched off.
- **Named on a journey stage, without a graph edge to the capability:** Customer success partner (`pt:role/customer-success-partner`) and Data steward (Business Support Team), in "Retiring a product", stage 4; Site reliability engineer, Records manager, Access administrator (both Business Support Team) and Off-boarding automation engineer (Technical Team), in "Closing a departing customer's environment".

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Scripted steps close access and export data; deletion is irreversible and contract-bound, so a role approves each closure."

## Starts when

- Customer success calls for a departing customer's environment to be closed (`pt:journey/customer-environment-closure`, trigger and stage 1; `pt:journey/customer-off-boarding`, stage 5). The call is made only once the Customer success partner has approved the off-boarding case (`pt:catalog/contract/customer-off-boarding`, guarantee 2 and output "The call to close the environment").
- In "Retiring a product": the Management Team has decided the retirement and each customer is off-boarded (`pt:journey/product-retirement`, stage 4). Product retirement execution opens one off-boarding case per customer in Customer success & accounts, and each closure is called for from that case and approved per customer (Customer Experience 9).

## Ends when

The customer's environment and access are closed and its data is returned, kept or deleted as the data rules require, and that is confirmed to Customer success (`pt:journey/customer-environment-closure`, outcome and stage 6).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Data a legal hold or the retention schedule keeps is not deleted.** The retention schedule and legal holds reach customer data inside a product ([Business Support policy](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md)).
- **The subscription is not ended here, and billing is not stopped here.** Pricing & subscriptions ends the subscription ([the team carries out customer off-boarding](../policies/team-carries-out-customer-off-boarding.md), statement 2).
- **Off-boarding is not led here.** Customer success & accounts carries it out and deals with the customer (same rule).
- **No retirement is decided here** ([reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md)), and the product is not switched off here: that is stage 7 of "Retiring a product" (Product retirement execution, Production infrastructure operation). The switch-off waits until every closure is confirmed or recorded as an exception, with data under a legal hold preserved first (decided 7 December 2026, Product Development 12).
- **Members' access is not revoked here.** Identity & access management revokes access ([access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md)).

- **Deletion follows P-53's method as Backup and restore operation states it** (fourth open register, pt4-059 option A, 11 December 2026). This capability cites that guarantee and keeps its own confirmation: deletion from production done, and the date the backups expire. That confirmation is the record Product retirement execution cites. P-53 is draft policy, partly supported by `pt:rag/research-note-retention-and-disposal-of-product-and-customer-records` (finding 2); it needs evidence on backups expiring normally and on the disposal record as proof.
- **The customer's own user accounts are closed here**; Identity & access management covers Durion people's access only (third open register, pt3-047).

Not settled; each is an open question:

- What is returned, in what form and by when (`pt:catalog/contract/customer-off-boarding`, open question 4).
- The customer withdraws its cancellation after a closure has begun.

## Rules it depends on

- [The team carries out customer off-boarding](../policies/team-carries-out-customer-off-boarding.md) (`pt`, application policy): DevOps closes the customer's environment.
- [The retention schedule and legal holds reach everything](../../../business-support/knowledge-catalog/policies/retention-schedule-and-legal-holds-reach-everything.md) (`bss`).
- [Product succession and retirement are reserved to the Management Team](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md) (`mgmt`).
- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (`bss`).

No rule is recorded for what the data rules are, any retention period, or any law on returning or deleting a customer's data (US or Canada): none is in the RAG.

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/product-retirement`, Retiring a product | 4, Off-boarding of each customer |
| `pt:journey/customer-environment-closure`, Closing a departing customer's environment | 1, Receipt of the closure call; 3, Return of the customer's data; 4, Closure of access and the environment; 5, Deletion of data, including from backups |
| `pt:journey/customer-off-boarding`, Off-boarding a customer | 5, Closure of the customer environment and data return or deletion |

## Specification

[`../specifications/customer-environment-closure.feature`](../specifications/customer-environment-closure.feature)

## Contract

[`../contracts/customer-environment-closure.md`](../contracts/customer-environment-closure.md) (draft)

## Open questions

1. **No context-map row reaches DevOps for off-boarding.** The closure call from Customer success & accounts, the confirmation back, the data rules from Records management & retention and the tools from Automation & agent tooling all cross a domain boundary to or from DevOps with no row. The policy entry already records the gap inside the team.
2. **Who calls for closure in a retirement.** Settled (Customer Experience 9): each customer's closure is called for from the off-boarding case opened for it in Customer success & accounts, and the Delivery engineer approves each closure on its own.
3. **How deletion reaches backups.** Settled (fourth open register, pt4-059 option A): Backup and restore operation states P-53's method once; this capability cites it and confirms deletion from production and the backup expiry date; Records disposal (Business Support) is where the rule comes from, not where the deletion is done. The stage 5 gap of `pt:journey/customer-environment-closure` can be cleared (graph change for the steward).
4. **What is returned, in what form and by when.** The evidence of deletion is P-53's content-free disposal record. No law is stated: US federal and state law (states not listed), Canadian federal and provincial law and the customer contracts would bear on it, and no source is in the RAG.
5. **Customer user accounts.** Settled (third open register, pt3-047, 10 December 2026, with `bss-data-management-security`'s consent): the customer's own user accounts are closed here, in DevOps; Identity & access management covers Durion's people only, so Access revocation on stage 4 of "Closing a departing customer's environment" concerns only Durion people's access (contract guarantee 6). Whether stage 4 should keep Access revocation is a journey question for the steward.
6. **One approval or several.** The graph says "a role approves each closure"; whether return, closure of access and deletion are approved together or one by one is not recorded.
7. **A withdrawn cancellation** after a closure has begun, and a customer that does not take its returned data.
8. **Whether the tools the Technical Team builds are a condition of a closure**, and what the team does before they exist.
