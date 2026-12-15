---
id: tech:catalog/capability/team-risk-reporting
status: accepted
steward: tech:role/work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [tech:capability/team-risk-reporting]
sources:
  - ontologies/technical/domain-models/domain-map.md (Team Management; Project management; Team budget & profit-share allocation)
  - ontologies/technical/domain-models/context-map.md (Management Team rows; domain coupling, Team Management shared model)
  - ontologies/technical/domain-models/journey-map.md (Reporting the team's own risks; Tracking spend against the budget; Planning the team's work for a mandatory cross-team change; Restoring a breached sandbox isolation)
  - ontologies/technical/domain-models/role-map.md
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk)
  - ontologies/management/domain-models/context-map.md (Technical Team, Enterprise risk; section 2, "All domains to Risk & Compliance")
  - ontologies/management/domain-models/journey-map.md (Reporting the enterprise risk position)
  - mgmt:catalog/contract/enterprise-risk-register
  - tech:catalog/capability/technical-risk-reporting
  - ontologies/technical/knowledge-graph/graph.yaml (capability, roles and journeys)
  - ontologies/technical/domain-models/decisions-steward-survey.md (Team Management 14)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-068)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (16)
---

# Team risk reporting

Identifies the risks to the Technical Team's own work, commitments and budget and reports them to the Management Team. It reports; it does not assess, rank, treat or accept a risk, and it changes no work plan, no TMLU and no budget.

## Where it sits

Subdomain **Project management**, in the Technical Team's **Team Management** domain. The subdomain says where the responsibility sits; it does not act.

The graph relates the capability to:

- the Management Team's **Enterprise risk** subdomain ("destination of the team's delivery and financial risk");
- the Technical Team's **Team budget & profit-share allocation** subdomain ("source of budget risk"), in the same domain, where subdomains may share a model (Technical context map, Team Management: "Member, responsibility, commitment, work item, decision").

The Management domain map describes Enterprise risk as "drawing delivery, financial, technical, security and aggregate people risk from every domain and team". The Technical context map carries the report on the row "One approved risk report per cycle ("no risk" when there is none), with residual key-person dependency and continuity input; risk insight back" (Project management, two-way). A separate row from the Technical Team into Enterprise risk is "Architecture decision practice (ADRs) | technical risk | Out to the team" (Technical context map), mirrored as "Technical Team | Enterprise risk | Technical risk (security is Business Support's; each product runs and owns its own reliability) | Into the Management Team" (Management context map). That row belongs to a different capability, Technical risk reporting (`tech:capability/technical-risk-reporting`). The receiving capability in the journeys is the Enterprise risk register (`mgmt:capability/enterprise-risk-register`, candidate), for which no cross-domain contract is written yet (Open questions 1).

## Roles

- **Accountable:** Work coordinator (`tech:role/work-coordinator`), "accountable for what Management is told" (graph mode reason).
- **Contributing:** Team budget steward (`tech:role/team-budget-steward`): "Identification of budget and financial risk".
- **On the receiving side:** Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate, from the graph: mode **AI-led and human-approved**; provider **in-house**. Reason given there: "AI can draft the risk report from plans, commitments and budget data; a role holder is accountable for what Management is told."

## Starts when

