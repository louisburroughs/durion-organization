---
id: pt:catalog/contract/product-launch-coordination
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-launch-coordination
graph_nodes: [pt:capability/product-launch-coordination]
sources:
  - pt:catalog/capability/product-launch-coordination
  - pt:catalog/specification/product-launch-coordination
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/launch-ready-means-minimum-lists-met
  - pt:catalog/contract/roadmap-item-handoff
  - pt:catalog/contract/product-positioning
  - pt:catalog/contract/marketing-materials-production
  - pt:catalog/contract/plan-and-subscription-design
  - pt:catalog/contract/billing-service-configuration
  - pt:catalog/contract/release-deployment
  - pt:catalog/contract/release-planning-and-rollback
  - mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 10)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Customer Experience 10)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-109)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-003)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
---

# Product launch coordination: capability contract

Promises the team, and those who sell, support and educate customers on a release, that a launch carries what the roadmap scheduled, is recorded as ready only once each area has confirmed its own readiness explicitly, goes or waits only on the team's consensus and never on AI's judgement, and is reviewed afterwards by this capability (steward survey, Go-to-Market 10). It sits in **Marketing** (Product Team, Go-to-Market). Written for `pt:journey/product-launch`, stages 1 and 4. The grouping of inputs and outputs and the terms "launch", "launch readiness", "launch decision" and "launch review" are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What is released and when | A confirmed roadmap item scheduling a new product or major release for customers | Product roadmap & improvement; Roadmap steward (`pt:capability/roadmap-item-handoff`), on the two-way row "Product roadmap & improvement / Marketing: what is released and when; the launch review back" (third open register pt3-048; fourth open register pt4-020) | no | always |
| The team's positioning | The positioning the team agreed | Marketing (`pt:capability/product-positioning`, same subdomain) | no | before readiness is confirmed |
| Approved marketing material for the release | Material the Product marketer approved | Marketing (`pt:capability/marketing-materials-production`, same subdomain) | no | before readiness is confirmed |
| The plans and prices for the release | Plans and prices the team agreed, and their setup in billing | Pricing & subscriptions (`pt:capability/plan-and-subscription-design`, `pt:capability/billing-service-configuration`; same domain, shared kernel) | no | before readiness is confirmed; the billing setup is a condition of sales readiness for a launch that sells, not of the launch itself (open register pt-109) |
| Sales readiness | Sales's explicit confirmation that it is ready to sell the release, given by `pt:capability/sales-readiness-confirmation` (not given for a launch that sells until Revenue collection & billing operations has accepted the hand-over of the agreed prices and plans; open register pt-109) | Sales & customer contracts, through `pt:capability/sales-readiness-confirmation`, which the Account executive owns (same domain; open register 2 pt2-003) | no | before readiness is confirmed |
| Support and education readiness | The result of release education readiness: Customer Experience's explicit confirmation that support and education are each ready for the release. The only way stage 4 reaches support and training readiness (steward survey, Customer Experience 10) | Customer Experience (`pt:journey/release-education-readiness`, stage 4), from Customer support and Customer onboarding & education on the context-map rows "Marketing / Customer support" and "Marketing / Customer onboarding & education" ("Launch readiness request; the area's explicit confirmation back", Go-to-Market 10) | no | before readiness is confirmed |
| *Proposed.* What the release changes | The release plan's account of what is changing | DevOps (`pt:capability/release-planning-and-rollback`). Open: its notice goes to Customer support only; no row to Marketing | no | when available |
| Post-launch results | Insights on what the launch did | Business analytics; Business analyst (row "Business analytics / Marketing / insights") | no | before the launch review is recorded |
| The launch decision | The team's go or no-go, and, where an area is not ready, its choice to wait or to go without that area | The team by consensus, recorded in the Team decision record (`pt:capability/team-decision-record`; Management, inside the team; steward survey, Go-to-Market 10) | no | before the market launch |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The launch | What is released, when, and its state | Marketing; the team | no |
| The request to prepare for the launch | What the release is and when, for support and education to prepare | Customer support; Customer onboarding & education, on the rows "Launch readiness request; the area's explicit confirmation back" (Go-to-Market 10); Sales & customer contracts (same domain) | no |
| The launch readiness | Each area's confirmation, and whether every area has confirmed | Marketing; the team | no |
| The launch decision, recorded | That the team decided by consensus to go, to wait, or to go without an area that was not ready | Marketing (`pt:capability/campaign-management`, `pt:capability/lead-generation`, stage 5) | no |
| The launch review | What the launch did, recorded afterwards (stage 6) | Marketing; Product roadmap & improvement, on the same two-way row ("the launch review back"; pt3-048, pt4-020). Carried by the draft cross-domain contract [`marketing-to-product-roadmap-improvement-launch-review`](marketing-to-product-roadmap-improvement-launch-review.md) (fifth open register pt5-024; agreed by `pt-product-evolution`, receiving operation not yet named) | no |

