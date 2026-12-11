---
id: tech:catalog/capability/budget-tracking
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [tech:capability/budget-tracking]
sources:
  - ontologies/technical/knowledge-graph/graph.yaml
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - mgmt:catalog/contract/team-spend-reporting
  - tech:catalog/capability/operating-budget-planning
  - tech:catalog/capability/consensus-decision-making
  - tech:catalog/capability/team-work-planning
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 2)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 3)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Talent Development 8)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-061)
  - ontologies/management/domain-models/reviews/open-register-2/register-technical.md (tech2-016)
---

# Budget tracking

Following the Technical Team's spending against its operating budget and adjusting plans when needed.

**Proposal.** The capability is in the graph as a candidate (`basis: proposal`) and is not agreed.

It tracks the Technical Team's **own** spending only. Every other team follows its own spend in its own capability (Product Teams: `pt:capability/budget-tracking-and-variance`; Business Support: `bss:capability/budget-to-actuals-tracking`; Management: `mgmt:capability/budget-spend-tracking`), and the report every team receives is made in Payables, Management Team ([spend reporting policy](../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md)).

## Where it sits

Subdomain **Team budget & profit-share allocation** (`tech:subdomain/team-budget-profit-share-allocation`), in the Technical Team's **Team Management** domain: "The team's operating budget, and allocating its agreed percentage of total company profits" (Technical domain map). A subdomain says where the responsibility sits; it does not act.

The graph relates the capability to **Payables** (Management Team, Finance & Investor Relations): "reports of expense and card spend back to the team against its budget". The Technical Team's context map carries that flow in one row, from the Management Team into Team budget & profit-share allocation: "Expense and company-card spend reported against the team's budget", "Into the Technical Team".

## Roles

Candidates from the graph; none is agreed.

- **Accountable:** Team budget steward (`tech:role/team-budget-steward`): "keeping the Technical Team's operating budget".
- **Contributing:** Work coordinator (`tech:role/work-coordinator`): "Adjustment of work plans to spending".
- **Deciding a change:** the Technical Team's members, by consensus, for the budget and any change to it (Management domain map, Decisions from review, 5 December 2026: "The budget itself, and any change to it, is still agreed by the team's consensus"; [Operating budget planning](operating-budget-planning.md)).
- **In the journeys' stages:** the Payables specialist (`mgmt:role/payables-specialist`), who delivers the spend report (`mgmt:journey/team-spend-and-results-reporting`, stage 3; `tech:journey/budget-tracking-and-adjustment`, stage 1), in Payables' own capability.

## How it is done

Candidate, from the graph: mode **deterministic**, with **AI-led and human-approved** as a secondary mode; provider **in-house**. Reason given there: "Comparing spending with budget is calculation; only adjusting plans when a variance appears needs members' approval."

*Proposed:* the entry reads the calculation (setting the reported spend against the budget) as the deterministic part, and the adjustment of plans as a proposal that changes nothing until the team agrees it in its own consensus (`tech:journey/budget-tracking-and-adjustment`, stage 3, "Agreement of adjustments", which uses Consensus decision-making and Team work planning).

## Starts when

The Technical Team's spend for a period has been reported to it against its budget (`mgmt:journey/team-spend-and-results-reporting`, stage 4, "Use by each team in its own budget tracking", after stage 3, "Delivery to the teams and Business Support"; `tech:journey/budget-tracking-and-adjustment`, trigger "Spend reports arrive from Payables, or a spending need arises"). The team has an operating budget by then ([Operating budget planning](operating-budget-planning.md)).

## Ends when

The team's reported spending for the period stands compared with its operating budget, and, where a variance appears, an adjustment of plans has been put to the team for its agreement (graph description and mode reason; `tech:journey/budget-tracking-and-adjustment`, outcome: "Spend is known against the budget and plans are adjusted by agreement where they diverge").

## Exceptions

Settled by a source:

- **The comparison is not an approval.** The spend report is information: it never approves or refuses the team's spending (spend reporting policy, point 4; Team spend reporting contract, guarantee 4). The comparison built on it decides nothing either.
- **Tracking changes neither the budget nor the books.** A change to the budget is the team's consensus decision (Management domain map, Decisions from review, 5 December 2026). The books are kept in Accounting & financial reporting (Management Team).
- **An adjustment of plans takes effect only by agreement.** The mode reason says adjusting plans "needs members' approval"; the journey's stage 3 is "Agreement of adjustments".
- **No budget, no comparison.** Nothing is shown as a budget the team has not set (Team spend reporting contract, guarantees 2 and 5).
- **Another team's spend is not tracked here** (graph description: "the team's spending").
- **Paid training is checked against the agreed budget.** Mentoring & skill growth sends the cost of a member's paid training; within an agreed line no new decision is needed and the team makes the purchase without further approval, with Business Support's procurement advice available as advice and not a gate; a change to the budget goes to the team's consensus (Technical decisions from the steward survey, Talent Development 8; open register tech-061).

