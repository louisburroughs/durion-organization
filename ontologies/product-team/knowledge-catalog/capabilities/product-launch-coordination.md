---
id: pt:catalog/capability/product-launch-coordination
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/product-launch-coordination]
sources:
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 10)
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/roadmap-item-handoff
  - pt:catalog/contract/product-positioning
  - pt:catalog/contract/marketing-materials-production
  - pt:catalog/contract/plan-and-subscription-design
  - pt:catalog/contract/billing-service-configuration
  - pt:catalog/contract/release-planning-and-rollback
  - pt:catalog/contract/release-deployment
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-109)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-003)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-030)
---

# Product launch coordination

Prepares and runs the market launch of a product or major release, checks that the team is ready for it and reviews the launch afterwards (graph description). In the journey *Launching a product or major release to market* (`pt:journey/product-launch`) it takes in what is released and when (stage 1) and checks readiness across sales, support and education (stage 4).

## Where it sits

Subdomain **Marketing** (`pt:subdomain/marketing`), Go-to-Market domain, Product Team: "The team's own positioning, materials and campaigns, grounded in the product ontology" (domain map). A subdomain says where the responsibility lives; it does not act.

The graph relates the capability to four subdomains:

- **Product roadmap & improvement** (Product Evolution): "source of what is being released and when". No context-map row links it with Marketing (open question 4).
- **Sales & customer contracts** (Go-to-Market, same domain; shared kernel "Customer, lead, plan, price"): "readiness to sell the release".
- **Customer support** (Customer Experience): "readiness to support the release". No context-map row links it with Marketing.
- **Customer onboarding & education** (Customer Experience): "preparation of guides and training for the release". No context-map row links it with Marketing.

Post-launch results arrive from Business analytics on the row "Business analytics | Marketing | insights" (same domain).

## Roles

