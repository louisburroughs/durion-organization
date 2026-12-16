---
id: bss:catalog/contract/team-risk-reporting
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: bss:capability/team-risk-reporting
graph_nodes: [bss:capability/team-risk-reporting]
sources:
  - bss:catalog/capability/team-risk-reporting
  - bss:catalog/specification/team-risk-reporting
  - mgmt:catalog/contract/enterprise-risk-register
  - bss:catalog/capability/budget-to-actuals-tracking
  - bss:catalog/capability/responsibility-cover-planning
  - bss:catalog/capability/consensus-decision-making
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (bss3-044, P-32)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-22)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-060, bss4-061, mgmt4-041)
  - mgmt:catalog/contract/risk-insight-sharing
---

# Team risk reporting: capability contract

Promises the Management Team that what reaches Enterprise risk as the Business Support Team's own delivery and budget risks has been approved by the Business Support work coordinator and holds nothing about one person; and promises the team's members that a report is made in the team's own terms, decides nothing about a risk and changes neither the work plan nor the operating budget. It sits in **Project management** (Business Support Team, Team Management domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| Plan data | The team's planned work and its progress, in which a risk to delivery may show | Project management (same subdomain) | no; Open where a plan item points to one member's commitments (entry, Personal data) | always |
| Budget data and budget risks | The team's operating budget against actuals, and the risks the Budget steward sees in them | Team budget & profit-share allocation (graph relation, "source of the team's budget risks"); Business Support budget steward | no | when there is one |
| *Proposed.* Responsibilities without cover | That a responsibility can be carried by one member only | Responsibilities & TMLUs (`bss:capability/responsibility-cover-planning`; `bss:journey/team-risk-reporting`, stage 1) | Open: it may point to one member; never reported as a named member | Open (entry, open question 5) |
| *Proposed.* The team's own treatment of a risk | What the team has agreed to do about a risk | Consensus decisions & escalation (`bss:capability/consensus-decision-making`; `bss:journey/team-risk-reporting`, stage 2) | no | Open: whether it must exist before reporting (entry, open question 4) |
| A reporting point | That a quarter has ended (the report is due within 15 working days). A new risk found between quarters is not a reporting point: it goes into the next quarterly report under "changes since the last report" (guarantee 10; fourth open register, bss4-060). Enterprise risk sends a reminder on the due date and marks "not reported" after 10 more working days; never a gate on work (The Board, P-32, 10 December 2026) | The team's own calendar, in Project management; the reminder from Enterprise risk (Management Team) on the row it shares with the report. An input fact, not a request to approve | no | always |
| What a team risk is, and how it is rated | A team risk is something that may or may not happen and that, if it happens, would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams. The team states it in its own words under P-32's headings and rates it low, medium or high for likelihood and for harm (The Board, P-22, option A, fourth open register) | The Board's answer P-22, one shared definition for all four teams | no | always |
| Risk insight back | Insight from Enterprise risk that concerns the team's reported risks; no personal data; it directs nobody (`mgmt:catalog/contract/risk-insight-sharing`, guarantees 3 and 4) | Enterprise risk (Management Team), on the back direction of the same row and `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report`, as `mgmt:event/risk-insight-sharing/risk-insight-issued` (fourth open register, mgmt4-041, bss4-061) | no | when Enterprise risk shares insight |
| The Work coordinator's approval | That the drafted report may go to the Management Team as it stands | Business Support work coordinator (`bss:role/bss-work-coordinator`) | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted risk list, awaiting approval | The risks to the team's delivery and budget that the plan and budget data show; it reports nothing | Business Support work coordinator | no |
| The team risk report | The approved report of the team's delivery and budget risks, in the team's own terms, saying that it comes from the Business Support Team, with the team's own treatment noted where there is one | Enterprise risk (Management Team), taken up in the Enterprise risk register (`mgmt:capability/enterprise-risk-register`), on the row "Project management | Enterprise risk | One approved risk report per cycle ... risk insight back | Two-way" and `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report` (third open register, bss3-044), as `bss:event/team-risk-reporting/team-risk-report-approved` | no |
| *Proposed.* That nothing was reported | That no risk was found, or that the risk is not one this capability reports | Whoever asked | no |
| Risk insight, as received | The insight Enterprise risk shared, kept for the team's own use in its next report and its own treatment of risks | Project management (Business Support work coordinator) | no |

