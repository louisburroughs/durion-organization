---
id: pt:catalog/capability/profit-share-allocation
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [pt:capability/profit-share-allocation]
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - pt:catalog/policy/team-allocates-its-own-profit-participation
  - pt:catalog/policy/bonus-structure-within-corporate-rules
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/bonus-structure-design
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - mgmt:catalog/policy/profit-sharing-follows-team-membership
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-021)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-28)
---

# Profit share allocation

Deciding how the team's share of distributable profit, as Business Support Financial Advisory defines it, is split between marketing, bonuses and R&D. In the journey "Paying the bonuses a team allocates" it is where a Product Team agrees the bonus portion of its profit share, from which its bonus allocations are then made.

## Where it sits

Subdomain **Profit participation allocation**, in the Product Team's **Finance** domain (`pt:subdomain/profit-participation-allocation`). The domain map: "Allocating the team's share of distributable profit, as Business Support Financial Advisory defines it (C-04), to marketing, bonuses or R&D, and setting its bonus structure within corporate rules."

The graph relates the capability to two other subdomains:

- **Product economics & profit participation** (Business Support Team): calculation of the profit participation under Management's rules. It arrives as the message "team P&L explained", which lands in Team budget & P&L and is read there by this subdomain (Financial Advisory 3). Decided 10 December 2026 (bss2-021): the issued profit participation itself, not only the explanation, lands in Team budget & P&L, where this capability reads it (Pricing & subscriptions too); the Product Team context-map row now reads "team P&L explained and the issued profit participation".
- **Consensus decisions & escalation** (Product Team, Management domain): the team's agreement of the allocation by consensus. No context-map row carries the proposed split there or the agreed split back (open question 5).

## Roles

Candidates from the graph. None is agreed.

- **Accountable:** Profit participation steward (`pt:role/profit-participation-steward`).
- **Contributing:**
  - Team finance steward (`pt:role/team-finance-steward`): budget and P&L context for the allocation options.
  - Product marketer (`pt:role/product-marketer`): proposals for the marketing share.
- **In "Paying the bonuses a team allocates", stage 2:** Profit participation steward. The Product Team's own journey "Allocating the team's profit share" also names the Roadmap steward at the proposal of the split.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph:

- **Mode:** AI-assisted.
- **Provider:** in-house.
- **Reason given in the graph:** "Members decide by consensus how to split money that affects their own pay; AI only models the options."

## Starts when

- Business Support calculates the team's profit participation for a period under Management's rules (trigger of the Product Team journey "Allocating the team's profit share"; stage 1 of `mgmt:journey/profit-share-bonus-payout`).

## Ends when

- The team has agreed, by consensus, a split of the calculated profit participation between marketing, bonuses and R&D, and the agreed split is recorded (outcome of "Allocating the team's profit share"). The split is agreed by consensus each period (steward survey, Finance 1); the team decision record holds the split and the bonus structure, never a member's allocation (Finance 4).
- The bonus portion is then available to [Bonus structure design](bonus-structure-design.md), whose contract needs it before allocations are calculated; the marketing and R&D portions are available to be committed in Marketing fund allocation and R&D fund allocation.

Agreeing the split pays nobody and commits no fund to a use.

## Exceptions

- **No calculated profit participation.** There is nothing to split.
- **The team does not reach consensus.** No split stands and nothing goes toward Bonus payout while consensus fails (Human Resources 13); the route is the common one of Consensus decision-making: Business Support's facilitation, then the Consensus facilitator sends the matter to the Management Team for a decision, which binds the team only when the team and facilitation have both failed to agree; an allocation the team agrees needs no outside approval (K-06, The Board, 10 December 2026); the board of directors weighs in only if the Management Team itself cannot agree, and the team never sends the matter to the board (`pt.declined.consensus-not-reached`; escalation path E-0 to E-3, `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`, The Board, 10 December 2026, superseding the route to Governance).
- **A vote is proposed.** It settles nothing ([`consensus-not-voting`](../invariants/consensus-not-voting.md)).
- **Someone outside the team would allocate the share.** The allocation is the team's own ([`team-allocates-its-own-profit-participation`](../policies/team-allocates-its-own-profit-participation.md)).
- **A member has a personal stake.** Every member has one: the split affects members' own pay (graph mode reason). A stake every member shares is declared but does not stop the decision; only a stake particular to one member counts under Governance's conflict-of-interest rule (Finance 2), and that member declares it and stands aside (Management other 18).
- **The calculated share is nil or a loss.** There is nothing to split; losses are carried forward (C-04, P-37; draft), and a held portion is carried into the next allocation (P-28; draft). When no bonus allocation results, "nothing allocated" is reported and the share is held (Finance 4; Bonus structure design).
- **A correction to sent bonus allocations would change the split.** It comes back here for the team's consensus before it is sent (Finance 4).

