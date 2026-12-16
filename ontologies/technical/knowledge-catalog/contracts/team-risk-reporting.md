---
id: tech:catalog/contract/team-risk-reporting
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: tech:capability/team-risk-reporting
graph_nodes: [tech:capability/team-risk-reporting]
sources:
  - tech:catalog/capability/team-risk-reporting
  - tech:catalog/specification/team-risk-reporting
  - mgmt:catalog/contract/enterprise-risk-register
  - ontologies/technical/domain-models/domain-map.md
  - ontologies/technical/domain-models/context-map.md
  - ontologies/technical/domain-models/journey-map.md
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-068)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-32, mgmt3-040)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-041)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-22, P-40)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (tech5-034, bss5-059, mgmt5-035)
  - mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report
---

# Team risk reporting: capability contract

Promises the Management Team that what reaches Enterprise risk as the Technical Team's own delivery and financial risk has been approved by the Work coordinator, is in the team's own terms and names no member; and promises the Technical Team that a report agrees no treatment and changes no work plan, TMLU or budget. The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Progress of the team's work | How the team's planned work stands (`tech:capability/progress-tracking`; `tech:journey/team-risk-reporting`, stage 1) | Project management; Work coordinator (`tech:role/work-coordinator`) | no | always |
| The work plan and members' commitments | The planned work and how it is matched to members' TMLU commitments, including unmatched work (graph mode reason: "plans, commitments") | Project management; the commitments themselves are held in Responsibilities & TMLUs, same domain | yes: a commitment is one member's; held in the team's own TMLU records | always |
| A gap replanning did not close | Work the plan counts on that cannot be met in time even after replanning (`tech:capability/team-work-planning`, guarantee 8; Team Management 14) | Project management | no | when Team work planning reports one |
| Spend against the operating budget | Where spending diverges from the team's operating budget (`tech:capability/budget-tracking`; graph edge "source of budget risk") | Team budget & profit-share allocation; Team budget steward (`tech:role/team-budget-steward`) | no | always |
| What a team risk is, and how it is described | *Draft (The Board, P-22, fourth open register), one definition shared by every team:* something that may or may not happen and that, if it happens, would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams. The team states it in its own words under P-32's headings and rates it low, medium or high for likelihood and for harm | Enterprise risk (Management Team); where the policy entry is kept is not named (open question 2) | no | always |
| A reporting point | *Draft (P-32, open register 3; P-40, fourth open register):* one report each quarter, sent within 15 working days of quarter end | Project management, from the quarter's calendar; an input fact, not a request to approve | no | always |
| Risk insight back | Insight from Enterprise risk that concerns the risks the team reported; no personal data (`mgmt:event/risk-insight-sharing/risk-insight-issued`, fourth open register, mgmt4-041) | Enterprise risk (Management Team); carried by `mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report` (tech5-034) | no | when Enterprise risk shares any |
| The Work coordinator's approval | That the drafted report may go to the Management Team as it stands | Work coordinator | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted team risk report, awaiting approval | The risks found to the team's work, commitments and budget; it reports nothing | Work coordinator | no |
| The team's risks, reported | The approved report of the Technical Team's delivery and financial risk, in the team's own terms | Enterprise risk (Management Team), by the graph edge "destination of the team's delivery and financial risk"; taken up in the Enterprise risk register (`mgmt:capability/enterprise-risk-register`). Technical context map, Management Team, row "One approved risk report per cycle ("no risk" when there is none), with residual key-person dependency and continuity input" (open register tech-068) | no |
| That nothing was reported | That no team risk was found, or that the risk is not one this capability reports | Whoever asked | no |
| *Proposed.* The risk insight, as received | Kept for the team's next report and its own treatment of risks; not an instruction | Project management | no |

## Preconditions