## Preconditions

1. A quarter has ended, and the plan or budget data, or a member, shows a team risk as P-22 defines it, or none (a "no risk" report; guarantee 8) (specification, second scenario, Given; `bss:journey/team-risk-reporting`, trigger; The Board, P-22, fourth open register).
2. A risk list has been drafted (graph mode reason; "A drafted risk list reports nothing until the Business Support work coordinator has approved it").
3. The Business Support work coordinator has approved the report (graph mode; same scenario).

## Guarantees

1. Nothing is reported to the Management Team until the Business Support work coordinator has approved the report; *Proposed:* a drafted risk list reports nothing, and no register entry rests on it ("A drafted risk list reports nothing until the Business Support work coordinator has approved it").
2. An approved report of the team's delivery and budget risks reaches the Management Team, in Enterprise risk, and says that it comes from the Business Support Team ("The team's delivery and budget risks are reported in the team's own terms once approved"; `mgmt:catalog/contract/enterprise-risk-register`, precondition 1), on the row and cross-domain contract agreed in the third open register (bss3-044).
3. The report is in the team's own terms: the team does not translate its risks into the enterprise risk taxonomy (same scenario; Management context map, section 2; `mgmt:catalog/contract/enterprise-risk-register`, guarantee 2).
4. A report names no member and holds no fact about one person ("A team risk report holds nothing about one person"; `mgmt:catalog/contract/enterprise-risk-register`, guarantee 4).
5. A report decides nothing about a risk: it is no assessment or ranking against the risk appetite, and the team's own treatment stays the team's decision ("Reporting decides nothing about the risk and changes neither plan nor budget"; `mgmt:catalog/contract/enterprise-risk-register`, guarantee 7).
6. A report changes neither the team's work plan nor its operating budget (same scenario).
7. A security risk is not reported as a team risk: it is reported from Security policy & risk (Business Support context map, "security risk"). Under P-32's heading "security and vendor dependencies" the report carries only a summary line that points to that record, with no vulnerability or assessment detail; it is not a rated P-22 team-risk entry, and "security" has one meaning across the teams' reports (fifth open register, bss5-058 option A, X2). No scenario.
8. One approved report goes each quarter, within 15 working days of quarter end, and says "no risk" when there is none. It holds the team's top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes and treatments. A missing report is marked "not reported" by Enterprise risk and is never a gate on the team's work (The Board, P-32, 10 December 2026; mgmt3-076). Specification, scenarios "One report goes each quarter, even when there is no risk" and "A late report is marked but never stops the team's work".
9. Each risk in a report is a team risk as P-22 defines it (something that may or may not happen and would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams), stated in the team's own words under P-32's headings and rated low, medium or high for likelihood and for harm. It never names or describes one person; key-person risk is reported in aggregate only; a security risk goes through Security policy & risk, not here (guarantees 4 and 7) (The Board, P-22, option A, fourth open register, as worded in `open-register-4/CHOICES.md`). Scenario "Each reported risk is rated for likelihood and harm".
10. No separate report goes between quarters. A new risk found between quarters goes into the next quarterly report, under "changes since the last report". A risk that cannot wait for the next report is not reported here: it goes to Enterprise risk as a referral of a possible emergency (`bss:operation/escalation-to-management-team/hand-over-emergency-referral`, row "Consensus decisions & escalation | Referral of a possible emergency, to Enterprise risk"). A security risk goes through Security policy & risk (guarantee 7). Nothing stops the team's work while it waits (fourth open register, bss4-060, consent; closes C18 with mgmt4-040 option B). Scenario "A new risk between quarters waits for the next report".
11. Risk insight Enterprise risk shares back is received for the team's own use. It is not an instruction or an approval and changes neither the work plan nor the operating budget; what the team does with it is the team's own decision (`mgmt:catalog/contract/risk-insight-sharing`, guarantee 4; fourth open register, mgmt4-041, bss4-061). No scenario.

