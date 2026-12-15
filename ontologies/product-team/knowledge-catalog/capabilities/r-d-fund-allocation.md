---
id: pt:catalog/capability/r-d-fund-allocation
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/r-d-fund-allocation]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-allocates-its-own-profit-participation
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/profit-share-allocation
  - pt:catalog/contract/profit-share-allocation
  - pt:catalog/contract/roadmap-prioritization
  - pt:catalog/contract/operating-budget-planning
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Product Evolution 6)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
---

# R&D fund allocation

Committing part of the team's profit share to research and development for the product. What is committed is the **R&D fund**: the part of the team's profit participation it has committed to R&D, available to the roadmap (Product Team glossary).

It is written for `pt:journey/roadmap-cycle`, stage 5 ("Check of funding and capacity"); the capability's other journeys were read for triggers and outcomes only.

## Where it sits

Subdomain **Profit participation allocation**, in the Product Team's **Finance** domain (`pt:subdomain/profit-participation-allocation`). The domain map gives the subdomain "Allocating the team's share of distributable profit, as Business Support Financial Advisory defines it (C-04), to marketing, bonuses or R&D, and setting its bonus structure within corporate rules", and lists allocating the profit participation to marketing, bonuses and R&D among the decisions delegated to the team.

The graph relates the capability to **Product roadmap & improvement** (Product Team, Product Evolution): "destination of the R&D fund". The context map carries that link as a row between two domains of the team: "Profit participation allocation | Product roadmap & improvement | R&D fund | The profit share can fund R&D", and at domain level "Finance → Product Evolution | Funding | The profit share can fund R&D (and marketing)". Only an agreed message crosses between domains; it is written as the cross-domain contract [`profit-participation-allocation-to-product-roadmap-improvement-r-d-fund`](../contracts/profit-participation-allocation-to-product-roadmap-improvement-r-d-fund.md).

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Profit participation steward (`pt:role/profit-participation-steward`): prepares the team's consensus decision on how its share of distributable profit is split and used. It has no authority to decide the commitment for the team.
- **Contributing:** Team finance steward (`pt:role/team-finance-steward`): "Budget fit of the committed R&D fund".
- **Named at the stages that use it** (journey map): in "Agreeing the product roadmap", stage 5, the Team finance steward, the Profit participation steward and the Work coordinator; in "Committing profit-share funds to marketing and R&D", stage 2, the Profit participation steward, the Roadmap steward and the Innovation liaison; in "Sharing a local innovation with the Technical Team", stage 2, the Profit participation steward and the Innovation liaison.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "Committing profit share is a consensus trade-off against bonuses and marketing; AI supplies the evidence and scenarios."

## Starts when

From the journeys that use the capability (candidates):

- The team has agreed the R&D portion of its profit share ("Committing profit-share funds to marketing and R&D", trigger: "The team agrees the marketing and R&D portions of its profit share"). The R&D portion comes from Profit share allocation, whose contract makes it known once the team agrees the split by consensus (`pt:catalog/contract/profit-share-allocation`, guarantee 1).
- A roadmap round reaches the check of funding and capacity ("Agreeing the product roadmap", stage 5), and the team needs to know what R&D fund is available before the prioritization proposal (stage 6).
- A local innovation needs funding for a trial ("Sharing a local innovation with the Technical Team", stage 2). A trial is funded from the operating budget until a profit share exists, and from the R&D share then (Product Evolution 6).

## Ends when

- The R&D fund is committed to named R&D work and is available to Product roadmap & improvement ("Committing profit-share funds to marketing and R&D", outcome: "The funds are committed to named marketing and R&D work and tracked against the budget"). Tracking against the budget sits in Budget tracking and variance (stage 3 of that journey), not here.
- In "Agreeing the product roadmap": the team knows the R&D fund it has committed, as an input to the prioritization proposal at stage 6. The fund informs the roadmap; the order of the roadmap is agreed by the team's own consensus on the roadmap (`pt:catalog/contract/roadmap-prioritization`, input "The R&D fund" and guarantee 2).

## Exceptions

