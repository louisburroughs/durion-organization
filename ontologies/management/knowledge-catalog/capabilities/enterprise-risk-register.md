---
id: mgmt:catalog/capability/enterprise-risk-register
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 15 December 2026: approval round 5b (capability entries)"
graph_nodes: [mgmt:capability/enterprise-risk-register]
sources:
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/management/domain-models/domain-map.md (Risk & Compliance, Enterprise risk; Organizational well-being; Decisions from review, customer data loss report and AI agents' risk)
  - ontologies/management/domain-models/context-map.md (rows into Enterprise risk; All domains to Risk & Compliance)
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml (capability, roles and mode)
  - mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure
  - mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk
  - mgmt:catalog/contract/team-failure-determination
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/OUTCOME.md (point 2)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-061)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-068)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-038)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-068)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-054)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-32, mgmt3-076; P-15)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-040, mgmt4-041, mgmt4-048, bss4-060)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-02, mgmt4-062; P-22, bss4-076; P-40, pt4-082)
  - ontologies/management/domain-models/reviews/open-register-5/BOARD-ANSWERS.md (P-16, bss5-065)
  - ontologies/management/domain-models/reviews/open-register-5/FINAL-SET.md (bss5-058, bss5-059, pt5-044)
---

# Enterprise risk register

Collects the risks every domain and team reports in its own terms, including each Product Team's report of its own AI agents' risk and its report after customer data is lost or corrupted without a security breach, and translates them into one enterprise risk taxonomy and register.

## Where it sits

Enterprise risk subdomain, Risk & Compliance domain, Management Team. (A subdomain says where the responsibility lives; it does not act.) The translation is the anti-corruption layer in Risk & Compliance: the reporting domain or team keeps its own terms and never has to adopt the risk taxonomy.

## Roles

- Accountable: Enterprise risk officer (`mgmt:role/enterprise-risk-officer`).
- Contributing: Compliance officer (control status and obligations arising from risks); Continuity and emergency coordinator (continuity and supplier-dependence risks for the register).
- In the journeys that use it, the reports come from roles of every team, among them the Well-being and safety coordinator, the Portfolio steward, the Treasurer, the Corporate buyer, the Security risk architect (Business Support Team), the Reference architect (Technical Team), and the Team finance steward and the Site reliability engineer (Product Team). Which Product Team role sends delivery risk and AI agent risk is an open role question (domain map, open question 7).

## How it is done

This section stays a proposal until the tool designs are approved (approval round 5b).

Candidate. Mode: AI-autonomous, with a deterministic secondary mode. Provider: in-house. Reason given in the graph: collecting reports and mapping them to one taxonomy is pattern work AI can do; a role reviews the register afterwards.

## Starts when

A domain or team reports a risk, or a reporting period for enterprise risk opens (`mgmt:journey/enterprise-risk-reporting-cycle`, trigger and stage 1). In `mgmt:journey/portfolio-review-cycle` it is used at stage 2, "Collection of risk signals".

## Ends when

The reported risk is in the register in the enterprise risk taxonomy, and the Enterprise risk officer has reviewed what was recorded.

## Exceptions

Settled by a recorded statement or decision:

- People risk is taken in aggregate only; a fact about one person is not recorded (domain map, Organizational well-being).
- A Product Team's report of its own AI agents' risk is recorded as its other product risk is (Decisions from review, "Who watches the risk from AI agents...").
- A Product Team's report after customer data is lost or corrupted without a security breach is received here (Decisions from review, "Which Management subdomain receives the report...").