## Error behaviour

Codes with the prefix `bss` are new with this contract and are reported for the Business Support Team's [`errors.md`](errors.md). The `mgmt` codes exist in the Management Team's vocabulary and are raised on the receiving side. `bss.undecided.own-team-risk-report-link-not-agreed` is no longer used (the row and contract exist, bss3-044), and neither is `bss.undecided.own-team-risk-reporting-point-not-defined` (the cycle is quarterly, P-32); neither does this contract cite `mgmt.undecided.risk-report-link-not-agreed` any more.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| A report is to reach the Management Team, or to be read as reported, and the Work coordinator has not approved it | `bss.not-ready.own-team-risk-report-not-approved` | Nothing is reported (guarantee 1) | Puts the drafted risk list to the Work coordinator; the Management side waits or asks again |
| A report is to be approved and no risk list has been drafted | `bss.not-ready.own-team-risk-list-not-drafted` | Nothing is approved or reported | Drafts the risk list first |
| *Proposed.* The Work coordinator declines the drafted risk list | `bss.declined.own-team-risk-report-not-accepted` | The draft does not stand and nothing is reported | Changes the draft and proposes it again |
| The team's risks are listed and the plan and budget data show no risk | `bss.not-found.own-no-team-risk-to-report` | The list is empty; the quarter's report says "no risk" (guarantee 8) | Draft the "no risk" report for approval |
| *Proposed.* A report is asked about and none exists | `bss.not-found.own-team-risk-report-not-found` | Nothing is returned; a draft is not returned in its place | Checks which report is meant |
| A draft or a report names a member or holds a fact about one person | `bss.not-permitted.own-member-named-in-team-risk-report` | Nothing about the person is reported (guarantee 4) | Puts the risk as a responsibility or a piece of work, without the member |
| The capability is asked to assess or rank a risk for the enterprise, or to change the work plan or the operating budget | `bss.declined.own-outside-team-risk-reporting` | Nothing changes (guarantees 5 and 6) | Enterprise risk for assessment; Team work planning or Operating budget management for the plan or the budget; the team's consensus for its own treatment |
| A security risk is put forward to be reported as a team risk | `bss.declined.own-security-risk-not-reported-as-team-risk` | It is not reported under this contract (guarantee 7) | Takes it to Security policy & risk |
| A second regular report reaches the register in the same quarter | `mgmt.declined.team-risk-report-already-received` (exists; raised by the register, mgmt4-040 option B) | The first report stands; the risk waits for the next quarterly report (guarantee 10) | Put it under "changes since the last report" in the next report; if it cannot wait, refer it as a possible emergency (escalation to Management Team) |
| *Proposed.* A report is to go and the team has not agreed its own treatment, and no rule says whether that must come first | `bss.undecided.own-team-risk-treatment-before-reporting` | Open | Stops and raises the open question (open question 4) |
| *Proposed.* A residual key-person dependency is to be reported in aggregate and could point to one member in a small team | `bss.undecided.own-key-person-dependency-risk-reporting` | Nothing about the dependency is reported on an assumption; the rest of the report goes | Stops and raises the open question (open question 5) |
| *Proposed.* The register cannot take the report because the enterprise risk taxonomy is not defined | `mgmt.undecided.risk-taxonomy-not-defined` (exists; raised by the register) | The report is kept as given | Nothing; the team does not translate |

## Rules enforced

No catalog policy or invariant governs this capability (entry, "Rules it depends on"). Recorded lines the guarantees rest on:

- Management context map, section 2, "All domains to Risk & Compliance: ACL in Risk & Compliance"; `mgmt:catalog/contract/enterprise-risk-register`, guarantees 2, 4 and 7: guarantees 3, 4 and 5.
- Management domain map, Enterprise risk (risk drawn "from every domain and team"): guarantee 2.
- Business Support context map, row "Security policy & risk | security risk": guarantee 7.
- Graph mode (AI-led and human-approved; candidate): guarantee 1 and preconditions 2 and 3.
- The Board, P-32 (third open register, 10 December 2026): guarantee 8.
- The Board, P-22, option A (fourth open register, 11 December 2026): guarantee 9 and precondition 1. `bss.undecided.own-team-risk-not-defined` is no longer raised here.
- The consent to bss4-060 (fourth open register): guarantee 10. The consent to mgmt4-041 and bss4-061, with `mgmt:catalog/contract/risk-insight-sharing`, guarantee 4: guarantee 11.

