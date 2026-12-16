---
id: mgmt:catalog/contract/enterprise-risk-register
status: accepted
steward: mgmt:role/enterprise-risk-officer
version: 1.0.0
decision: "mgmt:model/domain-map, Decisions from review, 16 December 2026: approval round 6 (contracts)"
supersedes:
contract_kind: capability
capability: mgmt:capability/enterprise-risk-register
graph_nodes: [mgmt:capability/enterprise-risk-register]
sources:
  - mgmt:catalog/capability/enterprise-risk-register
  - mgmt:catalog/specification/enterprise-risk-register
  - mgmt:catalog/contract/capital-planning-to-enterprise-risk-financial-exposure
  - mgmt:catalog/contract/product-portfolio-management-to-enterprise-risk-product-and-delivery-risk
  - mgmt:catalog/contract/team-failure-determination
  - ontologies/management/domain-models/domain-map.md
  - ontologies/management/domain-models/context-map.md
  - ontologies/management/domain-models/journey-map.md
  - ontologies/management/knowledge-graph/graph.yaml
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 4)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 5)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 6)
  - ontologies/management/domain-models/decisions-steward-survey.md (Risk & Compliance 7)
  - ontologies/management/domain-models/decisions-steward-survey.md (Shared Operations 3)
  - ontologies/management/domain-models/reviews/survey-knock-on/conflicts/open-points/leftovers/OUTCOME.md (L3)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-061)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (mgmt-068)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-029)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (pt-038)
  - ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (tech-068)
  - ontologies/management/domain-models/reviews/open-register-2/FINAL-SET.md (mgmt2-054)
  - ontologies/management/domain-models/decisions-steward-survey.md (Strategy & Governance 11)
  - ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (10, 16, 23)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BOARD-ANSWERS.md (C-14)
  - ontologies/management/domain-models/reviews/open-register-2/confirm-apply/ROUND-2-OUTCOME.md (Q-026, Q-083)
  - ontologies/management/domain-models/reviews/open-register-3/FINAL-SET.md (P-32, mgmt3-076; mgmt3-028; mgmt3-051; R-26, R-30, R-34; P-15)
  - ontologies/management/domain-models/reviews/open-register-4/FINAL-SET.md (mgmt4-040, mgmt4-041, mgmt4-048, bss4-060)
  - ontologies/management/domain-models/reviews/open-register-4/BOARD-ANSWERS.md (P-22, bss4-076; P-40, pt4-082; P-02, mgmt4-062)
---

# Enterprise risk register: capability contract

Promises every domain and team that a risk it reports in its own terms is recorded in the one enterprise risk register, translated there and not by the reporter, with nothing about one person kept; and promises the rest of Enterprise risk a register whose entries the Enterprise risk officer reviews afterwards. The grouping of inputs and outputs is *Proposed*; the facts come from the cited sources.

## Inputs

