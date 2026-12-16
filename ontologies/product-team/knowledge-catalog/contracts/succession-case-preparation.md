---
id: pt:catalog/contract/succession-case-preparation
status: accepted
steward: pt:role/continuity-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/succession-case-preparation
graph_nodes: [pt:capability/succession-case-preparation]
sources:
  - pt:catalog/capability/succession-case-preparation
  - pt:catalog/specification/succession-case-preparation
  - pt:catalog/contract/product-health-assessment
  - pt:catalog/contract/product-continuity-planning
  - mgmt:catalog/contract/product-succession-and-retirement
  - mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team
  - mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team
  - mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-040)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 11)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-032)
---

# Succession case preparation: capability contract

Promises the team that its succession case is the members' own account of the team's situation and options, and never a drafted text alone. It promises the Management Team that the case decides nothing: no split, no recruiting of successors, no transfer, no cover, no rebuild and no finding that the team is failing. It sits in **Product succession & continuity** (Product Team, Product Evolution domain). The capability was proposed by the domain agent and accepted in approval round 3; it is not a domain map row. It states no law. The grouping of inputs and outputs, and the name "drafted succession case", are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's situation | Why support of the product is at risk or the product has outgrown the team, in the members' own words | Continuity steward; the members | *Proposed:* Open: it concerns members' futures (open question 4) | always |
| The options | What the Management Team could decide: a split of the team, the recruiting of successors, a transfer of the product. *Proposed:* Open: whether a retirement (open question 2) | Continuity steward; the members | no | always |
| That the team can no longer run its product | A fact about the team and its product, with the need for cover or a rebuild | Continuity steward; the members | *Proposed:* Open (open question 4) | when it is so |
| *Proposed.* The health judgement | Whether the product and its team remain sustainable (`pt:catalog/contract/product-health-assessment`) | Product succession & continuity (same subdomain) | Open (that contract's open question 5) | Open (open question 2) |
| *Proposed.* The key dependencies and the continuity plan, with any continuity concern | Where the product rests on a single holder; how it stays supported (`pt:catalog/contract/product-continuity-planning`) | Product succession & continuity (same subdomain) | Open: a key dependency finding says which member is the single holder | Open (open question 2) |
| *Proposed.* Product results and roadmap outlook | The product's results and what the roadmap foresees | Product roadmap & improvement; Roadmap steward (contributing role; context-map row "product health") | no | Open (open question 2) |
| *Proposed.* A forecast of revenue and cost | The team's forecast for the options | Team budget & P&L; Team finance steward. Open: no context-map row carries it here (open question 7) | no | Open (open question 7) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| *Proposed.* The drafted succession case | The situation, the options and the evidence set out for the members to write from | Continuity steward | Open (open question 4) |
| The succession case | The team's situation and its options, as the Continuity steward recorded them; where it is so, that the team can no longer run its product and needs cover or a rebuild | Product succession & continuity (kept there) | *Proposed:* Open (open question 4) |
| *Proposed.* The succession case, for the Management Team's decision | The same case, as a ground for a succession decision | Product portfolio management (Management Team): the graph's "destination of the case". Open: no context-map row carries it (open question 1) | Open (open question 4) |

## Preconditions

1. For a succession case to stand: the members have set out the team's situation and the options themselves (specification, scenario "A succession case sets out the team's situation and its options"; rests on the capability's candidate mode).
2. For a succession case to stand: the Continuity steward has recorded it (scenarios "A succession case sets out the team's situation and its options" and "A drafted text alone is not the team's succession case").
3. *Proposed.* For the case to go to the Management Team: a succession case stands (scenario "A drafted text alone is not the team's succession case"). Open: on which agreed message it goes (open question 1).
4. For the case to go to the Management Team: the team has agreed it by consensus, recorded in Consensus decisions & escalation (third open register pt3-040, 10 December 2026; Product Evolution 1). Where the team has lost most of its people, the remaining members agree it; if none remain, the role in Product portfolio management that holds the rebuild speaks for the team (Product Evolution 11). Scenario "The case goes to the Management Team only on the team's consensus" (fourth open register pt4-032).

## Guarantees

1. A succession case sets out the team's situation and its options, and stands as the Continuity steward recorded it (scenario "A succession case sets out the team's situation and its options").
2. *Proposed.* No succession case stands on a drafted text alone, and no AI agent records the case; a draft is given as a draft only (scenario "A drafted text alone is not the team's succession case"; rests on the capability's candidate mode).
3. The case decides no split of the team, recruiting of successors or transfer of the product; the decision remains with the Management Team (scenario "A succession case decides nothing").
4. The case declares no team failing (the same scenario).
5. Where the team can no longer run its product, the case says so and says that cover or a rebuild is needed; the team arranges no cover and begins no rebuild (scenario "A team that can no longer run its product says so in its case").
6. The case does not show computed indicators as a health judgement (capability entry, Exceptions; `pt:catalog/contract/product-health-assessment`, guarantee 2; no scenario).
7. Members who cannot agree the case take the common route for a failed consensus: Business Support's consensus facilitation, then the Management Team's decision, which binds the team once the team and facilitation have both failed (K-03) (the matter is not a hiring decision). The team never sends the case or the disagreement to the board of directors itself (third open register pt3-040; escalation path E-0 to E-3, `open-register-3/REVISIT.md`; scenario "Members who cannot agree the case take the common route", fourth open register pt4-032).

It promises nothing about what a case must hold, how or how fast it reaches the Management Team, what it says about named members, or what the Management Team decides (open questions 1 to 5).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A case is to be recorded and the situation or the options are not set out | `pt.not-ready.succession-case-not-set-out` | No succession case stands (precondition 1) | Have the members set out the situation and the options, then record the case |
| *Proposed.* A succession case is relied on, or is to go to the Management Team, and the Continuity steward has recorded none | `pt.not-ready.succession-case-not-recorded` | No succession case stands; a draft is given as a draft only (guarantee 2) | Take the draft to the members and the Continuity steward |
| The case is to rest on the product's health and no health judgement stands | `pt.not-ready.product-health-not-judged` (existing) | Indicators are not shown as a judgement (guarantee 6) | Have the health judgement made in Product health assessment, or record the case without it. *Proposed:* Open: whether it is required (open question 2) |
| The capability is asked to decide a split, successors or a transfer, to arrange cover, to begin a rebuild or to declare the team failing | `pt.not-permitted.matter-reserved-outside-team` (existing) | Nothing is decided, arranged or declared here (guarantees 3 to 5) | Set the matter out in the case; the Management Team decides |
| *Proposed.* A succession case is looked for and none exists for the product | `pt.not-found.succession-case-not-found` | Nothing is changed | Have a case set out and recorded |
| *Proposed.* It must be said what a case must hold, or whether it may put a retirement, and no rule says | `pt.undecided.succession-case-content` | Open: nothing is fixed; no case is shown as complete against a rule | Stop and raise the open question (open question 2) |
| *Proposed.* The case is to pass to the Management Team and no agreed message carries it, or it must be said how fast a case from a team that cannot run its product goes | `pt.undecided.succession-case-handover-not-agreed` | Nothing passes on an unrecorded link | Stop and raise the open question (open question 1) |
| The case is to go to the Management Team and the team has not reached consensus on it | `pt.declined.consensus-not-reached` (existing) | Nothing passes; the case is held as the Continuity steward recorded it (precondition 4) | Seek the team's consensus; if it fails, take the common route (guarantee 7) |
| Members who cannot agree the case want the matter decided outside the team and consensus facilitation has not been tried | `pt.not-ready.consensus-facilitation-not-tried` (existing) | Nothing is escalated (guarantee 7) | Ask Business Support for consensus facilitation first |
| *Proposed.* It must be said what the case may record about named members or their plans, or who may see it | `pt.undecided.succession-case-about-members` | Open: nothing about a named member is recorded on an assumed rule | Stop and raise the open question (open question 4) |
| *Proposed.* A recorded case is to be changed or withdrawn | `pt.undecided.succession-case-change-or-withdrawal` | Open: the recorded case stands unchanged | Stop and raise the open question (open question 5) |
| *Proposed.* A forecast is to be used in the case and no agreed message brings it to Product succession & continuity | `pt.undecided.forecast-handover-not-agreed` (existing) | Open | Stop and raise the open question (open question 7) |

## Rules enforced

- `mgmt:catalog/policy/product-succession-and-retirement-reserved-to-the-management-team`: guarantee 3.
- `mgmt:catalog/policy/team-failure-determination-reserved-to-the-management-team`: guarantee 4.
- `mgmt:catalog/policy/first-members-and-rebuilding-in-portfolio`: guarantee 5 (rebuild).
- Product Team domain map, Decisions from review, "What is reserved to the Management Team in an emergency?" (arranging cover; no catalog rule): guarantee 5 (cover).
- Preconditions 1 and 2 and guarantee 2 rest on the graph's candidate mode, its reason and its owner; no rule in a catalog states them.

## Related capabilities

Edges in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/product-health-assessment` | precedes | `pt:capability/succession-case-preparation` | Both at stage 1. The health contract's Outputs say the judgement is read by Succession case preparation, and `pt:journey/succession-decision` puts the assessment a stage earlier. Not `requires`: no source makes the judgement a required part of a case (open question 2) |
| `pt:capability/succession-case-preparation` | triggers | `mgmt:capability/product-succession-and-retirement` | The journey's trigger: "A Product Team prepares a succession case". Not `requires`: that contract's precondition 1 also accepts the outcome of the portfolio review or a failure determination |
| `pt:capability/succession-case-preparation` | precedes | `mgmt:capability/investment-case-management` | Stage 1 before stage 2. Mere order: no source shows the investment case using the succession case |

## Links

- Capability entry: [`../capabilities/succession-case-preparation.md`](../capabilities/succession-case-preparation.md)
- Specification: [`../specifications/succession-case-preparation.feature`](../specifications/succession-case-preparation.feature)
- Rules: [`product-succession-and-retirement-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/product-succession-and-retirement-reserved-to-the-management-team.md), [`team-failure-determination-reserved-to-the-management-team`](../../../management/knowledge-catalog/policies/team-failure-determination-reserved-to-the-management-team.md), [`first-members-and-rebuilding-in-portfolio`](../../../management/knowledge-catalog/policies/first-members-and-rebuilding-in-portfolio.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "What is reserved to the Management Team in an emergency?" and "Who forms the first members of a new Product Team, or rebuilds a team that has lost most of its people?"; decisions from the steward survey, Product Evolution 1 and 11; third open register pt3-040, E-0 to E-3 and K-03; fourth open register pt4-032.
- Cross-domain contracts it relies on: none, and none written here. No context-map row carries the succession case from Product succession & continuity to the Management Team; the only row from it carries a retirement's completion report (`product-succession-continuity-to-product-portfolio-management-retirement-completion`). The row "proposals ⇄ venture, succession & failure decisions" starts in New product & ontology proposals; its contract on the Management side, [`product-portfolio-management-to-new-product-ontology-proposals-venture-decisions`](../../../management/knowledge-catalog/contracts/product-portfolio-management-to-new-product-ontology-proposals-venture-decisions.md), covers venture decisions only. The counterpart is [`product-succession-and-retirement`](../../../management/knowledge-catalog/contracts/product-succession-and-retirement.md), which takes a succession case as one ground for a decision.

## Open questions

1. How the succession case reaches the Management Team, and how fast when the team can no longer run its product. No context-map row carries the succession case from Product succession & continuity to the Management Team; the only row from it carries a retirement's completion report (`product-succession-continuity-to-product-portfolio-management-retirement-completion`). The graph names Product portfolio management as the destination. Needs agreement from `mgmt-strategy-governance`.
2. What a case must hold: whether the health judgement, the key dependencies, the continuity plan, the roadmap outlook and a forecast are required parts, and whether a case may put the retirement of the product.
3. Settled (third open register pt3-040, 10 December 2026): the case is recorded by the Continuity steward and submitted on the team's consensus; members who cannot agree take facilitation, then the Management Team's decision; a team with few members follows Product Evolution 11. `pt.undecided.succession-case-team-agreement` retires (replacements `pt.declined.consensus-not-reached` and `pt.not-ready.consensus-facilitation-not-tried`).
4. What the case may say about named members and their plans, who may see it and how long it is kept. The Management Team's contract marks the ground for a decision as holding no personal data; this contract leaves it open. No legal point is stated here; US federal and state law (states not listed) and Canadian law on employee personal information would bear on it and no source is in the RAG.
5. Whether a recorded case can be changed or withdrawn, and until when.
6. Whether the Management Team can ask the team for a case after a portfolio review or a failure determination.
7. The forecast for the case crosses from the Finance domain with no context-map row.
8. *Settled (approval round 3, 15 December 2026):* the capability is accepted.
9. Guarantee 6 has no scenario.
