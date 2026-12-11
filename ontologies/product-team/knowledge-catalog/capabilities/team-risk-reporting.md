---
id: pt:catalog/capability/team-risk-reporting
status: draft
steward: TBD
version: 0.1.0
graph_nodes: [pt:capability/team-risk-reporting]
sources:
  - ontologies/product-team/domain-models/domain-map.md (Management, Project management; Decisions from review)
  - ontologies/product-team/domain-models/context-map.md (Purchasing & outside services to the Management Team)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk)
  - ontologies/management/domain-models/context-map.md (section 2, "All domains to Risk & Compliance"; Team Management to Enterprise risk)
  - ontologies/management/domain-models/journey-map.md (Reporting the enterprise risk position, stage 1)
  - mgmt:catalog/contract/enterprise-risk-register
  - bss:catalog/capability/team-risk-reporting
  - tech:catalog/capability/team-risk-reporting
  - pt:catalog/capability/financial-risk-reporting
  - pt:catalog/capability/team-vendor-management
  - pt:catalog/capability/team-vendor-exit-planning
  - pt:catalog/capability/key-dependency-tracking
  - pt:catalog/capability/consensus-decision-making
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-028)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-030)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-031)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-032)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-038)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-061)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-005)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-017)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (pt2-036)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (pt5-044, pt5-066, bss5-058, X2; mgmt5-035)
---

# Team risk reporting

Assembling the Product Team's one risk report for each reporting cycle ("no risk" when there is none), agreeing it by the team's own consensus and sending it to the Management Team's Enterprise risk register. It reports; it does not assess, rank, treat or accept a risk for the enterprise, and it changes no budget, plan or TMLU. Candidate capability, added by the leftover decision L3 (9 December 2026); nothing here is agreed until its steward approves it.

## Where it sits

Subdomain **Project management** (`pt:subdomain/project-management`), in the Product Team's **Management** domain, as in the Business Support and Technical Teams (L3). The subdomain says where the responsibility sits; it does not act. The Product Team domain map's description of Project management does not yet mention risk reporting; L3 asks that it does (domain map, for the knowledge steward).

## Inputs and what stays outside

The report is assembled from what the team's other capabilities already hold:

- **Financial risks** from Financial risk reporting (`pt:capability/financial-risk-reporting`, Finance), which `precedes` this capability. The financial-risk input stands on the approval of the Team finance steward (`pt:role/team-finance-steward`) alone, with no separate consensus on the input; the team's consensus approves the whole report (open register, pt-028). It no longer goes to Enterprise risk on its own (L3); Financial risk reporting's `relates_to` edge to Enterprise risk and its `precedes` edge to `mgmt:capability/enterprise-risk-register` are removed (pt-032). Product Team context-map row Team budget & P&L to Project management, "financial risk report, an input to the team's risk report" (pt-031).
- **The team's own vendor risk result** from Purchasing & outside services (`pt:capability/team-vendor-management`, `pt:capability/team-vendor-exit-planning`). The team makes and keeps its own result; nobody outside the team approves it (open point 2). This becomes an internal input; the Management map's row is unchanged (L3).
- **The residual key-person dependency and continuity input** (`pt:capability/key-dependency-tracking`), as aggregates naming no member and no personal data (Risk & Compliance 5). `pt:capability/key-dependency-tracking` `precedes` this capability, and a row Product succession & continuity to Project management carries the residual key-person dependency (open register, pt-030).
- **Delivery risk and AI-agent risk** as periodic inputs (open register, pt-029): delivery risk from `pt:capability/release-planning-and-rollback` in DevOps, where deployment risk is weighed, by a new Product Team context-map row DevOps to Project management, "Periodic delivery risk (from release planning and rollback), an input to the team's risk report" (open register 2, pt2-017); and AI-agent risk from `pt:capability/production-ai-agent-oversight` in SRE, by the row SRE to Project management. Both capabilities `precede` this one, as inputs to the team's risk report (open register 2, pt2-036). What the periodic report holds is Enterprise risk's policy content (mgmt-103) and no list of risks is fixed here.

**Event-driven reports keep their own routes** to Enterprise risk (customer data loss, emergency referral, an AI-agent incident); only the periodic inputs above move into the team report (L3, notes; pt-029).

## Roles

Candidates from the graph; none is agreed. Which role holds the report is parked in the Management domain map's open questions.

- **Accountable:** Work coordinator (`pt:role/work-coordinator`): assembles the report and records the team's consensus. The role has no project-manager authority.
- **Contributing:** Team finance steward (`pt:role/team-finance-steward`, financial risks); Team purchasing coordinator (`pt:role/team-purchasing-coordinator`, vendor risk result); Consensus facilitator (`pt:role/consensus-facilitator`, the team's agreement).
- **On the receiving side:** Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).

## How it is done

Candidate: mode **AI-led and human-approved**; provider **in-house**. AI gathers the inputs and drafts the report; the team approves it by consensus before anything is sent. Nobody outside the team approves it.

## Starts when