| Input | Kind of fact | From (subdomain or role) | Personal data | Needed? |
| --- | --- | --- | --- | --- |
| A risk report | A risk in the reporter's own terms: delivery, financial, technical, security or aggregate people risk; a Product Team's AI agent risk; supplier, continuity or fraud risk | The reporting domain or team, on its context-map row into Enterprise risk (Risk & Compliance 5; Q-026, Q-047, Q-083) | no; people risk in aggregate only | always |
| The report after customer data loss without a security breach | A first report as soon as the loss is known, and a final report at the end with the actions the Product Team has taken (steward survey Risk & Compliance 4) | SRE (Product Team) (context map; decision) | *Proposed:* Open: flagged yes until it is decided whether the report may identify a customer | when such a loss has happened |
| A team's approved risk report for the cycle | The team's own risk for the cycle, or "no risk" when there is none, with its residual key-person dependency and its continuity input (responsibilities only), approved under the team's own rules and pushed on approval | Each team's Team Management, and the Technical Team's technical risk reporting (steward survey Risk & Compliance 5). For the Product Team the report is assembled by Team risk reporting (`pt:capability/team-risk-reporting`, Project management), with the team's own vendor risk and its periodic financial risk as inputs (leftovers L3), and delivery risk and AI-agent risk as periodic inputs (delivery risk from `pt:capability/release-planning-and-rollback`, which carries it since `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` was retired and the edge `pt:capability/release-deployment` `relates_to` Enterprise risk removed, confirmations of 10 December 2026, point 10; AI-agent risk from `pt:capability/production-ai-agent-oversight` in SRE through Project management; an event such as an AI-agent incident, customer data loss or an emergency keeps its own route; open register, pt-029). The Technical Team agrees its report by consensus before sending it, one approved report per cycle, saying so where there is no risk (open register, tech-068). The Management Team's own report is assembled by Team risk reporting (`mgmt:capability/team-risk-reporting`, Project management), agreed by consensus (The Board, second confirmation cycle, C-14; Q-083). Each team's report comes from its Project management on its own context-map row (Management context map: Product Teams, Business Support Team and Technical Team tables, and Project management to Enterprise risk). It holds at least: top risks, AI agent risk, delivery risk, security and vendor dependencies, key-person risk in aggregate, changes since the last report, and treatments (third open register, P-32, mgmt3-076). Who sends it: the Work coordinator in a Product Team (R-26, R-34), the Management work coordinator for the Management Team (R-30) | no; people risk only in this report and in aggregate | once per quarter, within 15 working days of quarter end (P-32) |
| From a fraud investigation where nobody in Accounting & financial reporting is implicated: the loss and the risk entry | Only what Enterprise risk must act on, never the findings in full (main branch of `mgmt:journey/suspected-financial-fraud`) | Accounting & financial reporting, on the row Accounting & financial reporting to Enterprise risk (second confirmation cycle, Q-026). The same facts from an outside investigation come from Compliance (row Compliance to Enterprise risk; CONFIRMATIONS point 20) | no | when such an investigation establishes a loss |
| The risk of an accepted exception or an open shortfall | That an exception to an approved standard, or a shortfall against one, carries a risk (steward survey Shared Operations 3) | Standards (`mgmt:capability/standards-exception-and-non-conformance-handling`), on the row Standards to Enterprise risk | no | when Standards accepts an exception or records a shortfall; and when an exception lapses, is renewed or becomes a change to the standard at its review (second open register, mgmt2-054) |
| Financial exposure | A funding gap or commitment an approved cash forecast shows | Capital planning (cross-domain contract) | no | when reported |
| Product and delivery risk | The risk that comes with a determination that a team is failing | Product portfolio management (cross-domain contract) | no | when reported |
| Revenue concentration exposure | The exposure from dependence on large clients and key accounts | Enterprise risk (`mgmt:capability/revenue-concentration-monitoring`) | Open, as that contract | when measured |
| Control status | The state of controls that bear on a risk | Compliance (context map, "Obligations; control status") | no | *Proposed:* Open |
| The enterprise risk taxonomy | The one set of terms risks are translated into | Enterprise risk. Six enterprise categories are set: delivery and product; financial; technology and AI; security and privacy; legal and compliance; people and continuity (fourth open register, P-02). *Proposed:* Open: anything beyond them, and where it is published | no | always |

## Outputs

