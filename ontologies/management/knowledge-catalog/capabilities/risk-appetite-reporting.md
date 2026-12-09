---
id: mgmt:catalog/capability/risk-appetite-reporting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [mgmt:capability/risk-appetite-reporting]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Organizational well-being)
  - ontologies/management/domain-models/context-map.md (Enterprise risk to Governance; All domains to Risk & Compliance)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (candidate capability, roles and mode; none agreed)
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-066)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-071)
---

# Risk appetite reporting

Reports the corporation's aggregate risk position against the risk appetite that is set and checked in Governance.

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The risk appetite itself is set and checked in Governance (Strategy & Governance); this capability reports against it and does not set it.

## Roles

Candidates from the graph; none is agreed.

- Accountable: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).
- Contributing: Compliance officer (`mgmt:role/compliance-officer`): the control status behind the reported risk position.
- In the journeys that use it: the Corporate secretary and the Chief executive officer receive the report for the board's reporting; the Treasurer reports the financial exposure a cash forecast shows.

## How it is done

Candidate. Mode: AI-led and human-approved, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: AI can aggregate and draft the position, but a report that Governance and the board rely on needs an accountable role's approval.

## Starts when

A reporting period for enterprise risk opens (`mgmt:journey/enterprise-risk-reporting-cycle`, trigger). In `mgmt:journey/cash-and-payment-run-cycle` it is used at stage 6, "Escalation of a forecast shortfall": a shortfall above the risk appetite, found in Cash flow and treasury management, triggers an immediate report outside the period (steward survey Finance & Investor Relations 4).

## Ends when

Governance has the risk position, measured against the risk appetite, as a report the Enterprise risk officer has approved (context map, Enterprise risk to Governance, "Risk appetite reporting"; `mgmt:journey/enterprise-risk-reporting-cycle`, outcome).

## Exceptions

Settled by a recorded statement of the domain map:

- People risk enters the position in aggregate only, never as individual data (domain map, Organizational well-being; context map, "HR sends aggregates only").
- A cash shortfall above the risk appetite is reported at once, outside the period; a shortfall within appetite waits for the period's report (steward survey Finance & Investor Relations 4).
- *Decided 9 December 2026 (open register, mgmt-066):* the appetite is set by `mgmt:capability/risk-appetite-setting` in Governance, which drafts it from Enterprise risk's input, and again when a risk cannot be brought within appetite, and submits it for the board's approval. This capability `requires` that capability: it reports against the appetite and stays a report only.
- *Decided 9 December 2026 (open register, mgmt-071):* the appetite that crosses from Enterprise risk to Procurement (context-map row 102, with the accepted assessment going back) is the one Governance has set and the board has approved, applied in Enterprise risk's assessment. Enterprise risk does not originate it.

Resting on the candidate mode:

- A drafted report the Enterprise risk officer has not approved is not a report to Governance.

Not settled; each is an open question:

- No risk appetite has yet been set by the board (the setting capability is `mgmt:capability/risk-appetite-setting`, a candidate; gap, `mgmt:journey/enterprise-risk-reporting-cycle`, stage 4).
- The position is above the risk appetite: who accepts a residual risk above appetite for the corporation is not decided (gap, `mgmt:journey/risk-treatment`, stage 3).
- A domain or team has not reported for the period: no rule says whether the position may be reported without it.

## Rules it depends on

- Context map, section 1: "Enterprise risk to Governance, Risk appetite reporting: Governance sets and checks risk appetite". No catalog rule states it yet; it is Governance's to write (needs agreement from `mgmt-strategy-governance`).
- Context map, section 2: every domain reports in its own terms and Risk & Compliance translates; HR sends aggregates only. No catalog rule yet.
- [Disclosure gate for what leaves the company](../policies/disclosure-gate-for-what-leaves-the-company.md) (Management Team, draft): the report goes to Governance; whatever of it leaves the company passes the gate, which is not this capability's.

## Used by

- `mgmt:journey/cash-and-payment-run-cycle`, stage 6, "Escalation of a forecast shortfall".
- `mgmt:journey/enterprise-risk-reporting-cycle`, stage 5, "Risk appetite report to Governance".
- Also, per the journey map: `mgmt:journey/board-reporting-cycle` (stage 1), `mgmt:journey/people-risk-reporting` (stage 2), `mgmt:journey/corporate-continuity-plan` (stage 5), `mgmt:journey/ai-agent-risk-reporting` (stage 5).

## Specification

[`../specifications/risk-appetite-reporting.feature`](../specifications/risk-appetite-reporting.feature)

## Contract

[`../contracts/risk-appetite-reporting.md`](../contracts/risk-appetite-reporting.md) (draft)

## Open questions

1. *Decided in part 9 December 2026 (open register, mgmt-066):* the appetite is drafted in Governance by `risk-appetite-setting` and approved by the board. Still open: the form in which it is stated, and the context-map row by which it reaches Enterprise risk (the existing row runs from Enterprise risk to Governance only). Needs agreement from `mgmt-strategy-governance`.
2. What follows when the position is above the appetite, and who accepts a residual risk above appetite.
3. The reporting period, and whether an event other than a shortfall above appetite starts a report outside it. *Decided (steward survey Finance & Investor Relations 4):* a shortfall above appetite triggers the immediate report.
4. Whether the position may be reported when a domain's or team's report is missing.
5. What "aggregate risk position" contains and how it is measured: the enterprise risk taxonomy is not defined (context map, next steps).
6. What the Enterprise risk officer's approval tests, and whether Governance or the board may send a report back.
7. The level of aggregation that keeps a person unidentifiable in people risk in a small company (gap, `mgmt:journey/people-risk-reporting`, stage 1).
8. Whether the report to the board passes through Governance's board reporting only, or also reaches the board directly: the board reporting contract takes it as an input from Enterprise risk.
