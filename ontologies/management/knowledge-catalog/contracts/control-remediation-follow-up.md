---
id: mgmt:catalog/contract/control-remediation-follow-up
status: draft
steward: TBD
version: 0.1.0
supersedes:
contract_kind: capability
capability: mgmt:capability/control-remediation-follow-up
graph_nodes: [mgmt:capability/control-remediation-follow-up]
sources:
  - mgmt:catalog/capability/control-remediation-follow-up
  - mgmt:catalog/specification/control-remediation-follow-up
  - mgmt:catalog/policy/obligations-published-once-for-every-domain
  - mgmt:catalog/contract/control-testing
  - mgmt:catalog/contract/regulatory-filings-and-inspections
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
---

# Control remediation follow-up: capability contract

Promises Enterprise risk that every shortfall found in a control is recorded and shows as open until the control is retested; and promises the domain that operates a control that no fix stands for it that the domain has not agreed to. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A shortfall from control testing | That an approved test result shows a control does not work | Compliance (`mgmt:capability/control-testing`) | no | when testing finds one |
| The findings of an inspection | What the regulator found | Compliance (`mgmt:capability/regulatory-filings-and-inspections`; that contract's outputs) | no | when an inspection finds a shortfall |
| The findings of an audit | What the outside auditor or a certification audit found about a control | Open: no context-map row carries them to Compliance as shortfalls (entry, open question 6) | no | when an audit finds a shortfall |
| The operating domain's agreement | That the domain that operates the control agrees to the proposed fix | The domain that operates the control. Open: which domain and which role (entry, open question 1) | no | before a fix stands |
| The approval or the decline | The Compliance officer's decision on a proposed fix | Compliance officer | no | before a fix stands |
| The retest result | The approved result of testing the control again | Compliance (`mgmt:capability/control-testing`) | no | before a shortfall is closed |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The shortfall record | The shortfall, the control it concerns, where it was found and whether it is open | Compliance | no |
| The proposed fix | A fix not yet agreed and approved | Compliance officer; the domain that operates the control (Open: by which link) | no |
| The agreed fix | The fix as agreed with the operating domain and approved | The domain that operates the control (Open: by which link) | no |
| Open shortfalls as control status | The shortfalls not yet closed | Enterprise risk (graph edge; context map, "Obligations; control status") | no |
| A request to retest | That an agreed fix has been made and the control is to be tested again | Compliance (`mgmt:capability/control-testing`) | no |
| A need to update a working standard | That a fix requires a standard to change | Standards. Open: no context-map row (entry, open question 5) | no |

## Preconditions

1. Control testing, an audit or an inspection has found a shortfall in a required control (scenario "A shortfall that control testing finds is recorded"; graph description).
2. Before a fix stands: the domain that operates the control has agreed to it (scenarios "A fix stands once it is agreed with the operating domain and approved" and "A fix that the operating domain has not agreed does not stand").
3. Before a fix stands: the Compliance officer has approved it (same scenarios; graph mode, candidate).
4. Before a shortfall is closed: the control has been retested by control testing ("A shortfall stays open until the control is retested").

## Guarantees

1. A shortfall found in a required control is recorded as open against that control ("A shortfall that control testing finds is recorded").
2. A fix stands only when the operating domain has agreed to it and the Compliance officer has approved it; a proposed fix is never given as agreed ("A fix stands once it is agreed with the operating domain and approved"; "A fix that the operating domain has not agreed does not stand").
3. A shortfall is open until the control has been retested; making the fix alone does not close it ("A shortfall stays open until the control is retested").
4. Open shortfalls are part of the control status Enterprise risk takes in ("Open shortfalls show as control status in Enterprise risk").
5. This capability makes no fix and makes no retest: the fix is made in the domain that operates the control and the retest in control testing (entry, "Where it sits" and "Exceptions").
6. Nothing about one person is held in a shortfall record (entry, open question 8; *Proposed shape* until decided).

## Error behaviour

All codes are new in this run and are reported for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A fix, an agreement or a closure is given for a shortfall that is not recorded | `mgmt.not-found.control-shortfall-not-found` | Nothing changes; the absence is not a finding that the control works | Checks whether the shortfall was recorded |
| A fix is put forward for approval and the operating domain has not agreed to it | `mgmt.not-ready.fix-not-agreed-with-operating-domain` | The fix does not stand (guarantee 2) | Obtains the operating domain's agreement, or changes the fix |
| The Compliance officer does not accept a proposed fix | `mgmt.declined.control-fix-not-accepted` | The fix does not stand; the shortfall stays open | A fix is proposed again |
| A shortfall is to be closed and the control has not been retested | `mgmt.not-ready.control-not-retested` | The shortfall stays open (guarantee 3) | Has the control retested |
| It is not recorded which domain operates the control or which role agrees a fix for it | `mgmt.undecided.operating-domain-of-control-not-recorded` | No fix is agreed with an assumed counterpart | Stops and raises the open question (entry, open question 1) |
| The operating domain and Compliance do not agree on a fix | `mgmt.undecided.fix-disagreement-with-operating-domain` | No fix stands; the shortfall stays open | Stops and raises the open question (entry, open question 2) |
| A fix is late or not made and it must be known what follows | `mgmt.undecided.remediation-time-limit-not-defined` | The shortfall stays open; nothing else follows | Stops and raises the open question (entry, open question 3) |
| A retest shows the control still does not work | `mgmt.undecided.failed-retest-not-defined` | The shortfall stays open | Stops and raises the open question (entry, open question 4) |
| A fix requires a working standard to change | `mgmt.undecided.working-standard-update-link-not-agreed` | Nothing is passed to Standards on an assumed link | Stops and raises the open question (entry, open question 5) |
| A shortfall arrives from an audit or an inquiry over a link no context map records | `mgmt.undecided.audit-shortfall-link-not-agreed` | Open | Stops and raises the open question (entry, open question 6) |

## Rules enforced

- `mgmt:catalog/policy/obligations-published-once-for-every-domain`: precondition 1 (the control is a published required control).
- Context map, section 1, Enterprise risk and Compliance, "Obligations; control status" (no catalog entry): guarantee 4.
- Graph description and mode (AI-led and human-approved; candidate): preconditions 2 and 3, guarantee 2 and the declined error. Not a catalog rule.

## Related capabilities

Only edges to capabilities of `mgmt:journey/enterprise-risk-reporting-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Control testing (`mgmt:capability/control-testing`) | triggers | Control remediation follow-up | A shortfall an approved test result shows starts the follow-up (precondition 1; control testing contract, guarantee 5). Reported by that contract too |
| Control remediation follow-up | precedes | Risk assessment and treatment (`mgmt:capability/risk-assessment-and-treatment`) | Stage 3 before stage 4; open shortfalls are part of the control status the assessment takes in. Not `requires`: that contract leaves open whether control status is always needed |

Not `requires` control testing: a shortfall may also come from an audit or an inspection (precondition 1). The retest (precondition 4) is produced by control testing; in `mgmt:journey/control-testing-cycle` (stage 7) that dependency is for that journey's run to report.

## Links

- Capability entry: [`../capabilities/control-remediation-follow-up.md`](../capabilities/control-remediation-follow-up.md)
- Specification: [`../specifications/control-remediation-follow-up.feature`](../specifications/control-remediation-follow-up.feature)
- Rules: [`../policies/obligations-published-once-for-every-domain.md`](../policies/obligations-published-once-for-every-domain.md)
- Decisions: none recorded for this capability.
- Cross-domain contracts it relies on: none. Open shortfalls pass to Enterprise risk inside the Risk & Compliance domain. The agreement of a fix with an operating domain, and the update of a working standard, have no context-map row.

## Open questions

1. The operating domain of each control and the role that agrees a fix (entry, open question 1); until then precondition 2 cannot be checked against a known counterpart.
2. Disagreement on a fix (entry, open question 2).
3. A time limit for a fix (entry, open question 3).
4. A failed retest (entry, open question 4).
5. The link to Standards for a working standard (entry, open question 5).
6. The links that bring audit and inquiry findings in as shortfalls (entry, open question 6).
7. What the approval tests, and whether recording and closing need their own (entry, open question 7).
