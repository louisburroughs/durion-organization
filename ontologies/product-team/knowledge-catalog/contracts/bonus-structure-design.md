---
id: pt:catalog/contract/bonus-structure-design
status: accepted
steward: pt:role/profit-participation-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/bonus-structure-design
graph_nodes: [pt:capability/bonus-structure-design]
sources:
  - pt:catalog/capability/bonus-structure-design
  - pt:catalog/specification/bonus-structure-design
  - pt:catalog/policy/bonus-structure-within-corporate-rules
  - pt:catalog/invariant/consensus-not-voting
  - mgmt:catalog/policy/published-roles-and-base-pay
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/product-team/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 1)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 2)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-050)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Finance 4)
  - ontologies/product-team/domain-models/decisions-steward-survey.md (Management other 18)
  - ontologies/management/domain-models/decisions-steward-survey.md (Human Resources 13)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-025)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (pt3-049, P-26, P-47, P-58, P-59)
  - ontologies/management/domain-models/reviews/open-register-3/REVISIT.md (E-0 to E-3)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (P-08)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (C-04, P-37)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-28)
---

# Bonus structure design: capability contract

Promises a Product Team that its standing bonus structure is its own, set by consensus within corporate rules, and that the bonus allocations that follow from it by rule are kept in Profit participation allocation's own record and sent to Payroll & benefits to be paid and to nobody else (steward survey, Finance 1 to 4). Written for `pt:journey/bonus-structure-and-payout`. The capability sits in **Profit participation allocation** (`pt:subdomain/profit-participation-allocation`). It is a draft of a candidate capability; all roles named are candidates. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The corporate rules for a bonus structure | What a bonus structure must stay within. Set in Governance (Finance 3) by `mgmt:capability/corporate-bonus-rule-setting` (pt-050); content Open (question 1) | Management Team, Governance. No context-map row carries it yet | no | always |
| The team's membership | Who is a member of the team, and membership changes affecting who the structure covers | Membership & hiring; Membership coordinator | yes; held in the team's own records, in Membership & hiring | always |
| *Proposed.* The allocation of responsibilities | Which member holds which responsibility. How it enters a structure is Open (question 5) | Responsibilities & TMLUs (`pt:capability/responsibility-allocation`); TMLU steward | yes; held in the team's own records, in Responsibilities & TMLUs | Open |
| The bonus portion of the profit share | The part of the team's profit participation the team has agreed to allocate to bonuses | Profit participation allocation (`pt:capability/profit-share-allocation`) | no | when allocations are calculated |
| The team's consensus decision on the structure | That the team reached consensus on a draft structure | Consensus decisions & escalation (`pt:capability/consensus-decision-making`) | no | when a structure is recorded |
| The team's consensus decision on a changed split | Only when a correction to sent allocations would change the split of the profit share (Finance 4); allocations under the standing structure need no consensus of their own (Finance 1) | Consensus decisions & escalation (`pt:capability/consensus-decision-making`) | no | when a correction changes the split |
| A failing item returned by Payroll & benefits | The allocation that failed Payroll's check of facts (a member of the team during the allocation period, on the payroll record; a leaver is paid pro rata (P-58, K-15); total within the bonus portion), with reasons (Finance 3) | Payroll & benefits (Management Team). The context-map row "bonus allocations" is one-way today | yes | when Payroll's check fails |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A draft bonus structure | A proposal for the team's consensus decision; it changes nothing | Consensus decisions & escalation; the team's members | *Proposed:* Open: depends on whether a structure names members (question 5) |
| The team's bonus structure | The structure the team agreed by consensus | Responsibilities & TMLUs (context-map link "bonus structure"); Profit participation allocation keeps it | *Proposed:* Open: as above |
| The bonus allocations | The bonus each member is to be paid, worked out by rule from the standing structure and the bonus portion (Finance 1) | Profit participation allocation's own record of per-member allocations; then Payroll & benefits (Management Team; context-map link "bonus allocations"); Payroll and benefits administrator | yes; held in Profit participation allocation's record, and in Payroll & benefits once handed over. Never in the team decision record (Finance 4) |
| "Nothing allocated" | That no allocation results for the period; the bonus portion is held (Finance 4) | Payroll & benefits | no |
| No structure | That no new structure is set | The team | no |

