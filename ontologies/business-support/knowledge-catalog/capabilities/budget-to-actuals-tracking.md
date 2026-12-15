---
id: bss:catalog/capability/budget-to-actuals-tracking
status: accepted
steward: bss:role/bss-budget-steward
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/budget-to-actuals-tracking]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - bss:catalog/capability/operating-budget-management
  - bss:catalog/contract/team-work-planning
  - mgmt:catalog/contract/team-spend-reporting
  - mgmt:catalog/policy/spend-reported-back-to-each-team
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 10)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Team Management 11)
---

# Budget-to-actuals tracking

Comparing the Business Support Team's spending with its operating budget and adjusting plans when they diverge. The graph marks the capability as a proposal (`basis: proposal`), not as something a domain map states.

This entry is written for the journey *Setting and managing the team's operating budget* (`bss:journey/operating-budget-cycle`), stages 4 and 5. The comparison informs the team; it approves and refuses no spending, and it changes neither the budget nor the team's work plan.

## Where it sits

Subdomain **Team budget & profit-share allocation**, in the Business Support Team's **Team Management** domain. (A subdomain says where the responsibility sits; it does not act.) The domain map: "The team's operating budget, and allocating its agreed percentage of total company profits".

The graph relates the capability to two Management Team subdomains: **Accounting & financial reporting** ("source of the team's actuals") and **Payables** ("reporting of expense and company-card spend back against the team's budget"). The Business Support context map carries one row for it, from the Management Team into Team budget & profit-share allocation: "Expense and company-card spend reported against the team's budget". The Management map shows the same row from Payables. The context map also carries all the team's actuals from the books, from Accounting & financial reporting.

## Roles

- **Accountable:** Business Support budget steward (`bss:role/bss-budget-steward`): "preparing and tracking the Business Support Team's operating budget".
- **Contributing:** the graph lists no contributing role for this capability.
- **In the journey:** stage 4 names the Business Support budget steward, the Payables specialist and the Financial controller (both Management Team); stage 5 names the Business Support budget steward and the Business Support work coordinator.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **deterministic**, with **AI-led and human-approved** as a secondary mode; provider **in-house**. Reason given there: "Comparing spending with budget is calculation; adjusting plans on divergence is proposed by AI and approved by the team."

*Proposed:* the entry treats the calculation as this capability's own work and leaves the revision of the plan to Team work planning, whose own mode is AI-led and human-approved; this capability only passes the divergence on.

## Starts when

A spend report for the team is received from the Management Team (stage 4, "Tracking of actuals against the budget"; context-map row). The team has an operating budget by then (stages 1 and 2 of the same journey).

## Ends when

The team knows how its reported spend stands against its operating budget for the period the report covers, and, where the two diverge, the divergence has been passed on for the adjustment of the team's plans (stage 5, "Adjustment of plans where spending diverges"). The journey's outcome: "its spending is tracked and adjusted against it".

## Exceptions

Settled by a source:

- **The comparison is not an approval.** The spend report is information: it never approves or refuses a team's spending, and what to do about the spend remains the team's decision (`mgmt:catalog/policy/spend-reported-back-to-each-team`; Team spend reporting contract, guarantee 4). The comparison built on it decides nothing either.
- **The budget is not changed by tracking.** The operating budget changes only by the team's consensus (Operating budget management contract, guarantee 4).
- **The work plan is not changed by tracking.** A revision of the team's work plan changes nothing until it is agreed (Team work planning contract, guarantee 2).
- **What follows a divergence.** Project management adjusts the work plan under the team's usual planning agreement; any change to the operating budget itself is agreed by the team's consensus in Team budget & profit-share allocation (steward survey, Team Management 10, 7 December 2026).
- **All actuals come from the books.** Tracking holds all the team's actuals from the books: payroll cost, supplier, expense and card spend. Profit share stays outside the operating budget, in its own allocation (steward survey, Team Management 11).

Not settled; each is an open question:

- What counts as a divergence (no threshold, tolerance or measure is recorded).
- The period compared, and whether spend of a period that is not closed is compared.
- The team has no spend report because the Management Team has no budget of the team's to set the spend against.

## Rules it depends on

No new rule is written for this capability.

- [Spend reported back to each team](../../../management/knowledge-catalog/policies/spend-reported-back-to-each-team.md) (Management Team, draft): the report this capability starts from, and its standing as information only.
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft), as the Business Support domain map and the operating model extend it to this team: a change to the budget after a divergence is the team's consensus decision.
- No Durion rule says when a variance becomes a matter for the Management Team (journey map, gap on *Advising a team whose spend drifts from its budget*, stage 5).

## Used by

- `bss:journey/operating-budget-cycle`, "Setting and managing the team's operating budget", stage 4 (Tracking of actuals against the budget) and stage 5 (Adjustment of plans where spending diverges). The journey this entry is written for.
- `bss:journey/team-risk-reporting`, "Reporting the team's own risks", stage 1 (Identification of delivery and budget risks). Not examined.
- `bss:journey/spend-variance-advice`, "Advising a team whose spend drifts from its budget", stage 1 (Receipt of spend reported against the budget), in Financial Advisory. Not examined; the journey map records a gap there (open question 7).

## Specification

[`../specifications/budget-to-actuals-tracking.feature`](../specifications/budget-to-actuals-tracking.feature)

## Contract

[`../contracts/budget-to-actuals-tracking.md`](../contracts/budget-to-actuals-tracking.md) (draft)

## Personal data

Flagged until decided. The Management Team's spend report may show which person claimed an expense or held a card: its contract flags the report as personal data until that is decided (Team spend reporting contract, open question 5). The record of the claim or the card stays in Payables and in the books (Management Team). The comparison itself is a fact about the team as a whole and needs no person's spend; whether it shows one is open with the same question.

## Open questions

1. **What counts as a divergence.** No threshold, tolerance or measure is recorded, so the rule that makes spending "diverge" from the budget cannot be stated.
2. **The period compared.** The budget period is not recorded (Operating budget management, open question 5), nor are the schedule and period of the spend report (Team spend reporting contract, open question 3).
3. **How the team's agreed budget reaches the Management Team.** That it goes to the books as a fact the team owns is settled (steward survey, Team Management 11); the row to Accounting & financial reporting carries it; whether a contract realizes it is open (Team spend reporting contract, open question 2; needs agreement from `mgmt-finance-investor-relations`).
4. **The team's actuals.** That tracking holds all actuals from the books (payroll cost, supplier, expense and card spend) is settled (steward survey, Team Management 11). Still open: whether payroll cost arrives aggregated or per person is not recorded.
5. Settled; no longer open: the work plan is adjusted in Project management under the team's usual planning agreement, and the budget itself changes only by the team's consensus (steward survey, Team Management 10, 7 December 2026).
6. **The team's own spending decisions have no capability** (journey map, gap on stage 3). Where they sit is settled: the team places its own orders and confirms its own claims and card spend against its budget, and Payables pays (steward survey, Team Management 12); the graph still names no capability for it.
7. **Whether Financial Advisory uses this capability for other teams' spend.** `bss:journey/spend-variance-advice`, stage 1, names it beside Team spend reporting, with the gap that the context map routes spend reports into Business Support's own Team budget subdomain only. Needs agreement from `bss-financial-advisory`.
8. **Whether the comparison shows which person spent** (Personal data).
9. **Role question, parked:** who holds the Business Support budget steward role is a role question for the Management domain map's open questions.
