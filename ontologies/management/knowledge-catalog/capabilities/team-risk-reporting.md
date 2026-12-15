---
id: mgmt:catalog/capability/team-risk-reporting
status: accepted
steward: mgmt:role/management-work-coordinator
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/team-risk-reporting]
sources:
  - ontologies/management/domain-models/domain-map.md (Team Management, Project management; Risk & Compliance, Enterprise risk)
  - ontologies/management/domain-models/context-map.md (section 2, "All domains to Risk & Compliance")
  - ontologies/management/domain-models/journey-map.md (Reducing key-person dependency in the Management Team, stage 5; Reporting the enterprise risk position, stage 1)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-083)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-14)
  - mgmt:catalog/contract/enterprise-risk-register
  - mgmt:catalog/capability/key-person-dependency-management
  - mgmt:catalog/policy/people-risk-reported-in-aggregate-only
  - pt:catalog/capability/team-risk-reporting
  - bss:catalog/capability/team-risk-reporting
  - tech:catalog/capability/team-risk-reporting
  - pt:catalog/invariant/consensus-not-voting
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-040, mgmt4-041, mgmt4-042, mgmt4-048, P-22)
---

# Team risk reporting

Assembling the Management Team's own one risk report for each reporting cycle ("no risk" when there is none), agreeing it by the team's consensus and sending it to Enterprise risk, as the other three teams do. It reports; it does not assess, rank, treat or accept a risk for the enterprise, and it changes no budget, plan or TMLU. Candidate capability, added by The Board's answer to C-14 (10 December 2026) on the teams' consent to Q-083; nothing here is agreed until its steward approves it.

## Where it sits

Subdomain **Project management** (`mgmt:subdomain/project-management`), in the Management Team's **Team Management** domain: the team's own self-management, not its reserved authority over enterprise risk. The subdomain says where the responsibility sits; it does not act. The same capability sits in Project management in the Business Support, Technical and Product Teams.

Enterprise risk, where the report is received, sits in a different domain of the same team (Risk & Compliance). Between domains only agreed messages cross: the report goes on the row "Project management to Enterprise risk: the Management Team's one approved risk report per cycle ('no risk' when none), with its residual key-person dependency and continuity input; risk insight back" (Q-083, wording of `mgmt-risk-compliance`; to be drawn by the cartographer). It arrives at `mgmt:capability/enterprise-risk-register`, operation `record-risk-report`.

## Inputs and what stays outside

- **The residual key-person dependency and continuity input** from [Key-person dependency management](key-person-dependency-management.md) (Responsibilities & TMLUs, same domain), by responsibility, naming no member, with role facts at role level only (role X has one holder; no cover for role Y; dependency on the CEO or the CTO), never why a holder is absent or may leave (mgmt4-048; fifth open register mgmt5-036); a group too small to hide a person is merged or withheld, with the reason given (Risk & Compliance 5 and 7; [people risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md)).
- **The items of P-32's list**, each when there is one (fourth open register mgmt4-042): top risks, AI agent risk, delivery risk (what the team's plan and progress show, from Project management; formerly "risks to the team's own work"), security and vendor dependencies, and changes and treatments since the last report. A risk to the team's own operating budget (Team budget & profit-share allocation, same domain) is reported under top risks, not as a separate input.
- **What a team risk is** follows The Board's one definition for every team (fourth open register P-22, 11 December 2026): something that may or may not happen and would harm the team's agreed work, its agreed operating budget, or its commitments to customers and other teams; stated in the team's own words and rated low, medium or high for likelihood and for harm; never naming one person.

**What stays outside.** An event-driven report (for example an emergency or an incident) keeps its own route to Enterprise risk. Aggregate people risk for the corporation is reported by Organizational well-being (`mgmt:capability/aggregate-people-risk-reporting`), not here; this capability carries only the Management Team's own report.

## Roles

The Board answered the role question (role answer R-30, mgmt3-107, 10 December 2026).

