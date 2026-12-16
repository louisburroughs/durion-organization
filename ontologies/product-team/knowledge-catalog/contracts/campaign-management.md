---
id: pt:catalog/contract/campaign-management
status: accepted
steward: pt:role/product-marketer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/campaign-management
graph_nodes: [pt:capability/campaign-management]
sources:
  - pt:catalog/capability/campaign-management
  - pt:catalog/specification/campaign-management
  - pt:catalog/contract/marketing-materials-production
  - pt:catalog/contract/marketing-goal-setting
  - bss:catalog/policy/marketing-and-analytics-methods-and-training-only
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 14)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-110)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Marketing & Analytics Enablement 9)
---

# Campaign management: capability contract

Promises the team that no campaign runs and nothing is spent on one until the accountable role has approved its plan and spend, that a running campaign stays within that spend and uses only approved material, and that the campaign is the team's own work. It sits in **Marketing** (Product Team, Go-to-Market). Written for `bss:journey/marketing-method-lifecycle`, stage 6, and to hold for `pt:journey/marketing-campaign`, `pt:journey/product-launch`, `pt:journey/sales-channel-review` and `pt:journey/profit-funded-marketing-and-r-d`. The grouping of inputs and outputs, and the terms "campaign plan" and "campaign review", are *Proposed*. It states no law.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The marketing fund committed | The marketing portion of the profit share, committed when the team agrees the profit-share split by consensus, and what remains of it | Profit participation allocation (row "marketing fund"; Profit participation steward, graph edge) | no | when the campaign is paid from the fund (steward survey, Go-to-Market 13) |
| The agreed operating budget | The team's agreed budget, which may fund campaigns until a profit share exists | Team budget & P&L (Finance, inside the team). *Proposed:* Open: no context-map row to Marketing | no | when no profit share exists yet (Go-to-Market 13) |
| The published prices and plans | The prices and plans the team agreed and published | Pricing & subscriptions (same domain, shared kernel) | no | always (Go-to-Market 14) |
| The team's sales channels | The channels the team chose | Sales & customer contracts (`pt:capability/sales-channel-selection`; same domain) | no | always (Go-to-Market 14) |
| The team's marketing goals | Goals and agreed measures | Marketing (`pt:capability/marketing-goal-setting`, same subdomain) | no | when the campaign answers agreed goals (journey trigger) |
| Approved material | Pieces of marketing material approved for release, each checked against advertising and marketing-consent rules in Marketing material compliance check (`pt:capability/marketing-material-compliance-check`, same subdomain; steward survey, Marketing & Analytics Enablement 8) | Marketing (`pt:capability/marketing-materials-production`, same subdomain) | no | always, for any piece the campaign uses |
| The team's agreed marketing approach | The approach the team agreed by consensus, within which the Product marketer approves campaigns | *Proposed:* Consensus decisions & escalation (Team decision record; Management, inside the team; Marketing & Analytics Enablement 8; no context-map row carries it to Marketing) | no | always, before a plan is approved |
| Insights on what works | Marketing effectiveness insights | Business analytics (row "insights"; Business analyst, graph edge) | no | when available |
| Marketing methods and templates | Shared methods and templates for planning campaigns | Marketing methods & training, Business Support Team (row "marketing methods, training") | no | when the team uses them; not a condition (Business Support policy) |
| What comes back from channels and agencies | Campaign delivery and response, translated at the edge | External party: marketing channels & agencies (context map, "campaigns", two-way, through an anti-corruption layer) | *Proposed:* Open (open question 7) | while the campaign runs |
| The approval of the plan and spend | That the accountable role, having checked the plan and its spend, approves or declines it | Product marketer (`pt:role/product-marketer`) | no | always, before the campaign runs |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The proposed campaign plan | Goals, channels, materials and spend, awaiting the accountable role's check | Product marketer | no |
| The approved campaign plan | The plan and spend the accountable role approved | Marketing | no |
| The campaign, as run | What is sent through each channel or agency under the approved plan | External party: marketing channels & agencies (two-way row) | *Proposed:* no, as *Proposed*; Open (open question 7) |
| Interest raised | Prospects' interest the campaign raised, for lead generation | Marketing (`pt:capability/lead-generation`) and Sales & customer contracts (row "leads") | *Proposed:* Open (open question 7) |
| The campaign review | What the campaign did against its plan and spend, *Proposed:* approved by the accountable role | Marketing; Business analytics (`pt:capability/marketing-effectiveness-analysis`, same domain) | no |

## Preconditions

