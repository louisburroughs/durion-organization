---
id: pt:catalog/contract/r-d-fund-allocation
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/r-d-fund-allocation
graph_nodes: [pt:capability/r-d-fund-allocation]
sources:
  - pt:catalog/capability/r-d-fund-allocation
  - pt:catalog/specification/r-d-fund-allocation
  - pt:catalog/policy/team-allocates-its-own-profit-participation
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/profit-share-allocation
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/operating-budget-planning
  - pt:catalog/contract/consensus-decision-making
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
---

# R&D fund allocation: capability contract

Promises a Product Team, and Product roadmap & improvement which receives the fund, that the R&D fund is a part of the team's agreed R&D portion that the team itself committed to named R&D work by consensus, and that committing it neither orders the roadmap nor changes the operating budget. Written for `pt:journey/roadmap-cycle`, stage 5 ("Check of funding and capacity"); the capability's other journeys were read for triggers and outcomes only. The capability sits in **Profit participation allocation** (`pt:subdomain/profit-participation-allocation`). It is a draft of a candidate capability; all roles named are candidates, and the names "proposed commitment" and "committed R&D fund" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The R&D portion | The part of the period's profit participation the team agreed for R&D | Profit participation allocation (same subdomain; `pt:catalog/contract/profit-share-allocation`, output "The marketing and R&D portions") | no | always (spec scenario 2) |
| The named R&D work | The work the fund is to be committed to. *Proposed:* Open: what it is (a roadmap item, an innovation trial or other) and who names it (open question 5) | *Proposed:* Open: the journeys name the Roadmap steward and the Innovation liaison at the commitment stage; no context-map row carries anything from Product roadmap & improvement into this subdomain | no | always (spec scenario 1) |
| *Proposed.* Budget fit of the committed R&D fund | What the Team finance steward contributes on the budget (graph, contributing role) | Team budget & P&L; Team finance steward (same domain) | no | Open: the graph names the contribution; nothing makes it a condition (open question 7) |
| The proposed commitment | The R&D portion, or part of it, proposed for named R&D work, with the options modelled | Profit participation steward | no | always, before the team decides |
| The team's consensus on the split | That the Product Team has agreed by consensus the split of its profit share, with the R&D portion and the work it is committed to; that consensus commits the fund, and no consensus of its own is needed (Product Evolution 6) | Consensus decisions & escalation (`pt:capability/consensus-decision-making`). Open: no context-map row between the two subdomains (open question 9) | no | always, before a commitment stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The committed R&D fund | What the team committed from its R&D portion, and to which named R&D work | Product roadmap & improvement, over the row "R&D fund" ([`profit-participation-allocation-to-product-roadmap-improvement-r-d-fund`](profit-participation-allocation-to-product-roadmap-improvement-r-d-fund.md)); kept in Profit participation allocation | no |
| The proposed commitment | The proposal, for the team's consensus decision | The Product Team (Consensus decisions & escalation). Open: no context-map row (open question 9) | no |

## Preconditions

1. The Product Team has agreed the split of its profit share by consensus, and the R&D portion is known (spec scenario "There is no R&D fund before the team has agreed the R&D portion"; made true by `pt:capability/profit-share-allocation`, its guarantee 1).
2. Before a commitment stands: the commitment is part of the split the Product Team has agreed by consensus; agreeing the split commits it, with no consensus of its own (scenarios "The team commits its R&D portion to named R&D work" and "A proposed commitment is not the R&D fund until the team has agreed the split"; `pt:catalog/invariant/consensus-not-voting`; policy `team-allocates-its-own-profit-participation`, point 3; Product Evolution 6).
3. The R&D work the fund is committed to is named (scenario "The team commits its R&D portion to named R&D work"; journey "Committing profit-share funds to marketing and R&D", outcome). What naming requires is Open (open question 5).

## Guarantees

