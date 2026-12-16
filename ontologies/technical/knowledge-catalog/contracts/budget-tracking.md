---
id: tech:catalog/contract/budget-tracking
status: accepted
steward: tech:role/team-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/budget-tracking
graph_nodes: [tech:capability/budget-tracking]
sources:
  - tech:catalog/capability/budget-tracking
  - tech:catalog/specification/budget-tracking
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/contract/team-spend-reporting
  - tech:catalog/capability/operating-budget-planning
  - tech:catalog/capability/consensus-decision-making
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-016)
---

# Budget tracking: capability contract

Promises the Technical Team's members that the team's reported spending is compared with its own operating budget, and that an adjustment of plans after a variance is put to them for agreement rather than made. Promises everyone else that the tracking approves or refuses no spending, changes no budget, no plan and no books, and follows no other team's spend. It promises nothing about what counts as a variance: that is not set. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The Technical Team's operating budget | The budget the team agreed by consensus | Team budget & profit-share allocation (`tech:capability/operating-budget-planning`), same subdomain | no | always |
| The Technical Team's spend report | The team's expense and company-card spend for the period, against its budget | Payables, Management Team (`mgmt:capability/team-spend-reporting`; Technical context-map row "Expense and company-card spend reported against the team's budget", Into the Technical Team) | *Proposed:* Open; flagged yes until decided (Team spend reporting contract, open question 5) | always |
| *Proposed.* The period the report covers | Open (Team spend reporting contract, open question 3) | Payables | no | always |
| *Proposed.* What counts as a variance | The measure by which spending departs from the budget | Open: not set | no | Open |
| The team's planned work | What the team plans to do, against which an adjustment is prepared | Project management (`tech:capability/team-work-planning`), same domain; Work coordinator | no | when an adjustment is prepared |
| A paid training arrangement to check | The cost of a member's paid training, to be checked against the team's agreed budget | Mentoring & skill growth (`tech:capability/external-training-and-certification`). No context-map row inside the team carries it yet | no | when a paid training is proposed (Talent Development 8) |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The budget position | The team's spending for the period compared with its operating budget, and what is left | Team budget & profit-share allocation; Team budget steward; Work coordinator | no |
| The variance | That spending departs from the budget, and by how much | Team budget steward; Work coordinator; Project management, same domain | no |
| A proposed adjustment of plans | An adjustment of the team's plans for the team to weigh; never in effect until agreed | Consensus decisions & escalation (`tech:capability/consensus-decision-making`), same domain; Consensus facilitator | no |
| A spend checked against the budget | That a proposed spend (for example a member's external training) falls within an agreed budget line, or does not; a check, not a confirmation | Whoever asked (in `tech:journey/external-training-and-certification`, stage 4, the Team budget steward; for paid training, Mentoring & skill growth) (Team Management 2; Talent Development 8) | no |
| An overspend the team cannot cover | That spending exceeds the budget and the team has not settled it by consensus | Consensus decisions & escalation (`tech:capability/escalation-to-management`), after Business Support's consensus facilitation (Team Management 3) | no |
| The matter, returned as not for this capability | That the spend is another team's, or that a budget, plan or book change was asked of the tracking | The requester | no |

## Preconditions

1. The Technical Team has an operating budget ("The Technical Team's spending is followed against its operating budget", first Given; made true by `tech:capability/operating-budget-planning`).
2. The team's spend for the period has been reported to it by Payables (same scenario, second Given; `mgmt:journey/team-spend-and-results-reporting`, stage 3 before stage 4; made true by `mgmt:capability/team-spend-reporting`).
3. *Proposed.* For an adjustment of plans: the comparison shows a variance ("An adjustment of plans is put to the team, not made by the tracking", Given). Open: what counts as a variance is not set (open question 1).

## Guarantees

1. The Technical Team's reported spending for a period is compared with its operating budget ("The Technical Team's spending is followed against its operating budget").
2. The comparison shows only spend that was reported and a budget the team has set; nothing is estimated in their place (same scenario; `mgmt:catalog/contract/team-spend-reporting`, guarantees 2 and 5).
3. An adjustment of plans after a variance is put to the team's members for agreement by consensus, and no plan changes until they have agreed it ("An adjustment of plans is put to the team, not made by the tracking"; graph mode reason; `tech:journey/budget-tracking-and-adjustment`, stage 3).
4. The tracking changes neither the operating budget nor the books; a change to the budget remains the team's consensus decision ("Tracking changes neither the budget nor the books"; Management domain map, Decisions from review, 5 December 2026).
5. The comparison approves or refuses none of the team's spending; what to do about the spend remains the team's decision ("The spend report and the comparison decide nothing for the team"; `mgmt:catalog/policy/spend-reported-back-to-each-team`, point 4).
6. Another team's spend is never tracked here ("Another team's spend is not tracked here"; graph description).
7. Spending within an agreed budget line needs no new decision: checking a proposed spend against the budget is a check, not a confirmation or an approval ("Spending within an agreed budget line is checked, not confirmed"; Team Management 2).
8. An overspend the team cannot cover by its own consensus goes to Business Support's consensus facilitation, then to the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03) ("An overspend the team cannot cover goes to facilitation, then the Management Team"; Team Management 3; The Board's escalation answers E-0 and E-2, 10 December 2026, `open-register-3/REVISIT.md`).
9. The cost of a member's paid training is checked against the team's agreed budget: within an agreed line no new decision is needed and the team makes the purchase without further approval, with Business Support's procurement advice available as advice and not a gate; outside every line, nothing is committed and a change to the budget goes to the team's consensus (Talent Development 8; open register tech-061).