1. A campaign plan stating its goals, channels, materials and spend has been recorded (scenario "A campaign runs only on an approved plan and spend", Given).
2. Before the campaign runs or anything is spent: the Product marketer has checked and approved the plan and its spend (same scenario, When; "Without an approved plan no campaign runs and nothing is spent"; graph mode reason, candidate).
3. Every piece of material the campaign uses has been approved in Marketing materials production ("A campaign uses only approved material"; `pt:catalog/contract/marketing-materials-production`, guarantee 2) and checked in Marketing material compliance check (Marketing & Analytics Enablement 8).
4. Before a plan is approved: the team has agreed its marketing approach by consensus, and the plan falls within it ("The Product marketer approves a campaign within the team's agreed approach"; Marketing & Analytics Enablement 8).

## Guarantees

1. With an approved plan and spend, the campaign can be run through the channels and agencies in the plan, and AI may run it within the approved spend ("A campaign runs only on an approved plan and spend"; graph secondary mode, candidate).
2. Without an approved plan no campaign runs and nothing is spent on it ("Without an approved plan no campaign runs and nothing is spent").
3. A running campaign does not spend beyond its approved spend; more spend needs a changed plan approved ("A campaign is not run beyond its approved spend"; graph mode reason).
4. A campaign uses only approved material ("A campaign uses only approved material").
5. The campaign is the team's own: Business Support provides methods, templates and training and does not run it ("The team runs its own campaigns with Business Support's methods"; Business Support policy).
6. *Proposed.* A campaign review stands only once the accountable role has approved it (graph mode: a role approves; Proposed shape, no scenario).
7. A plan's spend is approved only against a stated source: the committed marketing fund, against which a purchase paid from it is checked, or, until a profit share exists, the agreed operating budget ("A campaign is funded from the operating budget before a profit share exists"; "A purchase paid from the marketing fund is checked against the fund"; Go-to-Market 13).
8. A campaign plan uses the published prices and plans and the team's chosen sales channels as they stand ("A campaign uses the published prices and channels"; Go-to-Market 14).
9. The Product marketer approves a campaign plan within the marketing approach the team agreed by consensus; a plan within that approach needs no consensus of its own, and a plan outside it is not approved until the team has agreed the approach it needs ("The Product marketer approves a campaign within the team's agreed approach"; steward survey, Marketing & Analytics Enablement 8).
10. A campaign uses only material that has passed the team's own Marketing material compliance check, which applies Business Support's marketing compliance guidance; this capability checks no material itself (Marketing & Analytics Enablement 8; no scenario).

It promises nothing about which advertising or marketing-consent rules apply to each channel, or prospect data (open questions 3 and 7).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`; the others exist. `pt.not-ready.campaign-funding-not-available` and `pt.declined.campaign-spend-beyond-marketing-fund` are new with the steward-survey decisions and replace the undecided funding code.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A plan is to be approved and none has been recorded | `pt.not-ready.campaign-plan-not-recorded` (*new*) | Nothing is approved | Prepare the plan (precondition 1) |
| The campaign is asked to start, or to spend, and the plan has not been approved | `pt.not-ready.campaign-plan-not-approved` (*new*) | It does not run and nothing is spent (guarantee 2) | Take the plan to the accountable role's check |
| The plan is declined at the check | `pt.declined.campaign-plan-not-accepted` (*new*) | No campaign runs on it | Change the plan and propose it again |
| Continuing would spend more than the approved spend | `pt.declined.campaign-spend-beyond-approved` (*new*) | Nothing more is spent (guarantee 3) | Propose a changed plan and spend |
| The campaign would use a piece that is not approved | `pt.not-ready.marketing-material-not-approved` (*new*, from `pt:catalog/contract/marketing-materials-production`) | The piece is not used (guarantee 4) | Have the piece approved, or plan without it |
| *Proposed.* A campaign review is to be relied on and has not been approved | `pt.not-ready.campaign-review-not-approved` (*new*) | Nothing is given as the campaign's review (guarantee 6) | Take the review to the accountable role's check |
| *Proposed.* A campaign is looked for and none is recorded | `pt.not-found.campaign-not-found` (*new*) | Nothing is returned | Prepare a campaign plan |
| Business Support is asked to run the campaign | `bss.declined.marketing-and-analysis-stay-with-team` | The team still holds the methods (guarantee 5) | Run the campaign itself; may ask for training or help applying a method |
| Spend is to be approved and there is neither a committed marketing fund nor, before a profit share exists, an agreed operating budget to fund it | `pt.not-ready.campaign-funding-not-available` | No spend is approved (guarantee 7) | Wait for the team's agreed budget or its consensus on the profit-share split |
| A purchase paid from the marketing fund would exceed what remains of the fund | `pt.declined.campaign-spend-beyond-marketing-fund` | Nothing is spent beyond the fund (guarantee 7) | Propose a smaller spend, or take more funding to the team |
| A plan is to be approved and the team has agreed no marketing approach, or the plan falls outside the agreed one | `pt.not-ready.marketing-approach-not-agreed` (replaces `pt.undecided.campaign-plan-consensus` here) | The plan is not approved (guarantee 9) | Take the approach to the team's consensus (Consensus decision-making) |
| The campaign would use a piece that has not passed the Marketing material compliance check | `pt.not-ready.marketing-material-compliance-not-checked` | The piece is not used (guarantee 10) | Have the piece checked in Marketing material compliance check |
| *Proposed.* It must be known which advertising and marketing-consent rules the campaign must meet | `pt.undecided.marketing-compliance-check-before-release` (*new*) | No campaign is presented as having passed a check against rules nobody has stated | Stop and raise the open question (open question 3). Who checks is settled (Marketing & Analytics Enablement 8) |
| *Proposed.* A channel or agency is unavailable while the campaign runs | `pt.provider-unavailable.marketing-channel-unavailable` (*new*) | Nothing more is sent through it; spend stays within the approved spend | Wait, or propose a changed plan with another channel |

## Rules enforced

- `bss:catalog/policy/marketing-and-analytics-methods-and-training-only`: guarantee 5 and the Business Support row.
- Guarantees 1 to 3 rest on decided scenarios of the accepted specification; guarantee 6 rests on the graph's mode (candidate).
- Guarantee 4 rests on `pt:catalog/contract/marketing-materials-production`, guarantee 2.
- Product Team domain map, Decisions from review (the team places its own orders within its limits): this capability places none; an agency is engaged through Purchasing & outside services.

## Related capabilities

Edges within `bss:journey/marketing-method-lifecycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `bss:capability/marketing-method-library` | precedes | `pt:capability/campaign-management` | Stage 5 before stage 6. Not `requires`: the team needs no method to run a campaign |
| `pt:capability/campaign-management` | parallel_with | `pt:capability/market-and-competitor-analysis` | Same stage (6); no source orders them |