- "A reporting period for enterprise risk opens" (`mgmt:journey/enterprise-risk-reporting-cycle`, trigger; stage 1, "Collection of risk reports from domains and teams", which names the Technical Team's Work coordinator and Reference architect).
- "A risk reporting point falls due, or a new risk to the team's work or budget appears" (`tech:journey/team-risk-reporting`, trigger).

Whether the capability reports at each enterprise reporting period, on each new risk as it appears, or both, and what a reporting point is, is not recorded (Open questions 3).

## Ends when

The Work coordinator has approved the report and the Management Team has it, in Enterprise risk (graph description and mode reason; `tech:journey/team-risk-reporting`, stage 2, "Report to Enterprise risk"). What follows is other capabilities' work: the register takes the report in and translates it (`mgmt:capability/enterprise-risk-register`); treatments are agreed (`mgmt:capability/risk-assessment-and-treatment` with `tech:capability/consensus-decision-making`, `tech:journey/team-risk-reporting`, stage 3) and reflected in the team's plans (`tech:capability/team-work-planning`, stage 4).

## Exceptions

Settled by a domain map, the graph or an existing catalog contract:

- **A drafted report reports nothing until the Work coordinator approves it** (graph mode; candidate).
- **The team reports in its own terms.** Translation into the enterprise risk taxonomy is done in Risk & Compliance, not by the reporting team (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 2; Management context map, section 2, "ACL in Risk & Compliance").
- **Reporting agrees no treatment and changes no plan.** Agreement of treatments and their reflection in the team's plans are later stages using other capabilities (`tech:journey/team-risk-reporting`, stages 3 and 4; candidate).
- **Technical risk found in architecture decisions is not reported here.** It sits in Architecture decision practice (ADRs), with its own accountable role and its own context-map row (`tech:catalog/capability/technical-risk-reporting`).
- **Nothing about one person goes into the register.** The Enterprise risk register records nothing about one person (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 4), so a report that names a member is not taken in as given. *Proposed shape:* the report names the work, the commitment or the budget line at risk, never a member.
- *Settled (open register tech-068, 9 December 2026):* the team agrees its risk report by consensus before it is sent to Enterprise risk, one approved report per cycle (the agreed report says so where there is no risk); "the team's own rules" in Risk & Compliance 5 is read as the Technical Team's consensus (Open questions 4).

Not settled; each is an open question:

- No cross-domain contract yet for the report the context-map row carries (Open questions 1).
- What a risk to the team's work, commitments or budget is, and how it is described (Open questions 2).
- When reporting happens (Open questions 3). A report is given each cycle and says "no risk" when there is none (Risk & Compliance 5).
- Risks that other journeys bring here: a breached sandbox isolation, a budget that diverges (Open questions 5). A gap that remains after Team work planning has replanned for something the plan cannot meet in time is reported here (Technical decisions from the steward survey, Team Management 14).

## Rules it depends on

No catalog policy or invariant governs this capability, and none was written: no domain map, decision or operating-model line states that the Technical Team must report its own risks, when, or in what form. What is recorded:

- Management domain map, Enterprise risk: enterprise risk reporting draws delivery and financial risk "from every domain and team". Recorded; no catalog entry.
- Management context map, section 2, "All domains → Risk & Compliance | ACL in Risk & Compliance": each reporter reports in its own terms. A context-map design line written for the Management Team's own domains; the register's contract extends it to teams (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 2; draft).

## Used by

- `mgmt:journey/enterprise-risk-reporting-cycle`, "Reporting the enterprise risk position", stage 1, Collection of risk reports from domains and teams. The specification and contract are written for this journey.
- Also, in the graph, not taken through phase 5 here: `tech:journey/team-risk-reporting` (stages 1 and 2), `tech:journey/budget-tracking-and-adjustment` (stage 4, "Reporting of budget risk"), `tech:journey/mandatory-change-work-planning` (stage 4, "Tracking to the fixed date and risk reporting") and `tech:journey/sandbox-isolation-breach` (stage 3, "Report to security and risk").

## Specification

[`../specifications/team-risk-reporting.feature`](../specifications/team-risk-reporting.feature)

## Contract

[`../contracts/team-risk-reporting.md`](../contracts/team-risk-reporting.md) (draft). No cross-domain contract is written yet for the context-map row that carries the report (Open questions 1).

## Personal data

None is needed in a report. The facts the report is drafted from can be about an identified member: a commitment is one member's TMLU commitment, and a dependency on a single member is a fact about that member. Those facts are held where the work sits, in Project management and in the team's own TMLU records in Responsibilities & TMLUs, never in this repository; the report itself names no member (*Proposed*, resting on the register's guarantee 4).

No law is stated here.

## Open questions

1. *Narrowed (open register tech-068; open register 2, confirmation 16):* the Technical context map now has the row "One approved risk report per cycle ("no risk" when there is none), with residual key-person dependency and continuity input" from Project management to the Management Team, so `tech.undecided.team-risk-report-link-not-agreed` is no longer used. Left as work: no cross-domain contract is written for the report. Whether the Management map's side and `mgmt.undecided.risk-report-link-not-agreed` follow is the Management Team's.
2. **What a team risk is, and how it is described.** No definition of a delivery, commitment or budget risk is recorded, and "the enterprise risk taxonomy itself is not yet defined" (gap, `mgmt:journey/enterprise-risk-reporting-cycle`, stage 2). No rating scale is set. *Settled as draft (The Board, P-22, fourth open register):* one definition for every team: something that may or may not happen and that, if it happens, would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams; stated in the team's own words under P-32's headings and rated low, medium or high for likelihood and for harm.
3. **When reporting happens**: at each enterprise risk reporting period, at a reporting point of the team's own, on each new risk, or all of these. *Closed in part (Risk & Compliance 5):* one approved report is given each cycle, saying "no risk" when there is none, and carrying the team's residual key-person dependency and continuity input. *Draft (P-32, open register 3; P-40, fourth open register):* quarterly, sent within 15 working days of quarter end; the Consensus facilitator records the team's consensus and the Work coordinator sends it. Whether a new risk between quarters is reported on its own is not stated for the Technical Team.
4. *Closed (open register tech-068, 9 December 2026):* the Technical Team agrees its risk report by consensus before it is sent to Enterprise risk, one approved report per cycle; the Work coordinator's approval of the draft stays as the step that puts the report to the team. The graph makes one role accountable for what Management is told; the team decides by consensus (domain map, Consensus decisions & escalation).
5. **What the other journeys ask of this capability.** `tech:journey/sandbox-isolation-breach`, stage 3, names Business Support's roles only and reports "to security and risk"; security risk is Business Support's to report (Technical domain map, scope decision "Security, identity & compliance"). Whether a breach of sandbox isolation is also a team risk reported here is not recorded. Needs agreement from `tech-experimentation-innovation` and `bss-data-management-security`.
6. *Closed (Team Management 14, 7 December 2026):* when the method or tooling work for a mandatory change cannot be ready, Team work planning tells Shared services management at once, which decides what gives way; a gap that remains after replanning in other work is reported here. The notice is sent by CI/CD practices & pipeline tooling or Technology portability & migration methods (open register 3, mgmt3-040 option B; fourth open register, tech4-031).
7. **The line between this capability and Technical risk reporting.** Two capabilities, two accountable roles (Work coordinator, Reference architect), one destination. `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1, names both the Work coordinator and the Reference architect for the Technical Team. Whether the team sends one report or two is not recorded. Role question, parked in the Management domain map's open questions.
8. **People risk in the team.** A dependency on a single member is a delivery risk; aggregate people risk is reported by the Management Team's Organizational well-being (`mgmt:capability/aggregate-people-risk-reporting`). Whether a dependency without cover is reported here, and in what form, is not recorded.
9. **What comes back.** `mgmt:journey/enterprise-risk-reporting-cycle`, stage 6, returns risk insight to the reporting teams; no context-map row carries it to the Technical Team's Project management, and how an agreed treatment reaches the team's plans rests on a candidate journey only. *Narrowed (fourth open register, mgmt4-041):* the insight is the event `mgmt:event/risk-insight-sharing/risk-insight-issued`; the tool design names `receive-risk-insight` to take it in (a Proposal); the row and its contract are still missing on the Technical side.
10. **Whether the Team budget steward approves the financial part.** The graph gives the role a contributing part only.
