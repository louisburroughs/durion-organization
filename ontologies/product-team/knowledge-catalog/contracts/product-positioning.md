---
id: pt:catalog/contract/product-positioning
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-positioning
graph_nodes: [pt:capability/product-positioning]
sources:
  - pt:catalog/capability/product-positioning
  - pt:catalog/specification/product-positioning
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-110)
---

# Product positioning: capability contract

Promises the team, and whoever writes its materials and runs its campaigns, that a positioning they rely on has been agreed by the team by consensus, describes the product only in the published language of the approved catalog, and is the team's own work. It sits in **Marketing** (Product Team, Go-to-Market). Written for `bss:journey/marketing-method-lifecycle`, stage 6, and to hold for `pt:journey/product-positioning`, `pt:journey/product-launch` and `pt:journey/catalog-change-to-market-material`. The grouping of inputs and outputs, and the term "draft positioning", are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The published language | The approved catalog, as the product's language | Catalog stewardship & change control (`pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning`) | no | always, for any description of what the product does |
| The market study | The market, its size and competing or substitute products | Marketing (`pt:capability/market-and-competitor-analysis`, same subdomain) | no | *Proposed:* Open: when there is one; whether it is a condition is not recorded (open question 4) |
| Customer and segment findings | Findings about customers and segments behind the positioning | Business analyst (`pt:role/business-analyst`; graph edge); Business analytics (row "insights") | no | when available |
| Marketing methods | A shared method for positioning, and training | Marketing methods & training, Business Support Team (row "marketing methods, training") | no | when the team uses one; not a condition (`bss:catalog/policy/marketing-and-analytics-methods-and-training-only`) |
| Superseded-constraint flag | That a method the team used for its positioning carries a superseded constraint; the method stays available | Marketing methods & training, Business Support Team (`bss:catalog/contract/marketing-compliance-guidance`, guarantee 5; Marketing & Analytics Enablement 3) | no | when a method is flagged |
| Corporate brand usage rules | The rules for using the corporate brand's own name and marks | Brand & corporate communications, Management Team (graph edge). Not a condition: corporate brand rules do not bind a product brand (Go-to-Market 12; pt-110); *Proposed:* needed only where a piece names both brands | no | *Proposed:* when a piece names both brands |
| The team's consensus decision on the draft | That the team agreed the draft, or did not | Consensus decisions & escalation (`pt:capability/consensus-decision-making`) | no | before the positioning stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The draft positioning | Who the product is for and how it is described, marked as a draft the team has not agreed | The team, through Consensus decisions & escalation | no |
| The team's positioning | The positioning the team agreed | Marketing (`pt:capability/marketing-materials-production`, `pt:capability/campaign-management`); Sales & customer contracts (Go-to-Market shared kernel) | no |

Nothing leaves the Product Team from this capability itself; material that carries the positioning leaves through Marketing materials production and Campaign management.

## Preconditions

1. Before a draft is put to the team: a draft positioning stating who the product is for and how it is described has been recorded (scenario "The positioning becomes the team's only by consensus", Given).
2. Before the positioning stands as the team's: the team has reached consensus on the draft (same scenario, When; `pt:catalog/invariant/consensus-not-voting`).

## Guarantees

1. The team's positioning states who the product is for and how it is described ("The positioning becomes the team's only by consensus"; graph description).
2. A positioning stands only once the team has reached consensus; without consensus the draft stays a draft, no vote or tie-breaker settles it, and any earlier agreed positioning stays as it was ("Without consensus there is no new positioning"; `pt:catalog/invariant/consensus-not-voting`).
3. Options drafted by AI enter the draft only as the Product marketer chooses them, and none is the team's positioning unagreed ("Options drafted by AI are not the positioning"; graph, mode reason, candidate).
4. What the positioning says the product does comes only from the approved catalog; evidence, proposals and drafts are not described as the product's behaviour ("The positioning describes the product only in the published language"; cross-domain contract).
5. The positioning is the team's own: Business Support provides methods and training and does not position the product ("The team positions its own product with Business Support's methods"; Business Support policy).
6. When a method the team used for its positioning is flagged as carrying a superseded constraint, the team re-checks its own positioning and the material made with it; the agreed positioning stays as it was until the team agrees a change (steward survey, Marketing & Analytics Enablement 3; guarantee 2; no scenario).
7. Corporate brand rules do not bind the product brand: the team's positioning is not held to them, and Business Support's marketing guidance on them is advice unless Standards approves a standard (Go-to-Market 12; Marketing & Analytics Enablement 9; open-register pt-110). *Proposed:* **Proposal:** for material that names both brands, the corporate brand's rules apply to the corporate brand's own name and marks wherever they appear, and the product brand part stays the team's.