Not settled; each is an open question:

- What counts as a variance (no threshold, tolerance or measure is recorded).
- No spend report has reached the team for the period.
- Whether spend of a period that is not closed is tracked.

## Rules it depends on

No new rule is written.

- [Spend is reported back to each team against its budget](../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md) (Management Team, draft): where the reported spend comes from, and that the report is information only.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), through the Technical Team's [Consensus decision-making](consensus-decision-making.md): a change to the budget or an adjustment of plans is the team's decision, not the tracking's.

## Used by

- `mgmt:journey/team-spend-and-results-reporting`, "Reporting spend and results to each team against its budget", stage 4, Use by each team in its own budget tracking. The journey this entry is written for.
- `tech:journey/budget-tracking-and-adjustment`, "Tracking spend against the budget", stages 1 (Receipt of spend reports) and 2 (Comparison of spend with the budget). Its home journey; not taken through this run.
- `tech:journey/team-risk-reporting`, stage 1, Identification of delivery and budget risks. Not examined; [Team risk reporting](team-risk-reporting.md) takes spend against the budget as an input.
- `tech:journey/sandbox-lifecycle`, stage 2, Sourcing of the sandbox infrastructure. Not examined; the journey records a gap on whether the Technical Team's budget pays for it.
- `tech:journey/external-training-and-certification`, stage 4, Confirmation of budget and payment. Not examined (open question 6).

All are candidates.

## Specification

[`../specifications/budget-tracking.feature`](../specifications/budget-tracking.feature)

## Contract

[`../contracts/budget-tracking.md`](../contracts/budget-tracking.md) (draft)

## Personal data

Flagged until decided: whether the spend report shows which person claimed an expense or used a company card (Team spend reporting contract, open question 5). If it does, that is personal data of members, held in Payables and seen here. The comparison itself is a fact about the team as a whole. Nothing about a person is stored in this repository.

## Open questions

1. **What counts as a variance**, who is told and when. No threshold, tolerance or measure is recorded, so the point at which an adjustment of plans is put to the team cannot be stated.
2. **The period, and whether it must be closed.** The journey starts "after each close"; the Team spend reporting contract leaves the schedule and period open (`mgmt.undecided.spend-reporting-period`).
3. **No cross-domain contract yet** for the context-map row that carries the spend report from Payables into Team budget & profit-share allocation. Payables is the side that exposes it, so it is the Management Team's to write (Team spend reporting contract, Links). Needs agreement from `mgmt-finance-investor-relations`.
4. **Supplier spend.** The journey's stage 1 compiles "supplier, card and expense spend"; the decision of record and the context-map row name expense and company-card spend only (spend reporting policy, open questions). The tracking compares only what reaches it.
5. **"Results" for the Technical Team.** The journey gives every team "its spend and results against its budget and envelope", and stage 3 includes Product P&L reporting. The Technical Team earns no product revenue of its own (`tech:journey/operating-budget-cycle`, gap); what results, if any, it is given beyond its spend is not recorded, nor how its funding becomes a budget ([Operating budget planning](operating-budget-planning.md), open question 2). *Settled in part (mgmt5-004, fifth open register, 11 December 2026):* the Technical Team has no funding envelope of its own; only Product Team ventures do, and the team works from its operating budget.
6. *Closed (Team Management 2, 7 December 2026):* there is no budget confirmation. A spend within an agreed budget line, such as a member's external training (`tech:journey/external-training-and-certification`, stage 4), is checked against the budget, not confirmed or approved; the stage's name "Confirmation of budget and payment" now states the old position (see the survey knock-on notes). An overspend the team cannot cover by its own consensus goes to Business Support's consensus facilitation, then to the Management Team for a decision, which binds the team only on a decision that belongs to it, once facilitation has also failed (The Board, K-03) (Team Management 3; The Board's escalation answers E-0 and E-2, 10 December 2026, `open-register-3/REVISIT.md`; [Escalation to Management](escalation-to-management.md)).
7. **Actuals from the books.** Unlike the other three teams' tracking capabilities, the graph relates this one to Payables only, not to Accounting & financial reporting. Whether anything beyond the spend report (for example payroll cost) is compared is not recorded.
8. **What an AI agent may do** under the secondary mode: drafting an adjustment of plans is read as a proposal; no scenario covers what the agent drafts while a variance is undefined.
9. **Role question, parked:** who holds the Team budget steward role is for the Management domain map's open questions.
