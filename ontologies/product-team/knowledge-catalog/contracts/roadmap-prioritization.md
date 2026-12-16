---
id: pt:catalog/contract/roadmap-prioritization
status: accepted
steward: pt:role/roadmap-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/roadmap-prioritization
graph_nodes: [pt:capability/roadmap-prioritization]
sources:
  - pt:catalog/capability/roadmap-prioritization
  - pt:catalog/specification/roadmap-prioritization
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/consensus-decision-making
  - pt:catalog/contract/team-decision-record
  - mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 3)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-053)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-050)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-069)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-052)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03)
---

# Roadmap prioritization: capability contract

Promises a Product Team, and whoever plans or budgets from its roadmap, that the agreed roadmap is an order of improvements within the product's existing scope that the team itself reached by consensus, and that a proposed order is never passed off as the roadmap. Written for `pt:journey/operating-budget-setting`, stage 1 ("Gathering of revenue expectations and planned spend"); the capability's other journeys were read for inputs and triggers only. The capability sits in **Product roadmap & improvement** (`pt:subdomain/product-roadmap-improvement`). The capability and the roles named are accepted (approval rounds 3 and 4a); the grouping of inputs and outputs, with the names "prioritization proposal" and "agreed roadmap", is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Strategic themes | The corporate themes the Management Team has agreed | Strategy (Management Team), over the row "strategic themes" (`mgmt:catalog/contract/strategy-to-product-roadmap-improvement-strategic-themes`) | no | when themes have been set; the prioritization does not wait for them (spec scenario 5) |
| *Proposed.* Feedback and needs | Stated customer needs | Customer feedback & discovery; Customer insight steward (context-map row "feedback & needs") | no (*Proposed*: needs are stated by kind). Whether a stated need can identify a customer or a person is not recorded (open question 7) | Open (open question 4) |
| *Proposed.* Usage insights | Analysis of how the product is used and of its results | Business analytics; Business analyst (context-map row "usage insights") | no (*Proposed*, as above) | Open (open question 4) |
| The R&D fund | What the team has committed from its profit share to R&D | Profit participation allocation; Profit participation steward (context-map row "R&D fund") | no | when the team has committed one |
| The improvements to order | Candidate improvements to the product within its existing scope | Product roadmap & improvement; Roadmap steward | no | always |
| The assessment of an imposed change | Product engineering's report of what a mandatory cross-team change, a retired standard or an ending AI model does to the product, with any binding date | Product engineering, Product Development (Product Evolution 3), made by the new candidate capability `pt:capability/imposed-change-assessment` (open register, pt-053), which reports to Roadmap prioritization. The existing context-map row "Product engineering -> Product roadmap & improvement: Assessment of an imposed change" carries it; no new row is drawn (open register 2, pt2-050) | no | always, when the roadmap is re-ordered for an imposed change |
| Compliant alternatives for a change the team asked Legal about | Advice on compliant paths for a change, given on the team's request | Regulatory compliance advisory, Business Support Team, event `bss:event/compliant-path-design/compliant-alternatives-given` on `bss:catalog/contract/regulatory-compliance-advisory-to-product-roadmap-improvement-compliant-path-design`, consumed by `record-prioritization-proposal` (fourth open register pt4-069) | no | when the team asked (stage 3 of `pt:journey/compliant-path-redesign`); advice, never a gate. The team records its own choice of path in the agreed roadmap; Legal never chooses it |
| The team's decision on the proposed order | That the team reached consensus on the order, or did not | Consensus decisions & escalation (context-map row "team decisions"; `pt:capability/consensus-decision-making`) | no | always, before a proposed order is the roadmap |

Portfolio decisions, funding and capacity from the Management Team reach the subdomain over the two-way row "product results ⇄ portfolio decisions, funding, capacity", but the graph does not relate this capability to it, so they are not an input here (open question 5).

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The prioritization proposal | A proposed order of improvements within the existing scope, with what informed it | The team, for its consensus decision (Consensus decisions & escalation). *Proposed:* Open: the row "team decisions" carries the decision back; no row carries the proposal there (open question 6) | no |
| A request for compliant alternatives (optional, conditional) | The team's plan and what blocks it, sent when the team asks Legal for compliant paths for a change | Regulatory compliance advisory, Business Support Team (`bss:capability/compliant-path-design`, input "The team's plan and what blocks it"), over the existing two-way row between Product roadmap & improvement and Regulatory compliance advisory; *Proposed:* no event id is named (open) | no |
| The agreed roadmap | The order of improvements the team has agreed by consensus | Product roadmap & improvement (kept there; `pt:capability/roadmap-item-handoff`, same subdomain, takes its items on to planning) | no |
| The agreed roadmap, for the forecast | The same fact, the roadmap input to the draft budget (Finance 6) | Revenue and cost forecasting, Team budget & P&L (`pt:capability/revenue-and-cost-forecasting`); the draft budget takes it only through the forecast. Context-map row "Agreed roadmap" (Finance 6) | no |