## Error behaviour

Codes marked (exists) are in a team's `errors.md` (Management's: [`../../../management/knowledge-catalog/contracts/errors.md`](../../../management/knowledge-catalog/contracts/errors.md)); the others are new with this contract.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The Technical Team has no operating budget for the period | `tech.not-ready.operating-budget-missing` | Nothing is compared (guarantee 2) | Sets the budget first, in the team's own budget journey (`tech:journey/operating-budget-cycle`) |
| *Proposed.* No spend report has been issued to the team for the period | `mgmt.not-found.spend-report-not-issued` (exists) | Nothing is compared | Asks again once Payables has issued the report |
| *Proposed.* The period to track is not closed, or no period is defined | `mgmt.undecided.spend-reporting-period` (exists) | Open | Stops and raises the open question (open question 2) |
| The spend is another team's | `tech.not-permitted.not-technical-team-spend` | Guarantee 6 | That team follows it in its own budget tracking |
| The tracking is asked to change the budget, a plan or the books | `tech.not-permitted.tracking-changes-no-budget` | Guarantees 3 and 4 | Takes a budget change or an adjustment of plans to the team's consensus; a correction of the books to Accounting & financial reporting (Management Team) |
| *Proposed.* It must be known whether spending shows a variance, or what follows one | `tech.undecided.budget-variance-not-defined` | Open; the budget position is still given | Stops and raises the open question (open question 1) |

## Rules enforced

- `mgmt:catalog/policy/spend-reported-back-to-each-team`: where the spend comes from (precondition 2), and guarantee 5 with point 4.
- `pt:catalog/invariant/consensus-not-voting`, through the Technical Team's consensus decision-making: guarantees 3 and 4.

Guarantees 1 and 6 rest on the graph's description, mode and mode reason, which are candidates.

## Related capabilities

Edges to other capabilities; the last two rows lie outside `mgmt:journey/team-spend-and-results-reporting`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Budget tracking | requires | Team spend reporting (`mgmt:capability/team-spend-reporting`) | Precondition 2 holds only because the spend report was issued and delivered (stages 1 and 3) |
| Budget tracking | parallel_with | Budget spend tracking (`mgmt:capability/budget-spend-tracking`) | Same stage 4; each team tracks its own spend and none waits for another (guarantee 6) |
| Budget tracking | parallel_with | Budget-to-actuals tracking (`bss:capability/budget-to-actuals-tracking`) | Same reason |
| Budget tracking | parallel_with | Budget tracking and variance (`pt:capability/budget-tracking-and-variance`) | Same reason |
| External training and certification (`tech:capability/external-training-and-certification`) | requires | Budget tracking | Guarantee 9: paid training is checked against the agreed budget (Talent Development 8). Outside this journey |
| Budget tracking | triggers | Escalation to management (`tech:capability/escalation-to-management`) | An overspend the team cannot cover goes on the consensus route, through facilitation, to escalation (Technical steward survey, Team Management 3). Outside this journey |

No edge is reported with Funding envelope accounting (stage 2) or Product P&L reporting (stage 3): no input of this contract names an envelope or a product result (open question 4).

## Links

- Capability entry: [`../capabilities/budget-tracking.md`](../capabilities/budget-tracking.md)
- Specification: [`../specifications/budget-tracking.feature`](../specifications/budget-tracking.feature)
- Rules: [`../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md`](../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md); [`../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md)
- Decisions: Management domain map, Decisions from review, "Who owns employee expenses, company cards and financial fraud?"; 5 December 2026, "Is a budget confirmation a condition of opening a vacancy or of handing a selected hire over?" (the budget and any change to it are agreed by the team's consensus)
- Cross-domain contracts it relies on: none exists for the row from Payables into the Technical Team's Team budget & profit-share allocation. [`payables-to-team-budget-pl-spend-against-budget`](../../../management/knowledge-catalog/contracts/payables-to-team-budget-pl-spend-against-budget.md) carries the report to Product Teams only; Payables is the side that exposes it.

## Open questions

1. What counts as a variance, who is told and when (precondition 3; `tech.undecided.budget-variance-not-defined`).
2. The schedule and period of the spend report, and whether spend of a period that is not closed is tracked (Team spend reporting contract, open question 3).
3. No cross-domain contract carries the context-map row from Payables; until one exists the tool design has no event, and the report is named only as an input fact.
4. What "results" the Technical Team receives beside its spend (entry, open question 5). *Settled in part (mgmt5-004, fifth open register, 11 December 2026):* only Product Team ventures have a funding envelope; the Technical Team works from its operating budget, so its spend is followed against that budget, not an envelope.
5. Whether supplier spend is in the report, and whether the report names a person (Team spend reporting contract, open questions 1 and 5).
6. Whether anything beyond the spend report (actuals from the books, payroll cost) is compared (entry, open question 7).