1. A reporting point has been reached: a reporting period for enterprise risk has opened, or a new risk to the team's work or budget has appeared (specification, first scenario, Given; `mgmt:journey/enterprise-risk-reporting-cycle`, trigger; `tech:journey/team-risk-reporting`, trigger). *Draft (P-32; P-40):* the reporting point is the quarter's end, and the report is sent within 15 working days of it. Whether a new risk between quarters is a reporting point of its own for the Technical Team is not stated (open question 3).
2. A team risk report has been drafted (graph mode reason; specification, "A drafted report reports nothing until the Work coordinator has approved it").
3. The Work coordinator has approved the report (graph mode; same scenario).
4. The team has agreed the report by consensus before it is sent to Enterprise risk (open register tech-068; "the team's own rules" read as the Technical Team's consensus). The Consensus facilitator records the consensus and the Work coordinator sends the report (P-40; R-26, R-34).

## Guarantees

1. Nothing is reported to the Management Team until the Work coordinator has approved the report and the team has agreed it by consensus (precondition 4); a drafted report reports nothing, and the enterprise risk position rests on nothing in it ("A drafted report reports nothing until the Work coordinator has approved it").
2. An approved report of the team's risks reaches the Management Team, in Enterprise risk ("The team's risks are reported to the Management Team once the report is approved"). It goes on the context-map row from Project management to the Management Team (open register tech-068; open register 2, confirmation 16).
3. The report is in the Technical Team's own terms; the team does not translate it into the enterprise risk taxonomy (same scenario; `mgmt:catalog/contract/enterprise-risk-register`, guarantee 2).
4. A report agrees no treatment of any risk and changes no work plan, TMLU or operating budget ("Reporting agrees no treatment and changes no plan").
5. Technical risk found in architecture decisions is not reported as team risk; it stays with Technical risk reporting ("Technical risk found in architecture decisions is not reported as team risk").
6. *Proposed.* A report names no member ("A team risk report names no member"; `mgmt:catalog/contract/enterprise-risk-register`, guarantee 4). *Proposed shape.*
7. A gap that remains after Team work planning has replanned for something the plan counts on and cannot meet in time is taken in as a team risk ("A gap replanning did not close is taken in as a team risk"; Team Management 14). For the team's method or tooling for a mandatory change, Shared services management is told directly, by CI/CD practices & pipeline tooling for tooling or Technology portability & migration methods for a method (open register 3, mgmt3-040 option B; fourth open register, tech4-031); this capability does not decide what gives way.
8. The team pushes one approved report per cycle; when it finds no risk the report says "no risk"; the report carries the team's residual key-person dependency and continuity input, as aggregates, naming no member ("One approved report is given each cycle, saying no risk when there is none"; Risk & Compliance 5).
9. Risk insight that Enterprise risk shares back is taken in and kept for the team's own use; *Proposed:* it is not an instruction and changes no work plan, TMLU or budget (fourth open register, mgmt4-041). `record-risk-insight` is the only consuming operation (tech5-034; mgmt5-035).
10. No separate report is sent between quarters: a new risk goes into the next quarterly report under the changes since the last report, or, if it cannot wait, is sent as an emergency referral; a correction is a note on the quarter's report (bss4-060, applied to the Technical Team as written by bss5-059, fifth open register, 11 December 2026). No scenario yet.

## Error behaviour

All codes are new in this run and are reported for `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is to reach the Management Team, or to be read as reported, and the Work coordinator has not approved it | `tech.not-ready.team-risk-report-not-approved` | Nothing is reported (guarantee 1) | Puts the drafted report to the Work coordinator; the Management side waits or asks for the report |
| A report is to be approved and none has been drafted | `tech.not-ready.team-risk-report-not-drafted` | Nothing is approved or reported | Drafts the report first |
| *Proposed.* The Work coordinator declines the drafted report | `tech.declined.team-risk-report-not-accepted` | The draft does not stand and nothing is reported | Changes the draft and proposes it again |
| A report is asked for and no risk to the team's work, commitments or budget is found | `tech.not-found.no-team-risk-to-report` | The approved report for the cycle says "no risk" and is given (guarantee 8; Risk & Compliance 5); the code is no longer raised for a cycle's report | Nothing; asks again at the next reporting point |
| *Proposed.* A report is asked about and none exists | `tech.not-found.no-team-risk-report` | Nothing is returned; a draft is not returned in its place | Checks which report is meant |
| The capability is asked to assess, rank, treat or accept a risk, or to change a work plan, a TMLU or the budget | `tech.declined.outside-team-risk-reporting` | Nothing changes (guarantee 4) | Enterprise risk for assessment and treatment; Team work planning, Responsibilities & TMLUs or Team budget & profit-share allocation for the change |
| A technical risk found in architecture decisions is put forward to be reported as team risk | `tech.declined.technical-risk-not-reported-as-team-risk` | It is not reported under this contract (guarantee 5) | Takes it to Technical risk reporting (`tech:capability/technical-risk-reporting`) |
| *Proposed.* A drafted report names a member | `tech.not-permitted.member-named-in-team-risk-report` | The draft is not approved or reported as it stands (guarantee 6) | Names the work or the commitment at risk instead and proposes again |
| *Proposed.* A breached sandbox isolation or a dependency on a single member is put forward, and no rule says whether or how it is reported here (a fixed date that cannot be met after replanning is taken in, guarantee 7) | `tech.undecided.team-risk-scope-not-defined` | Nothing is reported under this contract on an assumption | Stops and raises the open question (entry, open questions 5 and 8) |
| A report is to be sent to Enterprise risk and the team has not agreed it by consensus | `tech.not-ready.team-risk-report-not-agreed` (new; listed in the notes) | Nothing is reported (guarantee 1) | Puts the report to the team's consensus (Consensus decision-making), then sends it |

`tech.undecided.team-risk-not-defined` and `tech.undecided.team-risk-reporting-point-not-defined` are no longer raised: The Board's answers P-22 (what a team risk is) and P-32 with P-40 (quarterly, within 15 working days of quarter end) settle them as drafts (fourth open register).

## Rules enforced

No catalog policy or invariant governs this capability (entry, "Rules it depends on"). Recorded lines the guarantees rest on, none with a catalog entry:

- Management domain map, Enterprise risk ("drawing delivery, financial ... risk from every domain and team"): guarantee 2.
- `mgmt:catalog/contract/enterprise-risk-register` (draft), guarantees 2 and 4: guarantees 3 and 6.
- Open register tech-068 and the decided scenarios: guarantee 1.
- `tech:catalog/capability/technical-risk-reporting` (draft) and the context-map row "technical risk": guarantee 5.

## Related capabilities

Edges to other capabilities of `mgmt:journey/enterprise-risk-reporting-cycle` only.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team risk reporting | precedes | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Stage 1 ("Collection of risk reports from domains and teams") before stage 2 ("Translation into the enterprise risk taxonomy"); the reported risk is what the register takes in (guarantee 2). Not `triggers` or `requires`: the register draws risk from every domain and team, and does not wait on this team's report (the context-map row for the report now exists, open register tech-068) |

No edge to the other stage 1 capabilities (Business Support's Team risk reporting, Technical risk reporting, Financial risk reporting, Security risk assessment, Aggregate people risk reporting, Cash flow and treasury management, Supplier risk and exit planning, Revenue concentration monitoring, Team failure determination) is reported: no source relates them to this capability. No edge to Control testing, Control remediation follow-up, Risk assessment and treatment, Risk appetite reporting, Board reporting or Risk insight sharing is reported: no source shows this report reaching them except through the register; an edge from Risk insight sharing back to this capability, if any, is that contract's to report.

## Links

- Capability entry: [`../capabilities/team-risk-reporting.md`](../capabilities/team-risk-reporting.md)
- Specification: [`../specifications/team-risk-reporting.feature`](../specifications/team-risk-reporting.feature)
- Rules: none in a catalog.
- Decisions: open register tech-068 (the team agrees its report by consensus and sends it to Enterprise risk); Team Management 14; Management Risk & Compliance 5.
- Cross-domain contracts it relies on: [`enterprise-risk-to-tech-project-management-team-risk-report`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-tech-project-management-team-risk-report.md) (tech5-034), on the two-way row Project management to Enterprise risk.

## Open questions

1. *Narrowed (open register tech-068; open register 2, confirmation 16):* the Technical context map now has the row "One approved risk report per cycle ("no risk" when there is none), with residual key-person dependency and continuity input" from Project management to the Management Team, so `tech.undecided.team-risk-report-link-not-agreed` is no longer used. *Closed (tech5-034, fifth open register):* the cross-domain contract `mgmt:catalog/contract/enterprise-risk-to-tech-project-management-team-risk-report` is written. Left: the report's event id is a Proposal (`tech:event/team-risk-reporting/team-risk-report-approved`), for `mgmt-risk-compliance` to agree.
2. *Settled as draft (The Board, P-22, fourth open register):* what a team risk is and how it is rated (Inputs). Left: which catalog holds the shared policy entry (Management's Enterprise risk is the likely home; for `mgmt-risk-compliance`).
3. *Settled as draft (P-32, open register 3; P-40, fourth open register):* one report each quarter, within 15 working days of quarter end; it says "no risk" when there is none (Risk & Compliance 5; guarantee 8). *Closed (bss5-059, fifth open register):* bss4-060 applies to the Technical Team as written: no separate report between quarters (guarantee 10).
4. *Closed (open register tech-068, 9 December 2026):* the team agrees its risk report by consensus before it is sent to Enterprise risk; "the team's own rules" is read as the Technical Team's consensus (entry, open question 4).
5. A breached sandbox isolation and a dependency on a single member (entry, open questions 5 and 8). A fixed date that cannot be met is settled (Team Management 14): a gap left after replanning is taken in here (guarantee 7).
6. One report or two with Technical risk reporting, and which role sends it (entry, open question 7).
7. *Narrowed (fourth open register, mgmt4-041):* risk insight comes back as `mgmt:event/risk-insight-sharing/risk-insight-issued` "on the existing two-way team-report rows", and guarantee 9 takes it in. *Closed (tech5-034):* the row is two-way, the cross-domain contract carries the insight back, and `record-risk-insight` consumes the event. Agreed treatments get no separate row (tech5-034).
8. Whether the Team budget steward approves the financial part of the report (entry, open question 10).
9. Guarantee 6 is a proposed shape resting on the register's draft contract; no rule of the Technical Team's own says a report names no member. No law is stated; no source in the RAG.