## Preconditions

1. The improvements to be ordered lie within the product's existing scope (spec scenario "An improvement beyond the product's existing scope is not ordered as an improvement"; domain map, Product roadmap & improvement). An improvement that changes the scope is taken up by `pt:capability/scope-change-initiation`. How the scope is stated is Open (open question 3).
2. Before a proposed order is the agreed roadmap: the team has reached consensus on it (scenarios "The team agrees the order of improvements by consensus" and "A proposed order is not the roadmap until the team has agreed it"; made true by `pt:capability/consensus-decision-making`; `pt:catalog/invariant/consensus-not-voting`, point 1).

3. Before an order is proposed for an imposed change: Product engineering's assessment of the change is in hand (scenario "An imposed change is re-prioritized only on Product engineering's assessment"; Product Evolution 3).

Which of the other informing inputs must be present before an order is proposed is Open: no source makes any of them a condition (open question 4).

## Guarantees

1. The agreed roadmap is an order of improvements within the product's existing scope that the team reached by consensus, and it is kept in Product roadmap & improvement (scenario "The team agrees the order of improvements by consensus"; graph description; context map, "The roadmap is a collective decision").
2. A proposed order is never given as the agreed roadmap before the team has reached consensus on it. Neither the Roadmap steward, a majority of the members, a vote, a tie-breaker nor an AI agent makes it the roadmap (scenario "A proposed order is not the roadmap until the team has agreed it"; invariant, points 1 and 2; graph, role description and mode reason).
3. Without consensus on a new order, an earlier agreed roadmap is unchanged and the matter stays undecided in the team (scenario "Without consensus the roadmap stays as it was"; invariant, point 3).
4. An improvement known to go beyond the product's existing scope is not placed in the order by this capability (scenario "An improvement beyond the product's existing scope is not ordered as an improvement").
5. Strategic themes inform the prioritization and never approve or decline it; the prioritization does not wait for themes that have not been set (scenario "Strategic themes inform the roadmap and do not approve it"; Management Team's cross-domain contract, Permitted interactions and Error behaviour).
6. An imposed change is placed in the order only on Product engineering's assessment; a declared mandatory change then goes to Mandatory change planning, and any other imposed change to Roadmap item handoff with its binding date (scenario "An imposed change is re-prioritized only on Product engineering's assessment"; Product Evolution 3).
7. The agreed roadmap reaches the draft budget only through Revenue and cost forecasting, never directly to Operating budget planning (scenario "The agreed roadmap feeds the forecast"; Finance 6).
8. An agreed roadmap is reopened, changed or replaced only by a new consensus decision of the team; until then it stays as it is (scenario "An agreed roadmap is reopened only by consensus"; Management 7).

It promises nothing about what the roadmap contains beyond the order, the period it covers, the cost of its items, or what the team does when it still cannot reach consensus (open questions 2 and 8). It commits no spend and agrees no budget: the operating budget is agreed by its own consensus decision (`pt:catalog/contract/operating-budget-planning`).

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The agreed roadmap is asked for, or is to be recorded, and the team has not reached consensus on the proposed order (precondition 2) | `pt.not-ready.roadmap-order-not-agreed` | The proposed order is not given or recorded as the roadmap (guarantee 2); an earlier agreed roadmap is unchanged | Take the proposal to the team's consensus decision (Consensus decision-making) |
| The team does not reach consensus on the proposed order | `pt.declined.consensus-not-reached` (raised by `pt:catalog/contract/consensus-decision-making`) | The order is not the roadmap; an earlier agreed roadmap is unchanged (guarantee 3) | As that contract sets out: keep working on it, ask Business Support for coaching and advice, or escalate an unresolved issue |
| A vote or tie-breaker is proposed to settle the order | `pt.declined.vote-or-tie-breaker` (same contract) | The order is not decided | Return to seeking consensus |
| An improvement known to go beyond the existing scope is put forward for the order (precondition 1) | `pt.declined.improvement-outside-existing-scope` | It is not placed in the order (guarantee 4) | Take it up as a scope change (Scope change initiation) |
| *Proposed.* It cannot be said whether an improvement is inside or outside the existing scope | `pt.undecided.new-product-scope-boundary` (existing code) | Open: where the line falls is not defined | Stop and raise the open question (open question 3) |
| An order is to be proposed for an imposed change and Product engineering's assessment is not in hand (precondition 3) | `pt.not-ready.imposed-change-not-assessed` (Product Evolution 3) | No order is proposed for the change (guarantee 6) | Ask Product engineering for its assessment |
| *Proposed.* The agreed roadmap is looked for and the product has none | `pt.not-found.roadmap-not-found` | Nothing is returned as a roadmap | Have one prioritized and agreed |
| *Proposed.* A prioritization proposal is looked for and none exists | `pt.not-found.prioritization-proposal-not-found` | Nothing is returned as a proposal | Have one prepared |
| Strategic themes are looked for and none has been set | `mgmt.not-found.themes-and-goals-not-set` (Management Team's code) | The prioritization goes on without them (guarantee 5) | Carry on with the team's own roadmap |
| *Proposed.* Themes change while the roadmap rests on them | `mgmt.undecided.themes-changed-while-relied-on` (Management Team's code) | Open; the roadmap stays the team's | Stop and raise the open question |
| An agreed roadmap is to be revisited or replaced outside a new consensus decision | `pt.not-ready.roadmap-order-not-agreed` | The agreed roadmap stays as it is (guarantee 8; Management 7) | Take the new order to the team's consensus decision |

## Rules enforced

- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantees 1 to 3 and the first three error rows.
- Guarantee 5 rests on the Management Team's draft cross-domain contract, not on a catalog rule. Precondition 1 and guarantee 4 rest on the domain map's wording of the subdomain, not on a catalog rule.

## Related capabilities

Edges in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/roadmap-prioritization` | parallel_with | `pt:capability/revenue-expectation-forecasting` | Both in stage 1, "Gathering of revenue expectations and planned spend"; no source shows either using the other's output |
| `pt:capability/roadmap-prioritization` | precedes | `pt:capability/revenue-and-cost-forecasting` | The agreed roadmap feeds the forecast (guarantee 7; Finance 6). Replaces the earlier `parallel_with`; now in the graph |
| `pt:capability/imposed-change-assessment` | precedes | `pt:capability/roadmap-prioritization` | Stage 2 before stage 3 of `pt:journey/external-change-into-roadmap`: the assessment of an imposed change is the required input to re-prioritization (precondition 3; open register, pt-053); in the graph, carried on the existing row "Assessment of an imposed change" (open register 2, pt2-050) |
| `pt:capability/roadmap-prioritization` | parallel_with | `pt:capability/capacity-and-cost-planning` | Both in stage 1; no source shows either using the other's output |
| `pt:capability/roadmap-prioritization` | precedes | `pt:capability/commitment-and-capacity-matching` | Stage 1 before stage 2. Mere order |
| `pt:capability/roadmap-prioritization` | precedes | `bss:capability/team-usage-reporting` | Stage 1 before stage 2. Mere order |
| `pt:capability/customer-need-synthesis` | precedes | `pt:capability/roadmap-prioritization` | Input "Feedback and needs", open question 4. Stage 2 before stage 6; stated needs are an input of prioritization, but whether they must be present is open |
| `pt:capability/feedback-loop-closure` | requires | `pt:capability/roadmap-prioritization` | Feedback loop closure contract, precondition 1; guarantee 1 here. A reply rests only on the agreed roadmap this capability keeps |
| `pt:capability/r-d-fund-allocation` | precedes | `pt:capability/roadmap-prioritization` | Input "The R&D fund"; R&D fund allocation contract, guarantee 5. Stage 5 before stage 6. Not requires: the roadmap takes the R&D fund only when the team has committed one |
| `pt:capability/roadmap-item-handoff` | requires | `pt:capability/roadmap-prioritization` | Roadmap item handoff contract, precondition 1: the agreed roadmap is the output of Roadmap prioritization (guarantee 1) |
| `pt:capability/scope-change-modeling` | precedes | `pt:capability/roadmap-prioritization` | `pt:journey/product-scope-change`. Order only: stage 2 before stage 3, check against the product mandate |

Open: the graph holds `parallel_with` in both directions with Revenue expectation forecasting and with Capacity and cost planning (duplicate edges); which direction stays is not decided.

Not reported: an edge to `pt:capability/operating-budget-planning` (stage 4, not adjacent; its contract names no roadmap among its preconditions) or to `pt:capability/consensus-decision-making` (in this journey its stage 5 decides the budget, not the roadmap; the roadmap's own consensus is in `pt:journey/roadmap-cycle`, where this capability `precedes` it).

## Links

- Capability entry: [`../capabilities/roadmap-prioritization.md`](../capabilities/roadmap-prioritization.md)
- Specification: [`../specifications/roadmap-prioritization.feature`](../specifications/roadmap-prioritization.feature)
- Rules: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)
- Decisions: decisions from the steward survey, Product Evolution 3, Finance 6 and Management 7; open registers pt-053, pt2-050, pt4-069, pt5-052; third open register E-0 to E-3, P-17 and K-03
- Cross-domain contracts it relies on: [`strategy-to-product-roadmap-improvement-strategic-themes`](../../../management/knowledge-catalog/contracts/strategy-to-product-roadmap-improvement-strategic-themes.md) (the Management Team's; carries the themes in). None is written here: in this journey the capability hands nothing over a context-map row that Product roadmap & improvement owns (the rows it owns, "roadmap items", "scope changes" and "product health", are carried by other capabilities and other journeys). The rows that carry feedback and needs, usage insights, the R&D fund and team decisions in are owned by the subdomains they start in.

## Open questions

For the steward:

1. *Partly settled (Finance 6):* the agreed roadmap reaches the draft budget through Revenue and cost forecasting, and Operating budget planning requires only the forecast; the context-map row "Agreed roadmap" carries it; whether the forecast reads the agreed roadmap or a costed one is not stated. Earlier text: **What the roadmap supplies to the operating budget, and over which link.** The budget journey uses this capability at stage 1 and names roadmap prioritization under "Comes from"; no context-map row runs from Product roadmap & improvement to Team budget & P&L, and nothing says whether the budget reads the agreed roadmap, a costed roadmap or a fresh prioritization. The answer would change the third output, the stage's content and possibly which capability belongs in the stage. Needs agreement from `pt-finance`.

Parked:

2. **What a roadmap must contain and the period it covers.**
3. **Where the existing product scope ends**, and how it is stated.
4. **Which informing inputs must be present** before an order is proposed.
5. **Portfolio decisions, funding and capacity** from the Management Team: whether they are an input to this capability and whether they bind the order. With it, whether a strategic theme binds the roadmap (Management Team's contract, open question 3). Needs agreement from `mgmt-strategy-governance`.
6. **No context-map row carries the prioritization proposal** from Product roadmap & improvement to Consensus decisions & escalation; the row between them runs the other way ("team decisions").
7. **Whether a stated need or a usage insight can identify a customer or a person.** If so, the personal-data columns above change.
8. *Settled (third open register, E-0 to E-3, `open-register-3/REVISIT.md`, 10 December 2026; P-17, bss3-064):* when the team still cannot reach consensus on the roadmap, Business Support's consensus facilitation comes first, then the Consensus facilitator sends the matter to the Management Team, whose decision binds the team once the team and facilitation have both failed (K-03) (the roadmap is not a hiring decision); the team never sends it to the board of directors itself. No deadlock test: any member may escalate once facilitation was tried and brought no consensus.
9. **How an agreed roadmap is revisited or replaced**, and how long earlier roadmaps are kept. *Partly settled (Management 7):* only by a new consensus decision; retention is still open. With it: *settled (open register, pt-053):* the Product engineering capability that assesses an imposed change is the candidate `pt:capability/imposed-change-assessment`; *settled (open register 2, pt2-050):* its report reaches Product roadmap & improvement on the existing row "Product engineering -> Product roadmap & improvement: Assessment of an imposed change" (Product Team context map; Product Evolution 3), and no new row is drawn.