## Preconditions

1. A confirmed roadmap item states what is released and when (scenario "What is launched and when comes from the roadmap"; `pt:catalog/contract/roadmap-item-handoff`).
2. Before readiness is confirmed: the team's positioning is agreed, the material is approved and the plans for the release are agreed (scenario "A launch is ready only when ...", Given; journey outcome).
3. Before readiness is confirmed: sales, support and education have each confirmed their own readiness explicitly (same scenario, When; Go-to-Market 10).
4. Before the launch review is recorded: the launch has run and post-launch results have reached Marketing (scenario "The launch is reviewed afterwards").
5. Before the market launch: the team's consensus to go, or to go without an area that is not ready, is recorded in the Team decision record (scenarios "The team decides the launch by consensus" and "An area that is not ready: the team decides to wait or go without it"; Go-to-Market 10).

## Guarantees

1. A launch carries the content and timing of the confirmed roadmap item, and launch coordination changes neither ("What is launched and when comes from the roadmap"; `pt:catalog/invariant/consensus-not-voting`).
2. Launch readiness is recorded as confirmed only when every area has confirmed its own readiness explicitly; Marketing never confirms another area's readiness ("A launch is ready only when ..."; "An area that has not confirmed is not recorded as ready"; Go-to-Market 10).
3. *Proposed.* AI tracks the checklists and drafts the review; no launch goes on AI's judgement, and a drafted review is not the launch review until a person records it ("AI tracks readiness and drafts the review but decides nothing"; graph mode reason, candidate).
4. Every launch that has run is reviewed by this capability on stage 6 and the review recorded in Marketing; the review changes no agreed roadmap ("The launch is reviewed afterwards"; Go-to-Market 10).
5. Launch coordination deploys nothing and rolls nothing back; those sit in DevOps (`pt:catalog/contract/release-deployment`; `pt:catalog/contract/release-planning-and-rollback`). No scenario.
6. No market launch goes ahead without the team's recorded consensus; where an area is not ready, the launch waits unless the team has decided by consensus to go without it, and the recorded launch says which area it went without ("The team decides the launch by consensus"; "An area that is not ready: the team decides to wait or go without it"; Go-to-Market 10; `pt:catalog/invariant/consensus-not-voting`).
7. Support and education readiness are taken only from the result of release education readiness; launch coordination calls no support readiness or training readiness capability directly ("Support and education readiness come from release education readiness"; steward survey, Customer Experience 10).

8. For a launch that sells, readiness is not recorded as confirmed until sales readiness has been confirmed, and sales readiness is not confirmed until Revenue collection & billing operations has accepted the hand-over of the agreed prices and plans ("Sales readiness is not confirmed before the billing hand-over is accepted", `pt:catalog/specification/sales-readiness-confirmation`; open register pt-109). Support readiness is confirmed in Customer Experience, through `pt:journey/release-education-readiness`.

9. Each area's confirmation means its minimum list is met, as the policy [`launch-ready-means-minimum-lists-met`](../policies/launch-ready-means-minimum-lists-met.md) sets the lists (P-51); the team may add items for a launch. Launch coordination tracks the lists and confirms no item for another area (third open register P-51, pt3-056; fourth open register pt4-047). Scenario "Each area's confirmation means its minimum list is met".

It promises nothing about the order of market launch and deployment (open question 5).

## Error behaviour

