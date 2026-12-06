---
id: mgmt:catalog/contract/enterprise-risk-to-governance-risk-appetite-reporting
status: draft
steward: TBD
version: 0.1.0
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
---

# Risk appetite reporting: cross-domain contract

Enterprise risk gives Governance the corporation's aggregate risk position, measured against the risk appetite Governance sets and checks, as a report an accountable role holder has approved. It promises nothing about what Governance or the board decides on it.

## Context-map link realized

| From | To | What flows | Why |
| --- | --- | --- | --- |
| Enterprise risk | Governance | Risk appetite reporting | Governance sets and checks risk appetite |

Shown in one map only, [`ontologies/management/domain-models/context-map.md`](../../domain-models/context-map.md) (section 1): both ends are in the Management Team, in different domains (Risk & Compliance; Strategy & Governance).

## Owner

**Enterprise risk**, Risk & Compliance domain, Management Team, owns the meaning of the reported risk position and so governs this contract. **Governance** (Strategy & Governance) is its customer and owns the risk appetite and every decision made on the report. (A subdomain says where the responsibility lives; the accountable role is a separate question.)

## Exposed

| What | Kind of fact | Personal data | When it is available |
| --- | --- | --- | --- |
| The risk appetite reporting | The aggregate risk position measured against the risk appetite. Open: what it contains and how it is measured | no: people risk is in aggregate only | Once the Enterprise risk officer has approved the report. The reporting period is Open |

## Required

| What | Kind of fact | Personal data | When it is needed |
| --- | --- | --- | --- |
| The risk appetite | What Governance has set. Open: its form, and how it reaches Enterprise risk; the row runs one way and no capability in Governance names the setting (open question 1) | no | Before a position can be measured against it |

## Permitted interactions

Kind of interface: an agreed message between two domains of one team.

| Who (subdomain or role) | May | May not |
| --- | --- | --- |
| Enterprise risk | Report the approved risk position against the appetite | Set or change the risk appetite; pass a draft as the report; include a fact about one person |
| Governance | Read the report; use it in the board's reporting; set and check the risk appetite | Be given, or ask for, individual people data through the report |

Whether Governance may send a report back, or ask for one outside the period, is Open (open question 3).

## Shared meaning

| Term | Glossary | Note |
| --- | --- | --- |
| Risk appetite | none | Set and checked in Governance; reported for the Management glossary. Definition to be confirmed by `mgmt-strategy-governance` |
| Risk position | none | Reported for the Management glossary |
| Risk appetite reporting | none | The context-map row's words; the board reporting contract uses them for its input |

## Error behaviour

Codes are raised by the capability contract; all are new in this run.

| When | Code | What the other side does next |
| --- | --- | --- |
| The report is asked for and none has been approved | `mgmt.not-ready.risk-position-report-not-approved` | Waits for the approved report |
| No risk appetite has been set, or it has not reached Enterprise risk | `mgmt.undecided.risk-appetite-not-set` | Stops and raises the open question |
| Individual people data is asked for through the report | `mgmt.not-permitted.individual-data-in-risk-reporting` | Asks for the aggregate |

## Links

- Capability contracts on each side: Enterprise risk: [`risk-appetite-reporting`](risk-appetite-reporting.md). Governance: [`board-reporting`](board-reporting.md), which takes the risk appetite reporting as an input.
- Specifications: [`../specifications/risk-appetite-reporting.feature`](../specifications/risk-appetite-reporting.feature)
- Rules: none in the catalog; the context-map row above.
- Decisions: none recorded for this link.

## Open questions

1. How the risk appetite is set and reaches Enterprise risk. Needs agreement from `mgmt-strategy-governance`.
2. What the reported position contains; the enterprise risk taxonomy is not defined.
3. The reporting period; whether Governance may ask for a report outside it or send one back.
4. What follows a position above the appetite.
