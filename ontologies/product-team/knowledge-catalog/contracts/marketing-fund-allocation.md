---
id: pt:catalog/contract/marketing-fund-allocation
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/marketing-fund-allocation
graph_nodes: [pt:capability/marketing-fund-allocation]
sources:
  - pt:catalog/capability/marketing-fund-allocation
  - pt:catalog/specification/marketing-fund-allocation
  - pt:catalog/policy/team-allocates-its-own-profit-participation
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/profit-share-allocation
  - pt:catalog/contract/campaign-management
  - pt:catalog/contract/marketing-goal-setting
  - pt:catalog/contract/operating-budget-planning
  - pt:catalog/contract/consensus-decision-making
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Go-to-Market 13)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management 7)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-3/CONFIRMATIONS-3.md (K-03)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-04, P-37)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-28)
---

# Marketing fund allocation: capability contract

Promises a Product Team, and Marketing which receives the fund, that the marketing fund is a part of the team's agreed marketing portion that the team itself committed to named marketing work by consensus, and that committing it neither approves a campaign nor spends anything nor changes the operating budget. Written for `pt:journey/marketing-campaign`, stage 1 ("Commitment of the marketing fund"); the capability's other journey was read for triggers and outcomes only. The capability sits in **Profit participation allocation** (`pt:subdomain/profit-participation-allocation`). It is a draft of a candidate capability; all roles named are candidates, and the names "proposed commitment", "named marketing work" and "committed marketing fund" are *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The marketing portion | The part of the period's profit participation the team agreed for marketing | Profit participation allocation (same subdomain; `pt:catalog/contract/profit-share-allocation`, output "The marketing and R&D portions") | no | always (spec scenario 2) |
| *Proposed.* Proposals for the use of the marketing fund | What the Product marketer proposes the fund be used for (graph, contributing role) | Product marketer (Marketing). Open: no context-map row carries anything from Marketing into this subdomain (open question 5) | no | Open: the graph names the contribution; nothing makes it a condition |
| The named marketing work | The work the fund is to be committed to. *Proposed:* Open: what it is (a campaign, a goal, a channel or other) (open question 5) | *Proposed:* Open | no | always (spec scenario 1) |
| The proposed commitment | The marketing portion, or part of it, proposed for named marketing work, *Proposed:* with the options modelled | Profit participation steward | no | always, before the team decides |
| The team's consensus on the split | That the Product Team has agreed by consensus the split of its profit share, with the marketing portion and the work it is committed to; that consensus commits the fund, and no consensus of its own is needed (Go-to-Market 13) | Consensus decisions & escalation (`pt:capability/consensus-decision-making`). *Proposed:* Open: no context-map row between the two subdomains (open question 9) | no | always, before a commitment stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The committed marketing fund | What the team committed from its marketing portion, and to which named marketing work | Marketing, over the row "marketing fund" ([`profit-participation-allocation-to-marketing-marketing-fund`](profit-participation-allocation-to-marketing-marketing-fund.md)), where Campaign management and Marketing goal setting take it as an input; kept in Profit participation allocation | no |
| The proposed commitment | The proposal, for the team's consensus decision | The Product Team (Consensus decisions & escalation). *Proposed:* Open: no context-map row (open question 9) | no |

## Preconditions

1. The Product Team has agreed the split of its profit share by consensus, and the marketing portion is known (spec scenario "There is no marketing fund before the team has agreed the marketing portion"; made true by `pt:capability/profit-share-allocation`, its guarantee 1).
2. Before a commitment stands: the commitment is part of the split the Product Team has agreed by consensus; agreeing the split commits it, with no consensus of its own (scenarios "The team commits its marketing portion to named marketing work" and "A proposed commitment is not the marketing fund until the team has agreed the split"; `pt:catalog/invariant/consensus-not-voting`; policy `team-allocates-its-own-profit-participation`, point 3; Go-to-Market 13).
3. The marketing work the fund is committed to is named (scenario "The team commits its marketing portion to named marketing work"; journey "Committing profit-share funds to marketing and R&D", outcome). What naming requires is Open (open question 5).

## Guarantees

