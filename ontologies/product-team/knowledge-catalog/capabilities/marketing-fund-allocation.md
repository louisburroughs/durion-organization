---
id: pt:catalog/capability/marketing-fund-allocation
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/marketing-fund-allocation]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-allocates-its-own-profit-participation
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/capability/profit-share-allocation
  - pt:catalog/contract/profit-share-allocation
  - pt:catalog/contract/campaign-management
  - pt:catalog/contract/marketing-goal-setting
  - pt:catalog/contract/operating-budget-planning
  - pt:catalog/capability/r-d-fund-allocation
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
---

# Marketing fund allocation

Committing part of the team's profit share to the team's own marketing. What is committed is the **marketing fund**: the part of the team's profit participation it has agreed to allocate to marketing, committed to uses here (Product Team glossary, "Marketing portion (marketing fund)").

It is written for `pt:journey/marketing-campaign`, stage 1 ("Commitment of the marketing fund"); its other journey was read for triggers and outcomes only. It is the marketing counterpart of [R&D fund allocation](r-d-fund-allocation.md), and is written to the same shape.

## Where it sits

Subdomain **Profit participation allocation**, in the Product Team's **Finance** domain (`pt:subdomain/profit-participation-allocation`). The domain map gives the subdomain "Allocating the team's share of distributable profit, as Business Support Financial Advisory defines it (C-04), to marketing, bonuses or R&D, and setting its bonus structure within corporate rules", and lists allocating the profit participation to marketing, bonuses and R&D among the decisions delegated to the team.

The graph relates the capability to **Marketing** (Product Team, Go-to-Market): "destination of the marketing fund". The context map carries that link as a row between two domains of the team: "Profit participation allocation | Marketing | marketing fund | The profit share can fund marketing". Only an agreed message crosses between domains; it is written as the cross-domain contract [`profit-participation-allocation-to-marketing-marketing-fund`](../contracts/profit-participation-allocation-to-marketing-marketing-fund.md). (At domain level the map has only "Finance → Product Evolution | Funding | The profit share can fund R&D (and marketing)"; no Finance → Go-to-Market funding row exists. See Open questions.)

## Roles

All roles are candidates from the graph. None is agreed.

- **Accountable:** Profit participation steward (`pt:role/profit-participation-steward`): prepares the team's consensus decision on how its share of distributable profit is split and used. It has no authority to decide the commitment for the team. The graph also gives it "Handover of the committed marketing fund" to Marketing and to Campaign management.
- **Contributing:** Product marketer (`pt:role/product-marketer`): "Proposals for the use of the marketing fund, for the team to agree".
- **Named at the stages that use it** (journey map): in "Running a marketing campaign", stage 1, and "Committing profit-share funds to marketing and R&D", stage 1, the Profit participation steward and the Product marketer.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "Committing profit share is a consensus trade-off against bonuses and R&D; AI supplies the evidence and scenarios."

## Starts when

From the journeys that use the capability (candidates):

- The team has agreed the marketing portion of its profit share ("Committing profit-share funds to marketing and R&D", trigger: "The team agrees the marketing and R&D portions of its profit share"). The marketing portion comes from Profit share allocation, whose contract makes it known once the team agrees the split by consensus (`pt:catalog/contract/profit-share-allocation`, guarantee 1).
- The team agrees marketing goals that call for a campaign, or a launch needs one ("Running a marketing campaign", trigger), and the campaign is to be funded from the marketing portion (stage 1).

## Ends when

- The marketing fund is committed to named marketing work and is available to Marketing ("Committing profit-share funds to marketing and R&D", outcome: "The funds are committed to named marketing and R&D work and tracked against the budget"). Tracking against the budget sits in Budget tracking and variance (stage 3 of that journey), not here.
- In "Running a marketing campaign": the committed marketing fund is known to Campaign management before campaign planning (stage 2). The fund informs the campaign plan; the plan and its spend are approved in Campaign management (`pt:catalog/contract/campaign-management`, input "The marketing fund committed", precondition 2).

## Exceptions

