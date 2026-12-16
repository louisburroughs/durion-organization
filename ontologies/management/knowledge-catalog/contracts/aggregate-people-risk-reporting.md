---
id: mgmt:catalog/contract/aggregate-people-risk-reporting
status: accepted
steward: mgmt:role/well-being-and-safety-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/aggregate-people-risk-reporting
graph_nodes: [mgmt:capability/aggregate-people-risk-reporting]
sources:
  - mgmt:catalog/capability/aggregate-people-risk-reporting
  - mgmt:catalog/specification/aggregate-people-risk-reporting
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/contract/workplace-health-and-safety
  - mgmt:catalog/contract/engagement-measurement
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Procurement Advisory other 12)
  - ontologies/business-support/domain-models/decisions-steward-survey.md (Financial Advisory other 16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15, mgmt3-025)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-048)
---

# Aggregate people-risk reporting: capability contract

Promises Enterprise risk that what it receives as people risk is an aggregate report in Human Resources' own terms that a person has approved; and promises every employee that nothing about one person leaves Human Resources as people risk. It assesses and treats no risk, and it states no law: the RAG holds no source. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| What calls for a report | That Enterprise risk's reporting cycle has opened, or that a people-risk signal cannot wait. Open: what makes a signal one that cannot wait (entry, open question 6) | Enterprise risk (the cycle); Organizational well-being (a signal) | no | always |
| Retention-risk trends | Trends in attrition and retention risk, in aggregate | Talent retention (Reward and retention specialist; graph role edge) | no: supplied as aggregates; this capability reads no individual records (Procurement Advisory other 12) | *Proposed:* Open: which signals a report must contain (entry, open question 2) |
| Complaint trends | Trends in complaints, in aggregate; never an individual case | Employment & separation (Employee relations investigator; graph role edge) | no: supplied as aggregates, as above | *Proposed:* Open |
| Health and safety trends | Health and safety trends (Management glossary) | Organizational well-being (workplace health and safety contract, Outputs) | no | *Proposed:* Open |
| *Proposed.* Engagement signals | Engagement signals in aggregate. Open: whether this capability draws on them is not recorded (engagement measurement contract, open question 6) | Organizational well-being | no | Open |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The compiled people-risk report, awaiting approval | Aggregate people-risk signals for the period, in Human Resources' own terms | Well-being and safety coordinator; held in Organizational well-being | no |
| The approved people-risk report | Aggregate people risk (no individual data), as the context-map row names it; a risk report (Management glossary) in the reporter's own terms | Enterprise risk (enterprise risk register) | no |
| *Proposed.* That a compiled report was not approved, and why | The outcome of the review. *Proposed shape* | Organizational well-being; the contributing roles | no |

## Preconditions

1. A report is called for: Enterprise risk's reporting cycle has opened, or a people-risk signal cannot wait (scenario "An approved aggregate people-risk report reaches Enterprise risk"; `mgmt:journey/people-risk-reporting`, trigger).
2. People-risk signals are available in aggregate from at least one source (same scenario). Open: which sources a report must draw on.
3. *Proposed.* For anything to reach Enterprise risk: the Well-being and safety coordinator has approved the compiled report ("Nothing is reported until a person has approved the report").

## Guarantees

