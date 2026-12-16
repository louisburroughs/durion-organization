---
id: mgmt:catalog/contract/control-testing
status: accepted
steward: mgmt:role/compliance-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/control-testing
graph_nodes: [mgmt:capability/control-testing]
sources:
  - mgmt:catalog/capability/control-testing
  - mgmt:catalog/specification/control-testing
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/board-reporting
  - mgmt:catalog/contract/enterprise-risk-register
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 8)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 9)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 8)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Control testing: capability contract

Promises Enterprise risk that what it receives as control status rests on a test result the Compliance officer has approved, or on the outside auditor's result as given, and never on a draft; and promises that a shortfall a test finds is passed on for follow-up. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The required control | A control published with the obligation it meets | Compliance (`mgmt:capability/obligations-register-publication`) | no | always |
| Evidence of the control's working | What shows whether the control works | The domain that operates the control. *Proposed:* Open: which domain, and no context-map row carries it (entry, open questions 2 and 3) | no: named control-test evidence that law requires is kept and inspected inside Human Resources, and only what identifies no person reaches Compliance (steward survey Risk & Compliance 7) | *Proposed:* Open |
| The outside auditor's test result | The result of the auditor's testing of a control | Outside auditor (external party, through an anti-corruption layer; context map, "External auditors, Compliance, Control testing") | no | when the auditor has tested |
| The approval or *Proposed:* the decline | The Compliance officer's decision on a drafted test result | Compliance officer | no | before a result stands as control status |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The drafted test result | Whether the control works, not yet approved | Compliance officer | no |
| Control status | The approved state of a tested control | Enterprise risk (context map, "Obligations; control status") | no |
| A shortfall | That an approved result shows a control does not work | Compliance (`mgmt:capability/control-remediation-follow-up`) | no |
| The control findings | Findings on controls for the board's reporting, carried as control status (steward survey Risk & Compliance 9) | Governance, over the Management context-map row Compliance to Governance ("control status, for the board"; Risk & Compliance 8 and 9) | no |

## Preconditions

1. The control to be tested is a required control published with its obligation (scenario "A tested control has a known status once the Compliance officer approves the result"; policy `obligations-published-once-for-every-domain`).
2. A test has been made and its result drafted, or the outside auditor's result has reached Compliance (same scenario; "Testing by the outside auditor is taken in as control testing").
3. *Proposed:* Before a result of Compliance's own testing stands as control status: the Compliance officer has approved it ("A test result that is not approved is not control status"). An outside auditor's result needs no such approval: it stands as given (steward survey Risk & Compliance 8).
4. For the outside auditor's testing: Governance has arranged the outside auditor ("Testing by the outside auditor is taken in as control testing"; domain map, Decisions from review).

## Guarantees

1. A tested control whose result the Compliance officer has approved has a known control status ("A tested control has a known status once the Compliance officer approves the result").
2. *Proposed.* Nothing from Compliance's own testing is given as control status, or as a finding, until the Compliance officer has approved the result; a draft is never given in its place (an outside auditor's result is guarantee 7) ("A test result that is not approved is not control status").
3. Approved control status is reported back to Enterprise risk ("Control status is reported back to Enterprise risk").
4. A result of the outside auditor's testing is recorded as coming from the outside auditor ("Testing by the outside auditor is taken in as control testing").
5. A shortfall an approved result shows is passed to control remediation follow-up; control testing agrees no fix ("A shortfall a test finds is passed to remediation follow-up").
6. Testing changes no obligation and no required control: those are published in the obligations register (policy `obligations-published-once-for-every-domain`; entry, "Rules it depends on").
7. An outside auditor's result stands as the auditor gave it: it is recorded as control status without rework or approval here ("An outside auditor's result stands as given"; steward survey Risk & Compliance 8).
8. Certification audits are not tested here: Standards deals with the certification body in its own journey, and a certification finding, refusal or loss reaches Compliance as a shortfall for remediation and a retest; Compliance's control status then carries it to the register and the board (steward survey Risk & Compliance 9; `mgmt:catalog/contract/control-remediation-follow-up`, guarantee 10).
9. No named evidence is held here: what identifies a person stays inside Human Resources (steward survey Risk & Compliance 7). No scenario yet.

## Error behaviour