## Preconditions

1. Those who take part in defining the structure are members of the Product Team (scenario "Only members of the team take part in defining its bonus structure"; policy `bonus-structure-within-corporate-rules`, point 3; Finance 1).
2. The corporate rules a bonus structure must stay within, set in Governance (Finance 3), are known to the team (journey stage 1; scenario "The team sets a standing bonus structure by consensus within corporate rules"). Their content is not recorded, so this cannot hold today (question 1).
3. To record a structure as the team's: the team has reached consensus on it (same scenario; made true by `pt:capability/consensus-decision-making`).
4. To work out allocations: the team has a standing bonus structure agreed by consensus (or, for a rebuilt team, the existing one), and has agreed the bonus portion of its profit share (scenarios "Allocations follow by rule from the standing structure and are sent to Payroll & benefits" and "A rebuilt team keeps the existing structure until it agrees a new one"; made true by this capability and by `pt:capability/profit-share-allocation`; journey trigger).
5. To send allocations: precondition 4 holds. No consensus on the allocations themselves is needed (Finance 1). To send a correction before payment that changes the split of the profit share: the team has agreed the changed split by consensus (scenario "A correction before payment that changes the split returns to consensus"; Finance 4).

## Guarantees

1. A bonus structure is the team's only when the team has reached consensus on it; never by a majority vote or a tie-breaker. It stands until the team agrees a new one, and a rebuilt team keeps it until then (scenarios "The team sets a standing bonus structure by consensus within corporate rules", "Without consensus there is no new bonus structure" and "A rebuilt team keeps the existing structure until it agrees a new one"; Finance 1).
2. A structure that does not stay within corporate rules is not set, whatever the members agree (scenario "A structure outside corporate rules is not set").
3. The agreed structure is available to Responsibilities & TMLUs (scenario "The team sets a standing bonus structure by consensus within corporate rules"; context-map link "bonus structure"). It promises nothing about what is done with it there, and never changes a member's TMLU.
4. The structure leaves the published base pay of every role unchanged (same scenario; `mgmt:catalog/policy/published-roles-and-base-pay`, point 6).
5. Nobody who is not a member of the team takes part in the team's decision on the structure (scenario "Only members of the team take part in defining its bonus structure"). A stake every member shares is declared and does not stop the decision; only a stake particular to one member counts under Governance's conflict-of-interest rule, and that member declares it and stands aside (scenarios "A stake every member shares does not stop the bonus decision" and "A stake particular to one member counts under the conflict-of-interest rule"; Finance 2; Management other 18).
6. Allocations follow by rule from the standing structure and the agreed bonus portion, need no consensus of their own, and are kept in Profit participation allocation's own record; the team decision record holds only the structure and the split (scenario "Allocations follow by rule from the standing structure and are sent to Payroll & benefits"; Finance 1 and 4). Without a structure and an agreed bonus portion nothing is sent.
7. The allocations reach Payroll & benefits, and only Payroll & benefits; the team pays no bonus itself (same scenario; policy point 5). When no allocation results, "nothing allocated" is reported and the bonus portion is held (scenario "Nothing allocated for the period"; Finance 4).
8. A correction or withdrawal before payment goes back to the team's consensus only if it changes the split of the profit share; otherwise it is sent without a new consensus (scenarios "A correction before payment that changes the split returns to consensus" and "A correction before payment that leaves the split unchanged is sent without a new consensus"; Finance 4).
9. Payroll & benefits' check is a check of facts, not an approval: only a failing item comes back, with reasons, and no role approves or changes the team's choice (scenario "Payroll & benefits returns only a failing item, with reasons"; Finance 3; Human Resources 13).
10. It promises nothing about: what the corporate rules require; the size of the bonus portion (Profit share allocation); the time limit after which a held bonus portion lapses to the company (question 4); payment, its timing, tax withholding or the charging of the cost to the team (Management Team: `mgmt:capability/bonus-payout`, `mgmt:capability/payroll-processing`, `mgmt:capability/payroll-tax-withholding`).
11. Allocations reach Bonus payout by the one route every team uses, each carrying the ids of the recorded consensus decisions on the structure and the split; while the team's consensus fails, nothing is sent (scenario "Allocations go to Bonus payout only on a recorded consensus decision"; Human Resources 13).
12. An allocation already in a pay run is never edited. A revision is sent as a new record that names the allocation it corrects, agreed by the team's consensus in Profit participation allocation; an increase is paid in the next pay run; a decrease is recorded as "difference not recovered", and no paid bonus is recovered from a person until the rule on recovery is set (third open register, pt3-049; P-47 "decide later", The Board, 10 December 2026). No scenario yet.
13. For a person who was a member for only part of the period, the allocation is the allocated bonus multiplied by the days the person was both employed and a member of the team in the period, divided by the days in the period. The count starts on the later of the period's first day and the day they joined the team, and ends on the earlier of its last day and their last day of employment or membership; paid leave counts as days employed. It is paid in the normal run, with withholding, and the unpaid rest stays in the team's share (fourth open register, P-08 option A, The Board, 11 December 2026; draft; a Management policy point, applied here). Scenario "A member for part of the period gets a share counted in calendar days".
14. A held bonus portion ("nothing allocated", guarantee 7, or a leaver's unpaid rest under P-08) is not allocated to members here: it stays in the team's profit share and is carried into the team's next allocation in Profit participation allocation, which the team splits by consensus as usual. It is not recalculated and does not change the next period's participation (fifth open register, P-28 option A, The Board, 11 December 2026; draft). Scenario "A held bonus portion is not allocated to members here".

## Error behaviour

New codes are proposed in the notes for the team's `contracts/errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* The caller asks whether a structure stays within the corporate rules, and the rules are not recorded | `pt.undecided.corporate-bonus-rules-undefined` (new) | No result on fit is given; no structure is set on it | Stop and raise the open question (question 1) |
| A draft structure does not stay within corporate rules | `pt.declined.bonus-structure-outside-corporate-rules` (new) | The draft is not the team's structure (guarantee 2) | Change the draft, then bring it to the team again |
| A person who is not a member of the team would take part in the decision on the structure | `pt.not-permitted.non-member-in-bonus-structure` (new) | That person's position is no part of the decision (guarantee 5) | Decide among the members |
| A structure is to be recorded and the team has not reached consensus on it | `pt.declined.consensus-not-reached` (existing; Consensus decision-making) | No structure is set; an earlier agreed structure, if any, stands until the team agrees a new one (Finance 1) | Keep working on it, then the common route: Business Support's facilitation, then the Consensus facilitator sends the matter to the Management Team for a decision, which binds the team once the team and facilitation have both failed (K-03) (escalation path E-0 to E-3, open-register-3 `REVISIT.md`, The Board, 10 December 2026, superseding the route to Governance). Nothing is sent to Payroll & benefits meanwhile (guarantee 11) |
| A vote or a tie-breaker is proposed to settle the structure or the allocations | `pt.declined.vote-or-tie-breaker` (existing) | Nothing is set or sent | Return to seeking consensus |
| Allocations are asked for and the team has no bonus structure agreed by consensus | `pt.not-ready.bonus-structure-not-agreed` (new) | No allocations are calculated or sent | Agree a structure first |
| Allocations are asked for and the team has not agreed the bonus portion of its profit share | `pt.not-ready.bonus-portion-not-agreed` (new) | No allocations are calculated or sent | Agree the split of the profit share first (`pt:journey/profit-share-allocation`) |
| A correction to sent allocations would change the split of the profit share and the team has not agreed the changed split | `pt.not-ready.profit-share-split-not-agreed` (existing; Profit share allocation) | The correction is not sent; the allocations already sent stand (guarantee 8) | Bring the changed split to the team's consensus decision (Profit share allocation) |
| A member who declared a stake particular to them is to take part in the bonus decision | `pt.not-permitted.member-with-stake-stands-aside` (new, proposed by `pt-management`) | The member stands aside; the rest of the team decides. A stake every member shares raises no error (guarantee 5) | Decide without that member (Management other 18) |
| Payroll & benefits returns a failing item | Payroll's code (Management Team; defined by `mgmt:catalog/contract/bonus-payout`) | Only that item is not paid; the rest of the allocations stand (guarantee 9) | Correct the item; a correction that changes the split goes to consensus (guarantee 8) |
| A held bonus portion is to be allocated to members here | none: settled (fifth open register, P-28 option A) | The held portion is not allocated in this capability; it stays in the team's profit share and is carried into the team's next allocation (guarantee 14) | Bring it into the next split in Profit participation allocation (`pt:capability/profit-share-allocation`, guarantee 10) |
| *Proposed.* The allocations do not add up to the agreed bonus portion | `pt.undecided.bonus-portion-remainder` (existing; to be narrowed by the steward to drop the held portion, P-28) | Open: no rule exists | Stop and raise the open question (domain map open question 4) |

No longer raised here (fourth open register, P-08, The Board, 11 December 2026): `pt.undecided.bonus-coverage-on-membership-change`; how a part period is counted is now set (guarantee 13), so the steward may retire it, no replacement.

What happens when Payroll & benefits cannot pay an allocation it has received is defined by `mgmt:catalog/contract/bonus-payout` (expected id), not here.

## Rules enforced

- `pt:catalog/policy/bonus-structure-within-corporate-rules`: preconditions 1 and 2; guarantees 1, 2, 5 and 7.
- `pt:catalog/invariant/consensus-not-voting`: preconditions 3 and 5; guarantees 1 and 8.
- `mgmt:catalog/policy/published-roles-and-base-pay` (the Management Team's rule; honoured from the team's side): guarantee 4.
- Steward survey decisions Finance 1 to 4 (Product Team, Decisions from review): guarantees 1 and 5 to 9.

## Related capabilities

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| `mgmt:capability/corporate-bonus-rule-setting` | precedes | `pt:capability/bonus-structure-design` | Stage 1 before stage 2. Order only, not `requires`: the rules' content is not recorded (pt-050). The corporate bonus rules are set in Governance (Finance 3); the team designs its bonus structure within them (pt2-025, Board answer 6) |
| `bss:capability/role-and-pay-framework-alignment` | precedes | `pt:capability/bonus-structure-design` | Stage 1 before stage 2 |
| `pt:capability/bonus-structure-design` | requires | `pt:capability/consensus-decision-making` | Precondition 3: a structure is the team's only on a consensus decision. Allocations under it need none (Finance 1) |
| `pt:capability/bonus-structure-design` | precedes | `pt:capability/team-decision-record` | Stage 2 before stage 3; the record holds the structure, not the allocations (Finance 4) |
| `pt:capability/bonus-structure-design` | triggers | `mgmt:capability/bonus-payout` | Guarantee 7: sending the allocations at stage 4 starts the payout (context-map link "bonus allocations"; trigger of `mgmt:journey/profit-share-bonus-payout`; Finance 4) |
| `pt:capability/bonus-structure-design` | requires | `pt:capability/profit-share-allocation` | Precondition 4: the agreed bonus portion is produced by Profit share allocation |

Removed (pt2-025, 10 December 2026, Board answer 6): the use of `mgmt:capability/role-and-pay-frameworks` at stage 1 and its `precedes` edge to this capability. Role and pay frameworks sets roles and base pay only and holds no bonus rules.

No typed edge is reported to `pt:capability/responsibility-allocation` (same stage). The context map sends the bonus structure to Responsibilities & TMLUs and the journey names the TMLU steward, but no source shows that either capability waits for, starts or runs alongside the other (question 5).

## Links

- Capability entry: [`../capabilities/bonus-structure-design.md`](../capabilities/bonus-structure-design.md)
- Specification: [`../specifications/bonus-structure-design.feature`](../specifications/bonus-structure-design.feature)
- Rules: [`../policies/bonus-structure-within-corporate-rules.md`](../policies/bonus-structure-within-corporate-rules.md); [`../invariants/consensus-not-voting.md`](../invariants/consensus-not-voting.md); [`published-roles-and-base-pay`](../../../management/knowledge-catalog/policies/published-roles-and-base-pay.md)
- Decisions (domain map "Decisions from review" row, ADR or DDR): steward survey Finance 1 to 4; pt-050; pt2-025; pt3-049; P-08; P-28; P-47; P-58. Product Team domain map, "What the team decides, and what is reserved" (delegated: "decide its bonus structure within corporate rules"); Management domain map, Decisions from review ("How can team members earn more than base pay?"; "Who sets the code of conduct and the conflict-of-interest rule for consensus decisions?").
- Cross-domain contracts it relies on: [`profit-participation-allocation-to-payroll-benefits-bonus-allocations`](profit-participation-allocation-to-payroll-benefits-bonus-allocations.md); [`profit-participation-allocation-to-responsibilities-tmlus-bonus-structure`](profit-participation-allocation-to-responsibilities-tmlus-bonus-structure.md).

## Open questions

1. **The content of the corporate bonus rules is not recorded.** Governance sets them (Finance 3) through `mgmt:capability/corporate-bonus-rule-setting` (pt-050, decided; the text of the rules is policy content, not put to teams), but no catalog entry holds them and no context-map row brings them into Profit participation allocation. Precondition 2 and guarantee 2 cannot be checked until they are. Settled in part (third open register, P-58, The Board, 10 December 2026; draft, content still to be written into Governance's own entry by `mgmt-strategy-governance`): the corporate bonus rules are seven: a bonus is paid only from the team's allocated bonus share; the structure and the per-member split are set by consensus; current members and leavers are covered pro rata; bonuses are paid through Payroll with withholding; the structure is published before the period; nothing is recovered except as decided; nothing is promised for a future period. The rules are reviewed yearly with the operating budget and pay-rate adjustment (P-26). Payroll treats every corporate bonus as nondiscretionary pay that counts toward overtime for hourly staff (P-59; US federal, per the RAG note on bonus pay; Canadian provincial overtime law not checked). `pt.undecided.corporate-bonus-rules-undefined` stays until the rules are in Governance's catalog entry.
2. Settled (Finance 2; Management other 18): a shared stake is declared and does not stop the decision; a member with a stake particular to them declares it and stands aside.
3. Settled (Finance 1): allocations follow by rule from the standing structure.
4. **What happens to a held bonus portion** (Finance 4 holds it when nothing is allocated) and when the profit participation is a loss (domain map open question 4). Settled for the held portion (fifth open register, P-28 option A, The Board, 11 December 2026; draft): it stays in the team's profit share and is carried into the team's next allocation, which the team splits by consensus as usual; it is not recalculated and does not change the next period's participation (guarantee 14). Still open: the time limit after which it lapses back to the company (for The Board to set). The loss case is settled at participation level (fourth open register, C-04 and P-37): no participation, so no bonus portion, until losses are repaid. Needs evidence: holding a bonus portion across years may fall under deferred-pay rules (US federal and the states where members work; Canada differs).
5. **What a structure may be based on**, whether it names members, and how responsibilities and TMLUs enter it. Until then the "Personal data" column for the structure stays Open.
6. **Who the structure covers when membership changes within a period**, and whether a former member or a former employee can receive an allocation. Settled (P-58, confirmed by The Board as K-15, 10 December 2026): current members and leavers are covered pro rata; P-58 governs over Payroll's check of facts (Finance 3, bonus payout guarantee 6), which changes to match, so a leaver is no longer returned as a failing item for that reason. How a part period is counted is settled too (fourth open register, P-08 option A, The Board, 11 December 2026): in calendar days (guarantee 13), so `pt.undecided.bonus-coverage-on-membership-change` is no longer raised.
7. **Timing:** how long an agreed structure stands, the period allocations are made for, and by when they must reach Payroll & benefits. Settled in part (P-58): the structure is published before the period it applies to, and nothing is promised for a future period.
8. **Legal constraints** on a bonus structure and on bonus pay (US federal and state; Canada) are not in the RAG. None is stated here; see the review notes, evidence needed.
9. Guarantees 3 (never changes a TMLU), 7 (the team pays no bonus itself) and 10 have no error code for an attempt to do otherwise.
10. Settled (Finance 4): sending the allocations belongs to this capability at stage 4.