1. An approved people-risk report is passed to Enterprise risk, so that Enterprise risk holds a current aggregate people-risk picture ("An approved aggregate people-risk report reaches Enterprise risk").
2. *Proposed.* Nothing reaches Enterprise risk from a compiled report until a person holding the Well-being and safety coordinator role has approved it; an AI agent may compile and never approves ("Nothing is reported until a person has approved the report"; graph, mode reason).
3. A report that holds a fact about one person is not approved, and nothing about the person leaves Human Resources ("A report that holds a fact about one person does not leave Human Resources"; policy, points 1 and 2).
4. The report is passed in Human Resources' own terms; Human Resources never has to adopt the risk taxonomy ("People risk is reported in Human Resources' own terms"; policy, point 3).
5. Nothing about one person is returned by this capability to anyone outside Human Resources, whoever asks ("A fact about one person is not given to anyone outside Human Resources"; policy, point 2).
6. Reporting decides nothing about the risk: its translation, recording, assessment and treatment sit in Enterprise risk (entry, "Where it sits"; enterprise risk register contract, guarantees 2 and 7).
7. The contributing subdomains supply their people-risk trends as aggregates only, and compiling a report reads no individual records (Procurement Advisory other 12; Risk & Compliance 7). Readiness findings stay in the Technical Team's own record; only aggregate reports reach the Management Team (Financial Advisory other 16).
8. A group too small to hide a person is merged with another group or withheld, and the reason is given to Enterprise risk. A group of fewer than 5 people is too small: no group under 5 is reported (third open register, P-15, mgmt3-084 with bss3-062, The Board, 10 December 2026; the same figure as Business Support's usage reports); people risk enters the register only through the approved report. Named health and safety and control-test evidence that law requires is kept and inspected inside Human Resources and never sent to Risk & Compliance (Risk & Compliance 7).
9. The Management Team has no exception from P-15. While it has fewer than 5 members, its people-risk figures (absence, leave, engagement and intent to leave) are never reported for that team alone: they are merged first into the corporate group (with the Business Support and Technical Teams, the other teams in corporate profit sharing), then into a company-wide total; if still under 5, they are withheld, with the reason sent to Enterprise risk. Role facts ("role X has one holder", "no cover is planned for role Y") and key-person dependency on the CEO and the CTO are not people-risk figures: they may still be reported, as role-level risk, and never say why a holder is absent or may leave (fourth open register, mgmt4-048, settled by consent; the merge steps are `mgmt-human-resources`' short form, which `mgmt-risk-compliance`, `mgmt-strategy-governance` and `mgmt-team-management` can live with).

## Error behaviour

All codes are new in this run and are reported for `errors.md`, except where marked.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A compiled report, or a request, holds or asks for a fact about one person | `mgmt.not-permitted.individual-data-in-risk-reporting` (existing) | Nothing about the person is reported or returned (guarantees 3 and 5) | Supplies, or asks for, the aggregate |
| *Proposed.* A report is to be passed on, or is asked for, and the Well-being and safety coordinator has not approved it | `mgmt.not-ready.people-risk-report-not-approved` | Nothing has reached Enterprise risk from it (guarantee 2) | Waits for the approval |
| *Proposed.* The Well-being and safety coordinator does not approve a compiled report | `mgmt.declined.people-risk-report-not-approved` | Nothing has reached Enterprise risk from it; the reason is recorded. Open: on which grounds beyond a person being identifiable (entry, Exceptions) | Has the report compiled again without what was objected to |
| *Proposed.* No people-risk signal is available in aggregate for the report | `mgmt.not-ready.people-risk-signals-not-available` | No report is compiled; the absence is not a finding that there is no people risk | Asks the contributing roles for their trends |
| The group is so small that an aggregate could show one person | `mgmt.not-permitted.fact-identifies-a-person` (existing; replaces `mgmt.undecided.people-risk-aggregation-level`, second confirmation cycle, Q-044, 10 December 2026) | No aggregate for that group is put into a report as it stands: the group is merged with another or withheld, and the reason is given to Enterprise risk (guarantee 8; Risk & Compliance 7) | Merges or withholds the group. A group of fewer than 5 people is too small (guarantee 8; P-15); for the Management Team while it is under 5, merges into the corporate group, then a company-wide total, else withholds (guarantee 9; mgmt4-048) |
| *Proposed.* It must be known which signals a report contains, how often it is made, or whether a signal cannot wait | `mgmt.undecided.people-risk-report-content-and-timing` | Nothing is assumed; a report is compiled from the signals supplied | Stops and raises the open question (entry, open questions 2 and 6) |
| A team's own people-risk signal is offered to this capability, or a Technical Team outcome report is | `mgmt.not-permitted.people-risk-signal-outside-its-route` (new; second open register, Confirmation 16) | Nothing is taken in here | Sends it by its own route: a team's own people risk reaches Enterprise risk only in that team's one approved report for the cycle, from its Team Management (Risk & Compliance 5 and 7); a Technical Team outcome report goes to advancement outcome intake in Talent retention and reaches this capability only inside Talent retention's aggregate trends (Human Resources 9; Talent Development 5) |
| *Proposed.* A people-risk report is asked for and none is held for what is asked | `mgmt.not-found.people-risk-report-not-found` | Nothing is returned; the absence is not a finding that there is no people risk | Checks what is asked for |

Failures after the hand-over (the risk taxonomy is not defined, for example) are the enterprise risk register's own and are in its contract.

## Rules enforced

- `mgmt:catalog/policy/people-risk-reported-in-aggregate-only`: guarantees 3, 4, 5, 7, 8 and 9.
- *Proposed.* Graph mode (AI-led and human-approved; candidate): precondition 3 and guarantee 2.
- Management context map, section 2, "All domains → Risk & Compliance: ACL in Risk & Compliance" (no catalog entry of its own): guarantees 4 and 6.

## Related capabilities

Only edges to capabilities of `mgmt:journey/enterprise-risk-reporting-cycle`.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Aggregate people-risk reporting | triggers | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | The approved report is taken into the register: context-map row "Aggregate people risk (no individual data)"; `mgmt:journey/people-risk-reporting`, stages 1 and 2; both are used at stage 1 of this journey |

No edge is reported to the other reporting capabilities of stage 1 (team risk reporting in Business Support and the Technical Team, and the rest): no source orders them or ties them to this capability; whether a team's own people-risk signal passes through here is open (entry, open question 4). No edge is reported to risk insight sharing (stage 6): the context-map row runs one way (entry, open question 7).

## Links

- Capability entry: [`../capabilities/aggregate-people-risk-reporting.md`](../capabilities/aggregate-people-risk-reporting.md)
- Specification: [`../specifications/aggregate-people-risk-reporting.feature`](../specifications/aggregate-people-risk-reporting.feature)
- Rules: [`../policies/people-risk-reported-in-aggregate-only.md`](../policies/people-risk-reported-in-aggregate-only.md)
- Decisions: steward survey Risk & Compliance 5 and 7 (Management), Procurement Advisory other 12 and Financial Advisory other 16 (Business Support); open register mgmt-080; second confirmation cycle Q-044; second open register, Confirmation 16; third open register P-15 and mgmt3-025; fourth open register mgmt4-048.
- Cross-domain contracts it relies on: [`organizational-well-being-to-enterprise-risk-aggregate-people-risk`](organizational-well-being-to-enterprise-risk-aggregate-people-risk.md) (draft; written in this run). The receiving side is [`enterprise-risk-register`](enterprise-risk-register.md).

## Open questions

1. The level of aggregation (entry, open question 1). What happens to a group too small to hide a person is settled (guarantee 8: merged or withheld, with the reason given), and its code is `mgmt.not-permitted.fact-identifies-a-person` (Q-044, second confirmation cycle, 10 December 2026); a group of fewer than 5 people counts as too small (third open register, P-15, 10 December 2026). Other levels of aggregation (by team, period or kind of signal) stay open.
2. Which signals a report contains (entry, open question 2). How the aggregates arrive is settled: the contributors supply aggregates and this capability reads no individual records (guarantee 7; entry, open question 3).
3. Settled (Risk & Compliance 5 and 7; Human Resources 9): a team's own people risk, a residual key-person dependency included, reaches Enterprise risk in that team's one approved report per cycle, not through this capability; a Technical Team outcome report goes to advancement outcome intake and arrives here only in Talent retention's aggregate trends. The input row for a team's own signal is removed, and `mgmt.undecided.team-people-risk-signal-route` is replaced here by `mgmt.not-permitted.people-risk-signal-outside-its-route` (second open register, Confirmation 16, 10 December 2026). Entry open questions 4 and 5 are closed by the same decisions.
4. The grounds on which a compiled report may be left unapproved, beyond a person being identifiable, and what then reaches Enterprise risk for the period.
5. Whether Enterprise risk may ask for a report outside its cycle, or for more detail than was reported (cross-domain contract, open question 2).
6. Outside evidence (entry, open question 8).