## Related capabilities

Edges to other capabilities of `mgmt:journey/enterprise-risk-reporting-cycle` only. Proposed.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team risk reporting (`bss:capability/team-risk-reporting`) | precedes | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | The reported risk is what the register takes in (guarantee 2; stage 1, then stage 2; `bss:journey/team-risk-reporting`, outcome). Not `triggers` or `requires`: the register draws risk from every domain and team, and a missing report blocks nothing (guarantee 8) |

No edge to Security risk assessment (`bss:capability/security-risk-assessment`), in the same stage: security risk is reported separately (guarantee 7). No edge to the Technical Team's Team risk reporting, Technical risk reporting, the Product Team's Financial risk reporting or the Management Team's other stage 1 capabilities: each is another reporter into the same register and no source relates them. Risk insight sharing (`mgmt:capability/risk-insight-sharing`, stage 6) returns insight to reporting teams, taken in here by `record-risk-insight` (guarantee 11); any typed edge is that contract's to report.

## Links

- Capability entry: [`../capabilities/team-risk-reporting.md`](../capabilities/team-risk-reporting.md)
- Specification: [`../specifications/team-risk-reporting.feature`](../specifications/team-risk-reporting.feature)
- Rules: none in the Business Support catalog. Receiving side: [Enterprise risk register contract](../../../management/knowledge-catalog/contracts/enterprise-risk-register.md).
- Decisions: Business Support domain map, Decisions from review, "Who holds the company-wide view of key-person dependency?". None recorded on team risk reporting itself.
- Cross-domain contracts it relies on: [`enterprise-risk-to-bss-project-management-team-risk-report`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-bss-project-management-team-risk-report.md) (Management catalog; third open register, bss3-044).

## Open questions

1. Settled; no longer open: the row "Project management | Enterprise risk (both ways)" carries the report, mirrored from the Management map, on `mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report` (third open register, bss3-044; the mirror row is drawn in its apply).
2. Settled; no longer open: what a team risk is and how it is rated (guarantee 9; The Board, P-22, option A, fourth open register), and what a report holds at headline level (guarantee 8; P-32). Settled: P-32's heading "security and vendor dependencies" holds a summary line pointing to the Security policy & risk record, and guarantee 7 stands (fifth open register, bss5-058, C19).
3. Settled; no longer open: a report goes each quarter within 15 working days of quarter end, and says "no risk" when there is none; Enterprise risk reminds on the due date (guarantee 8; The Board, P-32).
4. Whether the team's own treatment must be agreed by consensus before the report goes, and whether the report needs the team's consensus beyond the Work coordinator's approval. The Management contract for the row says the team agrees its report "by its own consensus"; this contract has the Work coordinator approve it (a point to confirm with `mgmt-risk-compliance`).
5. Settled in part: key-person risk is reported in aggregate (guarantee 8; P-32), and residual dependency goes into the team's own risk report (mgmt3-025, D-04). Still open: how it is put without pointing to one member in a small team.
6. Whether a divergence found in budget-to-actuals tracking is by itself a risk to report, and whether a risk to a published service level is reported here or from Service Management.
7. Settled; no longer open: risk insight comes back on the same row and contract as `mgmt:event/risk-insight-sharing/risk-insight-issued`, and `record-risk-insight` takes it in (guarantee 11; fourth open register, mgmt4-041, bss4-061). The Management contract for the row is to add the back direction (`mgmt-risk-compliance`).
8. Whether drafting and approval are two steps by different role holders.
9. Guarantees 7 and 11 have no scenario.
10. Settled; no longer open: no separate report goes between quarters (guarantee 10; bss4-060). If The Board reads this as rule text, the same answer stands as option A of a P row (FINAL-SET, bss4-060).