1. Once the team has agreed it by consensus, the R&D fund is recorded as committed to the named R&D work and is available to Product roadmap & improvement (scenario "The team commits its R&D portion to named R&D work"; context-map row "R&D fund").
2. Nothing is committed as the R&D fund for a period before the team has agreed the split with an R&D portion (scenario "There is no R&D fund before the team has agreed the R&D portion").
3. A proposed commitment is never given as the R&D fund until the team has agreed the split that holds it; neither a vote, a tie-breaker nor an option modelled by an AI agent makes it one (scenario "A proposed commitment is not the R&D fund until the team has agreed the split"; invariant, points 1 and 2; graph mode reason).
4. The commitment is the team's own: neither the Business Support Team nor the Management Team commits or changes it (same scenario; policy `team-allocates-its-own-profit-participation`, points 1 and 2).
5. The R&D fund informs the roadmap and orders nothing: it is an input to the prioritization proposal, and the order of the roadmap is set only by the team's consensus on the roadmap (scenario "The R&D fund informs the roadmap and does not order it"; `pt:catalog/contract/roadmap-prioritization`, input "The R&D fund" and guarantee 2).
6. Committing the R&D fund changes no operating budget (scenario "Committing the R&D fund does not change the operating budget"; glossary, "Profit participation", "on top of its operating budget"; `pt:catalog/contract/operating-budget-planning`, guarantee 4).
7. An innovation trial or other R&D work is funded from the R&D fund once a profit share exists; until then nothing is committed as R&D fund and trials come from the team's agreed operating budget (scenario "Before a profit share exists, trials come from the operating budget"; Product Evolution 6).
8. A commitment, once made, changes only when the team reopens it by consensus on a changed split; until then it stays as it is (scenario "A commitment changes only by the team's consensus"; Management 7).

It promises nothing about carry-over of unspent funds or a commitment larger than the R&D portion (open questions 2 and 4). It spends nothing: what is bought or built with the fund is done elsewhere, and tracking it against the budget sits in Budget tracking and variance.

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A commitment is to be proposed or agreed and the team has not agreed the split with an R&D portion (precondition 1) | `pt.not-ready.profit-share-split-not-agreed` (existing) | Nothing is committed (guarantee 2) | Bring the proposed split to the team's consensus decision (Profit share allocation) |
| *Proposed.* A commitment is to be proposed or agreed and no R&D work is named (precondition 3) | `pt.not-ready.r-d-work-not-named` (*new*) | Nothing is committed | Name the work, then propose the commitment again |
| The R&D fund is asked for, or a commitment is to be recorded, and the commitment is not part of a split the team has agreed by consensus (precondition 2) | `pt.not-ready.r-d-fund-commitment-not-agreed` (*new*) | The proposed commitment is not given or recorded as the R&D fund (guarantee 3) | Bring the proposed commitment to the team's consensus decision on the split (Profit share allocation) |
| The team does not reach consensus on the split that holds the commitment | `pt.declined.consensus-not-reached` (existing) | No commitment stands; an earlier commitment is unchanged | Keep working on it, then the common route: Business Support's facilitation, then the Consensus facilitator sends the matter to the Management Team for a decision, which binds the team only when the team and facilitation have both failed to agree (escalation path E-0 to E-3; K-03) |
| A vote or tie-breaker is proposed to settle the commitment | `pt.declined.vote-or-tie-breaker` (existing) | It settles nothing (guarantee 3) | Return to seeking consensus |
| The commitment is to be made or changed by someone outside the team | `pt.not-permitted.r-d-fund-committed-outside-the-team` (*new*) | The R&D fund is unchanged (guarantee 4) | Bring the matter to the team |
| The R&D fund is looked for and none has been committed for the period | `pt.not-found.r-d-fund-not-found` (*new*) | Nothing is returned as the R&D fund; the roadmap is prioritized without one (guarantee 5) | Carry on without it, or have the team commit one |
| *Proposed.* Unspent R&D funds are to be carried into a later period | `pt.undecided.r-d-fund-carry-over` (*new*) | Open: nothing is carried over on an assumption | Stop and raise the open question (open question 2) |
| *Proposed.* A commitment is larger than the agreed R&D portion, or is to be combined with operating budget for the same work | `pt.undecided.r-d-commitment-beyond-r-d-portion` (*new*) | Open: nothing beyond the R&D portion is committed | Stop and raise the open question (open question 4) |
| An innovation trial is to be funded from the R&D fund and no profit share exists yet | `pt.not-found.r-d-fund-not-found` (*new*) | Nothing is committed to the trial as R&D fund (guarantee 7) | Fund the trial from the team's agreed operating budget (Product Evolution 6) |
| A commitment is to be changed or withdrawn after it was made and the team has not agreed the changed split by consensus | `pt.not-ready.profit-share-split-not-agreed` (existing) | The commitment stays as it is (guarantee 8) | Bring the change to the team's consensus; a decision is reopened only by consensus (Management 7) |
| *Proposed.* The calculated profit participation is nil or a loss, so there is no R&D portion | `pt.undecided.profit-share-split-without-distributable-profit` (existing) | Open: nothing is committed | Stop and raise the open question (Product Team domain map, open question 4) |