- **The team has not agreed the R&D portion.** Nothing is committed: there is no R&D fund before the split is agreed (`pt:catalog/contract/profit-share-allocation`, precondition 2 and guarantee 1).
- **The commitment has no consensus of its own.** Agreeing the profit-share split by consensus commits the R&D fund (Product Evolution 6). If the team does not reach consensus on the split, no commitment stands; it is not settled by a vote or a tie-breaker (`pt:catalog/invariant/consensus-not-voting`). An unresolved issue follows the team's consensus route (Consensus decisions & escalation).
- **A commitment is to be decided by someone outside the team.** It is not: allocating the profit participation to R&D is delegated to the team (`pt:catalog/policy/team-allocates-its-own-profit-participation`, points 1 and 2).
- **No R&D fund has been committed when the roadmap is prioritized.** The roadmap is prioritized without one; the R&D fund is an input "when the team has committed one" (`pt:catalog/contract/roadmap-prioritization`).
- **Undecided, and not specified:** whether unspent R&D funds carry over (glossary, "R&D fund"; journey gap on stage 3 of "Committing profit-share funds to marketing and R&D"); whether a commitment may exceed the agreed R&D portion or be topped up from the operating budget. See Open questions.
- **An innovation trial or other R&D work before a profit share exists.** Nothing is committed as R&D fund; trials come from the team's agreed operating budget, and from the R&D share once a profit share exists (Product Evolution 6).
- **A commitment is to be changed or withdrawn.** It is reopened only by the team's consensus on a changed split (Management 7).

## Rules it depends on

- [The team allocates its own profit participation](../policies/team-allocates-its-own-profit-participation.md) (`pt`, application policy): points 1 and 2 (the allocation to R&D is the team's own), point 3 (made by consensus; the policy asks the steward to confirm it) and point 4 (the R&D fund goes to Product roadmap & improvement).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant).
- [Profit participation rules are set by the Management Team and applied by Business Support](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (`mgmt`, policy): the team commits part of what was calculated; it calculates nothing.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- Profit participation is received "on top of its operating budget" (Product Team glossary, "Profit participation"). Committing the R&D fund is therefore not a change to the operating budget, which the team agrees by its own consensus (`pt:catalog/contract/operating-budget-planning`, guarantee 4).

## Used by

Product Team journeys (from the graph):

| Journey | Stage |
| --- | --- |
| `pt:journey/roadmap-cycle`, Agreeing the product roadmap | 5, Check of funding and capacity |
| `pt:journey/profit-funded-marketing-and-r-d`, Committing profit-share funds to marketing and R&D | 2, Commitment of the R&D fund |
| `pt:journey/local-innovation-sharing`, Sharing a local innovation with the Technical Team | 2, Funding of a trial |

## Specification

[`../specifications/r-d-fund-allocation.feature`](../specifications/r-d-fund-allocation.feature)

## Contract

[`../contracts/r-d-fund-allocation.md`](../contracts/r-d-fund-allocation.md) (draft)

## Open questions

1. *Settled* (Product Evolution 6): agreeing the profit-share split by consensus commits the R&D fund; the commitment has no consensus of its own.
2. **Whether unspent R&D funds carry over** to a later period (glossary; journey gap). Not decided; no scenario.
3. *Settled* (Product Evolution 6): a trial is funded from the R&D share once a profit share exists, and from the operating budget until then.
4. **Whether a commitment may exceed the agreed R&D portion**, or be combined with operating budget for the same work. Not recorded.
5. **What "named R&D work" is**: a roadmap item, an innovation trial, or something else, and who names it. The journey names the Roadmap steward and the Innovation liaison at the commitment stage; no source says what they supply.
6. *Settled* (Management 7): a commitment, once made, is reopened only by the team's consensus.
7. **What the R&D fund contributes to the "Check of funding and capacity"** in the roadmap round beyond its amount and the work it is committed to, and whether the Team finance steward's "budget fit" contribution is a check with a result. Not recorded.
8. **A nil share or a loss** leaves no R&D portion (Product Team domain map, open question 4). Settled in part (fourth open register, C-04 and P-37, The Board, 11 December 2026; draft): profit for sharing is the product P&L's operating profit less a reserve share, with losses carried forward; the reserve is a percentage of positive period profit whose first value is set at the first operating budget. A held share is carried into the team's next allocation and split by consensus (fifth open register, P-28 option A); the time limit after which it lapses to the company is not set.
9. The roles are candidates; who holds them is a role question, parked in the Management domain map's open questions.
