---
id: pt:catalog/contract/team-risk-reporting
status: accepted
steward: pt:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: pt:capability/team-risk-reporting
graph_nodes: [pt:capability/team-risk-reporting]
sources:
  - pt:catalog/capability/team-risk-reporting
  - pt:catalog/specification/team-risk-reporting
  - mgmt:catalog/contract/enterprise-risk-register
  - pt:catalog/contract/financial-risk-reporting
  - pt:catalog/contract/team-vendor-exit-planning
  - pt:catalog/invariant/consensus-not-voting
  - pt:catalog/policy/team-manages-its-own-key-person-dependency
  - ontologies/product-team/domain-models/domain-map.md
  - ontologies/product-team/domain-models/context-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-028)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-030)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-031)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-038)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-005)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-017)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-036)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-22, P-40)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-041)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-044, pt5-066, bss5-058, X2; mgmt5-035)
  - ontologies/management/domain-models/reviews/open-register-5/apply/mgmt-risk-compliance.md (mgmt5-081, pt5-022)
  - mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report
---

# Team risk reporting: capability contract

Promises the Management Team that what reaches Enterprise risk as the Product Team's risk report has been agreed by the team's own consensus, is in the team's own terms, is one report per cycle and names no member; and promises the team's members that reporting decides nothing about a risk and changes no budget, plan or TMLU. It sits in **Project management** (Product Team, Management domain). The grouping of inputs and outputs is *Proposed*.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| The team's financial risks | The approved financial risk report (`pt:capability/financial-risk-reporting`; L3). It stands on the approval of the Team finance steward alone, with no separate consensus on the input (pt-028) | Team budget & P&L (context-map row to Project management, pt-031); Team finance steward | no | when there is one |
| The team's delivery risk | A periodic delivery-risk input from `pt:capability/release-planning-and-rollback`, which `precedes` this capability (pt-029; open register 2, pt2-036); an event keeps its own route. Received by the Work coordinator at stage 7 of `pt:journey/production-release`, "Periodic delivery-risk input to the team's risk report"; Enterprise risk receives delivery risk only through this report, and the DevOps row straight to Enterprise risk is removed (open register 2, Q-135 and Q-078; The Board's answer C-25, 10 December 2026) | DevOps, by the Product Team context-map row DevOps to Project management, "Periodic delivery risk (from release planning and rollback), an input to the team's risk report" (open register 2, pt2-017) | no | when there is one |
| The team's AI-agent risk | A periodic AI-agent-risk input from `pt:capability/production-ai-agent-oversight`, which `precedes` this capability (pt-029; open register 2, pt2-036); an AI-agent incident keeps its own route | SRE, by the row SRE to Project management (pt-029) | no | when there is one |
| The team's own vendor risk result | The supplier risk result the team made and keeps for its own vendors, including exit planning (`pt:capability/team-vendor-management`, `pt:capability/team-vendor-exit-planning`; open point 2). In `pt:journey/team-vendor-exit` it is stage 5, "Input to the team's risk report", which no longer uses `mgmt:capability/supplier-risk-and-exit-planning` (open register 2, pt2-005) | Purchasing & outside services; Team purchasing coordinator | no | when the team has vendors |
| The residual key-person dependency and continuity input | Where the product rests on a single holder, as aggregates with no personal data (`pt:capability/key-dependency-tracking`; Risk & Compliance 5; pt-030) | Product succession & continuity (Product Evolution), by a row to Project management | Open: may point to one member in a small team; never reported as a named member | when there is one |
| A reporting cycle | That a reporting cycle for enterprise risk has opened: one report each quarter, sent within 15 working days of quarter end (P-32; P-40, The Board, 11 December 2026). An input fact, not a request to approve | Enterprise risk (Management Team), on the two-way row Project management to Enterprise risk (Product Team context map, "The team's one approved risk report per cycle ...; risk insight back") | no | always |
| Risk insight back | Enterprise risk's insight on the reported risks, event `mgmt:event/risk-insight-sharing/risk-insight-issued`, emitted by `issue-risk-insight`; no personal data (fourth open register, mgmt4-041). Taken in by `pt:operation/team-risk-reporting/record-risk-insight` (fifth open register, pt5-066 and mgmt5-035), under `mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report` (mgmt5-081) | Enterprise risk, on the same row | no | when Enterprise risk issues it |
| The team's agreement | That the team has agreed the report by consensus (`pt:capability/consensus-decision-making`) | Consensus decisions & escalation | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| A drafted team risk report, awaiting the team's agreement | The risks found for the cycle, from the inputs; it reports nothing | The team (Work coordinator puts it to the team) | no |
| The team risk report | The one agreed report for the cycle, in the team's own terms, saying it comes from the Product Team, or saying "no risk" | Enterprise risk (Management Team), taken up in `mgmt:capability/enterprise-risk-register`; sent as `pt:event/team-risk-reporting/team-risk-report-handed-over` under `mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report` (mgmt5-081) | no |
| That nothing was sent | That no agreed report exists | Whoever asked | no |
| The risk insight, as received | Enterprise risk's insight, kept for the team's next report and its own treatment of risks; not an instruction (pt5-066) | Project management (Work coordinator) | no |

