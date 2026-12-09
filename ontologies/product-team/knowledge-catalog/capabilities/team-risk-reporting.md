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
---

# Team risk reporting

Assembling the Product Team's one risk report for each reporting cycle ("no risk" when there is none), agreeing it by the team's own consensus and sending it to the Management Team's Enterprise risk register. It reports; it does not assess, rank, treat or accept a risk for the enterprise, and it changes no budget, plan or TMLU. Candidate capability, added by the leftover decision L3 (9 December 2026); nothing here is agreed until its steward approves it.

## Where it sits

Subdomain **Project management** (`pt:subdomain/project-management`), in the Product Team's **Management** domain, as in the Business Support and Technical Teams (L3). The subdomain says where the responsibility sits; it does not act. The Product Team domain map's description of Project management does not yet mention risk reporting; L3 asks that it does (domain map, for the knowledge steward).

## Inputs and what stays outside

The report is assembled from what the team's other capabilities already hold:

- **Financial risks** from Financial risk reporting (`pt:capability/financial-risk-reporting`, Finance). It no longer goes to Enterprise risk on its own (L3).
- **The team's own vendor risk result** from Purchasing & outside services (`pt:capability/team-vendor-management`, `pt:capability/team-vendor-exit-planning`). The team makes and keeps its own result; nobody outside the team approves it (open point 2). This becomes an internal input; the Management map's row is unchanged (L3).
- **The residual key-person dependency and continuity input** (`pt:capability/key-dependency-tracking`), as aggregates naming no member (Risk & Compliance 5).

**Event-driven reports keep their own routes** to Enterprise risk (customer data loss, emergency referral); only the periodic financial risk moves into the team report (L3, notes).

## Roles

Candidates from the graph; none is agreed. Which role holds the report is parked in the Management domain map's open questions.

- **Accountable:** Work coordinator (`pt:role/work-coordinator`): assembles the report and records the team's consensus. The role has no project-manager authority.
- **Contributing:** Team finance steward (`pt:role/team-finance-steward`, financial risks); Team purchasing coordinator (`pt:role/team-purchasing-coordinator`, vendor risk result); Consensus facilitator (`pt:role/consensus-facilitator`, the team's agreement).
- **On the receiving side:** Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).

## How it is done

Candidate: mode **AI-led and human-approved**; provider **in-house**. AI gathers the inputs and drafts the report; the team approves it by consensus before anything is sent. Nobody outside the team approves it.

## Starts when

A reporting cycle for enterprise risk opens (`mgmt:journey/enterprise-risk-reporting-cycle`, trigger; stage 1, "Collection of risk reports from domains and teams"). The cycle's length is Enterprise risk's policy content (L3) and is not set here.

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

`mgmt:journey/enterprise-risk-reporting-cycle`, stage 1. Which Product Team journey stages use it (for example `pt:journey/financial-risk-reporting` stage 4 and `pt:journey/team-vendor-exit` stage 5, "Report of supplier risk") is listed in the notes file of this change as a graph change for the knowledge steward.

## Specification

[`../specifications/team-risk-reporting.feature`](../specifications/team-risk-reporting.feature)

## Contract

[`../contracts/team-risk-reporting.md`](../contracts/team-risk-reporting.md) (draft)

## Personal data

None is reported. Key-person dependency and continuity inputs can point to one member where a team is small; they stay in the team's own records and enter the report only as aggregates (Risk & Compliance 5). No personal data is stored in this repository.

## Open questions

1. **Cycle length and content of the report** are Enterprise risk's policy content, not set here (L3).
2. **What a team risk is**: no definition or rating scale is recorded; the enterprise risk taxonomy is not yet defined.
3. **The context-map row** from the Product Team's Project management to Enterprise risk is implied by Risk & Compliance 5 and L3; it is drawn in stage 2 of this change. Until then the register stops on `mgmt.undecided.risk-report-link-not-agreed`.
4. **Which role records the team's consensus and sends the report** (Work coordinator is a candidate); role question, parked in the Management domain map.
5. **Whether the other periodic inputs** (delivery risk, AI-agent risk) join the report is for their owners (`pt-product-development`, `pt-customer-experience`); L3 settles only the financial and vendor inputs.
6. **Whether Key dependency tracking is an input by a typed edge**: the key-person input is named in Risk & Compliance 5, but L3 does not decide a `precedes` edge from `pt:capability/key-dependency-tracking` to this capability, and no such edge is in the graph. It is for `pt-evolution` and The Board; open.
6. **What comes back**: risk insight returned to reporters (`mgmt:capability/risk-insight-sharing`) has no recorded route to this capability.