- **Accountable:** Management Team work coordinator (`mgmt:role/management-work-coordinator`), who plans and tracks the team's work in Project management.
- **Contributing:** Management Team responsibilities steward (`mgmt:role/management-responsibilities-steward`, the residual key-person dependency) and Management Team consensus facilitator (`mgmt:role/management-consensus-facilitator`, the team's agreement) (R-30). The Management Team budget steward (`mgmt:role/management-budget-steward`, budget risks) stays a *Proposed* contributor; R-30 does not name it.
- **On the receiving side:** Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Proposed for the graph: mode **AI-led and human-approved**; provider **in-house**, as the other three teams' capabilities. AI gathers the inputs and drafts the report; the team agrees it by consensus before anything is sent. Nobody outside the team approves it.

## Starts when

A reporting cycle for enterprise risk opens (`mgmt:journey/enterprise-risk-reporting-cycle`, stage 1, "Collection of risk reports from domains and teams"); and, in `mgmt:journey/mgmt-key-person-dependency`, stage 5, when the team's residual key-person dependency is to be reported. The cycle is quarterly: the report is due within 15 working days of the quarter's end; on the due date the team is reminded, and 10 working days later the register marks it "not reported". The cycle is never a gate on work (The Board, third open register P-32, mgmt3-076, 10 December 2026; Enterprise risk's policy content, draft).

## Ends when

The team has agreed the report by consensus and it has been sent to Enterprise risk, where the register records it once for the cycle, including a report that says "no risk" (`mgmt:catalog/contract/enterprise-risk-register`, guarantee 9). Recording, translating, assessing and ranking the risk are Enterprise risk's work.

## Exceptions

- **A drafted report reports nothing until the team has agreed it** by consensus. If the team cannot agree, the Management Team's own route applies: Business Support's coaching, then the CEO or the CTO, then the board of directors ([Own-deadlock handling](own-deadlock-handling.md)); nothing is sent meanwhile.
- **One report per cycle, "no risk" when there is none** (Risk & Compliance 5).
- **The team reports in its own terms**; translation into the enterprise risk taxonomy is done in Enterprise risk (register contract, guarantee 2).
- **A report names no member** and holds no fact about one person (register contract, guarantee 4; Risk & Compliance 7). A key-person dependency is put as a responsibility without cover. In a team as small as the Management Team, whether any aggregate can avoid pointing to one person is open (open question 4).
- **Reporting decides nothing**: no assessment against the risk appetite, and no change to a budget, plan or TMLU (register contract, guarantee 7).
- **The same people sit on both sides.** Members of the Management Team also hold Enterprise risk. The report is still the team's own, agreed in Team Management, and recording it decides nothing; whether any further safeguard is needed is not recorded (open question 5).

## Rules it depends on

- [People risk is reported in aggregate only](../policies/people-risk-reported-in-aggregate-only.md) (Management Team, draft).
- [Consensus, never voting](../../../product-team/knowledge-catalog/invariants/consensus-not-voting.md) (Product Team, draft); for the Management Team the rule rests on its domain map (Consensus decisions & escalation).
- Steward survey decisions Risk & Compliance 5 (one approved report per cycle, "no risk" when none; the residual key-person dependency and continuity input carried in it) and 7 (a group too small to hide a person). No catalog policy states them yet.

No law is stated here.

## Used by

- `mgmt:journey/mgmt-key-person-dependency`, "Reducing key-person dependency in the Management Team", stage 5, "Reporting of the aggregate people-risk signal" (Q-083: applying the capability changes this stage; the change is listed in the apply notes for the steward).
- Possibly `mgmt:journey/enterprise-risk-reporting-cycle`, stage 1, where the other teams' Team risk reporting is used; no source names the Management Team's (open question 6).

## Specification

[`../specifications/team-risk-reporting.feature`](../specifications/team-risk-reporting.feature)

## Contract

[`../contracts/team-risk-reporting.md`](../contracts/team-risk-reporting.md) (draft)

## Personal data

None is reported. The residual key-person dependency can point to one member in a small team; it stays in the team's own records in Responsibilities & TMLUs and enters the report only by responsibility, as an aggregate. No personal data is stored in this repository.

## Open questions

1. *Settled (The Board, third open register P-32, mgmt3-076, 10 December 2026):* quarterly, within 15 working days of the quarter's end; the report holds top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes and treatments (contract guarantee 9). Enterprise risk's policy content; no catalog policy states it yet.
2. *Settled (The Board, fourth open register P-22, 11 December 2026):* what a team risk is and how it is rated (contract guarantee 11). The enterprise risk taxonomy is still not defined.
3. *Settled (The Board's role answer R-30, mgmt3-107, 10 December 2026):* see Roles.
4. **A team too small to hide a person**: the size is set: no group under 5 is reported, and a smaller group is merged or withheld with the reason sent to Enterprise risk (The Board, P-15, mgmt3-084 with bss3-062, 10 December 2026). The Management Team may itself be smaller than that. *Settled (fourth open register mgmt4-048):* there is no exception from P-15 for it; its people-risk figures are merged into a larger group (one corporate group, or a company-wide total), and withheld if still under 5, with the reason to Enterprise risk. Role facts ("role X has one holder", "no cover for role Y") and key-person dependency on the CEO and the CTO may still be reported as role-level risk, never saying why a holder is absent or may leave.
5. **Same people on both sides**: whether the Management Team reporting to its own Enterprise risk needs any safeguard is not recorded; none is proposed here.
6. **Use in the enterprise risk cycle**: whether `mgmt:journey/enterprise-risk-reporting-cycle` stage 1 also uses this capability, as it uses the other teams'.
7. **What comes back**: the event `mgmt:event/risk-insight-sharing/risk-insight-issued` (fourth open register mgmt4-041), on the two-way row. *Settled (fifth open register mgmt5-035):* `record-risk-insight` receives it, as in every team; the `consumes` entry waits for the contract on the Management row (mgmt5-081).
9. **A second report in a quarter** is declined; the first stands, a correction goes as a note on it (fourth open register mgmt4-040 B; contract guarantee 12).
8. **Realization** is not proposed: Component sourcing has not reviewed this capability.