## Preconditions

1. A reporting cycle for enterprise risk has opened (specification, first scenario).
2. A team risk report has been assembled from the inputs, or the team has found no risk (scenarios 1 and 3).
3. The team has agreed the report by consensus (scenario 2; [`consensus-not-voting`](../invariants/consensus-not-voting.md)).

## Guarantees

1. Nothing is sent to Enterprise risk until the team has agreed the report by consensus; a draft reports nothing ("A drafted report reports nothing until the team has agreed it").
2. One report is sent for each cycle, and it says "no risk" when there is none ("One report is given each cycle and says no risk when there is none"; Risk & Compliance 5).
3. Nobody outside the team approves the report, including the vendor risk result in it ("A team vendor's risk result is an input and is approved by nobody outside the team"; open point 2).
4. The financial risks reach Enterprise risk only through this report, not on their own ("The financial risks reach Enterprise risk only through the team's report"; L3).
5. An event-driven report (customer data loss, emergency referral, an AI-agent incident) keeps its own route and is not replaced by this report ("An event-driven report keeps its own route"; L3).
6. The report is in the team's own terms; the team does not translate it into the enterprise risk taxonomy (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 2).
7. The report names no member and holds no fact about one person ("A report names no member"; same contract, guarantee 4; Risk & Compliance 5).
8. Reporting decides nothing about a risk and changes no budget, plan or TMLU ("Reporting decides nothing and changes no budget, plan or TMLU"; same contract, guarantee 7).
9. A team risk is something that may or may not happen and that, if it happens, would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams. The team states each in its own words under P-32's headings and rates it low, medium or high for likelihood and for harm; key-person risk is reported in aggregate only; a security risk goes through Security policy & risk, not here (P-22, The Board, 11 December 2026, asked as bss4-076 and applied here as the one shared definition). No scenario.
10. One report is sent each quarter, within 15 working days of quarter end; the team's consensus on it is recorded by the Consensus facilitator and the Work coordinator sends it (P-40, The Board, 11 December 2026; P-32; R-26, R-34). No scenario.
11. "Security" has one meaning in the report. A security risk is assessed through Security policy & risk (guarantee 9 stands). P-32's heading "security and vendor dependencies" holds a summary line that points to that record, with no vulnerability or assessment detail; it is not a rated team-risk entry under P-22 (fifth open register, bss5-058 and X2, option A, settled by consent, 11 December 2026). No scenario.
12. The Product Team sends only the quarterly report. A new risk found between quarters goes into the next report under "changes since the last report"; if it cannot wait, it goes as an emergency referral by its own route (guarantee 5). There is no separate report between quarters (fifth open register, pt5-044, option B, settled by consent, 11 December 2026). No scenario.
13. Risk insight from Enterprise risk is recorded as received, for the team's own use. It approves nothing and changes no budget, plan or TMLU; what the team does with it is the team's own decision (fifth open register, pt5-066, option A). No scenario.

