---
id: pt:catalog/policy/team-allocates-its-own-profit-participation
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5a (policies and invariants)"
supersedes:
graph_nodes: [pt:capability/profit-share-allocation, pt:subdomain/profit-participation-allocation]
rule_kind: application-policy
sources:
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-04, P-37)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-03, P-28, P-29, P-33)
---

# The team allocates its own profit participation, to marketing, bonuses and R&D

*Proposed:* the title and the grouping of these statements into one entry; each numbered point is a domain-map statement.

Allocating a Product Team's share of its product's distributable profit, as Business Support Financial Advisory defines it (C-04), is delegated to that team. The team decides the split; it does not calculate the share and it does not pay anybody.

## Statement

1. A Product Team allocates its profit participation to marketing, bonuses and R&D.[^1]
2. The allocation is the team's own decision: it is delegated to the Product Team and is not among the decisions reserved outside it.[^2]
3. The allocation is a collective decision of the team, so it is made by consensus ([`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md)).[^3]
4. The portions the team agrees go where the context map sends them: the marketing fund to Marketing, the R&D fund to Product roadmap & improvement (and, once a profit share exists, the R&D share committed to a trial to Local innovation, pt-093), and the bonus portion to the team's bonus structure.[^4]

## Standing of this entry

A policy, not an invariant: a choice of the operating model that a recorded decision could change. The domain maps it cites are themselves `status: draft`.

- Point 3 is not stated in one sentence by any source. It follows from the domain map's "decides collectively by consensus" applied to a decision the map delegates to the team, from the graph edge of `pt:capability/profit-share-allocation` to Consensus decisions & escalation ("the team's agreement of the allocation by consensus"), and from the candidate journey "Allocating the team's profit share", stage 4. The steward should confirm it.
- Whether the three uses in point 1 are the only uses is not stated in so many words (open question 1).

## Depends on rules held elsewhere

- Consensus, never voting: [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md).
- The team sets its own bonus structure, within corporate rules: [`bonus-structure-within-corporate-rules.md`](bonus-structure-within-corporate-rules.md). Point 5 there: the team does not pay bonuses.
- Profit participation rules are set by the Management Team and applied by Business Support: [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md). The team allocates what was calculated; it does not calculate it.
- Which profits a member shares in follows the team the member belongs to: [`profit-sharing-follows-team-membership`](../../../management/knowledge-catalog/policies/profit-sharing-follows-team-membership.md), point 2.
- What the team allocates when the calculated profit participation is nil or a loss (domain map, open question 4), settled by draft decisions of The Board (11 December 2026):
  - Profit for sharing is the product P&L's operating profit less a reserve share, with losses carried forward (fourth open register, C-04). The reserve is a percentage of a product's positive period profit, taken before the team's share, set by the board of directors each year with the operating budget (fourth open register, P-37; first value at the first operating budget, fifth open register, P-03). Funding for a product not yet profitable counts as a loss carried forward and is repaid from later profit before any participation is paid (fourth open register, P-37).
  - A held share or bonus portion stays in the team's profit share and is carried into the team's next allocation, split by consensus as usual; it is not recalculated and does not change the next period's participation (fifth open register, P-28 option A).
  - Costs behind that profit are the product's direct costs only (fifth open register, P-29 option A), and the other teams' shares are not charged to the product's P&L (fifth open register, P-33 option A).

## Governs

- [`../capabilities/profit-share-allocation.md`](../capabilities/profit-share-allocation.md)

## Open questions

1. Whether marketing, bonuses and R&D are the only uses, and whether the whole share must be allocated in the period it is calculated for (whether unallocated or unspent funds carry over is not decided).
2. The time limit after which a held share lapses to the company (for The Board to set). Needs evidence: deferred-pay rules, US federal and the states where members work; Canada differs.
3. Whether this entry and `bonus-structure-within-corporate-rules` should be one entry: both rest on the same delegated-column sentence of the domain map.

[^1]: `ontologies/product-team/domain-models/domain-map.md`, Finance, Profit participation allocation row: "Allocating the team's share of net subscription profits to marketing, bonuses or R&D"; "What the team decides, and what is reserved", delegated column: "Allocate its profit participation to marketing, bonuses and R&D".
[^2]: Same table, delegated and reserved columns. The Management Team's contracts already refuse to allocate a team's share as a pay decision (`mgmt.not-permitted.profit-share-not-a-pay-decision`).
[^3]: `ontologies/product-team/domain-models/domain-map.md`, Purpose; `ontologies/product-team/domain-models/journey-map.md`, "Allocating the team's profit share", stage 4.
[^4]: `ontologies/product-team/domain-models/context-map.md`, section 1: "Profit participation allocation | Marketing | marketing fund", "Profit participation allocation | Product roadmap & improvement | R&D fund", "Profit participation allocation | Responsibilities & TMLUs | bonus structure".