Every code is defined in the team's `contracts/errors.md`; those marked *new* were added with this contract. `pt.not-ready.launch-decision-not-agreed` is new with the steward-survey decisions and replaces two retired undecided codes (who makes the launch decision, and what counts as ready).

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A launch is to be taken in and the roadmap item is not confirmed | `pt.not-ready.roadmap-item-not-confirmed` | Nothing is taken in (precondition 1) | Have the Roadmap steward confirm the item |
| A launch is to be taken in and no handed-on roadmap item exists | `pt.not-found.roadmap-item-not-found` | Nothing is taken in | Have the item handed on |
| Launch coordination is asked to change what is released or when | `pt.not-permitted.launch-changes-no-release-content` (*new*) | The release's content and timing are unchanged (guarantee 1) | Take the change to Roadmap prioritization and the team's consensus |
| Readiness is to be confirmed and the positioning is not agreed | `pt.not-ready.positioning-not-agreed` | Readiness is not confirmed (guarantee 2) | Take the positioning to the team's consensus |
| Readiness is to be confirmed and the material is not approved | `pt.not-ready.marketing-material-not-approved` | Readiness is not confirmed | Have the material approved |
| Readiness is to be confirmed and the plans or prices are not agreed | `pt.not-ready.prices-and-plans-not-agreed` | Readiness is not confirmed | Take them to the team's consensus |
| Readiness is to be confirmed and an area has not confirmed its own readiness | `pt.not-ready.launch-area-readiness-not-confirmed` (*new*) | Readiness is not confirmed; no area is confirmed on its behalf (guarantee 2) | Ask that area to confirm |
| A launch review is to be recorded and the launch has not run | `pt.not-ready.launch-not-run` (*new*) | Nothing is recorded as the review (precondition 4) | Wait for the launch |
| *Proposed.* A drafted launch review is to be relied on before a person has recorded it | `pt.not-ready.launch-review-not-recorded` (*new*) | Nothing is given as the launch review (guarantee 3) | Have the Product marketer record the review |
| *Proposed.* A launch is looked for and none is recorded | `pt.not-found.launch-not-found` (*new*) | Nothing is returned | Check which release is meant |
| Launch coordination is asked to deploy or roll back the release | `pt.not-permitted.deployment-sits-in-devops` | Nothing is deployed or rolled back (guarantee 5) | Pass it to Release deployment or Release planning and rollback |
| The market launch is to go ahead, or to go without an area that is not ready, and the team's consensus is not recorded | `pt.not-ready.launch-decision-not-agreed` | No launch goes ahead; the launch waits (guarantee 6) | Take the launch to the team's consensus (Consensus decision-making) |
| *Proposed.* It must be said whether the market launch may come before the release is deployed | `pt.undecided.launch-before-deployment` (*new*) | No market launch is decided on an assumed order | Stop and raise the open question (open question 5) |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: guarantee 1 (the roadmap is the team's by consensus), precondition 2 (positioning and plans are the team's only by consensus) and guarantee 6 (the launch decision is the team's by consensus; Go-to-Market 10).
- Guarantee 3 rests on the graph's mode and mode reason (candidate), not on a catalog rule.
- Guarantee 5 rests on `pt:catalog/contract/release-deployment` and `pt:catalog/contract/release-planning-and-rollback`.
- `mgmt:catalog/policy/disclosure-gate-for-what-leaves-the-company`: does not apply to launch messages; product marketing passes no disclosure gate (Business Support steward survey, Marketing & Analytics Enablement 9; needs agreement from `mgmt-strategy-governance`, whose policy still lists a Product Team's own messages as open).
- `pt:catalog/policy/launch-ready-means-minimum-lists-met`: guarantee 9 (P-51's two minimum lists; fourth open register pt4-047).

## Related capabilities

Edges within `pt:journey/product-launch` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-launch-coordination` | requires | `pt:capability/roadmap-item-handoff` | Precondition 1: what is released and when comes only from a confirmed, handed-on roadmap item (stage 1; graph relation "source of what is being released and when") |
| `pt:capability/product-launch-coordination` | requires | `pt:capability/product-positioning` | Precondition 2: readiness needs the team's agreed positioning (journey outcome, stage 2 before stage 4) |
| `pt:capability/product-launch-coordination` | requires | `pt:capability/marketing-materials-production` | Precondition 2: readiness needs approved material (journey outcome) |
| `pt:capability/product-launch-coordination` | requires | `pt:capability/plan-and-subscription-design` | Precondition 2: readiness needs the plans for the release agreed (journey outcome, "plans ... in place") |
| `pt:capability/product-launch-coordination` | requires | `pt:capability/sales-readiness-confirmation` | Precondition 3 and guarantee 8: sales readiness is confirmed in this capability before the launch's readiness is recorded (open register pt-109). For the Product Team graph |
| `pt:capability/billing-service-configuration` | precedes | `pt:capability/product-launch-coordination` | Stage 3 before stage 4. Not `requires` from Product launch coordination: the billing setup is a condition of sales readiness (`pt:capability/sales-readiness-confirmation` `requires` it), not directly of the launch |
| `pt:capability/product-launch-coordination` | parallel_with | `pt:capability/release-planning-and-rollback` | Same stage (4); no source orders them |
| `pt:capability/product-launch-coordination` | triggers | `pt:capability/user-guide-and-help-content-authoring` | Launch coordination asks Customer Experience to prepare guides for the release (`pt:journey/release-education-readiness`, trigger and stage 2; graph relation "preparation of guides and training for the release"). Since Customer Experience 10 the launch reaches this content only through release education readiness; whether this edge stays is for the graph (Customer Experience's notes) |
| `pt:capability/product-launch-coordination` | precedes | `pt:capability/campaign-management` | Stage 4 before stage 5, "Market launch" |
| `pt:capability/product-launch-coordination` | precedes | `pt:capability/lead-generation` | Stage 4 before stage 5 |
| `pt:capability/product-launch-coordination` | requires | `pt:capability/team-decision-record` | Precondition 5: the market launch needs the team's consensus recorded (Go-to-Market 10). Now in the graph |

## Links

- Capability entry: [`../capabilities/product-launch-coordination.md`](../capabilities/product-launch-coordination.md)
- Specification: [`../specifications/product-launch-coordination.feature`](../specifications/product-launch-coordination.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`../policies/launch-ready-means-minimum-lists-met.md`](../policies/launch-ready-means-minimum-lists-met.md); [`disclosure-gate-for-what-leaves-the-company`](../../../management/knowledge-catalog/policies/disclosure-gate-for-what-leaves-the-company.md)
- Decisions: Product Team `decisions-steward-survey.md` (Go-to-Market 10; Customer Experience 10); Business Support `decisions-steward-survey.md` (Marketing & Analytics Enablement 9); open register pt-109; open register 2 pt2-003; open register 3 P-51, pt3-048, pt3-056; open register 4 pt4-020, pt4-047; open register 5 pt5-024. Product Team domain map, authority table ("the marketing approach and product pricing within limits").
- Cross-domain contracts it relies on: none written. The rows "Marketing / Customer support" and "Marketing / Customer onboarding & education" (launch readiness request and confirmation back, Go-to-Market 10) and "Consensus decisions & escalation / Marketing" (the team's recorded consensus on a launch) exist in the context map, and so does the two-way row "Product roadmap & improvement / Marketing" (what is released and when; the launch review back; pt3-048): the launch review back is carried by the draft [`marketing-to-product-roadmap-improvement-launch-review`](marketing-to-product-roadmap-improvement-launch-review.md) (pt5-024), and what is released and when by `roadmap-item-handoff`. The row "Business analytics / Marketing / insights" is inside Go-to-Market.

## Open questions

1. Settled (Go-to-Market 10): the team decides go or no-go by consensus.
2. Settled (Go-to-Market 10; open register pt-109): each area confirms its own readiness explicitly, and the team decides to wait or go without an area that is not ready. The billing setup is a condition of sales readiness for a launch that sells (the hand-over of agreed prices and plans must be accepted by Revenue collection & billing operations); sales readiness is confirmed by `pt:capability/sales-readiness-confirmation` and support readiness by `pt:capability/support-launch-readiness-confirmation` (Customer Experience, through `pt:journey/release-education-readiness`).
3. Settled (Go-to-Market 10): this capability runs the launch review on stage 6; the journey's stage 6 is to use it (graph change).
4. Settled (third open register pt3-048; fourth open register pt4-020, 11 December 2026): the readiness request and confirmation have their rows (Go-to-Market 10), and what is released and when, with the launch review back, travels on the two-way row "Product roadmap & improvement / Marketing". `pt.undecided.launch-handover-not-agreed` is no longer cited here. Written in draft (fifth open register pt5-024): the cross-domain contract for the launch review back, [`marketing-to-product-roadmap-improvement-launch-review`](marketing-to-product-roadmap-improvement-launch-review.md). `pt-product-evolution` has agreed to it as written. Still open: its receiving operation, and whether an event carries it.
5. Whether the market launch may come before the release is deployed. Needs agreement from `pt-product-development`.
6. Settled (Business Support steward survey, Marketing & Analytics Enablement 9): product marketing, launch messages included, passes no disclosure gate. The decision records that it needs agreement from `mgmt-strategy-governance`.
7. Which advertising rules govern claims made at a launch (US federal, then the states involved, then Canada); the RAG holds no source.