1. Once the team has agreed it by consensus, the marketing fund is recorded as committed to the named marketing work and is available to Marketing (scenario "The team commits its marketing portion to named marketing work"; context-map row "marketing fund"; policy, point 4).
2. Nothing is committed as the marketing fund for a period before the team has agreed the split with a marketing portion (scenario "There is no marketing fund before the team has agreed the marketing portion").
3. A proposed commitment is never given as the marketing fund until the team has agreed the split that holds it; neither a vote, a tie-breaker nor an option modelled by an AI agent makes it one (scenario "A proposed commitment is not the marketing fund until the team has agreed the split"; invariant; graph mode reason).
4. The commitment is the team's own: neither the Business Support Team nor the Management Team commits or changes it (same scenario; policy `team-allocates-its-own-profit-participation`, points 1 and 2).
5. Committing the marketing fund approves no campaign and spends nothing: the fund is an input to the campaign plan, and a campaign runs and spends only on a plan and spend the Product marketer has approved (scenario "Committing the marketing fund approves no campaign and spends nothing"; `pt:catalog/contract/campaign-management`, input "The marketing fund committed", guarantees 1 and 2).
6. Committing the marketing fund changes no operating budget (scenario "Committing the marketing fund does not change the operating budget"; glossary, "Profit participation", "on top of its operating budget"; `pt:catalog/contract/operating-budget-planning`, guarantee 4).
7. The committed fund is what a purchase paid from the marketing fund is checked against; until a profit share exists, nothing is committed as marketing fund and the agreed operating budget may fund campaigns instead (scenarios "A purchase paid from the marketing fund is checked against the fund" and "Before a profit share exists, campaigns may be funded from the operating budget"; Go-to-Market 13).
8. A commitment, once made, changes only when the team reopens it by consensus on a changed split; until then it stays as it is (scenario "A commitment changes only by the team's consensus"; Management 7).

It promises nothing about carry-over of unspent funds, a commitment larger than the marketing portion, or whether goals come first (open questions 3, 4 and 6). It spends nothing: what is bought with the fund is bought in Purchasing & outside services, campaigns are run in Marketing, and tracking against the budget sits in Budget tracking and variance.

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows; they stop and raise the open question.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A commitment is to be proposed or agreed and the team has not agreed the split with a marketing portion (precondition 1) | `pt.not-ready.profit-share-split-not-agreed` (existing) | Nothing is committed (guarantee 2) | Bring the proposed split to the team's consensus decision (Profit share allocation) |
| A commitment is to be proposed or agreed and no marketing work is named (precondition 3) | `pt.not-ready.marketing-work-not-named` (*new*) | Nothing is committed | Name the work, then propose the commitment again |
| The marketing fund is asked for, or a commitment is to be recorded, and the commitment is not part of a split the team has agreed by consensus (precondition 2) | `pt.not-ready.marketing-fund-commitment-not-agreed` (*new*) | The proposed commitment is not given or recorded as the marketing fund (guarantee 3) | Bring the proposed commitment to the team's consensus decision on the split (Profit share allocation) |
| The team does not reach consensus on the split that holds the commitment | `pt.declined.consensus-not-reached` (existing) | No commitment stands; an earlier commitment is unchanged | Keep working on it, then the common route: Business Support's facilitation, then the Consensus facilitator sends the matter to the Management Team for a decision, which binds the team once the team and facilitation have both failed (K-03; E-0 to E-3) |
| A vote or tie-breaker is proposed to settle the commitment | `pt.declined.vote-or-tie-breaker` (existing) | It settles nothing (guarantee 3) | Return to seeking consensus |
| The commitment is to be made or changed by someone outside the team | `pt.not-permitted.marketing-fund-committed-outside-the-team` (*new*) | The marketing fund is unchanged (guarantee 4) | Bring the matter to the team |
| The marketing fund is looked for and none has been committed for the period | `pt.not-found.marketing-fund-not-found` (*new*) | Nothing is returned as the marketing fund | Have the team commit one when it agrees the split; before a profit share exists, fund the campaign from the agreed operating budget (guarantee 7) |
| *Proposed.* Unspent marketing funds are to be carried into a later period | `pt.undecided.marketing-fund-carry-over` (*new*) | Open: nothing is carried over on an assumption | Stop and raise the open question (open question 3) |
| *Proposed.* A commitment is larger than the agreed marketing portion, or is to be combined with operating budget for the same work | `pt.undecided.marketing-commitment-beyond-marketing-portion` (*new*) | Open: nothing beyond the marketing portion is committed | Stop and raise the open question (open question 4) |
| A commitment is to be changed or withdrawn after it was made and the team has not agreed the changed split by consensus | `pt.not-ready.profit-share-split-not-agreed` (existing) | The commitment stays as it is (guarantee 8) | Bring the change to the team's consensus; a decision is reopened only by consensus (Management 7) |
| *Proposed.* The calculated profit participation is nil or a loss, so there is no marketing portion | `pt.undecided.profit-share-split-without-distributable-profit` (existing) | Open: nothing is committed | Stop and raise the open question (Product Team domain map, open question 4) |

