---
id: pt:catalog/contract/product-health-assessment
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/product-health-assessment
graph_nodes: [pt:capability/product-health-assessment]
sources:
  - pt:catalog/capability/product-health-assessment
  - pt:catalog/specification/product-health-assessment
  - pt:catalog/contract/product-results-reporting
  - pt:catalog/contract/product-roadmap-improvement-to-product-portfolio-management-product-results
  - mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 19)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-30, P-31)
---

# Product health assessment: capability contract

Promises the team that the judgement of whether its product and the team remain sustainable is made by a person from the roadmap and product results, and never stands on computed indicators alone. It promises the Management Team that the judgement declares no team failing and decides no succession, transfer or retirement. It sits in **Product succession & continuity** (Product Team, Product Evolution domain). The capability was proposed by the domain agent and accepted in approval round 3; it is not a domain map row. It states no law. The grouping of inputs and outputs, and the names "health judgement" and "result indicators", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Product health: the roadmap and the product results | The agreed roadmap and the product's results, as evidence of health | Product roadmap & improvement; Roadmap steward (context-map row "product health"; graph edge "source of product health") | no | always |
| *Proposed.* Usage and results analysis | The team's own analysis of usage and results | Business analytics; Business analyst (contributing role). The context-map row "usage insights" ends in Product roadmap & improvement, so it arrives through that subdomain (open question 3) | no (*Proposed*: stated by kind) | Open (open question 3) |
| *Proposed.* Other health signals | Account health, reliability and the product P&L, as `pt:journey/product-health-and-continuity-review`, stage 1, collects them | Customer success & accounts; SRE; Team budget & P&L. Account health crosses into Product roadmap & improvement aggregated, without personal data, and the P&L reaches it as an agreed message from Team budget & P&L (Product Evolution 19); both then arrive here through that subdomain, inside the domain. Reliability has no row (open question 3) | no | Open (open question 3) |
| The Continuity steward's judgement | Whether the product and its team remain sustainable, in the accountable role's judgement | Continuity steward | *Proposed:* Open: it is a judgement about people (open question 5) | for a health judgement to stand |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The result indicators | What the rules compute from the product's results. Open: which (open question 3) | Continuity steward; Roadmap steward | no |
| *Proposed.* The drafted assessment | The indicators and the evidence set out for the Continuity steward to judge | Continuity steward | no |
| The health judgement | Whether the product and its team remain sustainable, with the indicators it rests on | Product succession & continuity (kept there; read by Key dependency tracking, Product continuity planning and Succession case preparation, which share the subdomain) | *Proposed:* Open (open question 5) |
| *Proposed.* The health judgement, for the portfolio review | The same judgement, as the Management Team's journeys collect it | Open: Product portfolio management (Management Team). No context-map row leaves Product succession & continuity; whether it travels with the product results report is not recorded (open question 1) | Open (open question 5) |

## Preconditions

1. *Proposed.* The roadmap and the product results are available from Product roadmap & improvement (specification, scenario "A health judgement is made from the roadmap and product results").
2. *Proposed.* For a health judgement to stand: the Continuity steward has made it (scenarios "A health judgement is made from the roadmap and product results" and "Computed indicators alone are not a health judgement").

## Guarantees