## Rules enforced

- `pt:catalog/policy/team-allocates-its-own-profit-participation`: points 1 and 2 in guarantee 4 and the not-permitted error; point 3 in precondition 2; point 4 in guarantee 1.
- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantee 3, the declined errors.
- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support` (the Management Team's rule; honoured from the team's side): precondition 1 rests on the calculated figure; the team calculates nothing here.
- Guarantee 6 rests on the Product Team glossary's definition of profit participation and on the operating budget contract, not on a rule entry.

## Related capabilities

Edges within `pt:journey/roadmap-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/improvement-outcome-review` | precedes | `pt:capability/r-d-fund-allocation` | Stage 4 before stage 5. Mere order: no precondition here rests on the review |
| `pt:capability/r-d-fund-allocation` | parallel_with | `pt:capability/operating-budget-planning` | Both in stage 5; no source shows either using the other's output (the Team finance steward's "budget fit" contribution is not a condition; open question 7) |
| `pt:capability/r-d-fund-allocation` | parallel_with | `pt:capability/commitment-and-capacity-matching` | Both in stage 5; no source shows either using the other's output |
| `pt:capability/r-d-fund-allocation` | precedes | `pt:capability/roadmap-prioritization` | Stage 5 before stage 6. Not `requires`: the roadmap takes the R&D fund "when the team has committed one" (guarantee 5) |

Outside this journey, and not reported as an edge from this run: precondition 1 holds only because `pt:capability/profit-share-allocation` produced the R&D portion (a `requires` edge, in `pt:journey/profit-funded-marketing-and-r-d`, which follows "Allocating the team's profit share").

## Links

- Capability entry: [`../capabilities/r-d-fund-allocation.md`](../capabilities/r-d-fund-allocation.md)
- Specification: [`../specifications/r-d-fund-allocation.feature`](../specifications/r-d-fund-allocation.feature)
- Rules: [`../policies/team-allocates-its-own-profit-participation.md`](../policies/team-allocates-its-own-profit-participation.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team steward survey, Product Evolution 6 and Management 7 (`ontologies/product-team/domain-models/decisions-steward-survey.md`). Product Team domain map, "What the team decides, and what is reserved" (delegated column).
- Cross-domain contracts it relies on: [`profit-participation-allocation-to-product-roadmap-improvement-r-d-fund.md`](profit-participation-allocation-to-product-roadmap-improvement-r-d-fund.md) (written with this contract; Profit participation allocation owns what is exposed).

## Open questions

1. *Settled* (Product Evolution 6): agreeing the profit-share split by consensus commits the R&D fund; the commitment has no consensus of its own.
2. **Carry-over of unspent R&D funds** (glossary; journey gap on stage 3 of `pt:journey/profit-funded-marketing-and-r-d`).
3. *Settled* (Product Evolution 6): a trial is funded from the R&D share once a profit share exists, and from the operating budget until then; this capability belongs in stage 2 of `pt:journey/local-innovation-sharing` only once a profit share exists.
4. **A commitment larger than the R&D portion**, or combined with operating budget for the same work.
5. **What "named R&D work" is and who names it.** No row carries anything from Product roadmap & improvement into Profit participation allocation. Needs agreement from `pt-product-evolution`.
6. *Settled* (Management 7): a commitment, once made, is reopened only by the team's consensus (guarantee 8).
7. **What the Team finance steward's "budget fit" contribution is**, and whether it is a check with a result.
8. **A nil share or a loss** (Product Team domain map, open question 4).
9. **No context-map row** between Profit participation allocation and Consensus decisions & escalation for the proposed and the agreed commitment (the same gap as Profit share allocation's open question 4). Needs agreement from `pt-management`.
