---
id: bss:catalog/capability/team-risk-reporting
status: accepted
steward: bss:role/bss-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [bss:capability/team-risk-reporting]
sources:
  - ontologies/business-support/domain-models/domain-map.md
  - ontologies/business-support/domain-models/context-map.md
  - ontologies/business-support/domain-models/journey-map.md
  - ontologies/business-support/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - mgmt:catalog/capability/enterprise-risk-register
  - mgmt:catalog/contract/enterprise-risk-register
  - bss:catalog/capability/budget-to-actuals-tracking
  - bss:catalog/capability/responsibility-cover-planning
  - bss:catalog/capability/consensus-decision-making
  - mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report
  - mgmt:catalog/contract/risk-insight-sharing
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-22)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (bss4-060, bss4-061, mgmt4-041)
---

# Team risk reporting

Identifying the risks to the Business Support Team's own delivery and budget and reporting them to the Management Team's enterprise risk owner. It reports; it does not assess, rank or treat the risk for the enterprise, and it changes neither the team's plan nor its budget. In *Reporting the enterprise risk position* it is used at stage 1, "Collection of risk reports from domains and teams".

## Where it sits

Subdomain **Project management**, in the Business Support Team's **Team Management** domain ("Planning and coordinating the team's own work, matching it to members' commitments and tracking progress", Business Support domain map). The subdomain says where the responsibility sits; it does not act. The graph marks the capability's basis as a proposal: the domain map does not name risk reporting in the subdomain.

The graph relates the capability to:

- Enterprise risk, Management Team: "destination of the team's risks for the enterprise risk register".
- Team budget & profit-share allocation, same domain: "source of the team's budget risks".

**The link is now recorded** (third open register, bss3-044): the Management context map has a row from Business Support's Project management to Enterprise risk, and its cross-domain contract is [`mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-bss-project-management-team-risk-report.md). The Business Support context map mirrors it, two-way: "Project management | The team's quarterly risk report, in its own terms, to Enterprise risk; risk insight back" (Management Team table). The Management domain map describes Enterprise risk as drawing risk "from every domain and team", and the Management context map says each domain "reports in its own terms" and Risk & Compliance translates (section 2, ACL in Risk & Compliance). The receiving capability is the Enterprise risk register (`mgmt:capability/enterprise-risk-register`). Security risk keeps its own row, from Security policy & risk.

## Roles

- **Accountable:** Business Support work coordinator (`bss:role/bss-work-coordinator`). "A member answers for what is reported to Management" (graph mode reason).
- **Contributing:** Business Support budget steward (`bss:role/bss-budget-steward`): "The team's budget risks".
- **In `bss:journey/team-risk-reporting`, stage 2:** Business Support consensus steward (`bss:role/bss-consensus-steward`), for the agreement of the team's treatment.
- **On the receiving side:** Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft the risk list from plan and budget data; a member answers for what is reported to Management."

## Starts when

- "A risk review falls due, or a new risk to the team's delivery or budget appears" (`bss:journey/team-risk-reporting`, trigger).
- A reporting period for enterprise risk opens (`mgmt:journey/enterprise-risk-reporting-cycle`, trigger; stage 1).
- A key-person dependency remains after cover has been planned (`bss:journey/key-person-cover-planning`, stage 4, "Reporting of residual dependency risk"). Whether that is reported at all is open (Open questions 5).

The team reports every quarter, within 15 working days of the quarter's end; a reminder is sent on the due date, and a report still missing 10 working days later is shown as "not reported". This never stops the team's work (policy decision P-32, third open register, draft). No separate report goes between quarters: a new risk goes into the next quarterly report under "changes since the last report"; a risk that cannot wait goes to Enterprise risk as a referral of a possible emergency, from [Escalation to Management Team](escalation-to-management-team.md); a security risk goes through Security policy & risk (fourth open register, bss4-060).

## Ends when

The Business Support work coordinator has approved the report and the Management Team has it, in Enterprise risk ("The team's risks are recorded in the enterprise risk register with the team's own treatment noted", `bss:journey/team-risk-reporting`, outcome). Recording, translating, assessing and ranking the risk are the Management Team's work (Enterprise risk register; Risk assessment and treatment).

## Exceptions

Settled by a source:

- **A drafted risk list reports nothing until the Business Support work coordinator approves it** (graph mode; candidate).
- **The team reports in its own terms.** It never has to adopt the enterprise risk taxonomy; the translation is done in Risk & Compliance (Management context map, section 2; [Enterprise risk register contract](../../../management/knowledge-catalog/contracts/enterprise-risk-register.md), guarantee 2).
- **A report holds nothing about one person.** The register records nothing about one person (same contract, guarantee 4, `mgmt.not-permitted.individual-data-in-risk-reporting`). A dependency on a single member is therefore put as a responsibility without cover, never as a named member; whether even that may be reported is open (Open questions 5).
- **Reporting decides nothing for the enterprise.** Recording a risk "decides nothing about it" (same contract, guarantee 7); assessment and treatment against the risk appetite sit in Enterprise risk.
- **Reporting changes neither the plan nor the budget.** The work plan sits in [Team work planning](team-work-planning.md) and the budget in [Operating budget management](operating-budget-management.md); the team's own treatment of a risk is a team decision ([Consensus decision-making](consensus-decision-making.md); `bss:journey/team-risk-reporting`, stage 2).
- **Security risk is not reported here.** It has its own row, from Security policy & risk (Business Support context map, "security risk"); P-22 says the same. Under P-32's heading "security and vendor dependencies" the report carries only a summary line that points to that record, with no vulnerability or assessment detail; it is not a rated P-22 team-risk entry, and "security" has one meaning across the teams' reports (fifth open register, bss5-058 option A, X2).
- **What a team risk is.** Something that may or may not happen and that, if it happens, would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams. The team states it in its own words under P-32's headings and rates it low, medium or high for likelihood and for harm. It never names or describes one person; key-person risk is reported in aggregate only (The Board, P-22, option A, fourth open register, one definition for all four teams). What a report holds is set by headings (P-32): top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes since the last report, and treatments. A quarter with nothing to report still gets a report saying so.
- **Risk insight comes back.** Insight from Enterprise risk on the team's reported risks comes back on the same row and contract, as `mgmt:event/risk-insight-sharing/risk-insight-issued`, and is taken in for the team's own use; it directs nobody (fourth open register, mgmt4-041, bss4-061; [risk insight sharing contract](../../../management/knowledge-catalog/contracts/risk-insight-sharing.md), guarantee 4).