## Error behaviour

All codes are new with this contract and are reported for the Product Team's `errors.md`.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| The report is to be sent, or read as reported, and the team has not agreed it | `pt.not-ready.team-risk-report-not-agreed` | Nothing is sent (guarantee 1) | Puts the draft to the team; if consensus fails, the Product Team's escalation route |
| The report is to be agreed and none has been assembled | `pt.not-ready.team-risk-report-not-assembled` | Nothing is agreed or sent | Assembles the report from the inputs |
| A report is asked about and none exists | `pt.not-found.team-risk-report-not-found` | Nothing is returned; a draft is not returned in its place | Checks which cycle is meant |
| A draft or report names a member or holds a fact about one person | `pt.not-permitted.member-named-in-team-risk-report` | Nothing about the person is sent (guarantee 7) | Puts the risk as a responsibility or piece of work, without the member |
| The capability is asked to assess, rank, treat or accept a risk, or to change a budget, plan or TMLU | `pt.declined.outside-team-risk-reporting` | Nothing changes (guarantee 8) | Enterprise risk for assessment; the team's consensus for its own treatment; the owning capability for a change |
| An event-driven report is put forward to be carried as the periodic report | `pt.declined.event-risk-not-carried-in-team-risk-report` | It keeps its own route (guarantee 5) | Sends it by its own route |
| *Proposed.* The register cannot take the report because the taxonomy is not defined | `mgmt.undecided.risk-taxonomy-not-defined` (exists; raised by the register) | The report is kept as given | Nothing; the team does not translate |

The row for `pt.undecided.team-risk-not-defined` was removed on 11 December 2026: P-22 defines a team risk (guarantee 9) and P-32 sets what the report holds. The row for `pt.undecided.team-risk-reporting-cycle-not-defined` was removed on 11 December 2026 (fifth open register, stage 2): the cycle is stated in `mgmt:catalog/capability/enterprise-risk-register` and its contract (guarantee 13), so the condition of pt5-022 is met; retiring the code is the Product Team steward's.

## Rules enforced

- [Consensus, not voting](../invariants/consensus-not-voting.md): guarantee 1.
- `mgmt:catalog/contract/enterprise-risk-register`, guarantees 2, 4 and 7: guarantees 6, 7 and 8.
- Management decisions steward survey, Risk & Compliance 5: guarantees 2 and 7.
- Leftover decision L3 and open point 2 (9 December 2026): guarantees 3, 4 and 5.
- `pt:catalog/policy/team-manages-its-own-key-person-dependency`: the Inputs row on the residual key-person dependency; guarantee 7.

## Related capabilities

All in the graph.

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Team risk reporting (`pt:capability/team-risk-reporting`) | precedes | Enterprise risk register (`mgmt:capability/enterprise-risk-register`) | Stage 1 before stage 2 of `mgmt:journey/enterprise-risk-reporting-cycle`; the register takes the report in |
| Financial risk reporting (`pt:capability/financial-risk-reporting`) | precedes | Team risk reporting | Its approved report is an input (L3); its edges to `mgmt:subdomain/enterprise-risk` and `mgmt:capability/enterprise-risk-register` are removed (pt-032) |
| Team vendor exit planning (`pt:capability/team-vendor-exit-planning`) | precedes | Team risk reporting | The vendor risk result is an input (open point 2) |
| Team vendor management (`pt:capability/team-vendor-management`) | precedes | Team risk reporting | The team's own vendor risk result is an input (open point 2) |
| Key dependency tracking (`pt:capability/key-dependency-tracking`) | precedes | Team risk reporting | The residual key-person dependency is an aggregate input (pt-030) |
| Release planning and rollback (`pt:capability/release-planning-and-rollback`) | precedes | Team risk reporting | An input to the team's risk report: the periodic delivery risk, where deployment risk is weighed (pt-029; open register 2, pt2-036). Not `triggers`: an event keeps its own route |
| Production AI agent oversight (`pt:capability/production-ai-agent-oversight`) | precedes | Team risk reporting | An input to the team's risk report: the periodic AI-agent risk (pt-029; open register 2, pt2-036). Not `triggers`: an AI-agent incident keeps its own route |
| Team risk reporting | requires | Consensus decision-making (`pt:capability/consensus-decision-making`) | The team's agreement is a precondition |