## Rules it depends on

- [The team allocates its own profit participation, to marketing, bonuses and R&D](../policies/team-allocates-its-own-profit-participation.md) (`pt`, policy; written with this entry).
- [Consensus, never voting](../invariants/consensus-not-voting.md) (`pt`, invariant).
- [The team sets its own bonus structure, within corporate rules](../policies/bonus-structure-within-corporate-rules.md) (`pt`, policy), points 2 and 5.
- [Profit participation rules are set by the Management Team and applied by Business Support](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md) (`mgmt`, policy).
- [Which profits a member shares in follows the team the member belongs to](../../../management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md) (`mgmt`, policy), point 2.
- [Financial advice is advisory](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md) (`bss`, policy): the explanation of the P&L and of the calculation decides nothing.

No legal point is stated here. The tax and wage-law treatment of a bonus (US federal; Canada) is the subject of the Management Team's policies on bonus pay and withholding and applies at payout, not at the split.

## Used by

| Journey | Stage |
| --- | --- |
| `mgmt:journey/profit-share-bonus-payout`, Paying the bonuses a team allocates (Management Team) | 2, Allocation of bonuses by the team |
| Allocating the team's profit share (Product Team journey map) | 3, Proposal of the split |
| A Go-to-Market journey on a funded marketing campaign (Product Team journey map) | 1, Commitment of the marketing fund |

The journeys "Setting the bonus structure and sending bonuses for payout" and "Committing profit-share funds to marketing and R&D" come from it.

## Specification

[`../specifications/profit-share-allocation.feature`](../specifications/profit-share-allocation.feature)

## Contract

[`../contracts/profit-share-allocation.md`](../contracts/profit-share-allocation.md) (draft)

## Open questions

1. **Whether marketing, bonuses and R&D are the only uses**, and whether the whole share must be split in the period (carry-over of unallocated or unspent funds is not decided).
2. **A nil share or a loss**: what, if anything, is allocated (domain map, open question 4). Settled in part (fifth open register, P-28 option A, The Board, 11 December 2026; draft): a held portion stays in the team's share and is carried into the team's next allocation, split by consensus as usual; the time limit after which it lapses to the company is not set (contract guarantee 10).
3. Settled (Finance 2): a stake every member shares is declared but does not stop the split; only a stake particular to one member counts, and that member declares it and stands aside (Management other 18).
4. **Whether an agreed split can be changed** once funds have been committed. A correction to bonus allocations before payment that changes the split comes back to the team's consensus (Finance 4); after payment, or after marketing or R&D funds are committed, is not recorded.
5. **No context-map row** carries the proposed split to Consensus decisions & escalation or the agreed split back; the graph shows the relation. The team decision record holds the split (Finance 4), so a message carrying it there is needed between the two domains.
6. Settled (bss2-021, 10 December 2026): the issued profit participation lands in Team budget & P&L, where this capability reads it, under Business Support's cross-domain contract `bss:catalog/contract/product-economics-profit-participation-to-profit-participation-allocation-profit-participation`. Whether a team can question a calculation before it allocates is open in the Management Team's policy.
7. **Whether the Management Team learns of the split.** Only "bonus allocations" cross to the Management Team (to Payroll & benefits); no row carries the split itself.
8. **Personal data.** The split is a set of portions and names nobody. If a proposal were to show what a portion means for a named member, it would be personal data; not recorded.