All codes are new in this run and are reported for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The control to be tested is not a published required control | `mgmt.not-found.required-control-not-published` | Nothing is tested against an assumed control | Has the control published with its obligation |
| *Proposed.* Control status is asked for and no result has been approved | `mgmt.not-ready.control-test-result-not-approved` | No draft is given as control status (guarantee 2) | Waits; asks the Compliance officer |
| *Proposed.* The Compliance officer does not accept a drafted result | `mgmt.declined.control-test-result-not-accepted` | The draft does not stand; the control has no new status | The test is made or drafted again |
| *Proposed.* An approval or a decline is given for a result that was never drafted | `mgmt.not-found.control-test-result-not-found` | Nothing changes. *Proposed shape:* no scenario covers it | Checks whether a result was drafted |
| *Proposed.* It must be known what a test consists of, how often it is made or what statuses exist | `mgmt.undecided.control-test-method-not-defined` | No status is given on an assumed method | Stops and raises the open question (entry, open question 1) |
| *Proposed.* Evidence is needed from the domain that operates a control and no link carries it, or the operating domain is not recorded | `mgmt.undecided.control-evidence-link-not-agreed` | Nothing is asked for over an assumed link | Stops and raises the open question (entry, open questions 2 and 3) |
| *Proposed.* The outside auditor's result is late or not delivered | `mgmt.provider-unavailable.auditor-test-result-not-delivered` | The control keeps the status it had; what holds meanwhile is open | Asks through Governance, which arranges the auditor; entry, open question 7 |

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 1 and guarantee 6.
- Context map, section 1, Enterprise risk and Compliance, "Obligations; control status" (no catalog entry): guarantee 3.
- Context map, external parties, External auditors and Compliance (no catalog entry): precondition 4 and guarantee 4.
- Graph mode (AI-led and human-approved; candidate): precondition 3, guarantee 2 and the declined error. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `mgmt:journey/enterprise-risk-reporting-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Control testing | triggers | Control remediation follow-up (`mgmt:capability/control-remediation-follow-up`) | A shortfall an approved result shows is passed on (guarantee 5; that capability's graph description: "the shortfalls that control testing ... find") |
| Control testing | precedes | Risk assessment and treatment (`mgmt:capability/risk-assessment-and-treatment`) | Stage 3 before stage 4; control status is an input of the assessment. Not `requires`: that contract leaves open whether control status is always needed |

No edge is reported to the enterprise risk register (stage 2): its contract lists control status as an input with "Open" need, and no source orders translation before testing.

## Links

- Capability entry: [`../capabilities/control-testing.md`](../capabilities/control-testing.md)
- Specification: [`../specifications/control-testing.feature`](../specifications/control-testing.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: Management domain map, Decisions from review, "Is there an independent audit of Durion's books and controls?"; "Are the board member, the outside auditor and the registered agent roles?"; "Can someone outside Durion hold a role...?"
- Cross-domain contracts it relies on: none. Control status passes inside the Risk & Compliance domain (shared kernel), so no cross-domain contract is written. The findings reach Governance as control status over the row Compliance to Governance; no cross-domain contract is written for that row yet.

## Open questions

1. What a test consists of, its frequency and the statuses a control can have (entry, open question 1).
2. Who defines and who operates a required control, and how evidence reaches Compliance (entry, open questions 2 and 3).
3. *Settled (steward survey Risk & Compliance 9; confirmations of 10 December 2026, point 16):* control status carries findings, certification shortfalls included, to the register and the board, over the context-map row Compliance to Governance ("control status, for the board"); `mgmt.undecided.control-findings-to-governance-link-not-agreed` is no longer raised here. Still open: whether board reporting `requires` this capability (no decision names the edge).
4. *Settled (steward survey Risk & Compliance 8 and 9, Strategy & Governance 8; confirmations of 10 December 2026, point 16):* certification audits stay in Standards (guarantee 8); the outside auditor, chosen in Governance, tests and its result is taken in here as given (guarantees 4 and 7), and Governance passes its findings to Compliance. `mgmt.undecided.audit-and-control-testing-split-not-defined` is no longer raised here.
5. What the approval tests (entry, open question 6). *Decided (steward survey Risk & Compliance 8):* the outside auditor's result needs no approval here and stands as given (guarantee 7).
6. The outside auditor's testing being late (entry, open question 7).