## Links

- Capability entry: [`../capabilities/team-risk-reporting.md`](../capabilities/team-risk-reporting.md)
- Specification: [`../specifications/team-risk-reporting.feature`](../specifications/team-risk-reporting.feature)
- Receiving side: [Enterprise risk register contract](../../../management/knowledge-catalog/contracts/enterprise-risk-register.md)
- Decisions: Management decisions steward survey, Risk & Compliance 5; leftovers `OUTCOME.md` (L3).
- Cross-domain contract: [`mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-pt-project-management-team-risk-report.md), for the two-way row Project management to Enterprise risk (the report out; risk insight back), written by `mgmt-risk-compliance` (fifth open register, mgmt5-081). Its proposed event id `pt:event/team-risk-reporting/team-risk-report-handed-over` is adopted in the tool design.

## Open questions

1. Set by The Board (P-32, third open register, 10 December 2026; Enterprise risk's policy content, draft, from mgmt3-076): the report is quarterly, due within 15 working days of quarter end, and holds top risks, AI-agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes and treatments. A reminder comes on the due date; after 10 more working days the register marks "not reported". It is never a gate on work. `pt.undecided.team-risk-reporting-cycle-not-defined` is no longer cited here: the cycle is stated in `mgmt:catalog/capability/enterprise-risk-register` and its contract (guarantee 13), so the condition of pt5-022 is met (fifth open register, stage 2); retiring the code is the steward's. The reminder and "not reported" marking are the register's, not this capability's.
2. Settled (P-22, The Board, 11 December 2026): what a team risk is (guarantee 9). Applied here as "one shared definition"; it was asked as bss4-076, so the Product Team's use of it is for `mgmt-risk-compliance` to confirm. How P-22's security route and P-32's "security" heading fit is settled by guarantee 11 (fifth open register, bss5-058, X2). The enterprise risk taxonomy is still not defined.
3. Settled (R-34, The Board's choice; R-26, 10 December 2026): the Consensus facilitator records the team's consensus on the report, and the Work coordinator sends it (SRE contributes for AI-agent risk). No new role.
4. Closed (pt-029): delivery risk and AI-agent risk join the periodic report; what the report holds stays Enterprise risk's policy content (mgmt-103). Closed (open register 2, pt2-017 and pt2-036): delivery risk comes from `pt:capability/release-planning-and-rollback` by a new row DevOps to Project management, and both inputs reach this capability by `precedes` edges.
5. Settled (fourth open register, mgmt4-041; fifth open register, pt5-066 and mgmt5-035): risk insight comes back as `mgmt:event/risk-insight-sharing/risk-insight-issued` on the existing two-way row, and `pt:operation/team-risk-reporting/record-risk-insight` takes it in; the Work coordinator is accountable (guarantee 13). The row's cross-domain contract is now written (`mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report`, mgmt5-081), and the tool design has the `consumes` entry.
6. Closed (pt-030): Key dependency tracking `precedes` this capability.
7. Realization (pt-038): see the tool design; a proposal, not a decision.
8. Settled (fifth open register, pt5-044, option B, 11 December 2026): a new risk between quarters goes into the next quarterly report under "changes since the last report", or, if it cannot wait, as an emergency referral (guarantee 12), as for Business Support (bss4-060).