- **Accountable:** Product marketer (`pt:role/product-marketer`).
- **Contributing:** Roadmap steward (`pt:role/roadmap-steward`): "Content and timing of the release from the roadmap". Business analyst (`pt:role/business-analyst`): "Post-launch results for the launch review".
- **The Account executive** (`pt:role/account-executive`) no longer contributes to this capability: its part in a launch is as the accountable role of `pt:capability/sales-readiness-confirmation`, which this capability `requires` (open register 2 pt2-003).
- **Named on stage 4 of the journey, with no graph edge to this capability:** Support specialist (`pt:role/support-specialist`) and Education content author (`pt:role/education-content-author`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-assisted**; provider **in-house**. Reason given: "Launch readiness is a cross-domain go or no-go judgement needing coordination between people; AI tracks checklists and drafts the review."

*Proposed* (shape only): a **launch** (one product or major release taken to market), its **launch readiness** (the confirmation, area by area, that sales, support and education are ready), the **launch decision** (the go or no-go judgement, made by a person) and the **launch review** (what the launch did, recorded afterwards).

## Starts when

- The roadmap schedules a new product or a major release for customers (`pt:journey/product-launch`, trigger), and what is released and when has been handed on from Product roadmap & improvement (stage 1, with Roadmap item handoff).
- In `pt:journey/release-education-readiness` (Customer Experience), launch coordination asks Customer Experience to prepare for a launch or major release (trigger and stage 1) and receives its confirmation of readiness (stage 4). Read for triggers only.

## Ends when

- The launch has run and the launch review is recorded (graph description, "reviews the launch afterwards"; journey outcome, "the launch is reviewed").
- Or the launch is not judged ready to go. What follows (a later date, a launch without one area, or a return to the roadmap) is not recorded (open question 2).

## Exceptions

Settled by decision (steward survey, Go-to-Market 10):

- **The launch decision** is the team's: it decides go or no-go by consensus, recorded in the Team decision record.
- **Readiness.** Each area (sales, support, education) confirms its own readiness explicitly. Sales readiness is confirmed by `pt:capability/sales-readiness-confirmation`, which this capability `requires`; for a launch that sells it is not confirmed until Revenue collection & billing operations has accepted the hand-over of the agreed prices and plans (open register pt-109). Support readiness is confirmed by `pt:capability/support-launch-readiness-confirmation` in Customer Experience, reached through `pt:journey/release-education-readiness`.
- **An area is not ready.** The team decides by consensus to wait or to go without it.
- **Proposal** (open register 2 pt2-030, part 3; not a decision): a launch "sells" when its release puts a new or changed plan or price on sale, and this capability marks it so when it takes the launch in; any other launch has no billing condition on sales readiness.
- **The launch review** is run by this capability, on stage 6 of the journey.

Settled by decision (steward survey, Customer Experience 10):

- **Support and education readiness come only through release education readiness.** Stage 4 calls the result of `pt:journey/release-education-readiness` (Customer Experience's confirmation that support and education are ready, its stage 4); launch coordination does not use support readiness or training readiness capabilities directly.

Settled by the graph, the maps or the catalog:

- **The judgement is a person's.** AI tracks the checklists and drafts the review; it does not decide that the launch goes (graph mode reason, candidate).
- **Each area confirms its own readiness.** Readiness of support and education is confirmed by Customer Experience back to launch coordination (`pt:journey/release-education-readiness`, stage 4); sales readiness is confirmed in `pt:capability/sales-readiness-confirmation`, owned by the Account executive (open register 2 pt2-003). Marketing does not declare another area ready.
- **What is launched comes from the roadmap.** Launch coordination takes the content and timing of the release from Product roadmap & improvement (graph relation) and changes neither; the roadmap changes only by the team's consensus ([Consensus, never voting](../invariants/consensus-not-voting.md); `pt:catalog/contract/roadmap-item-handoff`, guarantees on handing on only agreed items).
- **Nothing is deployed here.** An approved release is deployed in Release deployment (DevOps) and rolled back in Release planning and rollback (`pt:catalog/contract/release-deployment`; `pt:catalog/contract/release-planning-and-rollback`).
- **The launch stands on the team's agreed positioning, approved material and agreed plans.** The journey outcome names "positioning, materials, plans and sales readiness in place"; each is the team's only once agreed or approved in its own capability (`pt:catalog/contract/product-positioning`; `pt:catalog/contract/marketing-materials-production`; `pt:catalog/contract/plan-and-subscription-design`).

Not settled; each is an open question:

- Who makes the go or no-go judgement: the Product marketer, the team by consensus, or someone else.
- What counts as ready for each area, and what follows when one area is not ready.
- Whether the market launch waits for the release to be deployed (the journey "Comes from: Product Development: release deployment"; no rule orders them).
- Whether launch messages that leave the company pass Governance's disclosure gate (`pt.undecided.product-marketing-disclosure-gate`).

## Rules it depends on

- [Consensus, never voting](../invariants/consensus-not-voting.md) (Product Team invariant): the roadmap, the positioning and the plans a launch relies on are the team's only by consensus.
- Product Team domain map, authority table: the team decides "the marketing approach and product pricing within limits". No catalog entry states it.
- [What leaves the company passes the disclosure gate](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team): whether it covers a Product Team's own launch messages is open.
- No external constraint is linked. The RAG holds no source on advertising claims made at a launch (US federal and state; Canada).

## Used by

| Journey | Stage |
| --- | --- |
| `pt:journey/product-launch`, Launching a product or major release to market | 1, Intake of what is released and when; 4, Readiness check across sales, support and education |
| `pt:journey/release-education-readiness`, Preparing customers and support for a release | 1, Receipt of what the release changes; 4, Confirmation of readiness to launch coordination |

This draft was written for the first row; the second was read for triggers only.

## Specification

[`../specifications/product-launch-coordination.feature`](../specifications/product-launch-coordination.feature)

## Contract

[`../contracts/product-launch-coordination.md`](../contracts/product-launch-coordination.md) (draft)

## Open questions

1. Settled (Go-to-Market 10): the team decides go or no-go by consensus.
2. Settled (Go-to-Market 10; open register pt-109): each area confirms explicitly, and the team decides to wait or go without an area. The billing setup is a condition of sales readiness for a launch that sells, confirmed by the new candidate `pt:capability/sales-readiness-confirmation`. Settled (third open register P-51, pt3-056, The Board, 10 December 2026, draft): "ready" has a minimum list per area, which each area confirms for itself. Sales: billing hand-over accepted, standard terms available, sales roles briefed, trade-screening route in place for new markets abroad. Support: help content published, support briefed, known issues listed, escalation route named. The team may add items for a launch. Launch coordination tracks the lists and confirms none of them for another area.
3. Settled (Go-to-Market 10): this capability runs the review on stage 6. The graph's journey `pt:journey/product-launch` does not yet use it on stage 6.
4. **Rows settled:** what is released and when, and the launch review back, cross on the two-way row between Product roadmap & improvement and Marketing (open register 3, pt3-048); the readiness request and confirmation cross on the rows from Marketing to Customer support and to Customer onboarding & education (Go-to-Market 10). Still open: no cross-domain contract is written for these rows.
5. **Order of market launch and deployment.** Whether the market launch may happen before the release is deployed is not recorded. Needs agreement from `pt-product-development`.
6. **Notice of the release to customers** is a gap on `pt:journey/production-release` stage 3 (`pt.undecided.release-notice-to-customers`); whether the market launch carries it is not recorded.
7. **Disclosure gate.** Settled (Marketing & Analytics Enablement 9): product marketing, launch messages included, passes no disclosure gate. The decision records that it needs agreement from `mgmt-strategy-governance`, whose disclosure-gate policy still lists a Product Team's own messages as open.
8. **Advertising rules** for claims made at a launch (US federal, then the states involved, then Canada): the RAG holds no source.
