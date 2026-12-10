---
id: pt:catalog/capability/production-infrastructure-operation
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/production-infrastructure-operation]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - bss:catalog/policy/access-follows-access-policy
  - bss:catalog/policy/emergency-access-not-held-in-identity-access-management
  - pt:catalog/contract/product-handover
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Development 12)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 13)
---

# Production infrastructure operation

Running the product's production hosting and services, including its cloud and technology providers and access to them. In the journey "Transferring a product to successors or another team" it keeps production running while operation passes to the receiving team, and it is where the access the receiving team's members need is asked for (stage 3).

This is a candidate capability (`props.status: candidate`, `basis: map` in the graph). Nothing in this entry is agreed until its steward approves it.

## Where it sits

Subdomain **DevOps**, in the Product Team's **Product Development** domain (`pt:subdomain/devops`). The domain map gives the subdomain "Deploying and running the product in production, including its pipelines and embedded billing integration", and says of the domain: "The team builds, deploys and runs its product; the Technical Team supplies practices and tooling but runs nothing."

The graph relates the capability to two other subdomains:

- **Identity & access management** (Business Support Team): handling of access requests. The context-map row is "DevOps | access requests | Two-way", shown in both teams' maps.
- **SRE** (Product Team, Product Development): destination of operational signals. Same domain, which shares a model ("Release, environment, incident"); the context-map row is "DevOps | SRE | operational signals".

**Cloud & technology providers** are an external party the context map connects to DevOps ("hosting, services", two-way), through an anti-corruption layer as for every external party.

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Delivery engineer (`pt:role/delivery-engineer`).
- **Contributing:** Site reliability engineer (`pt:role/site-reliability-engineer`): operational signals and reliability requirements for the infrastructure.
- **Named on the journey stage, without a graph edge to the capability:** Access administrator (`bss:role/access-administrator`, Business Support Team; "Transferring a product", stage 3).

## How it is done

Candidate, from the graph:

- **Mode:** AI-led and human-approved, with deterministic as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Infrastructure is defined as code and runs itself; changes to production and to access need a role's approval."

## Starts when

Drawn from the triggers of the journeys that use the capability (candidates):

- A product is about to serve its first customers (`pt:journey/production-environment-establishment`, stage 2).
- A member needs access to the product's production systems or providers (`pt:journey/production-access`, stage 1).
- The Management Team decides to transfer the product or split the team, and operation and access are to pass to the receiving team (`pt:journey/product-transfer`, stage 3).
- Capacity is to be adjusted to an approved plan (`pt:journey/capacity-and-cost-cycle`, stage 5), or a new customer's environment is to be provided (`pt:journey/customer-environment-setup`, stage 2).

## Ends when

Running production has no end while the product is in service. A single use ends when:

- A change to production that the Delivery engineer approved has taken effect, or a declined one has not.
- A member's need for access to production has been passed to Identity & access management as an access request, on the Delivery engineer's approval. Granting it is Business Support's Access provisioning, not this capability.
- In "Transferring a product": the receiving team's members who need access to production have had it asked for, and production has kept running. The journey's outcome is "The receiving team runs the product with its knowledge, contracts and access, and customers see no break in service". When the handing-over members' access is removed is not recorded (open question 1).

## Exceptions

Settled by a recorded decision or a catalog rule:

- **Access is not granted here.** Identity & access management grants, reviews and revokes access across Durion ([access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md)); this capability asks.
- **Break-glass access is not held here.** The Management Team holds it (Decisions from review, "What is reserved to the Management Team in an emergency?"; [emergency access is not held in Identity & access management](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md)).
- **The transfer is not decided here.** The Management Team decides on transferring the product (domain map, Product succession & continuity).
- **A retired product's switch-off waits for its customers.** It requires every customer environment closure confirmed or recorded as an exception, with data under a legal hold preserved first (decided 7 December 2026, Product Development 12).
- **The switch-off is carried out here on Product retirement execution's order.** Product retirement execution, in Product succession & continuity, holds the retirement plan and orders the switch-off; this capability carries it out and decides no retirement (decided 7 December 2026, Product Evolution 13).

Not settled; each is an open question:

- A change to production is not approved (rests on the candidate mode only).
- A cloud or technology provider is unavailable.
- Whether the product's accounts and arrangements with its providers pass to the receiving team, and by which capability (`pt:catalog/contract/product-handover`, open question 5).