- **The team has not agreed the marketing portion.** Nothing is committed: there is no marketing fund before the split is agreed (`pt:catalog/contract/profit-share-allocation`, precondition 2 and guarantee 1).
- **The commitment has no consensus of its own.** Agreeing the profit-share split by consensus commits the marketing fund (Go-to-Market 13). If the team does not reach consensus on the split, no commitment stands; it is not settled by a vote or a tie-breaker (`pt:catalog/invariant/consensus-not-voting`). An unresolved issue follows the team's consensus route (Consensus decisions & escalation).
- **No profit share yet.** Nothing is committed as marketing fund; until a profit share exists the agreed operating budget may fund campaigns (Go-to-Market 13).
- **A purchase paid from the marketing fund** is checked against the committed fund (Go-to-Market 13).
- **A commitment is to be changed or withdrawn.** It is reopened only by the team's consensus on a changed split (Management 7).
- **A commitment is to be decided by someone outside the team.** It is not: allocating the profit participation to marketing is delegated to the team (`pt:catalog/policy/team-allocates-its-own-profit-participation`, points 1 and 2).
- **Committing the fund approves no campaign and spends nothing.** A campaign runs and spends only on a plan and spend the Product marketer has approved in Campaign management (`pt:catalog/contract/campaign-management`, guarantees 1 and 2).
- **Undecided, and not specified:** whether unspent marketing funds carry over (glossary; journey gap on stage 3 of "Committing profit-share funds to marketing and R&D"); whether a commitment may exceed the agreed marketing portion or be combined with operating budget; whether marketing goals must come before a commitment. See Open questions.

## Rules it depends on

- [The team allocates its own profit participation](../policies/team-allocates-its-own-profit-participation.md) (`pt`, application policy): points 1 and 2 (the allocation to marketing is the team's own), point 3 (made by consensus; the policy asks the steward to confirm it) and point 4 (the marketing fund goes to Marketing).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant).
- [Profit participation rules are set by the Management Team and applied by Business Support](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (`mgmt`, policy): the team commits part of what was calculated; it calculates nothing.

Recorded statements this capability rests on, for which no catalog rule entry exists and which this entry does not turn into rules:

- Profit participation is received "on top of its operating budget" (Product Team glossary, "Profit participation"). Committing the marketing fund is therefore not a change to the operating budget, which the team agrees by its own consensus (`pt:catalog/contract/operating-budget-planning`, guarantee 4).

## Used by

Product Team journeys (from the graph):

| Journey | Stage |
| --- | --- |
| `pt:journey/marketing-campaign`, Running a marketing campaign | 1, Commitment of the marketing fund |
| `pt:journey/profit-funded-marketing-and-r-d`, Committing profit-share funds to marketing and R&D | 1, Commitment of the marketing fund |

## Specification

[`../specifications/marketing-fund-allocation.feature`](../specifications/marketing-fund-allocation.feature)

## Contract

[`../contracts/marketing-fund-allocation.md`](../contracts/marketing-fund-allocation.md) (draft)

## Open questions

1. *Settled* (Go-to-Market 13): until a profit share exists the agreed operating budget may fund campaigns, so this capability is not always in stage 1 of "Running a marketing campaign".
2. *Settled* (Go-to-Market 13): agreeing the profit-share split by consensus commits the marketing fund; the commitment has no consensus of its own.
3. **Whether unspent marketing funds carry over** to a later period (glossary; journey gap). Not decided; no scenario.
4. **Whether a commitment may exceed the agreed marketing portion**, or be combined with operating budget for the same work. Not recorded.
5. **What "named marketing work" is** (a campaign, a goal, a channel or other) and whether the Product marketer's proposals are what names it. No context-map row carries anything from Marketing into Profit participation allocation.
6. **Whether marketing goals must be agreed before the fund is committed**, and whether goals must fit what the fund pays for (Marketing goal setting, open question 5).
7. *Settled* (Management 7): a commitment, once made, is reopened only by the team's consensus.
8. **No Finance → Go-to-Market funding row at domain level**: the only domain-level funding row is "Finance → Product Evolution … (and marketing)". Parked for the Product Team context map.
9. **A nil share or a loss** leaves no marketing portion (Product Team domain map, open question 4). Settled in part (fourth open register, C-04 and P-37, The Board, 11 December 2026; draft): profit for sharing is the product P&L's operating profit less a reserve share, with losses carried forward; the reserve is a percentage of positive period profit whose first value is set at the first operating budget. A held share is carried into the team's next allocation and split by consensus (fifth open register, P-28 option A); the time limit after which it lapses to the company is not set.
10. The roles are candidates; who holds them is a role question, parked in the Management domain map's open questions.
