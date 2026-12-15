---
id: bss:catalog/capability/delegated-limits-publication
status: accepted
steward: bss:role/service-catalog-owner
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/delegated-limits-publication]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/context-map.md
  - ontologies/product-team/domain-models/context-map.md
  - bss:catalog/policy/delegated-limits-set-by-the-management-team-published-in-the-service-catalog
  - bss:catalog/policy/contract-signature-by-delegated-authority-or-the-management-team
  - mgmt:catalog/policy/contracts-above-delegated-limits-signed-in-governance
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Service Management 7)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 11)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict 10)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-054)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-05)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-03, P-17; C25)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-02, P-05)
---

# Delegated limits publication

Publishing in the service catalog the limits the Management Team sets for outside buying, delegated contract signature and team pricing, the last of which also covers service credits and refunds. This entry is limited to what the journey *Contract from request to signature* uses of it: the delegated signature limit being there to read when a contract is checked against it.

## Where it sits

Subdomain **Service catalog & service levels**, in the Business Support Team's **Service Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map gives the subdomain's responsibility as "The published list of services, how to request them, the service levels teams can expect, and the limits within which a team may buy a service from outside instead".

The graph relates the capability to Governance in the Management Team ("setting of the limits"), to Contract support in Business Support's Legal domain ("application of the delegated signature limits"), and in the Product Team to Purchasing & outside services ("buying of outside services within the limits"), Pricing & subscriptions ("price setting within the limits") and Customer success & accounts ("decisions on service credits and refunds within the team pricing limit"). The limits reach Business Support on the context-map row "Service catalog & service levels | limits: outside buying, signature, pricing | Into Business Support" (Management map: "Business Support Team | Governance | Delegated limits for outside buying, contract signature and team pricing | Out to the team").

## Roles

- **Accountable:** Service catalog owner (`bss:role/service-catalog-owner`).
- **Contributing:** none in the graph.
- **In this journey, stage 6:** the journey map names the Delegated contract signatory (`bss:role/delegated-contract-signatory`), the Contract counsel (`bss:role/contract-counsel`), the Corporate secretary (Management Team), the Service catalog owner and the Account executive (Product Team) for the stage's four capabilities together. The graph has no edge from the Delegated contract signatory or the Contract counsel to this capability; they read the published limit.
- **On the setting side** (not this capability): Governance rules steward (`mgmt:role/governance-rules-steward`), who owns Delegated limit setting (`mgmt:capability/delegated-limit-setting`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic** (also AI-led and human-approved); provider **in-house**. Reason given there: "Limits are set by the Management Team and published unchanged; a person checks explanatory wording because errors would misstate delegated authority."

*Proposed (shape only):* the limits as they stand in the service catalog are called the **published limits**. Each is published under the name the sources give it: the outside-buying limit, the delegated signature limit and the team pricing limit.

## Starts when

In `bss:journey/contract-request-to-signature`, stage 6, "Check for signature": a negotiated contract is to be checked against the delegated signature limit, and the limit is read from the service catalog. The journey map gives no separate trigger for this capability inside the stage. Publishing itself starts when the Management Team sets or changes a limit (`mgmt:journey/delegated-limit-setting`, stage 5; `bss:journey/delegated-limits-publication`), which is outside this journey.

## Ends when

The limits the Management Team set stand in the one service catalog, and the delegated signature limit can be read there by whoever checks the contract. Whether the contract is within the limit, and who signs it, is decided elsewhere: the one limit check sits in Contract support's Signature routing, which the other capabilities (among them the Product Team's Contract signature routing) call, and a contract above the limit goes to Above-limit contract signature in the Management Team; the check routes, it does not approve (decisions-steward-survey.md, Service Management 7, as amended in review; same as Legal 1). The Product Team's Contract signature routing and Outside service contracting call that one check and publish none of their own; no second limit check is published here (conflict 10). The within-limit signer is a Contract support role named on Governance's list of delegated signatories; nobody signs above the limit, which goes to Governance. The same holds for every limit: each has one check, which other capabilities call and which reads the value published here, and above a limit a team may plan the item but the Management Team decides it, as for signature (product-team decisions-steward-survey.md, Finance 11). The values themselves are still not defined (open question 1).

## Exceptions

Settled by a recorded source:

- **Business Support is asked to set, change or waive a limit.** It does not: the Management Team sets the limits and Business Support publishes them ([policy](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md), points 1 and 2).
- **A separate limit for service credits and refunds.** None is published: credits and refunds fall under the team pricing limit (same policy, point 3).
- **A separate limit for Business Support's own outside help or outside training.** None is published: the one outside-buying limit the Management Team sets applies to every team, Business Support included; above it the above-limit route applies (P-05, bss3-053, The Board, 10 December 2026). No figure is given.
- **A gate.** Reading a published limit needs nobody's approval: every interface to a Product Team is "a service they request or a published constraint with help to meet it" (context map, section 4).

Not settled; each is an open question:

- **A limit has no value.** No limit is defined yet (`CLAUDE.md`, Known gaps; journey map, stage 6 gap). What the catalog shows meanwhile is not recorded.
- The explanatory wording the graph says a person checks: who checks it, and against what.
- How those who rely on a limit are told when it changes.
- A limit the Management Team has set that differs from what the catalog shows: which one binds meanwhile.

## Rules it depends on

