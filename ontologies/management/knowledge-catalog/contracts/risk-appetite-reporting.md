---
id: mgmt:catalog/contract/risk-appetite-reporting
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/risk-appetite-reporting
graph_nodes: [mgmt:capability/risk-appetite-reporting]
sources:
  - mgmt:catalog/capability/risk-appetite-reporting
  - mgmt:catalog/specification/risk-appetite-reporting
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/cash-flow-and-treasury-management
  - mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Finance & Investor Relations 4)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-066)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-071)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-037)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-22, mgmt3-066)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-02, mgmt4-062)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-06, mgmt5-046)
---

# Risk appetite reporting: capability contract

Promises Governance that what it receives as the risk appetite reporting is the corporation's aggregate risk position measured against the risk appetite, approved by the Enterprise risk officer, drawing on every kind of risk reported and holding nothing about one person; and promises that the reporting never sets the appetite. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The risk appetite | What Governance has set: drafted by `mgmt:capability/risk-appetite-setting` and approved by the board (open register, mgmt-066), with each revision. It arrives over the Management context-map row Governance to Enterprise risk (second open register, mgmt2-037). Its form: for each of six categories, one plain sentence, a level (averse, cautious or open) and up to two measurable tolerances (third open register, P-22, mgmt3-066). The six categories (fourth open register, P-02, mgmt4-062; draft): delivery and product; financial (cash, capital, revenue concentration and fraud); technology and AI; security and privacy; legal and compliance; people and continuity (key-person risk in aggregate, well-being, the continuity plan). Each category's sentence, level and tolerance measures are set in draft (fifth open register, P-06, mgmt5-046; listed in `mgmt:catalog/capability/risk-appetite-reporting`); *Proposed:* the thresholds are not set and are for The Board to set after four quarterly team risk reports (entry, open question 1) | Governance (`mgmt:capability/risk-appetite-setting`) | no | always |
| The enterprise risk picture | The risks in the enterprise risk register, as assessed and ranked | Enterprise risk (`mgmt:capability/enterprise-risk-register`, `mgmt:capability/risk-assessment-and-treatment`) | no; people risk in aggregate only | always |
| Control status | The state of the controls behind the position | Compliance (context map, "Obligations; control status") | no | *Proposed:* Open: whether always |
| Financial exposure | A funding gap or commitment an approved cash forecast shows | Capital planning, through the register (cross-domain contract `capital-planning-to-enterprise-risk-financial-exposure`) | no | when reported |
| A shortfall above appetite | That Cash flow and treasury management has found a shortfall above the risk appetite, which triggers the immediate report | Cash flow and treasury management (`mgmt:capability/cash-flow-and-treasury-management`; steward survey Finance & Investor Relations 4) | no | when a shortfall is above appetite |
| The approval or the decline | The Enterprise risk officer's decision on the drafted report | Enterprise risk officer | no | before the report reaches Governance |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted report | The aggregate risk position against the appetite, not yet approved | Enterprise risk officer | no |
| The risk appetite reporting | The approved report (context map: "Risk appetite reporting") | Governance | no |

## Preconditions

1. Governance has set a risk appetite, and it is known in Enterprise risk (scenario "Governance receives the risk position measured against the risk appetite"; entry, open question 1). The setting is `mgmt:capability/risk-appetite-setting` (open register, mgmt-066), and the approved appetite reaches Enterprise risk over the row Governance to Enterprise risk (second open register, mgmt2-037); until the board has approved an appetite and it has reached Enterprise risk over that row, the capability stops on `mgmt.undecided.risk-appetite-not-set`.
2. The enterprise risk register holds the risks the domains and teams have reported (`mgmt:capability/enterprise-risk-register`; same scenario).
3. Before the report reaches Governance: the Enterprise risk officer has approved it (scenario "A report that is not approved does not reach Governance").

## Guarantees

1. Governance has the aggregate risk position measured against the risk appetite ("Governance receives the risk position measured against the risk appetite").
2. *Proposed.* Nothing reaches Governance as the risk appetite reporting until the Enterprise risk officer has approved it; a draft is never given in its place ("A report that is not approved does not reach Governance").
3. The position takes into account each kind of risk reported to Enterprise risk (delivery, financial, technical, security and people risk), including the financial exposure a cash forecast shows ("The reported position draws on every kind of risk reported").
4. Nothing in the report is a fact about one person ("People risk appears in aggregate only"). A group of fewer than 5 is not reported; it is merged or withheld (third open register, P-15).
5. The reporting never sets or changes the risk appetite; setting and checking it remain in Governance ("Reporting does not set the risk appetite").
6. A shortfall above the risk appetite that Cash flow and treasury management reports triggers an immediate report to Governance, outside the reporting period, approved by the Enterprise risk officer like any other; a shortfall within appetite waits for the period's report ("A shortfall above appetite is reported at once"; steward survey Finance & Investor Relations 4).
7. Whenever the reported position goes above the appetite, Enterprise risk reports to Governance at once, outside the regular cycle, approved by the Enterprise risk officer like any other report, and Governance tells the board at once through board reporting; treatment, or a change to the appetite on the board's approval, then follows. Nobody accepts a risk above the appetite for the corporation (Management domain map, Decisions from review, "What follows when the reported risk position goes above the appetite?" and "Who accepts a residual risk that stays above the risk appetite after treatment?", 7 December 2026; confirmations of 10 December 2026, point 16).