A reporting cycle for enterprise risk opens (`mgmt:journey/enterprise-risk-reporting-cycle`, trigger; stage 1, "Collection of risk reports from domains and teams"). The cycle's length is Enterprise risk's policy content (L3): one report each quarter, sent within 15 working days of quarter end (P-32; P-40).

## Ends when

The team has agreed the report by consensus and it has been sent to the Enterprise risk register (`mgmt:capability/enterprise-risk-register`). Recording, translating, assessing and ranking the risk are the Management Team's work.

## Exceptions

- **A drafted report reports nothing until the team has agreed it** by consensus ([`consensus-not-voting`](../invariants/consensus-not-voting.md)). If consensus fails, the matter goes the Product Team route (Consensus decisions & escalation); nothing is sent meanwhile.
- **One report per cycle, "no risk" when there is none** (Risk & Compliance 5; L3).
- **The team reports in its own terms**; translation into the enterprise risk taxonomy is done in Risk & Compliance (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 2).
- **A report names no member** and holds no fact about one person (same contract, guarantee 4). A key-person dependency is put as a responsibility or a piece of work without cover.
- **Reporting decides nothing**: it is no assessment against the risk appetite, and it changes no budget, plan or TMLU.
- **An event-driven report is not carried here**; it keeps its own route.

## Rules it depends on

No catalog policy governs this capability. Recorded: [Consensus, not voting](../invariants/consensus-not-voting.md); [The team manages its own key-person dependency](../policies/team-manages-its-own-key-person-dependency.md); the decision of 9 December 2026 on a team vendor's risk (open point 2) and L3. No law is stated here.

## Used by

`mgmt:journey/enterprise-risk-reporting-cycle`, stage 1; `pt:journey/financial-risk-reporting` stage 4; and `pt:journey/team-vendor-exit` stage 5, "Input to the team's risk report", which no longer uses `mgmt:capability/supplier-risk-and-exit-planning`: the team's own vendor risk reaches Enterprise risk only inside this report (open register 2, pt2-005; leftover L3).

## Specification

[`../specifications/team-risk-reporting.feature`](../specifications/team-risk-reporting.feature)

## Contract

[`../contracts/team-risk-reporting.md`](../contracts/team-risk-reporting.md) (draft)

## Personal data

None is reported. Key-person dependency and continuity inputs can point to one member where a team is small; they stay in the team's own records and enter the report only as aggregates (Risk & Compliance 5). No personal data is stored in this repository.

## Open questions

1. **Settled: cycle and content of the report** (P-32, third open register; confirmed by P-40, The Board, 11 December 2026): one report each quarter, within 15 working days of quarter end. They are Enterprise risk's policy content; the open code retires once Enterprise risk's policy entry states P-32.
2. **Settled: what a team risk is** (P-22, The Board, 11 December 2026): something that may or may not happen and that would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams; stated in the team's own words under P-32's headings and rated low, medium or high for likelihood and for harm. "Security" has one meaning: a security risk is assessed through Security policy & risk, and P-32's heading "security and vendor dependencies" holds only a summary line pointing to that record, not a rated team-risk entry (fifth open register, bss5-058 and X2, option A). The enterprise risk taxonomy is still not defined.
3. **The context-map row** from the Product Team's Project management to Enterprise risk is drawn two-way (L3); its cross-domain contract is `mgmt:catalog/contract/enterprise-risk-to-pt-project-management-team-risk-report` (fifth open register, mgmt5-081).
4. **Settled: the roles** (R-26, R-34; P-40): the Consensus facilitator records the team's consensus and the Work coordinator sends the report.
5. **Closed (open register, pt-029; open register 2, pt2-017 and pt2-036):** delivery risk and AI-agent risk join the report as periodic inputs, from `pt:capability/release-planning-and-rollback` and `pt:capability/production-ai-agent-oversight`, each of which `precedes` this capability; an event keeps its own route. What the report holds stays Enterprise risk's policy content (mgmt-103, question 1).
6. **Closed (open register, pt-030):** `pt:capability/key-dependency-tracking` `precedes` this capability, as an aggregate input with no personal data.
7. **Realization (open register, pt-038):** see the tool design: `buy`, as use of the one enterprise risk register application proposed for Enterprise risk, and `build` in the team register Durion builds if that application is not bought; a proposal, not a decision. Data Management & Security reviews the personal-data flags before any product is chosen.
8. **What comes back**: risk insight returned to reporters (`mgmt:capability/risk-insight-sharing`) is the event `mgmt:event/risk-insight-sharing/risk-insight-issued` on the two-way row (fourth open register, mgmt4-041). `pt:operation/team-risk-reporting/record-risk-insight` takes it in, with the Work coordinator accountable (fifth open register, pt5-066 and mgmt5-035); the insight is not an instruction. The `consumes` entry is on the row's cross-domain contract (mgmt5-081).
9. **Settled: a new risk between quarters** (fifth open register, pt5-044, option B): there is no separate report between quarters; the risk goes into the next quarterly report under "changes since the last report", or, if it cannot wait, as an emergency referral.