1. *Proposed.* A health judgement says whether the product and its team remain sustainable, and stands with the indicators it rests on (scenario "A health judgement is made from the roadmap and product results").
2. *Proposed.* No health judgement stands on computed indicators alone, and no AI agent makes the judgement about the team; indicators without a judgement are given as indicators only (scenario "Computed indicators alone are not a health judgement"; rests on the capability's candidate mode).
3. The judgement declares no team failing; whether a team is failing is determined by the Management Team (scenario "A judgement that the product or team is not sustainable declares nothing and decides nothing").
4. The judgement decides no split, recruiting of successors, transfer or retirement (the same scenario).
5. It changes no roadmap, no budget and no member's commitments (capability entry, Exceptions; no scenario).

It promises nothing about what "sustainable" means, which indicators are computed, whether the team agrees the judgement, or how and whether it reaches the Management Team (open questions 1 to 4).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* An assessment is asked for and the roadmap or the product results are not available | `pt.not-ready.product-health-evidence-not-available` | No indicators are computed and nothing is drafted (precondition 1) | Have the roadmap agreed and the results set out in Product roadmap & improvement, then ask again |
| *Proposed.* The product's health is relied on and the Continuity steward has made no judgement | `pt.not-ready.product-health-not-judged` | No health judgement stands; indicators are given as indicators only (guarantee 2) | Take the drafted assessment to the Continuity steward |
| The capability is asked to declare a team failing, or to decide a split, successors, a transfer or a retirement | `pt.not-permitted.matter-reserved-outside-team` (existing) | Nothing is declared or decided here (guarantees 3 and 4) | Set the matter out in Succession case preparation; the Management Team determines and decides |
| *Proposed.* A health judgement is looked for and none exists for the product | `pt.not-found.product-health-judgement-not-found` | Nothing is changed | Have an assessment drafted and judged |
| *Proposed.* It must be said what "sustainable" or "failing" means, or which indicators are computed, and no rule says | `pt.undecided.product-health-criteria` | Open: nothing is fixed; no judgement is presented as measured against criteria | Stop and raise the open question (open questions 2 and 3) |
| *Proposed.* It must be said which results the indicators are computed from, or for which period | `pt.undecided.product-results-content-undefined` (existing) | Open | Stop and raise the open question (`pt:catalog/contract/product-results-reporting`, open question 2) |
| *Proposed.* The judgement is to pass to the Management Team and no agreed message carries it | `pt.undecided.product-health-report-not-agreed` | Nothing passes on an unrecorded link; the product results report is unaffected | Stop and raise the open question (open question 1) |
| *Proposed.* It must be said whether the team has to agree the judgement, or the members or the Management Team disagree with it | `pt.undecided.product-health-judgement-contested` | Open: the judgement is held as the Continuity steward made it | Stop and raise the open question (open question 4) |
| *Proposed.* It must be said what the judgement may record about named members, or who may see it | `pt.undecided.product-health-judgement-about-members` | Open: nothing about a named member is recorded on an assumed rule | Stop and raise the open question (open question 5) |

## Rules enforced

- `mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team`: guarantee 3.
- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: guarantee 4.
- Precondition 2 and guarantee 2 rest on the graph's candidate mode, its reason and its owner; no rule in a catalog states them.

## Related capabilities

Edges in the graphs.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-health-assessment` | parallel_with | `pt:capability/product-results-reporting` | Both at stage 1. Both draw on the product's results in Product roadmap & improvement; no source shows the judgement using the report or travelling in it (open question 1) |
| `pt:capability/product-health-assessment` | parallel_with | `pt:capability/financial-risk-reporting` | Both at stage 1; no source shows either using the other's output |
| `pt:capability/product-health-assessment` | parallel_with | `bss:capability/product-p-l-reporting` | Both at stage 1; no source shows either using the other's output in this journey |
| `pt:capability/product-health-assessment` | precedes | `mgmt:capability/investment-case-management` | Stage 1 before stage 3. Mere order: that contract's precondition rests on product results, not on the health judgement |
| `pt:capability/product-health-assessment` | precedes | `mgmt:capability/team-failure-determination` | Stage 1 before stage 5, Identification of products needing action; guarantee 3 leaves the determination there. Mere order |
| `pt:capability/product-health-assessment` | precedes | `mgmt:capability/product-succession-and-retirement` | Stage 1 before stage 5; guarantee 4 leaves the decision there. Mere order |
| `pt:capability/product-health-assessment` | precedes | `pt:capability/succession-case-preparation` | This contract (Outputs); `pt:journey/succession-decision` stages 1 and 2. The health judgement is read by Succession case preparation; no source makes it a required part of a case, so not requires. Both are at stage 1 of this journey |
| `pt:capability/account-health-monitoring` | precedes | `pt:capability/product-health-assessment` | This contract (input "Other health signals", open question 3). Stage 1 before stage 2; whether account health is an input of the assessment is open there, so not requires |

## Links

- Capability entry: [`../capabilities/product-health-assessment.md`](../capabilities/product-health-assessment.md)
- Specification: [`../specifications/product-health-assessment.feature`](../specifications/product-health-assessment.feature)
- Rules: [`team-failure-determination-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/team-failure-determination-reserved-to-the-management-team.md), [`product-succession-and-retirement-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): none recorded for this capability.
- Cross-domain contracts it relies on: none written here. The row "product health" runs inside the Product Evolution domain, where subdomains may share a model. The only row to Product portfolio management starts in Product roadmap & improvement and has its contract, [`product-roadmap-improvement-to-product-portfolio-management-product-results.md`](product-roadmap-improvement-to-product-portfolio-management-product-results.md); whether the health judgement is part of what it carries is open (open question 1).

## Open questions

1. How the health judgement reaches the Management Team: inside the product results report, as its own message, inside a succession case, or not at all. No context-map row leaves Product succession & continuity.
2. What "sustainable" and "failing" mean for a product and for a team (Product Team domain map, open question 5). *Settled in part (fifth open register P-30 and P-31, pt5-075, The Board, 11 December 2026; draft):* a product's failure is never automatic. a review is opened in Product portfolio management when named signals hold for a period: sustained losses beyond the team's approved budget, a declining product health assessment, or a key dependency the team cannot cover; the review chooses improve, transfer, split, cover or retire. The figures and periods are not set (for The Board to set). A failing team is a different matter: it is judged on signs of poor decision-making, not on its product's results, and a failing product, whose causes may lie inside or outside the team, is not by itself a sign of a failing team; which signs count is still open. A declining judgement made here is one of the product's signals; it declares nothing (guarantee 3).
3. Which indicators are computed, from which results and period, and whether account health, reliability, the product P&L and usage analysis are inputs. *Partly settled (Product Evolution 19):* account health (aggregated, without personal data) and the P&L reach Product roadmap & improvement on agreed rows, so they can reach this capability inside the domain; reliability still has no row.
4. Whether the judgement stands on the Continuity steward's word or on the team's consensus, and what follows when members or the Management Team disagree.
5. What the judgement may say about named members, who may see it and how long it is kept. No legal point is stated here; US federal and state law (states not listed) and Canadian law on employee personal information would bear on it and no source is in the RAG.
6. *Settled (approval round 3, 15 December 2026):* the capability is accepted.
7. Guarantee 5 has no scenario.