- The risk of an exception to an approved standard that Standards accepts, or of a shortfall against one that stays open, is entered here when Standards reports it (steward survey Shared Operations 3), on the row Standards to Enterprise risk. *Decided 9 December 2026 (open register, mgmt-068):* there is no register of exceptions here: the exceptions register is the record kept by `mgmt:capability/standards-exception-and-non-conformance-handling`, and this register holds only the risk entry each exception creates.
- *Decided 10 December 2026 (second open register, mgmt2-054):* every exception Standards grants records its conditions, an end date and a review at lapse; at lapse it ends unless renewed (or the review turns it into a change to the standard), and its risk entry here is closed or reassessed with it. No exception is open-ended. The maximum length and the review interval are policy content and are not set here.
- *Decided 9 December 2026 (open register, pt-029):* a Product Team's delivery risk and AI-agent risk join its one approved report (`pt:capability/team-risk-reporting`) as periodic inputs, delivery risk from `pt:capability/release-planning-and-rollback` (The Board's confirmations of 10 December 2026, point 10: the edge `pt:capability/release-deployment` `relates_to` Enterprise risk is removed and `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` retired) and AI-agent risk from `pt:capability/production-ai-agent-oversight` in SRE sent through Project management. An event (an AI-agent incident, customer data loss, an emergency) keeps its own route. What the periodic report holds is Enterprise risk's policy content (mgmt-103) and is not fixed as a list. *Second confirmation cycle:* the context-map rows for delivery risk straight from a Product Team to Enterprise risk are removed (Q-078), "risk insight back" travels on the team-report rows, and stage 7 of `pt:journey/production-release` feeds the team's own risk report, with this capability and the Enterprise risk officer leaving that stage (The Board, C-25 A).
- *Decided 9 December 2026 (open register, tech-068):* the Technical Team agrees its risk report by consensus before sending it, one approved report per cycle (the agreed report says so where there is no risk); "the team's own rules" is read as the Technical Team's consensus.
- *Decided 10 December 2026 (The Board, second confirmation cycle, C-14; Q-083):* the Management Team's own one approved report per cycle ("no risk" when none, agreed by consensus, with its residual key-person dependency and continuity input) is assembled by `mgmt:capability/team-risk-reporting` in its Project management and arrives on the row Project management to Enterprise risk, as the other three teams' do.
- *Decided 10 December 2026 (second confirmation cycle, Q-026):* from a fraud investigation where nobody in Accounting & financial reporting is implicated, only the loss and the risk entry arrive, on the row Accounting & financial reporting to Enterprise risk. *Third open register, mgmt3-028:* the edge `financial-fraud-investigation` `precedes` this capability is drawn on the main branch of `mgmt:journey/suspected-financial-fraud` only.
- *Decided 10 December 2026 (third open register, P-32, mgmt3-076; policy content The Board set, draft):* each team reports quarterly, within 15 working days of quarter end: top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes and treatments. A reminder goes on the due date; after 10 more working days the register marks the team "not reported". It is never a gate on work. This is the "Enterprise risk's policy content (mgmt-103)" the entries above refer to, and the statement of P-32 that The Board's answer P-40 (fourth open register, pt4-082) relies on: one report each quarter, sent within 15 working days of quarter end.
- *Decided 11 December 2026 (fourth open register, mgmt4-040 option B, bss4-060):* one report per team per quarter. A second periodic report for a quarter already reported is declined with `mgmt.declined.team-risk-report-already-received` and the first stands; a correction is a note on the first report; a new risk goes into the next quarterly report under "changes since the last report", or, if it cannot wait, comes as a referral of a possible emergency; a security risk goes through Security policy & risk.
- *Decided 11 December 2026 (fourth open register, P-22, bss4-076; policy content The Board set, draft):* one shared definition of a team risk: something that may or may not happen and that, if it happens, would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams. The team states it in its own words under P-32's headings and rates it low, medium or high for likelihood and for harm. The register translates it into the enterprise categories (P-02, mgmt4-062).
- *Decided 11 December 2026 (fifth open register, bss5-058 option A, X2, and bss5-059; pt5-044 B; consent):* "security" has one meaning across the teams' reports. Under P-32's heading "security and vendor dependencies" a team gives a summary line that points to the security risk record in Security policy & risk, with no vulnerability or assessment detail; it is not a rated P-22 team-risk entry, and the security risk itself reaches the register from Security policy & risk. The one-report-a-quarter rule of bss4-060 applies to the Technical Team as written (bss5-059) and to the Product Team, which sends only the quarterly report of P-40 (pt5-044).
- *Decided 11 December 2026 (fourth open register, mgmt4-041):* risk insight goes back to the teams as the event `mgmt:event/risk-insight-sharing/risk-insight-issued` on the existing two-way team-report rows (Risk insight sharing).
- *Decided 11 December 2026 (fourth open register, mgmt4-048):* no exception from P-15 for a Management Team of fewer than 5: a group of its people under 5 arrives merged into a larger group or withheld, with the reason sent to Enterprise risk, as for every team. The merging form is written by `mgmt-human-resources` (Aggregate people-risk reporting); Enterprise risk can live with either form.
- *Decided 10 December 2026 (third open register, P-15):* a group of fewer than 5 is not reported; it is merged or withheld, with the reason sent to Enterprise risk.
- *Decided 11 December 2026 (fifth open register, P-16, bss5-065; draft):* for a confidential service's usage line in Business Support's team usage reporting, merging the line into the next period's line sends no reason. A reason comes to Enterprise risk only when the line is withheld, because after a number of periods it still does not cover two or more teams with fewer than 5 members; the reason gives the periods and "withheld under P-15" only, never a count or a team. The number of periods is for The Board to set. The reason arrives on a row from Service usage & demand reporting to Enterprise risk, which the cartographer draws; no operation here names it as an input yet.
- *Decided 10 December 2026 (third open register, mgmt3-051):* "risk insight back" stays on the team-report rows only; the rows from Standards and from Accounting & financial reporting into Enterprise risk stay one way.

Not settled; each is an open question:

- The six enterprise categories are set (fourth open register, P-02); still open: anything the taxonomy holds beyond them, and where it is published (gap, `mgmt:journey/enterprise-risk-reporting-cycle`, stage 2).
- The Technical Team sees a risk in a product's decisions that the Product Team has not reported (gap, `tech:journey/technical-risk-reporting`, stage 2).
- What the review afterwards tests, and what happens to an entry the review finds wrong.

## Rules it depends on

No catalog rule governs this capability yet. It rests on:

