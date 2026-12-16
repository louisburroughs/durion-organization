---
id: mgmt:catalog/contract/enterprise-risk-to-governance-risk-appetite-reporting
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: cross-domain
context_map_link:
  from: mgmt:subdomain/enterprise-risk
  to: mgmt:subdomain/governance
  carries: "Risk appetite reporting"
  maps:
    - ontologies/management/domain-models/context-map.md
graph_nodes:
  - mgmt:subdomain/enterprise-risk
  - mgmt:subdomain/governance
  - mgmt:capability/risk-appetite-reporting
sources:
  - ontologies/management/domain-models/context-map.md (section 1, Enterprise risk to Governance)
  - ontologies/management/domain-models/domain-map.md (Enterprise risk row)
  - ontologies/management/knowledge-graph/graph.yaml (candidate capabilities and roles; none agreed)
  - mgmt:catalog/capability/risk-appetite-reporting
  - mgmt:catalog/specification/risk-appetite-reporting
  - mgmt:catalog/contract/board-reporting
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-037)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-038)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-22, mgmt3-066)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-02, mgmt4-062)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-06, mgmt5-046)
---

# Risk appetite reporting: cross-domain contract

Governance is given, from Enterprise risk, the corporation's aggregate risk position, measured against the risk appetite Governance sets and checks, as a report an accountable role holder has approved. It promises nothing about what Governance or the board decides on it.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Enterprise risk | Governance | Risk appetite reporting; a position above appetite is reported at once | Governance sets and checks risk appetite |

The same row also carries the review of a closed emergency's binding decisions (`emergency-declaration-and-coordination`) and an unagreed risk treatment for Governance's direction (Strategy & Governance other 18); this contract covers only the risk appetite reporting.

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team, in different domains (Risk & Compliance; Strategy & Governance).

## Owner

**Enterprise risk**, Risk & Compliance domain, Management Team, owns the meaning of the reported risk position and so governs this contract. **Governance** (Strategy & Governance) is its customer and owns the risk appetite and every decision made on the report. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The risk appetite reporting | The aggregate risk position measured against the risk appetite. *Proposed:* Open: what it contains and how it is measured | no: people risk is in aggregate only | Once the Enterprise risk officer has approved the report: decided for a position above appetite, which is reported at once; *Proposed:* for the periodic report. *Proposed:* The reporting period is Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The risk appetite | What Governance has set in `mgmt:capability/risk-appetite-setting` and the board has approved, and each revision. It does not travel on this row: it reaches Enterprise risk over its own row, Governance to Enterprise risk (second open register, mgmt2-037). Its form: for each of six categories, one plain sentence, a level (averse, cautious or open) and up to two measurable tolerances (third open register, P-22). The six categories (fourth open register, P-02, mgmt4-062; draft): delivery and product; financial (cash, capital, revenue concentration and fraud); technology and AI; security and privacy; legal and compliance; people and continuity (key-person risk in aggregate, well-being, the continuity plan). Each category's sentence, level and tolerance measures are set in draft (fifth open register, P-06, mgmt5-046; listed in `mgmt:catalog/capability/risk-appetite-reporting`); the thresholds are not set and are for The Board to set after four quarterly team risk reports | no | Before a position can be measured against it |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Enterprise risk | Report the approved risk position against the appetite | Set or change the risk appetite; *Proposed:* pass a draft as the report; include a fact about one person |
| Governance | Read the report; use it in the board's reporting; set and check the risk appetite | Be given, or ask for, individual people data through the report |

Whether Governance may send a report back, or ask for one outside the period, is Open (open question 3). A risk that cannot be brought within appetite reaches Governance on this row as Enterprise risk's report; the revision of the appetite is drafted in Governance (stage 2 of `mgmt:journey/delegated-limit-setting` or a separate act of `risk-appetite-setting`), never in Enterprise risk (second open register, mgmt2-038).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Risk appetite | none | Drafted in Governance (Risk appetite setting) from Enterprise risk's input and approved by the board (Strategy & Governance 1; mgmt-066); stated per category (P-22, P-06). Reported for the Management glossary. |
| Risk position | none | Reported for the Management glossary |
| Risk appetite reporting | none | The context-map row's words; the board reporting contract uses them for its input |

## Error behaviour

Codes are raised by the capability contract; all are new in this run.

| When | Code | What the other side does next |
| --- | --- | --- |
| *Proposed.* The report is asked for and none has been approved | `mgmt.not-ready.risk-position-report-not-approved` | Waits for the approved report |
| *Proposed.* No risk appetite has been set, or it has not reached Enterprise risk | `mgmt.undecided.risk-appetite-not-set` | Stops and raises the open question |
| Individual people data is asked for through the report | `mgmt.not-permitted.individual-data-in-risk-reporting` | Asks for the aggregate |

## Links

- Capability contracts on each side: Enterprise risk: [`risk-appetite-reporting`](risk-appetite-reporting.md). Governance: [`board-reporting`](board-reporting.md), which takes the risk appetite reporting as an input.
- Specifications: [`../specifications/risk-appetite-reporting.feature`](../specifications/risk-appetite-reporting.feature)
- Rules: none in the catalog; the context-map row above.
- Decisions: open register mgmt-066 and mgmt-071; second open register mgmt2-037 (the row back) and mgmt2-038.

## Open questions

1. *Decided (open register mgmt-066; second open register mgmt2-037):* the appetite is set in Governance by `risk-appetite-setting`, approved by the board, and reaches Enterprise risk over the row Governance to Enterprise risk. *Decided (third open register, P-22, mgmt3-066):* its form, per category (six categories, each with one plain sentence, a level of averse, cautious or open, and up to two measurable tolerances). *Decided 11 December 2026 (fourth open register, P-02, mgmt4-062):* which six categories (Inputs). *Set 11 December 2026 (fifth open register, P-06, mgmt5-046; draft):* each category's sentence, level and tolerance measures. Still open: the thresholds, for The Board to set after four quarterly team risk reports.
2. What the reported position contains; the enterprise risk taxonomy beyond its six categories (P-02) is not defined.
3. The reporting period; whether Governance may ask for a report outside it or send one back.
4. *Decided in part (context map; decided scenario):* a position above appetite is reported at once, outside the reporting period, once the Enterprise risk officer approves it; a risk that cannot be brought within the appetite leads to a new draft in Governance (mgmt2-038) and is never accepted (Strategy & Governance other 18). Still open: what else follows it in Governance.