Not settled; each is an open question:

- Whether the team's treatment must be agreed before the report goes (Open questions 4).
- Whether a key-person dependency is reported to the register (Open questions 5).

## Rules it depends on

No catalog policy or invariant governs this capability, and none was written: no domain map, decision or operating-model line states that a team must report its own risks, when, or in what form. What is recorded:

- Management domain map, Enterprise risk: enterprise risk reporting draws risk "from every domain and team". Recorded; no catalog entry.
- Management context map, section 2, "All domains to Risk & Compliance: ACL in Risk & Compliance". A context-map rule; no catalog entry.
- Business Support domain map, Decisions from review, "Who holds the company-wide view of key-person dependency?": "Nobody centrally. Each team manages its own, including the Management, Business Support and Technical Teams." See also the Product Team's [The team manages its own key-person dependency](../../../product-team/knowledge-catalog/policies/team-manages-its-own-key-person-dependency.md).

## Used by

- `mgmt:journey/enterprise-risk-reporting-cycle`, "Reporting the enterprise risk position", stage 1, Collection of risk reports from domains and teams. The specification and contract are written for this journey.
- `bss:journey/team-risk-reporting`, "Reporting the team's own risks", stages 1 (Identification of delivery and budget risks) and 3 (Reporting to the enterprise risk register).
- `bss:journey/key-person-cover-planning`, stage 4, Reporting of residual dependency risk.

## Specification

[`../specifications/team-risk-reporting.feature`](../specifications/team-risk-reporting.feature)

## Contract

[`../contracts/team-risk-reporting.md`](../contracts/team-risk-reporting.md) (draft). Cross-domain contract: [`mgmt:catalog/contract/enterprise-risk-to-bss-project-management-team-risk-report`](../../../management/knowledge-catalog/contracts/enterprise-risk-to-bss-project-management-team-risk-report.md) (bss3-044).

## Personal data

None is needed, and none may be reported (Exceptions). The plan and budget data a risk list is drafted from can concern members' commitments; those stay in the team's own records, in Project management, Responsibilities & TMLUs and Team budget & profit-share allocation, never in this repository. In a small team a responsibility without cover may point to one member even when nobody is named; how that is handled is not recorded (Open questions 5).

No law is stated here.

## Open questions

1. **Settled (bss3-044):** the row from Project management to Enterprise risk is in both teams' context maps, two-way, with its cross-domain contract.
2. Settled; no longer open: what a team risk is and how it is rated (The Board, P-22, option A, fourth open register). The enterprise risk taxonomy is still not defined (gap, `mgmt:journey/enterprise-risk-reporting-cycle`, stage 2); the team does not translate into it.
3. Settled; no longer open: quarterly, within 15 working days of the quarter's end, with a reminder and a "not reported" mark, and a report even when there is no risk (P-32); no separate report between quarters (bss4-060). Settled: P-32's heading "security and vendor dependencies" holds only a summary line pointing to the Security policy & risk record (fifth open register, bss5-058, C19).
4. **Whether the team's own treatment is agreed by consensus before the report goes** (`bss:journey/team-risk-reporting`, stage 2 before stage 3), or the report may go without it; and whether the report itself needs the team's consensus beyond the Work coordinator's approval. The graph has one member answer for what is reported.
5. **Whether a residual key-person dependency is reported to the enterprise risk register** (`bss:journey/key-person-cover-planning`, stage 4), given the decision that nobody holds the company-wide view of key-person dependency and each team manages its own; and how it is put without pointing to a member.
6. **Budget risk and the budget steward.** The graph has the budget steward contribute the team's budget risks, and Budget-to-actuals tracking is used at the same journey stage. Whether a divergence found in tracking is by itself a risk to report is not recorded (`bss.undecided.own-spend-divergence-not-defined`).
7. **Service-level risk.** The team's delivery is the services other teams use. Whether a risk to a published service level is reported here or from Service Management is not recorded. Needs agreement from `bss-service-management`.
8. Settled; no longer open: risk insight comes back on the two-way row (bss3-044, C-14) as `mgmt:event/risk-insight-sharing/risk-insight-issued`, taken in by `record-risk-insight` (fourth open register, mgmt4-041, bss4-061).
9. **Role question, parked:** who holds the Business Support work coordinator role, and whether drafting and approval may be the same holder, is for the Management domain map's open questions.
