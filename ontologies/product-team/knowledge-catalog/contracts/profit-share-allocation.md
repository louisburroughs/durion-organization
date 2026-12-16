---
id: pt:catalog/contract/profit-share-allocation
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/profit-share-allocation
graph_nodes: [pt:capability/profit-share-allocation]
sources:
  - pt:catalog/capability/profit-share-allocation
  - pt:catalog/specification/profit-share-allocation
  - pt:catalog/policy/team-allocates-its-own-profit-participation
  - pt:catalog/policy/bonus-structure-within-corporate-rules
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/contract/bonus-structure-design
  - pt:catalog/contract/consensus-decision-making
  - mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support
  - bss:catalog/policy/financial-advice-is-advisory
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/product-team/knowledge-graph/graph.yaml
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory 3)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (bss2-021)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-049, P-20, P-47, P-49)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - mgmt:catalog/contract/period-close
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (pt4-049, C-04, P-37)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-03, P-28, P-29, P-33)
---

# Profit share allocation: capability contract

Promises a Product Team, and those who pay out or spend what it allocates, that the split of the team's calculated profit participation between marketing, bonuses and R&D is the team's own, stands only by its consensus, and pays nobody by itself. Written for `mgmt:journey/profit-share-bonus-payout`, stage 2 ("Allocation of bonuses by the team"); the Product Team's own journey "Allocating the team's profit share" was read for the trigger and the outcome. The capability sits in **Profit participation allocation** (`pt:subdomain/profit-participation-allocation`). It is a draft of a candidate capability; all roles named are candidates, and the grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The calculated profit participation | The team's share of net subscription profits for the period, calculated under the Management Team's rules, with the explanation of the team P&L | Product economics & profit participation (Business Support Team), as the message "team P&L explained", which lands in Team budget & P&L and is read there (Financial Advisory 3). Decided 10 December 2026 (bss2-021): the issued profit participation itself, not only the explanation, lands in Team budget & P&L, where this capability reads it (Pricing & subscriptions too); it is issued only after Accounting & financial reporting confirms the shares (`mgmt:capability/calculated-allocation-confirmation`) | no | always |
| *Proposed.* Budget and P&L context | What the team's budget and results mean for the options | Team budget & P&L; Team finance steward (same domain) | no | Open: the graph names the contribution; nothing requires it |
| *Proposed.* Proposals for the marketing share | What the marketing portion would be used for | Product marketer (Marketing). Open: no context-map row carries a proposal into this subdomain | no | Open, as above |
| The proposed split | The portions proposed for marketing, bonuses and R&D, with the options modelled | Profit participation steward | no | always, before the team decides |
| The team's consensus on the split | That the Product Team has agreed the split by consensus | Consensus decisions & escalation (`pt:capability/consensus-decision-making`). Open: no context-map row (question 4) | no | always, before a split stands |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The agreed split | The portions of the period's profit participation the team has agreed for marketing, bonuses and R&D | Profit participation allocation; Profit participation steward; the team decision record (Consensus decisions & escalation), which holds the split and the bonus structure only (Finance 4). Open: no context-map row carries it there | no |
| The bonus portion | The part agreed for bonuses | Profit participation allocation, for Bonus structure design (same subdomain; its contract, precondition 4) | no |
| The marketing and R&D portions | The parts agreed for marketing and for R&D | Profit participation allocation, for Marketing fund allocation and R&D fund allocation (same subdomain), which commit them over the rows "marketing fund" and "R&D fund" | no |

Nothing leaves the subdomain from this capability. The funds cross to Marketing and to Product roadmap & improvement, and bonus allocations to Payroll & benefits, from the capabilities named.

## Preconditions