## Error behaviour

All codes are new in this run and are reported for `errors.md`, except where marked.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* No risk appetite has been set, or it has not reached Enterprise risk | `mgmt.undecided.risk-appetite-not-set` | No position is measured against an assumed appetite | Stops and raises the open question (entry, open question 1) |
| *Proposed.* The report is asked for and none has been approved | `mgmt.not-ready.risk-position-report-not-approved` | No draft is given as the report (guarantee 2) | Waits; asks the Enterprise risk officer |
| *Proposed.* The Enterprise risk officer does not accept the drafted report | `mgmt.declined.risk-position-report-not-accepted` | The draft does not stand and nothing reaches Governance | The report is drafted again |
| *Proposed.* An approval or a decline is given for a report that was never drafted | `mgmt.not-found.risk-position-report-not-found` | Nothing changes. *Proposed shape:* no scenario covers it | Checks whether a report was drafted |
| A fact about one person is asked for, or would enter the report | `mgmt.not-permitted.individual-data-in-risk-reporting` | Nothing about a person is reported (guarantee 4) | Asks for, or supplies, the aggregate |
| *Proposed.* A domain's or team's report for the period is missing, and it must be known whether the position may be reported without it | `mgmt.undecided.risk-position-with-reports-missing` | Nothing is assumed | Stops and raises the open question (entry, open question 4) |

## Rules enforced

- Context map, section 1, Enterprise risk to Governance ("Governance sets and checks risk appetite"; no catalog entry): precondition 1 and guarantee 5.
- Domain map, Organizational well-being ("never individual data"), and context map, section 2 ("HR sends aggregates only"; no catalog entry): guarantee 4 and the not-permitted error.
- Graph mode (AI-led and human-approved; candidate): precondition 3, guarantee 2 and the declined error. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `mgmt:journey/cash-and-payment-run-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Cash flow and treasury management (`mgmt:capability/cash-flow-and-treasury-management`) | triggers | Risk appetite reporting | A shortfall above appetite triggers the immediate report (guarantee 6; steward survey Finance & Investor Relations 4). Replaces the earlier `precedes`. Not `requires`: the period's report does not depend on a shortfall |
| Risk appetite reporting | requires | Risk appetite setting (`mgmt:capability/risk-appetite-setting`) | The report is measured against an appetite the board has approved; the reporting stays a report only (guarantee 5; open register, mgmt-066) |

The appetite crossing to Procurement (context-map row 102) is the one Governance has set and the board has approved, applied in Enterprise risk's assessment; Enterprise risk does not originate it (open register, mgmt-071).

No edge is reported to `mgmt:capability/credit-facility-management` (same stage): no source says whether the two run together or in an order.

## Links

- Capability entry: [`../capabilities/risk-appetite-reporting.md`](../capabilities/risk-appetite-reporting.md)
- Specification: [`../specifications/risk-appetite-reporting.feature`](../specifications/risk-appetite-reporting.feature)
- Rules: none in the catalog; see Rules enforced.
- Decisions: steward survey Finance & Investor Relations 4 (immediate report on a shortfall above appetite).
- Cross-domain contracts it relies on: [`enterprise-risk-to-governance-risk-appetite-reporting`](enterprise-risk-to-governance-risk-appetite-reporting.md) (draft, written in this run); [`capital-planning-to-enterprise-risk-financial-exposure`](capital-planning-to-enterprise-risk-financial-exposure.md) (draft).

## Open questions

1. *Decided in part (open register, mgmt-066):* the appetite is set by `risk-appetite-setting` and approved by the board. *Decided 10 December 2026 (second open register, mgmt2-037):* it reaches Enterprise risk over the row Governance to Enterprise risk. *Decided (third open register, P-22):* it is stated per category (six categories; a plain sentence, a level and up to two measurable tolerances each). *Decided 11 December 2026 (fourth open register, P-02, mgmt4-062):* which six categories (Inputs, "The risk appetite"). *Set 11 December 2026 (fifth open register, P-06, mgmt5-046; draft):* each category's sentence, level and tolerance measures. Still open: the thresholds, for The Board to set after four quarterly team risk reports (entry, open question 1); until the board has approved one, precondition 1 cannot hold.
2. *Settled (Management domain map, Decisions from review, 7 December 2026; confirmations of 10 December 2026, point 16):* a position above the appetite is reported to Governance at once and Governance tells the board at once (guarantee 7); `mgmt.undecided.risk-position-above-appetite` is no longer raised here.
3. The reporting period (entry, open question 3). *Decided (steward survey Finance & Investor Relations 4):* a shortfall above appetite triggers the immediate report (guarantee 6), so Cash flow and treasury management `triggers` this capability; `mgmt.undecided.forecast-shortfall-escalation` is no longer raised here.
4. Reporting with a domain's report missing (entry, open question 4).
5. What the position contains and what the approval tests (entry, open questions 5 and 6).
6. Whether the enterprise risk register or this capability is the Enterprise risk end of the financial exposure contract (that contract's open question 4): this run proposes the register receives it and this capability reads it from there.