Precondition 3 is made true by `pt:capability/marketing-materials-production`, but only for a campaign that uses material; the two are reported as `parallel_with` in that contract because the marketing campaign journey orders them both ways (planning before materials, delivery after). `pt:capability/product-positioning` parallel_with this capability is reported in that contract.

## Links

- Capability entry: [`../capabilities/campaign-management.md`](../capabilities/campaign-management.md)
- Specification: [`../specifications/campaign-management.feature`](../specifications/campaign-management.feature)
- Rules: [`marketing-and-analytics-methods-and-training-only`](../../../business-support/knowledge-catalog/policies/marketing-and-analytics-methods-and-training-only.md)
- Decisions: Product Team steward survey, Go-to-Market 13 and 14; Business Support steward survey, Marketing & Analytics Enablement 8 and 9; open register pt-110; Product Team domain map, authority table and Decisions from review (purchasing).
- Cross-domain contracts it relies on: none written. The row "Profit participation allocation | Marketing | marketing fund" is owned on Finance's side; the row "Marketing | marketing methods, training" on Business Support's side. The rows "Marketing | Sales & customer contracts | leads" and "Business analytics | Marketing | insights" are inside the Go-to-Market domain (shared kernel). Marketing channels & agencies are an external party behind Marketing's anti-corruption layer.

## Open questions

1. Settled (Go-to-Market 13): before a profit share exists the agreed operating budget may fund campaigns; a purchase paid from the marketing fund is checked against the fund. Still open: no context-map row carries the operating budget from Team budget & P&L to Marketing. Needs agreement from `pt-finance`.
2. Settled (steward survey, Marketing & Analytics Enablement 8): the Product marketer approves campaigns within an approach the team agreed by consensus (guarantee 9). Still open: where the agreed approach is recorded beyond the Team decision record, and no context-map row carries it to Marketing.
3. Settled in part (Marketing & Analytics Enablement 8): material is checked in the team's own Marketing material compliance check, using Business Support's guidance (guarantee 10). Still open: the advertising and marketing-consent rules for each channel (US federal and state first, then Canada); the RAG holds no source.
4. How Marketing asks Purchasing & outside services to engage an agency or channel (no context-map row).
5. Whether campaign results and spend reach Team budget & P&L (no context-map row).
6. Settled (Marketing & Analytics Enablement 9): a campaign passes no disclosure gate; the decision records that it needs agreement from `mgmt-strategy-governance`. Settled (open-register pt-110, Go-to-Market 12): the corporate brand's usage rules do not bind a product brand. **Proposal** (stays a Proposal): for material naming both brands, the corporate brand's rules apply to its own name and marks.
7. What prospect data a campaign may hold and use, and under which privacy requirements (no row carries privacy requirements to Marketing).
