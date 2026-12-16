---
id: mgmt:catalog/contract/team-risk-reporting
status: accepted
steward: mgmt:role/management-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/team-risk-reporting
graph_nodes: [mgmt:capability/team-risk-reporting]
sources:
  - mgmt:catalog/capability/team-risk-reporting
  - mgmt:catalog/specification/team-risk-reporting
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/contract/key-person-dependency-management
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - pt:catalog/contract/team-risk-reporting
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-083)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-14)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-15, P-32, R-30, mgmt3-014)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-040, mgmt4-041, mgmt4-042, mgmt4-048, P-22)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (mgmt5-035, mgmt5-036, mgmt5-081)
---

# Team risk reporting: capability contract

Promises Enterprise risk that what reaches it as the Management Team's own risk report has been agreed by the team's consensus, is in the team's own terms, is one report per cycle ("no risk" when none) and names no member; and promises the team's members that reporting decides nothing about a risk and changes no budget, plan or TMLU. It sits in **Project management** (Management Team, Team Management domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The residual key-person dependency and continuity input | Which of the team's responsibilities still rest on a single member after cover has been planned, by responsibility and as aggregates; and role facts at role level only (role X has one holder; no cover for role Y; dependency on the CEO or the CTO), never why a holder is absent or may leave (mgmt4-048; fifth open register mgmt5-036) (Risk & Compliance 5 and 7) | Responsibilities & TMLUs ([Key-person dependency management](key-person-dependency-management.md); the role facts also from [Responsibility coverage review](responsibility-coverage-review.md)), same domain; Management Team responsibilities steward | May point to one member in a small team; held in Responsibilities & TMLUs; never reported as a named member; a group under 5 is merged or withheld (P-15, mgmt4-048) | when there is one |
| Top risks | The team's top risks for the quarter (P-32 item 1). A risk to the team's own operating budget is reported here, when there is one; it is not a separate input (fourth open register, mgmt4-042) | Project management (same subdomain), gathered by the Management Team work coordinator from the team's members; *Proposed:* a budget risk from Team budget & profit-share allocation, same domain (Management Team budget steward) | no | when there is one |
| Delivery risk | What the team's plan and progress show as a risk to its work (P-32 item 3; formerly "Risks to the team's own work", mgmt4-042) | Project management (same subdomain); Management Team work coordinator | no | when there is one |
| AI agent risk | Risk from the AI agents the team's own work uses (P-32 item 2) | Project management (same subdomain); Management Team work coordinator | no | when there is one |
| Security and vendor dependencies | The security and vendor dependencies of the team's own work (P-32 item 4). A security risk itself goes through Security policy & risk, not this report (P-22) | Project management (same subdomain); Management Team work coordinator | no | when there is one |
| Changes since the last report, and treatments | What has changed since the team's previous report, and the treatments the team has agreed (P-32 items 6 and 7) | Project management (same subdomain), from the team's previous report | no | when there is one |
| A reporting cycle | That a reporting cycle for enterprise risk has opened. An input fact, not a request to approve | Enterprise risk (Risk & Compliance); the row "Project management to Enterprise risk" is two-way only for risk insight | no | always |
| The team's agreement | That the Management Team has agreed the report by consensus (`mgmt:capability/consensus-decision-making`) | Consensus decisions & escalation, same domain | no | always |
| Insight from Enterprise risk that concerns the team's reported risks | Risk insight shared back on the team's reported risks, as `mgmt:event/risk-insight-sharing/risk-insight-issued`; insight, not an instruction (fourth open register mgmt4-041; fifth open register mgmt5-035) | Enterprise risk (Risk & Compliance), on the back direction of the row "Project management to Enterprise risk" | no | when Enterprise risk shares it |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted team risk report, awaiting the team's agreement | The risks found for the cycle, from the inputs; it reports nothing | The Management Team (the candidate caller puts it to the team) | no |
| The team risk report | The one agreed report for the cycle, in the team's own terms, saying it comes from the Management Team, or saying "no risk"; with the residual key-person dependency and continuity input | Enterprise risk, taken up by `mgmt:capability/enterprise-risk-register` (`record-risk-report`), on the row "Project management to Enterprise risk" (Q-083) | no |
| *Proposed.* That nothing was sent | That no agreed report exists for the cycle asked about | Whoever asked | no |
| The risk insight, as received | The insight Enterprise risk shared, kept for the team's next report and its own treatment of risks; it changes no budget, plan or TMLU (guarantee 7) | Project management (same subdomain) | no |

## Preconditions

1. A reporting cycle for enterprise risk has opened (specification, first scenario).
2. A team risk report has been assembled from the inputs, or the team has found no risk (scenarios 1 and 3).
3. The Management Team has agreed the report by consensus (scenario 1; [`consensus-not-voting`](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md), extended to the Management Team by its domain map).

## Guarantees

1. Nothing is sent to Enterprise risk until the team has agreed the report by consensus; a draft reports nothing ("A drafted report reports nothing until the team has agreed it").
2. One report is sent for each cycle, and it says "no risk" when there is none ("One report is given each cycle and says no risk when there is none"; Risk & Compliance 5; register contract, guarantee 9).
3. Nobody outside the team approves the report ("The team's report is sent once the team has agreed it by consensus").
4. The team's residual key-person dependency reaches Enterprise risk only through this report, by responsibility ("The residual key-person dependency reaches Enterprise risk only in the team's report"; Risk & Compliance 5).
5. The report names no member and holds no fact about one person; a group too small to hide a person is merged or withheld, with the reason given ("A report names no member"; "A group too small to hide a person is merged or withheld"; Risk & Compliance 7; register contract, guarantee 4).
6. The report is in the team's own terms; the team does not translate it into the enterprise risk taxonomy (register contract, guarantee 2). No scenario.
7. Reporting decides nothing about a risk and changes no budget, plan or TMLU ("Reporting decides nothing and changes no budget, plan or TMLU"; register contract, guarantee 7).
8. An event-driven report keeps its own route and is not carried as the periodic report (mirrors the other teams; L3 for the Product Team). No scenario.
9. The report is sent each quarter, within 15 working days of the quarter's end, and holds: top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes since the last report, and treatments. On the due date the team is reminded; if no report has come 10 working days later, the register marks the team "not reported". The cycle is never a gate on the team's work ("The report is sent each quarter"; third open register P-32, mgmt3-076, The Board, 10 December 2026; Enterprise risk's policy content, draft).
10. No group under 5 is reported; a smaller group is merged or withheld, with the reason sent to Enterprise risk (third open register P-15, bss3-062 and mgmt3-084, The Board, 10 December 2026; the figure guarantee 5 applies). There is no exception for a Management Team of fewer than 5: its people-risk figures are merged into a larger group and withheld if still under 5; role facts and key-person dependency on the CEO and the CTO may still be reported at role level, never saying why a holder is absent or may leave (fourth open register mgmt4-048).
11. A team risk is something that may or may not happen and that, if it happens, would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams. The team states it in its own words under P-32's headings and rates it low, medium or high for likelihood and for harm. It never names or describes one person; key-person risk is reported in aggregate only. A security risk goes through Security policy & risk, not here (fourth open register P-22, bss4-076, The Board, 11 December 2026; one definition shared by every team; draft, not yet in a catalog policy). No scenario.
12. The first report of a quarter stands. A correction goes to Enterprise risk as a note on that report, never as a second report; a new risk goes in the next quarterly report under "changes since the last report", or, if it cannot wait, as a referral of a possible emergency (fourth open register mgmt4-040 option B, with bss4-060). No scenario.

## Error behaviour

Codes marked (exists) are in the Management Team's [`errors.md`](errors.md); the others are new with this contract and are listed in the apply notes for the steward.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The report is to be sent, or read as reported, and the team has not agreed it | `mgmt.not-ready.team-risk-report-not-agreed` | Nothing is sent (guarantee 1) | Puts the draft to the team; if consensus fails, the Management Team's own route (Business Support's coaching, then the CEO or the CTO, then the board of directors) |
| The report is to be agreed and none has been assembled | `mgmt.not-ready.team-risk-report-not-assembled` | Nothing is agreed or sent | Assembles the report from the inputs |
| *Proposed.* A report is asked about and none exists for that cycle | `mgmt.not-found.team-risk-report-not-found` | Nothing is returned; a draft is not returned in its place | Checks which cycle is meant |
| A draft or report names a member or holds a fact about one person, or a group is too small to hide one | `mgmt.not-permitted.fact-identifies-a-person` (exists; "Raised by" to be widened) | Nothing identifying a person is sent (guarantee 5) | Puts the risk as a responsibility without cover; merges or withholds the group, giving the reason |
| The capability is asked to assess, rank, treat or accept a risk, or to change a budget, plan or TMLU | `mgmt.declined.outside-team-risk-reporting` | Nothing changes (guarantee 7) | Enterprise risk for assessment and treatment; the team's consensus for its own decision; the owning capability for a change |
| An event-driven report is put forward to be carried as the periodic report | `mgmt.declined.event-risk-not-carried-in-team-risk-report` | It keeps its own route (guarantee 8) | Sends it by its own route |
| A second report for a cycle already reported is to be sent | `mgmt.declined.team-risk-report-already-received` (exists; raised by the register's `record-risk-report`; "Raised by" widened to this contract, mgmt4-040) | The first report stands (guarantee 12) | Sends a correction as a note on the first report; puts a new risk in the next quarterly report under "changes since the last report", or, if it cannot wait, refers it as a possible emergency |
| *Proposed.* The register cannot take the report because the taxonomy is not defined | `mgmt.undecided.risk-taxonomy-not-defined` (exists; raised by the register) | The report is kept as given | Nothing; the team does not translate |

The row for `mgmt.undecided.team-risk-reporting-cycle-not-defined` was removed: The Board set the cycle (quarterly, within 15 working days of the quarter's end; third open register P-32, mgmt3-076, 10 December 2026; guarantee 9). The row for `mgmt.undecided.team-risk-not-defined` was removed: The Board defined a team risk (fourth open register P-22, 11 December 2026; guarantee 11).

## Rules enforced

- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md): guarantees 1 and 3.
- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md): guarantee 5.
- `mgmt:catalog/contract/enterprise-risk-register`, guarantees 2, 4, 7 and 9: guarantees 2, 5, 6 and 7.
- Steward survey decisions Risk & Compliance 5 and 7: guarantees 2, 4 and 5.

## Related capabilities

Edges in the graph (second confirmation cycle, apply-2).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team risk reporting (`mgmt:capability/team-risk-reporting`) | precedes | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | The register takes the report in at `record-risk-report` (Q-083). Not `triggers`: the register draws risk from every domain and team |
| Key-person dependency management (`mgmt:capability/key-person-dependency-management`) | precedes | Team risk reporting | The residual dependency is an aggregate input (Risk & Compliance 5); mirrors the Product Team's `key-dependency-tracking` `precedes` `team-risk-reporting` (pt-030) |
| Team risk reporting | requires | Consensus decision-making (`mgmt:capability/consensus-decision-making`) | Precondition 3: the team's agreement |

## Links

- Capability entry: [`../capabilities/team-risk-reporting.md`](../capabilities/team-risk-reporting.md)
- Specification: [`../specifications/team-risk-reporting.feature`](../specifications/team-risk-reporting.feature)
- Receiving side: [Enterprise risk register contract](enterprise-risk-register.md)
- The same capability in other teams: [Product Team](../../../product-team/knowledge-catalog/contracts/team-risk-reporting.md), [Business Support Team](../../../business-support/knowledge-catalog/contracts/team-risk-reporting.md), [Technical Team](../../../technical/knowledge-catalog/contracts/team-risk-reporting.md).
- Decisions: steward survey Risk & Compliance 5 and 7; second confirmation cycle, Q-083 and The Board's answer C-14 (10 December 2026).
- Cross-domain contracts: none written. The row "Project management to Enterprise risk" (Q-083) runs between two domains of the Management Team; a cross-domain contract for it is not written here. The row is drawn; its contract waits on `mgmt-risk-compliance` (mgmt5-081).

## Open questions

1. *Settled (third open register P-32, mgmt3-076, The Board, 10 December 2026):* the cycle and the report's content (guarantee 9). They are Enterprise risk's policy content (Risk & Compliance 5) and are not yet in a catalog policy.
2. *Settled (fourth open register P-22, The Board, 11 December 2026):* what a team risk is (guarantee 11). Still open: the enterprise risk taxonomy is not defined (the register's code).
3. *Settled (The Board's role answer R-30, mgmt3-107, 10 December 2026):* the Management Team work coordinator owns team risk reporting; the responsibilities steward and the consensus facilitator contribute.
4. *Settled (fourth open register mgmt4-042 (a)):* the inputs follow P-32's list. "Risks to the team's own work" is the delivery risk; a budget risk is reported under top risks, when there is one; the items the inputs lacked are added, each "when there is one".
5. What comes back from Enterprise risk is the event `mgmt:event/risk-insight-sharing/risk-insight-issued`, emitted by `issue-risk-insight`, with no personal data, on the existing two-way row (fourth open register mgmt4-041). *Settled (fifth open register mgmt5-035):* the consuming operation is `mgmt:operation/team-risk-reporting/record-risk-insight`, the same name in every team. Still open: no contract carries the Management row (mgmt5-081, `mgmt-risk-compliance`), so no `consumes` entry is written yet.
6. Guarantees 6, 8, 11 and 12 have no scenario.