## Rules it depends on

- [Access follows access policy](../../../business-support/knowledge-catalog/policies/access-follows-access-policy.md) (`bss`, application policy): access to production is granted in Identity & access management, in line with the access policy. The access policy itself is not written.
- [Emergency access is not held in Identity & access management](../../../business-support/knowledge-catalog/policies/emergency-access-not-held-in-identity-access-management.md) (`bss`, policy): nor is it held in DevOps.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- "The Technical Team runs nothing for the team" (Product Team context map, section 4).
- Business Support's security and privacy policies and Management-approved standards are constraints the team accepts as they are (context-map design principle 3). The Product Team "also meets the approved backup and recovery requirements" (Decisions from review); backup is a separate capability.
- Purchases stay within the team budget (context-map row "spend within budget"): hosting and services are bought through Purchasing & outside services, not here.

Which changes to production need the role's approval when infrastructure "runs itself" is settled (third open register, pt3-047, 10 December 2026; open question 3): an automatic adjustment inside approved limits needs no approval.

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/product-transfer`, Transferring a product to successors or another team | 3, Transfer of operation and access |
| `pt:journey/production-access`, Granting and removing production access | 1, Request for production access |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 2, Provision of production infrastructure and access |
| `pt:journey/capacity-and-cost-cycle`, Planning production capacity and its cost | 5 |
| `pt:journey/customer-environment-setup`, Preparing a new customer's environment | 2, Provision of the customer's environment and access |
| `pt:journey/security-incident-product-side`, Handling a security incident in the product | 2 |
| `pt:journey/product-retirement` | 7 |

Other teams' journeys (from their graphs; not examined for this draft):

| Journey | Stage |
| --- | --- |
| `bss:journey/access-review-cycle`, Reviewing who holds access | 1 |

## Specification

[`../specifications/production-infrastructure-operation.feature`](../specifications/production-infrastructure-operation.feature)

## Contract

[`../contracts/production-infrastructure-operation.md`](../contracts/production-infrastructure-operation.md) (draft)

## Open questions

1. **Access during a transfer.** Both teams hold access for an overlap (Product Evolution 14 and 15). The overlap ends when the receiving team has carried one full on-call rotation alone without calling the handing-over team, and at the latest 30 days after the hand-over is confirmed; then the handing-over members' access is removed (third open register, P-54, pt3-059, 10 December 2026; contract guarantee 9). Still open: which team's Delivery engineer approves the receiving members' access requests. For the steward.
2. **Stage 3 names a Business Support role and no Business Support capability.** "Transfer of operation and access" lists the Access administrator, yet neither Access provisioning nor Access revocation is among the stage's capabilities (they are in `pt:journey/production-access`, stages 2 and 5). For the steward.
3. **Which changes to production need the role's approval.** The graph says infrastructure "runs itself" and that "changes to production and to access need a role's approval". Settled (third open register, pt3-047, 10 December 2026): an automatic adjustment inside approved limits (for example of capacity) needs no approval; a change outside them does (contract guarantee 10). `pt.undecided.production-change-approval-scope` is retired. Whether automatic adjustment belongs here or in Capacity and cost planning stays that capability's open question 6.
4. **Whether provider accounts and arrangements pass with the product**, and whether that is this capability, Team vendor management (stage 4) or Product handover. Needs agreement from `pt-finance` and `pt-product-evolution`.
5. **The access policy is not written** (`bss:catalog/policy/access-follows-access-policy`, open question 1), so which access to production a role carries, and what counts as privileged, is not recorded. Needs agreement from `bss-data-management-security`.
6. **Where granting access sits.** The Management context map says "staff access to any company system sits in Workplace technology & support"; the Business Support domain map puts granting access across Durion in Identity & access management. This entry follows the graph edge and the "access requests" row (Identity & access management). See Cross-team conflicts in the run's notes.
7. **Critical accounts.** `pt:journey/production-access`, stage 3, records critical accounts for break-glass through Key dependency tracking and the Management Team's custody. Whether a transfer requires that record to be renewed is not recorded.
8. **What is told to the Management Team.** The context map carries "delivery risk" from DevOps out to the Management Team; whether a transfer of operation is such a risk to report is not recorded.
