---
id: pt:catalog/capability/on-call-and-operating-procedures
status: accepted
steward: pt:role/site-reliability-engineer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/on-call-and-operating-procedures]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 1)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Delivery Practices & Tooling 2)
  - pt:catalog/contract/product-handover
  - pt:catalog/invariant/consensus-not-voting
---

# On-call and operating procedures

Arranging who answers for the product outside working hours and keeping the runbooks they work from. In the journey "Transferring a product to successors or another team" it supplies the approved runbooks that pass to the receiving team as the product's running procedures, and it is where the receiving team's members take on on-call duty for the product (stage 3).

## Where it sits

Subdomain **SRE**, in the Product Team's **Product Development** domain (`pt:subdomain/sre`). The domain map gives the subdomain "Site reliability engineering: keeping the product reliable, and handling incidents with Business Support's security operations where security is involved."

The graph relates the capability to three other subdomains:

- **Responsibilities & TMLUs** (Product Team, Management domain): the record of who has taken on on-call duty. No context-map row carries it from SRE (open question 5).
- **Reliability & observability practices** (Technical Team): source of incident and reliability practices. The context-map row "SRE | reliability and observability practices & tooling" (two-way) carries them (Delivery Practices & Tooling 1). The runbook practice sits in Reliability practice guidance, and on-call stage 2 uses it (Delivery Practices & Tooling 2; the journey stage is the graph's).
- **Security operations & incident response** (Business Support Team): point reached through the on-call route for security incidents. The context-map row is "SRE | incident handling | Two-way".

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Site reliability engineer (`pt:role/site-reliability-engineer`).
- **Contributing:** Incident coordinator (`pt:role/incident-coordinator`): incident coordination steps in the runbooks. Delivery engineer (`pt:role/delivery-engineer`): runbooks for deployment and infrastructure operations.
- **Named on journey stages that use it, without a graph edge to the capability:** TMLU steward (`pt:role/tmlu-steward`; "Arranging on-call cover and runbooks", stage 1); Access administrator (Business Support Team; "Transferring a product", stage 3); Continuity steward (`pt:role/continuity-steward`; `mgmt:journey/product-cover-arrangement`, stage 5).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted, with AI-led and human-approved as the secondary mode.
- **Provider:** in-house.
- **Reason given in the graph:** "Team members agree among themselves who is on call; AI drafts and updates runbooks for a role to approve."

## Starts when

Drawn from the triggers of the journeys that use the capability (candidates):

- The team sets up or revises its on-call arrangement, or members or the product change (`pt:journey/on-call-arrangement`).
- The Management Team decides to transfer the product or split the team, and operation is to pass to the receiving team (`pt:journey/product-transfer`, stage 3).
- A product is about to serve its first customers (`pt:journey/production-environment-establishment`, stage 6, "Readiness of on-call").
- The product is failing or degraded and whoever is on call must be reached (`pt:journey/product-incident`, stage 2).

## Ends when

- On-call duty is taken on, recorded and backed by current runbooks (outcome of `pt:journey/on-call-arrangement`).
- In "Transferring a product": the approved runbooks are at hand for the handover to the receiving team (`pt:catalog/contract/product-handover`, input "Operational knowledge and running procedures" and guarantee 2), and members of the receiving team have taken on on-call duty for the product by their own agreement. Whether the transfer of operation can end before that is not recorded (open question 1).

## Exceptions

- **A member has not agreed.** On-call duty is not placed on a member who has not agreed to take it on (graph mode reason: members "agree among themselves").
- **A drafted runbook is not approved.** It is not a runbook the members on call work from (graph mode reason; candidate).
- **Nobody takes on on-call duty.** What the team then does is not recorded (open question 2).
- **Between two teams.** Who answers for the product out of hours after the transfer is decided and before the receiving team's members have taken on duty is not recorded (open question 1).
- **A security incident out of hours.** The on-call route reaches Business Support's Security operations & incident response (graph edge; `pt:journey/on-call-arrangement`, stage 3). What the route is, is not recorded (open question 6).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant): where the on-call arrangement is put to the team as a collective decision, it is reached by consensus. Whether it is such a decision, or an agreement among the members concerned only, is not recorded (open question 2).
- [The team keeps its own TMLU records](../policies/team-keeps-its-own-tmlu-records.md) (`pt`, policy): the record of who has taken on on-call duty is kept in Responsibilities & TMLUs (graph edge); a member's commitment stays in the team.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- "The team keeps handling its own product incidents" below the level of a declared emergency (Decisions from review, "What is reserved to the Management Team in an emergency?").
- "The Technical Team runs nothing for the team" (context map, section 4): incident and reliability practices are offered, not imposed.
- The Management Team decides on transferring the product (domain map, Product succession & continuity); this capability decides no transfer.

No rule is recorded for the hours on-call covers, how quickly a member on call must answer, how duty rotates, or how it is compensated or balanced (open questions 3 and 4).

## Used by

Product Team journeys:

| Journey | Stage |
| --- | --- |
| `pt:journey/product-transfer`, Transferring a product to successors or another team | 3, Transfer of operation and access |
| `pt:journey/on-call-arrangement`, Arranging on-call cover and runbooks | 1, 2 and 4 |
| `pt:journey/product-incident`, Handling a product incident | 2, Reaching whoever is on call |
| `pt:journey/production-environment-establishment`, Establishing the product's production environment | 6, Readiness of on-call |
| `pt:journey/support-service-review`, Designing and reviewing the support service | 3 |
| `pt:journey/key-person-dependency-reduction`, Reducing a key-person dependency | 3 |

Other teams' journeys (from their graphs; not examined for this draft):

| Journey | Stage |
| --- | --- |
| `mgmt:journey/product-cover-arrangement`, Arranging cover for a product its team cannot run | 5, Handover of what is needed to run the product |
| `tech:journey/reliability-practice-adoption` | 3 |

## Specification

[`../specifications/on-call-and-operating-procedures.feature`](../specifications/on-call-and-operating-procedures.feature)

## Contract

[`../contracts/on-call-and-operating-procedures.md`](../contracts/on-call-and-operating-procedures.md) (draft)

## Open questions

1. **Who answers for the product out of hours during a transfer.** Whether the handing-over team's members stay on call until members of the receiving team have taken on duty, and whether the handover can be confirmed before then, is not recorded. The journey's outcome is "customers see no break in service". For the steward.
2. **What happens when no member agrees to take on on-call duty**, and whether the arrangement is a collective decision of the team (consensus) or an agreement among the members concerned. For the steward.
3. **How on-call is compensated or balanced** (gap on stage 1 of `pt:journey/on-call-arrangement`: "a people and pay question outside this domain; not decided"). No legal point is stated here: how time on call is treated for pay under US federal and state law (states not listed) and in Canada has no source in the RAG. Needs agreement from the Management Team's Human Resources domain agent.
4. **The hours on-call covers, how quickly a member must answer and how duty rotates.** None is recorded; whether a customer's promised service levels (the contract register, read by SRE) set them is not recorded either.
5. **No context-map row carries** the record of who has taken on on-call duty from SRE to Responsibilities & TMLUs. It crosses a domain boundary inside the team. No link is invented here. (Runbooks reach Product succession & continuity on the row "Approved runbooks, on-call", Product Evolution 14.)
6. **The route to security operations.** `pt:journey/on-call-arrangement`, stage 3, uses Business Support's Out-of-hours security response; what the on-call members are given to reach it is not recorded. Needs agreement from `bss-data-management-security`.
7. **Whether on-call duty is a commitment in a member's TMLU.** Stage 1 of `pt:journey/on-call-arrangement` uses TMLU negotiation; no source says the duty must be in the TMLU.
8. **What a runbook must contain and when it is reviewed.** Stage 4 of `pt:journey/on-call-arrangement` reviews after incidents and member changes; no rule sets it.