- Context map, section 2, "All domains to Risk & Compliance: ACL in Risk & Compliance": each domain reports in its own terms; Risk & Compliance translates; HR sends aggregates only.
- Domain map, Decisions from review: the customer data loss report and the AI agents' risk go to Enterprise risk; security risk comes from Business Support; technical risk from the Technical Team.

## Used by

- `mgmt:journey/portfolio-review-cycle`, stage 2, "Collection of risk signals".
- `mgmt:journey/enterprise-risk-reporting-cycle`, stages 1 and 2; `mgmt:journey/risk-treatment`, stage 1.
- A Product Team's own vendor contract, within the team's limits, needs no Procurement supplier risk result; that vendor's risk reaches the register inside the team's one approved risk report per cycle, assembled by Team risk reporting (`pt:capability/team-risk-reporting`, in Project management; its inputs are `pt:capability/team-vendor-management`, `pt:capability/team-vendor-exit-planning` and `pt:capability/financial-risk-reporting`, with delivery risk and AI-agent risk as periodic inputs, open register pt-029; at stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle` the Product Team's use is `team-risk-reporting` only, and `financial-risk-reporting` stays an input to the team report, open register mgmt-061), with no second route from Purchasing & outside services (decided 9 December 2026, leftovers L3). Event-driven reports (customer data loss, an emergency referral) keep their own routes to Enterprise risk; only the periodic financial risk moves into the team report. The report's cycle and content stay Enterprise risk's policy content. Enterprise risk produces no per-vendor result and, if Procurement records one for a team vendor on request, takes it only as an input to the aggregate view (decided 9 December 2026, open point 2). A Compliance screening of a team vendor on request (Risk & Compliance 12) is separate from supplier risk.
- Also, per the journey maps, wherever a domain or team reports a risk: people risk, fraud risk, supplier and continuity risk, insurance, declared emergencies, the customer data loss report and the AI agent risk report (Management); security risk and team risk (Business Support); technical risk and team risk (Technical Team); financial risk, delivery risk and product risk (Product Team).

## Specification

[`../specifications/enterprise-risk-register.feature`](../specifications/enterprise-risk-register.feature)

## Contract

[`../contracts/enterprise-risk-register.md`](../contracts/enterprise-risk-register.md) (draft)

## Open questions

1. The enterprise risk taxonomy. The six enterprise categories are set (fourth open register, P-02); still open: anything the taxonomy holds beyond them, and where it is published.
2. *Decided 7 December 2026 (steward survey Strategy & Governance 11; carried through 10 December 2026, confirmations point 16):* Enterprise risk's register summary reaches the portfolio review on a new row to Product portfolio management. Still open: what the summary holds and how often (the row is drawn: Enterprise risk to Product portfolio management).
3. What a risk report must contain beyond what was decided, and which role in a Product Team reports. *Decided 7 December 2026 (steward survey Risk & Compliance 5):* each team pushes one approved report per cycle from its Team Management, saying "no risk" when there is none, carrying its residual key-person dependency and continuity input; consensus follows the team's own rules. *Decided 10 December 2026 (third open register, P-32):* the cycle is quarterly, with the content and the "not reported" mark in Exceptions; which role sends is decided for the Product Team (the Work coordinator, SRE contributing; R-26, R-34) and the Management Team (the Management work coordinator; R-30). *Decided (steward survey Risk & Compliance 4):* a Product Team sends a first report of customer data loss as soon as it is known and a final report at the end; a security cause found later passes the case to the security incident journey and Enterprise risk is still told.
4. What the Enterprise risk officer's review afterwards tests, the limits the AI works within, and what happens to an entry found wrong.
5. *Settled (second confirmation cycle, Q-026, Q-047, Q-078 and Q-083, 10 December 2026):* every report has an agreed link: AI agent risk and the data loss report (Product Teams), each team's one approved report from its Project management (Product Teams, Business Support, Technical Team, and the Management Team's own; delivery risk, a team vendor's risk, financial risk and continuity input travel inside it, leftovers L3), security risk (Business Support), technical risk (Technical Team), aggregate people risk, product and delivery risk, financial exposure, supplier risk from Procurement (row Enterprise risk and Procurement), the risk of an exception from Standards, and fraud risk from Accounting & financial reporting and from Compliance. The Product Teams' separate delivery-risk row is removed (Q-078). `mgmt.undecided.risk-report-link-not-agreed` is no longer raised here.
6. The level of aggregation that keeps a person unidentifiable in people risk. *Decided in part (steward survey Risk & Compliance 7):* contributing subdomains send trends already aggregated; a group too small to hide a person is merged into a larger one, or withheld with the reason given to Enterprise risk; people risk enters only through the approved report; named health and safety and control-test evidence that law requires stays inside Human Resources. *Decided 10 December 2026 (third open register, P-15):* fewer than 5.
7. Whether a named customer or supplier may appear in a risk entry, and who may read the register.
8. Whether this capability, not risk appetite reporting, is the Enterprise risk end of the financial exposure and product and delivery risk contracts (those contracts leave it to `mgmt-risk-compliance`; this entry proposes that it is).