It promises nothing about what a positioning must contain beyond guarantee 1 (open question 3). Product marketing passes no disclosure gate (Marketing & Analytics Enablement 9).

## Error behaviour

Every code is defined in its team's `contracts/errors.md`; those marked *new* were added with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The draft is to be put to the team and none has been recorded | `pt.not-ready.positioning-not-drafted` (*new*) | Nothing is put to the team | Draft the positioning (precondition 1) |
| The positioning is to be relied on and the team has not agreed it | `pt.not-ready.positioning-not-agreed` (*new*) | Nothing is given as the team's positioning (guarantee 2) | Take the draft to the team's consensus decision |
| The team did not reach consensus on the draft | `pt.declined.consensus-not-reached` | The draft stays a draft; the earlier positioning stands (guarantee 2) | Keep working on it, ask Business Support for coaching and advice, or escalate as the consensus contract sets out |
| A vote or tie-breaker is proposed to settle the positioning | `pt.declined.vote-or-tie-breaker` | Nothing is agreed (guarantee 2) | Return to seeking consensus |
| *Proposed.* A positioning is looked for and none, agreed or draft, is recorded | `pt.not-found.positioning-not-found` (*new*) | Nothing is returned | Draft the positioning |
| A term or rule the positioning would use is not in the published language | `pt.not-found.published-language-entry-not-found` | The product is not described with it (guarantee 4) | Check whether the entry is approved; describe nothing on unapproved material |
| The positioning would rest on an entry not yet approved | `pt.not-ready.entry-not-approved-for-publishing` | The entry is treated as evidence or a proposal (guarantee 4) | Wait for approval, or position without it |
| Business Support is asked to position the product | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the methods (guarantee 5) | Position the product itself; may ask for training or help applying a method |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantee 2 and the consensus and vote rows.
- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 5 and the Business Support row.
- Guarantee 4 rests on `pt:catalog/contract/catalog-stewardship-change-control-to-marketing-accurate-positioning` (published language) and the Product Team context map, "Product Ontology → Go-to-Market and Customer Experience | Published language".
- Guarantee 3 rests on the decided scenario "Options drafted by AI are not the positioning", not on a catalog rule.

## Related capabilities

Edges within `bss:journey/marketing-method-lifecycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/marketing-method-library` | precedes | `pt:capability/product-positioning` | Stage 5 (publication) before stage 6 (use). Not `requires`: the team needs no method to position its product (Business Support policy; context map, open host service) |
| `pt:capability/market-and-competitor-analysis` | precedes | `pt:capability/product-positioning` | Same stage here (6); in `pt:journey/product-positioning` the study is stage 1 and the drafting stage 3, and the study's contract names positioning among its outputs. Not `requires`: no source makes a study a condition (open question 4) |
| `pt:capability/product-positioning` | parallel_with | `pt:capability/marketing-materials-production` | Same stage (6); no source in this journey orders them |
| `pt:capability/product-positioning` | parallel_with | `pt:capability/campaign-management` | Same stage (6); no source in this journey orders them |

## Links

- Capability entry: [`../capabilities/product-positioning.md`](../capabilities/product-positioning.md)
- Specification: [`../specifications/product-positioning.feature`](../specifications/product-positioning.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Business Support `decisions-steward-survey.md` (Marketing & Analytics Enablement 3 and 9); Product Team `decisions-steward-survey.md` (Go-to-Market 12; pt-110). Product Team domain map, authority table; Management Team domain map, Decisions from review (corporate brand; product brands stay with Product Teams).
- Cross-domain contracts it relies on: [`catalog-stewardship-change-control-to-marketing-accurate-positioning.md`](catalog-stewardship-change-control-to-marketing-accurate-positioning.md) (receiving side). The row "Marketing | marketing methods, training" is owned on Business Support's side and carried by [`marketing-methods-training-to-marketing-marketing-methods-training`](../../../business-support/knowledge-catalog/contracts/marketing-methods-training-to-marketing-marketing-methods-training.md).

## Open questions

1. Settled (open-register pt-110, Go-to-Market 12): corporate brand rules do not bind the product brand; the undecided code on corporate brand rules for product marketing is retired. Still a Proposal: for material naming both brands, the corporate brand's rules apply to its own name and marks (`mgmt-strategy-governance` can live with it; `bss-marketing-analytics-enablement` takes no position).
2. Settled (Business Support steward survey, Marketing & Analytics Enablement 9): product marketing passes no disclosure gate. The decision records that it needs agreement from `mgmt-strategy-governance`.
3. What a positioning must state beyond who the product is for and how it is described, and whether it must follow a published method.
4. Whether a market study is a condition of drafting.
5. What happens to material in circulation when the positioning changes.
6. Which advertising rules govern claims about competitors (US federal and state first, then Canada); the RAG holds no source.