## Rules enforced

- `pt:catalog/policy/team-allocates-its-own-profit-participation`: points 1 and 2 in guarantee 4 and the not-permitted error; point 3 in precondition 2; point 4 in guarantee 1.
- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantee 3, the declined errors.
- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support` (the Management Team's rule; honoured from the team's side): precondition 1 rests on the calculated figure; the team calculates nothing here.
- Guarantee 5 rests on `pt:catalog/contract/campaign-management`; guarantee 6 on the Product Team glossary's definition of profit participation and on the operating budget contract, not on a rule entry.

## Related capabilities

Edges within `pt:journey/marketing-campaign` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/marketing-fund-allocation` | requires | `pt:capability/profit-share-allocation` | Precondition 1 holds only because Profit share allocation produced the agreed marketing portion (its guarantee 1); both are in stage 1 |
| `pt:capability/marketing-fund-allocation` | precedes | `pt:capability/campaign-management` | Stage 1 before stage 2. Not `requires`: before a profit share exists, a campaign may be funded from the agreed operating budget (Go-to-Market 13) |

Not reported: stage 1 before the Business Support method and template capabilities of stage 2 (no source shows either using the fund).

## Links

- Capability entry: [`../capabilities/marketing-fund-allocation.md`](../capabilities/marketing-fund-allocation.md)
- Specification: [`../specifications/marketing-fund-allocation.feature`](../specifications/marketing-fund-allocation.feature)
- Rules: [`../policies/team-allocates-its-own-profit-participation.md`](../policies/team-allocates-its-own-profit-participation.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): steward survey Go-to-Market 13 and Management 7. Product Team domain map, "What the team decides, and what is reserved" (delegated column).
- Cross-domain contracts it relies on: [`profit-participation-allocation-to-marketing-marketing-fund.md`](profit-participation-allocation-to-marketing-marketing-fund.md) (written with this contract; Profit participation allocation owns what is exposed).

## Open questions

1. *Settled* (Go-to-Market 13): until a profit share exists, the agreed operating budget may fund campaigns; stage 1 of `pt:journey/marketing-campaign` is then not this capability.
2. *Settled* (Go-to-Market 13): agreeing the profit-share split by consensus commits the marketing fund; there is no consensus of its own.
3. **Carry-over of unspent marketing funds** (glossary; journey gap on stage 3 of `pt:journey/profit-funded-marketing-and-r-d`).
4. **A commitment larger than the marketing portion**, or combined with operating budget for the same work.
5. **What "named marketing work" is**, and whether the Product marketer's proposals reach this subdomain over a row. No row carries anything from Marketing into Profit participation allocation. Needs agreement from `pt-go-to-market`.
6. **Whether marketing goals come first**, and whether goals must fit what the fund pays for (Marketing goal setting, open question 5).
7. *Settled* (Management 7): a commitment once made is reopened only by the team's consensus (guarantee 8).
8. **A nil share or a loss** (Product Team domain map, open question 4). Settled in part (fourth open register, C-04 and P-37; fifth open register, P-28): losses are carried forward and repaid before any participation is paid; a held share is carried into the next allocation.
9. **No context-map row** between Profit participation allocation and Consensus decisions & escalation for the proposed and the agreed commitment (the same gap as R&D fund allocation's open question 9). Needs agreement from `pt-management`.
