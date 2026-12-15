---
id: mgmt:catalog/capability/risk-appetite-reporting
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/risk-appetite-reporting]
sources:
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Organizational well-being)
  - ontologies/management/domain-models/context-map.md (Enterprise risk to Governance; All domains to Risk & Compliance)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and mode)
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-066)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-071)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-037)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-038)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-22, mgmt3-066)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-02, mgmt4-062)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-06, mgmt5-046)
---

# Risk appetite reporting

Reports the corporation's aggregate risk position against the risk appetite that is set and checked in Governance.

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The risk appetite itself is set and checked in Governance (Strategy & Governance); this capability reports against it and does not set it.

## Roles

- Accountable: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).
- Contributing: Compliance officer (`mgmt:role/compliance-officer`): the control status behind the reported risk position.
- In the journeys that use it: the Corporate secretary and the Chief executive officer receive the report for the board's reporting; the Treasurer reports the financial exposure a cash forecast shows.

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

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
- *Decided 10 December 2026 (second open register, mgmt2-037):* the approved appetite reaches Enterprise risk over its own Management context-map row, Governance to Enterprise risk: "the risk appetite Governance set and the board approved, and each revision, from `mgmt:capability/risk-appetite-setting`; Enterprise risk applies it and does not originate it". Row 42 (Enterprise risk to Governance, reporting) stays.
- *Decided 10 December 2026 (second open register, mgmt2-038):* `risk-appetite-setting` is used at stage 2 of `mgmt:journey/delegated-limit-setting`, not in `mgmt:journey/enterprise-risk-reporting-cycle`, whose stage 4 reads the approved appetite over that row. A risk that cannot be brought within appetite reaches Governance on row 42 as Enterprise risk's report; the revision is drafted at stage 2 of `delegated-limit-setting` or as a separate act of `risk-appetite-setting`, not inside stage 4.
- A position above the appetite is reported to Governance at once, and nobody accepts a residual risk above it (open question 2).

Resting on the candidate mode:

- A drafted report the Enterprise risk officer has not approved is not a report to Governance.

Not settled; each is an open question:

- No risk appetite has yet been approved by the board (the setting capability is `mgmt:capability/risk-appetite-setting`, a candidate), and the form in which it is stated was policy content (second open register, mgmt2-036), now set: for each of six categories, one plain sentence, a level (averse, cautious or open) and up to two measurable tolerances (third open register, P-22, mgmt3-066; policy content The Board set, draft). *Set 11 December 2026 (fourth open register, P-02, mgmt4-062; draft):* the six categories are (1) delivery and product; (2) financial: cash, capital, revenue concentration and fraud; (3) technology and AI; (4) security and privacy; (5) legal and compliance; (6) people and continuity: key-person risk in aggregate, well-being and the continuity plan. *Set 11 December 2026 (fifth open register, P-06, mgmt5-046; draft; the wording is the agent's Proposal that The Board accepted):* (1) delivery and product: "We accept risk in trying new products, never in what we committed to customers"; level open; measure: committed releases late beyond a margin. (2) financial: "We protect runway and accept no fraud"; level cautious, fraud averse; measures: months of runway, share of revenue from the largest customer, fraud losses. (3) technology and AI: "We adopt new technology and AI agents where the risk is reported and reversible"; level cautious; measure: high-rated AI agent incidents per quarter. (4) security and privacy: "We accept the least risk practical"; level averse; measures: notifiable breaches, overdue critical findings. (5) legal and compliance: "We do not knowingly breach an obligation"; level averse; measures: overdue regulator or audit findings, open sanctions hits. (6) people and continuity: "We keep the company running if any one person is lost"; level cautious; measures: key roles without cover, untested continuity plan. The thresholds of the measures are not set: they are for The Board to set after four quarterly team risk reports. *Needs evidence:* the level words (averse, cautious, open) are a common scale that is not sourced in the research library. The financial category names three measures where P-22 allows up to two tolerances (open question 1).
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

1. *Decided in part 9 December 2026 (open register, mgmt-066):* the appetite is drafted in Governance by `risk-appetite-setting` and approved by the board. *Decided 10 December 2026 (second open register, mgmt2-037):* it reaches Enterprise risk over the row Governance to Enterprise risk, with each revision. *Decided 10 December 2026 (third open register, P-22, mgmt3-066):* its form, per category: for each of six categories, one plain sentence, a level (averse, cautious or open) and up to two measurable tolerances; the position is reported against each category's level and tolerances. *Decided 11 December 2026 (fourth open register, P-02, mgmt4-062; draft):* the six categories, drawn from what the register takes in, are listed under Exceptions. *Set 11 December 2026 (fifth open register, P-06, mgmt5-046; draft):* each category's sentence, level and tolerance measures (Exceptions). Still open: the thresholds, for The Board to set after four quarterly team risk reports; and whether the financial category may keep three measures when P-22 allows up to two tolerances.
2. *Decided 7 December 2026 (Management domain map, Decisions from review; carried through 10 December 2026, The Board's confirmations, point 16):* a position above the appetite is reported to Governance at once, outside the cycle, and Governance tells the board at once; nobody accepts a residual risk above the appetite.
3. The reporting period, and whether an event other than a shortfall above appetite starts a report outside it. *Decided (steward survey Finance & Investor Relations 4):* a shortfall above appetite triggers the immediate report.
4. Whether the position may be reported when a domain's or team's report is missing.
5. What "aggregate risk position" contains and how it is measured: the enterprise risk taxonomy is not defined (context map, next steps).
6. What the Enterprise risk officer's approval tests, and whether Governance or the board may send a report back.
7. *Decided 10 December 2026 (third open register, P-15):* a group of fewer than 5 is not reported; it is merged or withheld, with the reason sent to Enterprise risk.
8. Whether the report to the board passes through Governance's board reporting only, or also reaches the board directly: the board reporting contract takes it as an input from Enterprise risk.