| Output | Kind of fact | To (subdomain or role) | Personal data |
| --- | --- | --- | --- |
| The risk entry | The risk in the enterprise risk taxonomy, with the report as given and who reported it (a domain or team, never a person) | Enterprise risk (assessment and treatment; risk appetite reporting) | no |
| *Proposed.* Entries awaiting review | What was recorded and not yet reviewed | Enterprise risk officer | no |
| A reminder of a team report due | That the team's report for the quarter is due today and not received (P-32) | The team's Project management, on the team-report row (two-way: "risk insight back" stays on these rows, mgmt3-051; the insight itself is the event `mgmt:event/risk-insight-sharing/risk-insight-issued`, emitted by Risk insight sharing, fourth open register mgmt4-041) | no |
| The mark "not reported" | That a team's report for the quarter had not arrived 10 working days after the due date; the register shows the team as not reported for that quarter, which is not "no risk" (P-32) | Enterprise risk (held in the register); seen in risk appetite reporting | no |
| The register summary | Risks about a product and its team, summarised from the register, for the portfolio review and a team failure determination | Product portfolio management, on its own row (steward survey Strategy & Governance 11: Enterprise risk's register summary reaches the portfolio review on a new row). *Proposed:* what the summary holds and how often (entry, open question 2) | no |

## Preconditions

1. A domain or team has reported a risk, and the report says which domain, team or product it comes from (scenario "A risk reported in a domain's own terms is recorded in the enterprise risk taxonomy").
2. The enterprise risk taxonomy exists (same scenario): its six categories are set (fourth open register, P-02). Where something beyond them is needed, recording stops on `mgmt.undecided.risk-taxonomy-not-defined` (entry, open question 1).

## Guarantees

1. A reported risk is recorded in the register in the enterprise risk taxonomy, and the report is kept as the domain or team gave it ("A risk reported in a domain's own terms is recorded in the enterprise risk taxonomy").
2. The translation is done in Risk & Compliance: the reporting domain or team never has to adopt the risk taxonomy (same scenario; context map, section 2).
3. *Proposed.* What was recorded is reviewed afterwards by the Enterprise risk officer, and the register shows which entries have been reviewed ("What was recorded is reviewed afterwards by the Enterprise risk officer").
4. Nothing about one person is recorded: people risk is in aggregate only ("People risk is recorded in aggregate only").
5. A Product Team's report of its own AI agents' risk is recorded as its other product risk is, and stays the team's to report ("A Product Team's report of its own AI agents' risk is recorded as its other product risk is").
6. A Product Team's report after customer data is lost or corrupted without a security breach is recorded with the actions taken ("A Product Team's report after customer data loss without a security breach is recorded").
7. Recording a risk decides nothing about it: it is not an assessment, a treatment or an approval of anything the reporter does (entry, "Where it sits"; the cross-domain contracts into Enterprise risk).
8. A Product Team's first report of a customer data loss without a security breach is recorded as soon as it arrives, before the cause is confirmed, and its final report is recorded against the same entry; if a security cause is found later, the entry stays and Enterprise risk is still told while the case passes to the security incident journey ("A first report of customer data loss is recorded before the cause is confirmed and the final report joins it"; steward survey Risk & Compliance 4).
9. Each team's approved report for the cycle is recorded once, and a report that says "no risk" is recorded as such, so the register tells a team with no risk from a team that has not reported; the team's residual key-person dependency and continuity input are recorded from that report only ("A team's approved report for the cycle is recorded, including one that says no risk"; steward survey Risk & Compliance 5).
10. People risk enters the register only through a team's approved report or Aggregate people-risk reporting, in aggregate; a group too small to hide a person arrives merged into a larger one, or withheld with the reason, and the reason is recorded; named health and safety evidence and named control-test evidence are never recorded here, since they are kept inside Human Resources ("A group too small to hide a person is recorded only as merged or withheld with its reason"; steward survey Risk & Compliance 7).
11. Every risk to be assessed, a candidate limit or a revenue concentration included, is entered here first (steward survey Risk & Compliance 6; `mgmt:catalog/contract/risk-assessment-and-treatment`).
12. The risk of an exception to an approved standard that Standards has accepted, or of a shortfall against one that stays open, is entered here when Standards reports it ("The risk of an accepted exception is entered in the register"; steward survey Shared Operations 3). The register of the exceptions themselves is the record kept by `mgmt:capability/standards-exception-and-non-conformance-handling` in Standards; this register holds only the risk entry each exception creates (open register, mgmt-068). Every exception has its conditions, an end date and a review at lapse; when it lapses, or is renewed, or the review turns it into a change to the standard, its risk entry here is closed or reassessed with it, so no exception's risk entry stays open-ended ("The risk entry of an exception is closed or reassessed when the exception lapses"; second open register, mgmt2-054).
13. Each team reports once a quarter, within 15 working days of the quarter's end. On the due date a team whose report has not arrived gets a reminder; if 10 more working days pass with no report, the register marks the team "not reported" for that quarter. A missing report is never a gate on the team's work: nothing the team does waits for it, and nothing is blocked or withheld because of it ("A team report that does not come is marked not reported and blocks nothing"; third open register, P-32, mgmt3-076; policy content The Board set, draft).
14. One report per team per quarter. A second periodic report from the same team for a quarter already reported is declined and the first report stands; nothing is overwritten. A correction to the first report is recorded as a note on that report. A new risk between quarters goes into the next quarterly report under "changes since the last report"; a risk that cannot wait comes as a referral of a possible emergency, and a security risk goes through Security policy & risk ("A second report for the same quarter is declined and the first stands"; fourth open register, mgmt4-040 option B and bss4-060).
15. A team risk is recorded as the team states it, against one shared definition: something that may or may not happen and that, if it happens, would harm the team's ability to do its agreed work, stay within its agreed operating budget, or keep its commitments to customers and other teams; stated in the team's own words under P-32's headings and rated low, medium or high for likelihood and for harm. The register translates it; the team does not adopt the enterprise categories (fourth open register, P-22, bss4-076; policy content The Board set, draft; guarantee 2).

## Error behaviour

All codes are new in this run and are reported for `errors.md`, except where marked. `mgmt.undecided.risk-report-link-not-agreed` is no longer raised here (second confirmation cycle, Q-047 and Q-083, 10 December 2026): every reporter's link into Enterprise risk is now a context-map row, the Management Team's own report included.

| When | Code | What is guaranteed afterwards | What the caller does next |
| --- | --- | --- | --- |
| *Proposed.* Something the taxonomy holds beyond its six categories is needed and not defined | `mgmt.undecided.risk-taxonomy-not-defined` | The report is kept as given; nothing is recorded in an assumed taxonomy | Stops and raises the open question (entry, open question 1) |
| *Proposed.* A report does not say which domain, team or product it comes from | `mgmt.not-ready.risk-report-source-not-stated` | Nothing is recorded. *Proposed shape:* no scenario covers it | States the source and reports again |
| A report holds a fact about one person | `mgmt.not-permitted.individual-data-in-risk-reporting` (new in this agent's run for `mgmt:journey/cash-and-payment-run-cycle`) | Nothing about the person is recorded (guarantee 4) | Reports the aggregate |
| *Proposed.* A risk is asked for and the register does not hold it | `mgmt.not-found.risk-not-in-register` (new in this agent's run for `mgmt:journey/delegated-limit-setting`) | The absence is not a finding that there is no risk | Asks the domain or team whether it has reported |
| *Proposed.* It must be known what the review afterwards tests, or what happens to an entry found wrong | `mgmt.undecided.risk-register-review-not-defined` | The entry stands as recorded and shows as not reviewed | Stops and raises the open question (entry, open question 4) |
| *Proposed.* Financial exposure is needed and its content is not defined | `mgmt.undecided.financial-exposure-content-not-defined` (existing) | See the financial exposure contract | Stops and raises the open question |
| A second periodic report for a quarter already reported by the same team | `mgmt.declined.team-risk-report-already-received` (existing; "Raised by" to be widened, fourth open register, mgmt4-040) | The first report stands; nothing is overwritten (guarantee 14) | Sends a correction as a note on the first report; puts a new risk in the next quarterly report under "changes since the last report", or, if it cannot wait, refers it as a possible emergency (bss4-060) |

## Rules enforced

- Context map, section 2, "All domains to Risk & Compliance: ACL in Risk & Compliance" (no catalog entry): guarantees 1, 2 and 7.
- Domain map, Organizational well-being ("never individual data"; no catalog entry): guarantee 4.
- Domain map, Decisions from review (AI agents' risk; the customer data loss report): guarantees 5 and 6.
- Graph mode (AI-autonomous, reviewed afterwards; candidate): guarantee 3.

## Related capabilities

Edges to capabilities of `mgmt:journey/portfolio-review-cycle`, and the fraud investigation edge of the third open register (mgmt3-028).

| This capability | Edge | Other capability | Why |
| --- | --- | --- | --- |
| Revenue concentration monitoring (`mgmt:capability/revenue-concentration-monitoring`) | triggers | Enterprise risk register | The monitoring "feeds it into the enterprise risk picture" (graph description); both are used at stage 2 |
| Technical risk reporting (`tech:capability/technical-risk-reporting`) | triggers | Enterprise risk register | A technical risk report is taken into the register (context map, Technical Team to Enterprise risk, "Technical risk"; `tech:journey/technical-risk-reporting`, stage 2); both are used at stage 2 |
| Team risk reporting, Management Team (`mgmt:capability/team-risk-reporting`) | precedes | Enterprise risk register | The Management Team's one approved report per cycle is what the register takes in, as for the other three teams (The Board, second confirmation cycle, C-14; Q-083). Edge for the steward |
| Team risk reporting, Product Team (`pt:capability/team-risk-reporting`) | precedes | Enterprise risk register | The team's one approved report per cycle is what the register takes in (as `bss:capability/team-risk-reporting`). Kept as `precedes`: whether the edge becomes `triggers` now that the rows are drawn is not decided. Financial risk reporting (`pt:capability/financial-risk-reporting`) no longer precedes the register on its own: it is an input to this report (leftovers L3). At stage 1 of `mgmt:journey/enterprise-risk-reporting-cycle` the Product Team's use is Team risk reporting only; Financial risk reporting leaves the stage (open register, mgmt-061) |
| Financial fraud investigation (`mgmt:capability/financial-fraud-investigation`) | precedes | Enterprise risk register | On the main branch of `mgmt:journey/suspected-financial-fraud` only (nobody in Accounting & financial reporting implicated): the loss and the risk entry reach the register on the row Accounting & financial reporting to Enterprise risk (Q-026). Edge with `basis`, `note` and `branch: main` for the steward (third open register, mgmt3-028) |
| Enterprise risk register | precedes | Investment case management (`mgmt:capability/investment-case-management`) | Stage 2 ("Collection of risk signals") before stage 3 ("Update of investment cases"). Not `requires` until a decision names the edge: the register summary now reaches Product portfolio management on its own row (Strategy & Governance 11), but no decision says the update waits for it |

An edge from team failure determination (stage 5) to this capability, for the risk signals it rests on, is that contract's to report.

## Links

- Capability entry: [`../capabilities/enterprise-risk-register.md`](../capabilities/enterprise-risk-register.md)
- Specification: [`../specifications/enterprise-risk-register.feature`](../specifications/enterprise-risk-register.feature)
- Rules: none in the catalog; see Rules enforced.
- Decisions: Management domain map, Decisions from review, "Which Management subdomain receives the report after customer data is lost or corrupted without a security breach?"; "Who watches the risk from AI agents and from the AI model providers they depend on?"
- Cross-domain contracts it relies on: [`capital-planning-to-enterprise-risk-financial-exposure`](capital-planning-to-enterprise-risk-financial-exposure.md) and [`product-portfolio-management-to-enterprise-risk-product-and-delivery-risk`](product-portfolio-management-to-enterprise-risk-product-and-delivery-risk.md) (both draft; this capability is proposed as their Enterprise risk end). The rows from Product Teams, Business Support and the Technical Team into Enterprise risk have no contract; each is the reporting side's to write, as the owner of what is exposed.

## Open questions

1. The enterprise risk taxonomy beyond its six categories (set by the fourth open register, P-02), and where it is published (entry, open question 1).
2. *Settled (steward survey Strategy & Governance 11; confirmations of 10 December 2026, point 16):* Enterprise risk's register summary reaches the portfolio review on a new row to Product portfolio management, so `mgmt.undecided.risk-signals-to-portfolio-not-agreed` is no longer raised here. Still open: whether investment case management and team failure determination now `require` this capability (no decision names the edge), and what the summary holds and how often.
3. *Decided for a team's report (third open register, P-32):* quarterly, within 15 working days of quarter end, with the content in Inputs (guarantee 13). Still open: what a report outside the cycle must contain (a domain's own report, an event report) (entry, open question 3).
4. The review afterwards (entry, open question 4).
5. *Settled (steward survey Risk & Compliance 5; second confirmation cycle, Q-026, Q-047 and Q-083, 10 December 2026):* each team's report comes on a row from its Project management (the Management Team's own from `mgmt:capability/team-risk-reporting`), the Technical Team's technical risk on its own row, and the fraud investigation's loss and risk entry on the rows from Accounting & financial reporting and from Compliance; `mgmt.undecided.risk-report-link-not-agreed` is no longer raised here.
6. Whether a risk entry may name a customer or a supplier, and who may read the register (entry, open question 7). Nothing identifying a person reaches the register by default (guarantee 10).
7. *Decided (third open register, P-32):* a report that does not come gets a reminder on the due date and is marked "not reported" 10 working days later; it blocks nothing (guarantee 13). The mark is a register state, not an error. *Decided 11 December 2026 (fourth open register, mgmt4-040 and bss4-060):* a second report of the same quarter is declined with `mgmt.declined.team-risk-report-already-received` (guarantee 14). The size below which a group is merged or withheld is fewer than 5 (third open register, P-15), and the reason comes to Enterprise risk.