- [The Management Team sets the delegated limits; Business Support publishes them in the service catalog](../policies/delegated-limits-set-by-the-management-team-published-in-the-service-catalog.md) (Business Support Team, draft; written with this entry).
- [Contract support prepares; a contract is signed under delegated authority within the limits, and by the Management Team above them](../policies/contract-signature-by-delegated-authority-or-the-management-team.md) (Business Support Team, draft), point 4.
- [Contracts above a delegated signature limit are signed in Governance](../../../management/knowledge-catalog/policies/contracts-above-delegated-limits-signed-in-governance.md) (Management Team, draft), point 3.
- "One published catalog and set of service levels for every team. Each team uses it in its own terms." (context map, section 2) and "Enable, don't gate" (design principle 2). Recorded, but no catalog entry exists.

## Used by

- `bss:journey/contract-request-to-signature`, "Contract from request to signature", stage 6, Check for signature.
- Also, per the graphs (not taken through phase 5): `bss:journey/delegated-limits-publication` stages 2, 3 and 5; `bss:journey/pricing-advice` stage 2; `bss:journey/expense-advice` stage 2; `bss:journey/credit-refund-financial-effect` stage 2; `bss:journey/profit-rule-or-limit-change-impact` stage 1; `bss:journey/purchase-advice` stage 5; `bss:journey/buying-rule-change-propagation` stage 3; `bss:journey/unlisted-request-handling` stage 3; `bss:journey/outside-buying-clarification` stage 2; `bss:journey/new-team-service-onboarding` stage 3; `mgmt:journey/service-credit-or-refund-issuance` stage 2; `mgmt:journey/delegated-limit-setting` stage 5; `pt:journey/product-purchase-to-payment` stage 1; `pt:journey/above-limit-contract-signature` stage 1; `pt:journey/price-and-plan-change` stage 4; `pt:journey/pricing-limit-change` stage 1. Their uses (the outside-buying and team pricing limits, and publishing a changed limit) are outside this entry.

## Specification

[`../specifications/delegated-limits-publication.feature`](../specifications/delegated-limits-publication.feature)

## Contract

[`../contracts/delegated-limits-publication.md`](../contracts/delegated-limits-publication.md) (draft). The published limits reach a Product Team's Purchasing & outside services on the row realized in [`service-catalog-service-levels-to-purchasing-outside-services-service-catalog`](../contracts/service-catalog-service-levels-to-purchasing-outside-services-service-catalog.md) (draft), which already lists them as exposed.

## Personal data

A limit is a fact about delegated authority, not about a person. No source has a published limit name a person, and this entry is written with none. Who may sign is a different list, kept in Governance (`mgmt:capability/signing-authority-register`). Nothing about a person is stored in this repository.

## Open questions

1. **The limits have no values.** Until they do, nothing can be published as a limit and no contract can be checked against one. Whether a limit is one figure, or differs by team, by kind of contract or by counterparty, is not recorded either. The fourth open register (11 December 2026) settled how the upper dollar cap is formed (P-03, mgmt4-063, a rule set and reviewed by the Management Team, K-18) and how "one month's fees" is measured for credits and refunds (P-17); they reach this capability with the limit as set and are published as set (contract open question 5). No figure exists yet. The fifth open register (The Board, 11 December 2026) chose nothing more now (P-05, option A): the limits stay in relative form, and the dollar cap is set at the first operating budget (P-02, option A). Parked (C25): the P-31 row should name the Management Team as the body that sets the cap before the cap is published here.
2. **No context-map row carries the published limits to the Product Team's Pricing & subscriptions or Customer success & accounts.** The row to Contract support (Legal domain), where the graph has them applied, exists and needs no new row (open register bss-016); the Product Team's Sales & customer contracts calls Signature routing for the limit check (Service Management 7). The only row to a Product Team from this subdomain lands in Purchasing & outside services. Between domains "only agreed messages cross".
3. **Two routes to a Product Team.** The Management context map sends limits to Product Teams directly ("Product Teams | Governance | Pricing, spending, outside-buying and signature limits out ..."; Product Team map: "Consensus decisions & escalation | limits, contract signature, escalations") as well as to Business Support for publication. Which a team relies on, and what happens if they differ, is not recorded. Needs agreement from `mgmt-strategy-governance`.
4. **A "spending" limit** is named in that Management row and nowhere else. Whether it is a fourth limit to publish is not recorded.
5. **The check of explanatory wording** (graph, reason for the mode): who checks, when, and whether a limit can be published before the wording is checked. No scenario is written for it.
6. **"Published unchanged"** is the graph's wording (a candidate), not a decision. The specification relies on it for one scenario; the policy states only that publishing does not set a limit.
7. **Telling those who rely on a limit that it changed.** "No capability covers announcing catalog changes to teams" (gap in `bss:journey/new-service-introduction`, stage 8; the journey's stages are unchanged, bss2-054).
8. *(Closed, second confirmation cycle, Q-051 (4), 10 December 2026.)* The row from Governance ("limits: outside buying, signature, pricing") is realized by `mgmt:catalog/contract/governance-to-service-catalog-service-levels-delegated-limits`, written by the Management Team, which owns what is exposed; its event `limits-set` is consumed by `publish-limits`.
9. **Whether a published limit passes through a catalog change** approved by the Service catalog owner (Service catalog publication is AI-led and human-approved) or is published by rule with no approval (this capability is deterministic) is not stated.
10. **Role question, parked:** who holds the Service catalog owner role is a role question for the Management domain map's open questions.