1. The team's profit participation for the period has been calculated by Business Support under the Management Team's rules (scenarios "The team agrees the split of its profit share by consensus" and "There is nothing to split before the profit participation is calculated"; made true by `bss:capability/profit-participation-calculation`).
2. Before a split stands: the Product Team has agreed it by consensus (scenario "A proposed split is not the allocation until the team has agreed it"; made true by `pt:capability/consensus-decision-making`).
3. For a wound-down product's last period: no split is agreed until the team's participation for that period is final, after the window for late supplier invoices that P-37 of the third open register sets (draft, "needs evidence"; applied in Period close, Management Team, `mgmt:catalog/contract/period-close`, where the window's length is stated; not restated here). Fourth open register, pt4-049, consent, 11 December 2026. Scenario "No split for a wound-down product's last period before its participation is final".

## Guarantees

1. Once the team has agreed it by consensus, the split of the calculated profit participation between marketing, bonuses and R&D is recorded, and the bonus portion and the marketing and R&D portions are known (scenario "The team agrees the split of its profit share by consensus").
2. A proposed split is never given as the team's allocation; neither a vote, a tie-breaker nor an option modelled by an AI agent makes it one (scenario "A proposed split is not the allocation until the team has agreed it"; `pt:catalog/invariant/consensus-not-voting`).
3. The split is the team's own decision: neither Business Support nor the Management Team decides it, and it changes only by the team's consensus (scenario "The allocation is the team's own decision"; `pt:catalog/policy/team-allocates-its-own-profit-participation`).
4. The split pays nobody and commits no fund: no bonus is paid on it alone, and bonuses are paid only on bonus allocations sent to Payroll & benefits (scenario "Agreeing the split pays nobody"; `pt:catalog/policy/bonus-structure-within-corporate-rules`, point 5).
5. The split does not change what was calculated: the team allocates the profit participation Business Support calculated and calculates none itself (scenario "There is nothing to split before the profit participation is calculated"; Management Team's policy on the rules, points 1 and 2).
6. A stake every member shares in the split is declared and does not stop the decision; only a stake particular to one member counts under Governance's conflict-of-interest rule (scenario "A stake every member shares does not stop the split"; Finance 2).
7. A correction to bonus allocations sent but not yet paid that would change the split is sent only after the team has agreed the changed split by consensus; until then the agreed split is unchanged (scenario "A correction to sent bonus allocations that changes the split needs the team's consensus"; Finance 4).
8. While the team's consensus on the split fails, nothing is sent toward Bonus payout; what reaches Payroll & benefits rests on a recorded consensus decision, by the one route every team uses (scenario "Nothing goes toward Bonus payout while the team's consensus on the split fails"; Management survey decisions, Human Resources 13; Technical Team survey decisions, Team Management 2). A member with a stake particular to them declares it and stands aside (scenario "A member with a stake particular to them stands aside"; Management other 18).

9. An allocation already in a pay run is never edited. A revision is a new record, agreed by the team's consensus in Profit participation allocation, that names the allocation it corrects; an increase is paid in the next pay run; a decrease is recorded as "difference not recovered" and no paid bonus is recovered from a person until the rule on recovery (mgmt3-088, P-47 "decide later") is set (third open register, pt3-049, settled by consent; P-47, The Board, 10 December 2026). No scenario yet.
10. A held portion (a nil bonus allocation, or a leaver's unpaid rest under P-08) stays in the team's profit share and is carried into the team's next allocation, which the team splits by consensus as usual (marketing, bonuses or R&D, guarantees 1 and 2). It is not recalculated and does not change the next period's participation. The time limit after which a held portion lapses back to the company is not set (for The Board to set). Fifth open register, P-28 option A, The Board, 11 December 2026; draft. Needs evidence: holding a bonus portion across years may fall under deferred-pay rules (US federal and the states where members work; Canada differs); not in the research library. Scenario "A held portion is carried into the team's next allocation".

It promises nothing about a nil share or a loss, about what is left unallocated, or about changing an agreed split after marketing or R&D funds are committed (questions 2, 3 and 5).

## Error behaviour

Codes marked *new* are proposed in the notes for the team's `contracts/errors.md`. No scenario covers the `undecided` rows.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A split is to be proposed or agreed and the profit participation for the period has not been calculated (precondition 1) | `pt.not-ready.profit-participation-not-calculated` (*new*) | No split is proposed or agreed for the period | Wait for Business Support's calculation |
| A split is to be agreed for a wound-down product's last period and its participation is not yet final because the late-invoice window has not ended (precondition 3) | `pt.not-ready.profit-participation-not-calculated` (to be widened by the steward to cover a participation not yet final; fourth open register, pt4-049) | No split is agreed for that period | Wait until Period close has finalised the period after the window |
| The agreed split, or one of its portions, is asked for and the team has not agreed a split by consensus (precondition 2) | `pt.not-ready.profit-share-split-not-agreed` (*new*) | The proposed split is not given as the allocation (guarantee 2) | Bring the proposed split to the team's consensus decision |
| The team does not reach consensus on the split | `pt.declined.consensus-not-reached` | No split stands; an earlier period's split is unchanged; nothing goes to Bonus payout while consensus fails (guarantee 8) | Keep working on it, then the common route: Business Support's facilitation, then the Consensus facilitator sends the matter to the Management Team for a decision, which binds the team only when the team and facilitation have both failed to agree (an allocation the team agrees needs no outside approval; K-06) (Consensus decision-making; escalation path E-0 to E-3, open-register-3 `REVISIT.md`, The Board, 10 December 2026, superseding the route to Governance) |
| A vote or tie-breaker is proposed to settle the split | `pt.declined.vote-or-tie-breaker` | It settles nothing (guarantee 2) | Return to seeking consensus |
| The split is to be decided or changed by someone outside the team | `pt.not-permitted.profit-share-allocated-outside-the-team` (*new*) | The split is unchanged (guarantee 3) | Bring the matter to the team |
| *Proposed.* A split is looked for and none, proposed or agreed, exists for the period | `pt.not-found.profit-share-split-not-found` (*new*) | Nothing is returned | Check whether the profit participation was calculated |
| *Proposed.* The calculated profit participation is nil or a loss | `pt.undecided.profit-share-split-without-distributable-profit` (*new*) | Open: nothing is allocated on an assumption | Stop and raise the open question (question 2) |
| *Proposed.* A portion is proposed for a use other than marketing, bonuses or R&D, or part of the share is left unallocated | `pt.undecided.profit-share-use-or-remainder-undefined` (*new*) | Open | Stop and raise the open question (question 3) |
| A correction to sent, unpaid bonus allocations would change the split and the team has not agreed the changed split | `pt.not-ready.profit-share-split-not-agreed` | The agreed split stays as it is; the correction is not sent (guarantee 7) | Bring the changed split to the team's consensus decision |
| *Proposed.* An allocation already in a pay run is to be edited in place | `pt.undecided.profit-share-split-revision` (to be narrowed or replaced by the steward: pt3-049 settles the bonus case, see guarantee 9) | The allocation in the pay run is unchanged | Record a revision as a new record, agreed by the team's consensus, naming the allocation it corrects (guarantee 9) |
| *Proposed.* An agreed split is to be changed after marketing or R&D funds are committed | `pt.undecided.profit-share-split-revision` | The agreed split stays as it is | Stop and raise the open question (question 5) |
| A member who declared a stake particular to them is to take part in deciding the split | `pt.not-permitted.member-with-stake-stands-aside` (*new*, proposed by `pt-management`) | The member declares the stake and stands aside; the rest of the team decides. A shared stake raises no error (guarantee 6) | Decide without that member (Management other 18) |

Failures of the calculation are defined by Business Support's contract, not here.

## Rules enforced

- `pt:catalog/policy/team-allocates-its-own-profit-participation`: guarantees 1 and 3; the not-permitted error.
- `pt:catalog/invariant/consensus-not-voting`: precondition 2, guarantee 2.
- `pt:catalog/policy/bonus-structure-within-corporate-rules` (point 5): guarantee 4.
- `mgmt:catalog/policy/profit-participation-rules-set-by-management-applied-by-business-support` (the Management Team's rule; honoured from the team's side): precondition 1, guarantee 5.
- `bss:catalog/policy/financial-advice-is-advisory`: guarantee 3.
- Steward survey decisions Finance 1, 2 and 4 (Product Team, Decisions from review): precondition 2, guarantees 6 and 7.

## Related capabilities

Edges within `mgmt:journey/profit-share-bonus-payout` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `pt:capability/profit-share-allocation` | requires | `bss:capability/profit-participation-calculation` | Precondition 1 holds only because the calculation at stage 1 produced the team's profit participation |
| `mgmt:capability/profit-participation-rule-setting` | precedes | `pt:capability/profit-share-allocation` | Stage 1 before stage 2. Mere order: the rules reach the team only through the calculation |
| `pt:capability/bonus-structure-design` | requires | `pt:capability/profit-share-allocation` | Precondition 4 of `pt:catalog/contract/bonus-structure-design` (the agreed bonus portion) holds only because this capability produced it; both are in stage 2 |
| `pt:capability/profit-share-allocation` | requires | `pt:capability/consensus-decision-making` | The period's profit-share split binds the team, so consensus is a precondition (steward survey, Management 6, as amended in review) |
| `pt:capability/profit-share-allocation` | precedes | `mgmt:capability/bonus-payout` | Stage 2 before stage 3. Not `requires`: the payout receives bonus allocations from Bonus structure design, not the split |

Not reported: edges to the other teams' profit-share allocation capabilities in stage 2 (`bss:`, `tech:` and `mgmt:capability/profit-share-allocation`): each team allocates its own share and no source shows one using another's output or waiting for it.

## Links

- Capability entry: [`../capabilities/profit-share-allocation.md`](../capabilities/profit-share-allocation.md)
- Specification: [`../specifications/profit-share-allocation.feature`](../specifications/profit-share-allocation.feature)
- Rules: [`../policies/team-allocates-its-own-profit-participation.md`](../policies/team-allocates-its-own-profit-participation.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`../policies/bonus-structure-within-corporate-rules.md`](../policies/bonus-structure-within-corporate-rules.md); [`profit-participation-rules-set-by-management-applied-by-business-support`](../../../management/knowledge-catalog/policies/profit-participation-rules-set-by-management-applied-by-business-support.md); [`financial-advice-is-advisory`](../../../business-support/knowledge-catalog/policies/financial-advice-is-advisory.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): Product Team domain map, "What the team decides, and what is reserved" (delegated column). Management domain map, "Who owns the profit participation rules?" and "Do Product Team members share in corporate profits?".
- Cross-domain contracts it relies on: [`product-economics-profit-participation-to-profit-participation-allocation-profit-participation`](../../../business-support/knowledge-catalog/contracts/product-economics-profit-participation-to-profit-participation-allocation-profit-participation.md) (Business Support's; its link ends in Team budget & P&L and carries "team P&L explained, profit participation", which includes the issued profit participation itself, bss2-021). [`profit-participation-allocation-to-payroll-benefits-bonus-allocations`](profit-participation-allocation-to-payroll-benefits-bonus-allocations.md) carries the bonus allocations and belongs to Bonus structure design. None is written here: the rows "marketing fund" and "R&D fund" are carried by Marketing fund allocation and R&D fund allocation, which are not part of this journey.

## Open questions

For the steward:

1. Settled (Finance 1): the period's split is agreed by consensus.

Parked:

2. **A nil share or a loss** (domain map, open question 4). When no bonus allocation results, "nothing allocated" is reported and the share is held (Finance 4). Settled in part (third open register, P-49, The Board, 10 December 2026; fourth open register, C-04 and P-37, The Board, 11 December 2026; all draft): P-49 recorded two definitions of profit for sharing; The Board chose Business Support Financial Advisory's (C-04): the product P&L's operating profit less a reserve share, with losses carried forward. The reserve (fourth open register, P-37 option A) is a percentage of a product's positive period profit, taken before the team's participation share; the board of directors sets it each year with the operating budget, and the first value is set at the first operating budget (P-03 of the fifth open register, The Board, 11 December 2026), so no percentage is set now. The costs behind that operating profit are the product's direct costs only (what the team buys, its members' full cost, services it orders and is charged for by usage); corporate costs are not allocated to products, and the interim method with its "provisional" label stays until the method is adopted (fifth open register, P-29 option A, The Board, 11 December 2026; draft; the method is set out by Accounting & financial reporting as an accounting policy, X6). The Management Team's, Business Support's and the Technical Team's profit shares are measured once on company-wide distributable profit; they are not charged to the product's P&L and do not reduce the Product Team's share (fifth open register, P-33 option A, The Board, 11 December 2026; draft; percentages at the first audited yearly accounts). Funding for a product not yet profitable comes from its funding envelope (P-01 of the third open register), counts as a loss carried forward, and is repaid from later profit before any participation is paid. Losses are carried forward, so a loss yields no share to split until it is covered. A service credit or refund is booked as a cost in the period the books record it (K-23, keeping Finance 10), so it lowers that period's profit and participation; a closed period is never reopened (P-20). Business Support calculates under these rules (precondition 1); this capability splits what is issued. What happens to a held share is now set (guarantee 10; P-28). `pt.undecided.profit-share-split-without-distributable-profit` stays until the rules are in the Management Team's profit participation policy.
3. **Uses other than marketing, bonuses and R&D, and what is left unallocated or unspent.**
4. **No context-map row** between Profit participation allocation and Consensus decisions & escalation for the proposed and the agreed split. The team decision record holds the split (Finance 4). Needs agreement from `pt-management`.
5. **Changing an agreed split after funds are committed.** Before payment, guarantee 7 applies (Finance 4). After an allocation is in a pay run, guarantee 9 applies (pt3-049). Still open: changing the split once the marketing or R&D portion is committed.
6. Settled in part (bss2-021, 10 December 2026): the issued profit participation lands in Team budget & P&L under Business Support's cross-domain contract, and this capability reads it there; the Product Team context-map row now reads "team P&L explained and the issued profit participation". A team's dispute of a confirmed share follows the Financial Advisory 9 route (mgmt2-003). Still open: whether a team can question a calculation before allocating, beyond that route.
7. Settled (Finance 2; Management other 18): a stake every member shares does not stop the split; a member with a stake particular to them declares it and stands aside.
8. **The stage's name.** Stage 2 of the Management journey is "Allocation of bonuses by the team"; this capability agrees the bonus *portion*, and the allocations to members come from Bonus structure design.
