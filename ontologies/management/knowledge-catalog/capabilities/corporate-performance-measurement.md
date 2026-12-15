---
id: mgmt:catalog/capability/corporate-performance-measurement
status: accepted
steward: mgmt:role/chief-executive-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/corporate-performance-measurement]
sources:
  - ontologies/management/domain-models/domain-map.md (Strategy & Governance, Strategy and Governance; Finance & Investor Relations, Accounting & financial reporting; open question 3)
  - ontologies/management/domain-models/context-map.md (section 2, Strategy & Governance shared kernel; section 3, Business Support Team and Strategy)
  - ontologies/management/domain-models/journey-map.md
  - "ontologies/management/knowledge-graph/graph.yaml (capability, roles and journeys; basis: proposal)"
  - mgmt:catalog/capability/strategic-theme-setting
  - mgmt:catalog/contract/board-reporting
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 2)
---

# Corporate performance measurement

Defines the measures that show progress toward the corporate goals, baselines them and monitors them.

## Where it sits

Strategy subdomain, Strategy & Governance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The graph places it there as a proposal; the placement of the link to Business Support's analytics methods in Strategy is itself open (Management domain map, open question 3).

## Roles

- Accountable: Chief executive officer (`mgmt:role/chief-executive-officer`).
- Contributing: Portfolio steward (product and portfolio measures); Corporate secretary (inclusion of the measures in board reporting).
- In the journey, the Analytics methods steward (Business Support Team) supplies the goal and measure-setting methods.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: deterministic, with an AI-assisted secondary mode. Provider: in-house. Reason given in the graph: once defined, measures are computed and monitored by code; choosing and baselining them is occasional work by a person with AI help.

## Starts when

The corporate themes and goals are set or renewed and measures are set for them (`mgmt:journey/corporate-strategy-cycle`, stage 7). Monitoring then runs on; the measures are collected when a board meeting is due (`mgmt:journey/board-reporting-cycle`, stage 1) and when portfolio progress is assembled for investors (`mgmt:journey/investor-reporting-cycle`, stage 2).

## Ends when

Each measure is defined against a corporate goal, has a baseline and is monitored, and the measures have been supplied to Governance for board reporting ([Board reporting](board-reporting.md), "source of the corporate performance measures").

## Exceptions

Settled by the maps and the graph:

- The financial actuals come from Accounting & financial reporting, which keeps the books; this capability computes from them and keeps no books of its own (graph edge, "source of financial actuals").
- The measures reach the board through Board reporting in Governance, not directly (graph edge, "destination of the measures for board reporting").

Not settled; each is an open question:

- Which measures are chosen, and how often they are monitored. (Who decides them is settled: Management Team consensus, before board submission; Strategy & Governance 1 and 2.)
- A source a measure needs is missing or late, or the period it rests on is not closed.
- A corporate measure and one of Business Support's common metric definitions differ.
- A corporate goal is changed or withdrawn while a measure rests on it.

## Rules it depends on

No catalog policy or invariant covers this capability. It rests on:

- [Strategic theme setting](strategic-theme-setting.md) (Management Team, draft): the corporate goals the measures show progress toward.
- [Books kept per team and consolidated](../policies/books-kept-per-team-and-consolidated.md) (Management Team, draft): where the financial actuals come from.
- [What leaves the company passes the disclosure gate](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): a measure leaves the company only inside material that has passed the gate (investor reporting).

## Used by

- `mgmt:journey/corporate-strategy-cycle`, stage 7, "Setting of corporate performance measures".
- Also, in the graphs, not taken through phase 5 here: `mgmt:journey/board-reporting-cycle` (stage 1, Collection of measures, risk and control findings), `mgmt:journey/investor-reporting-cycle` (stage 2, Assembly of portfolio progress), `bss:journey/analytics-method-lifecycle` (stage 5) and `bss:journey/management-team-method-support` (stage 4, Use by the Management Team).

## Specification

[`../specifications/corporate-performance-measurement.feature`](../specifications/corporate-performance-measurement.feature)

## Contract

[`../contracts/corporate-performance-measurement.md`](../contracts/corporate-performance-measurement.md) (draft)

## Open questions

1. *Settled* (steward survey decisions, Strategy & Governance 1 and 2): the Management Team decides the measures and their definitions by consensus, before the strategy is submitted to the board, which oversees them and does not approve them.
2. Which measures, with what targets or thresholds, and how often they are monitored; nothing is recorded.
3. Which Management subdomain uses Business Support's analytics methods and common metric definitions (Management domain map, open question 3), and whether a corporate measure must follow a common metric definition or may differ. Needs agreement from `bss-marketing-analytics-enablement`.
4. No context-map row carries financial actuals from Accounting & financial reporting to Strategy; the graph edge is the only source. Reported as a hand-over with no row. Needs agreement from `mgmt-finance-investor-relations`.
5. Whether a measure may be computed from a period that is not closed, and what is shown when a source is missing.
6. *Settled* (Strategy & Governance 2): the measures stay in this capability, apart from the themes and goals. Still open: whether they are published to the teams with the strategy (journey stage 8).
7. *Settled* (Strategy & Governance 2): the measures are set before the strategy is submitted to the board. The order of stages 6 and 7 in `mgmt:journey/corporate-strategy-cycle` (accepted in round 4b) runs the other way.
8. Whether a corporate measure draws on a Product Team's results or analytics, and by which row: "product results" reach Product portfolio management, not Strategy.
9. In `mgmt:journey/investor-reporting-cycle` the measures feed "portfolio progress"; the context-map row for portfolio progress runs from Product portfolio management to Existing investor relations, not from Strategy.
