---
id: mgmt:domain-model/review/open-register-2/confirm-apply/mgmt-risk-compliance
status: draft
owner: Management Team (Risk & Compliance)
---

# Confirmations of 10 December 2026, Step 2: mgmt-risk-compliance

Carried through for the Risk & Compliance domain (Enterprise risk, Compliance, Disputes & claims): confirmations 4 (checked, nothing to change), 5, 10, 15, 16, 20 and 23. Confirmations 1, 2, 3, 9, 13, 14 and 19 touch no file of this domain. Points 8 and 21 are not this agent's. Paths are under `ontologies/management/` unless stated. Only this domain's catalog entries, specifications, contracts and tool designs were changed; nothing was committed. The checks were not run here (no shell in this pass); the new codes below fail `validate_catalog.py` and `validate_tools.py` until the steward adds them to `errors.md`.

## Changed

| Point | File | Change |
| --- | --- | --- |
| 5, 20 | knowledge-catalog/contracts/controller-fraud-outside-investigation.md | Input "The legal hold request": Compliance holds the hold notice. New output "What to preserve" to Accounting & financial reporting (only which records; never the notice or who is implicated). Output "Notice that an investigation is open" now reads "of someone in Accounting & financial reporting ... whoever is investigated". Guarantee 8 names a row for each reader (point 20). Guarantee 9 says Governance is told whenever someone in Accounting & financial reporting is investigated. New guarantee 12 (Compliance holds the hold notice). New error row `mgmt.not-permitted.fraud-hold-notice-outside-compliance`. Open question 6 decided. Links and Rules updated. Source `CONFIRMATIONS.md (4, 5, 20)` added. |
| 5, 20 | knowledge-catalog/specifications/controller-fraud-outside-investigation.feature | New scenario "Compliance holds the hold notice and Accounting & financial reporting is told only what to preserve". Scenario "Governance is told that an investigation of the Financial controller is open" renamed and widened to "of someone in Accounting & financial reporting". Header: the hold-notice point removed from "Not covered"; source added. |
| 4, 5, 20 | knowledge-catalog/capabilities/controller-fraud-outside-investigation.md | The graph label is now confirmed (point 4). Exceptions: Governance is told whenever someone in Accounting & financial reporting is investigated; a row for each reader; Compliance holds the hold notice. The hold-notice point is removed from "Not settled". Open question 6 decided; new open question 7 records points 4 and 20. Source added. |
| 5, 20 | tools/operations/controller-fraud-outside-investigation.yaml | `issue-investigator-instruction`: when_to_use widened; legal hold input note (Compliance holds the notice); Governance notice note "whenever someone in Accounting & financial reporting is investigated"; new output "What to preserve" to `mgmt:subdomain/accounting-financial-reporting`; guarantee 12; new code `mgmt.not-permitted.fraud-hold-notice-outside-compliance`; open note updated. `hand-over-investigation-findings` open note: rows for each reader drawn under point 20. Header updated. |
| 10, 16 (#77), 23 | knowledge-catalog/contracts/enterprise-risk-register.md | Output "Risk signals" becomes "The register summary" to Product portfolio management on its own row (Strategy & Governance 11). Error row `mgmt.undecided.risk-signals-to-portfolio-not-agreed` removed. Open question 2 settled, with what is still open. Related-capabilities note reworded. Team-report input: delivery risk now comes from `pt:capability/release-planning-and-rollback`, with `devops-to-enterprise-risk-delivery-risk` retired and the `release-deployment` edge removed (point 10). Sources added. |
| 10, 16 | knowledge-catalog/capabilities/enterprise-risk-register.md | Exceptions (pt-029 bullet): delivery risk now comes from Release planning and rollback (point 10). Open question 2 decided (Strategy & Governance 11). Open question 5: the delivery-risk link is reworded. |
| 16 (#77), 23 | tools/operations/enterprise-risk-register.yaml | `read-risk-register`: new output "The register summary" to `mgmt:subdomain/product-portfolio-management`; code `mgmt.undecided.risk-signals-to-portfolio-not-agreed` removed; when_not_to_use and open note updated. New `events:` block that consumes `pt:event/customer-data-loss-handling/report-of-actions-taken`, `pt:event/production-ai-agent-oversight/ai-agent-risk-reported` and `tech:event/technical-risk-reporting/technical-risk-reported` (operation `record-risk-report`). Open question rewritten: why `pt:event/release-deployment/delivery-risk-reported` is not consumed (point 10). |
| 16 (#78) | knowledge-catalog/contracts/risk-appetite-reporting.md | New guarantee 7: a position above the appetite is reported to Governance at once and Governance tells the board at once; nobody accepts a risk above the appetite (domain map, Decisions from review, 7 December 2026). Error row `mgmt.undecided.risk-position-above-appetite` removed. Open question 2 settled. Source added. |
| 16 (#78) | knowledge-catalog/capabilities/risk-appetite-reporting.md | Open question 2 decided. |
| 16 (#78) | tools/operations/risk-appetite-reporting.yaml | `propose-risk-position-report`: when_to_use (at once when the position goes above the appetite); guarantees + 7. `approve-risk-position-report`: code removed; guarantees + 7; when_not_to_use and open note updated. |
| 16 (#78, #81) | knowledge-catalog/contracts/risk-assessment-and-treatment.md | New guarantees 9 (a treatment not agreed goes to Governance for direction; one meeting a legal obligation binds) and 10 (nobody accepts a residual risk above the appetite). The two `undecided` rows are replaced by `mgmt.declined.risk-treatment-disagreement-to-governance` and `mgmt.not-permitted.risk-above-appetite-accepted` (both new). Open questions 2 and 3 settled; which row carries the disagreement to Governance stays open. Sources added. |
| 16 (#78, #81) | knowledge-catalog/capabilities/risk-assessment-and-treatment.md | Open questions 2 and 3 decided. Whether Governance's direction binds a Product Team is left open. |
| 16 (#78, #81) | tools/operations/risk-assessment-and-treatment.yaml | `record-agreed-treatment`: both codes replaced; guarantees + 9 and 10; when_not_to_use and open note updated. `record-treatment-progress`: code replaced by `mgmt.not-permitted.risk-above-appetite-accepted`; guarantees + 10. |
| 16 (#55) | knowledge-catalog/contracts/outbound-disclosure-compliance-check.md | Output goes to Governance only, as an input to the gate's one decision; Governance tells the submitter (Strategy & Governance 10). Guarantee 4 reworded. Error row `mgmt.undecided.disclosure-gate-two-halves` removed. Open question 2 settled. Decisions link added. |
| 16 (#55) | knowledge-catalog/capabilities/outbound-disclosure-compliance-check.md | The one-decision gate moves to "Settled"; open question 1 decided; source added. |
| 16 (#55) | tools/operations/outbound-disclosure-compliance-check.yaml | `approve-clearance` and `decline-clearance`: the outputs to "open" (the submitter) are removed and the outputs to Governance carry the Strategy & Governance 10 note; the code is removed from `approve-clearance`; open note and open question reworded. |
| 16 (#92, doubtful #77) | knowledge-catalog/contracts/control-testing.md | Output "The control findings" goes to Governance over the row Compliance to Governance ("control status, for the board"). Error rows `mgmt.undecided.control-findings-to-governance-link-not-agreed` and `mgmt.undecided.audit-and-control-testing-split-not-defined` removed. Open questions 3 and 4 settled. Links reworded. Sources added. |
| 16 | knowledge-catalog/capabilities/control-testing.md | Open question 4 decided; open question 5 decided for the outside auditor (Strategy & Governance 8, Risk & Compliance 8). |
| 16 | tools/operations/control-testing.yaml | `propose-control-test-result` and `record-auditor-test-result`: split code removed. `approve-control-test-result`: findings code removed and new output "The control findings" to `mgmt:subdomain/governance`. When_not_to_use, open notes and open question updated. |
| 16 (#93) | knowledge-catalog/contracts/control-remediation-follow-up.md | Inputs from Governance (auditor's findings) and Standards (certification), and the output to Governance (disagreement), now name their existing context-map rows. Error row `mgmt.undecided.audit-shortfall-link-not-agreed` replaced by the existing, unused `mgmt.declined.remediation-disagreement-to-governance` (Risk & Compliance 8). Open questions 2 and 6 settled: a government inquiry's findings arise inside Compliance, so they need no row. Links reworded. Source added. |
| 16 (#93) | knowledge-catalog/capabilities/control-remediation-follow-up.md | Open question 2: the row and the code are named. |
| 16 (#93) | tools/operations/control-remediation-follow-up.yaml | `record-control-shortfall`: the audit findings input now comes from `mgmt:subdomain/governance` (was "open"); certification note names the row; code removed; open note updated. `approve-control-fix`: adds `mgmt.declined.remediation-disagreement-to-governance`; when_not_to_use and open note updated. |
| 16 (#99) | knowledge-catalog/contracts/dispute-settlement-and-resolution.md | Output "What the corporation must pay" goes to Payables as a payment due (Risk & Compliance other 16, same as Finance & Investor Relations 4). Error row removed. Open question 3 settled; which Payables capability takes it stays open. Intro sentence and sources updated. |
| 16 (#99) | knowledge-catalog/capabilities/dispute-settlement-and-resolution.md | Open question 3 decided. |
| 16 (#99) | tools/operations/dispute-settlement-and-resolution.yaml | `record-dispute-outcome`: payment output to `mgmt:subdomain/payables` (was "open"); code removed; when_not_to_use and open note updated. |
| 16 (#102) | knowledge-catalog/contracts/fraud-prevention-strategy.md | Both finding inputs name the row Accounting & financial reporting to Compliance. Error row `mgmt.undecided.fraud-findings-link-not-agreed` removed. Open question 3 settled for findings. Guarantee 8 and open question 7 now point to `controller-fraud-outside-investigation`. Related-capabilities note reworded. Source added. |
| 16 (#102) | knowledge-catalog/capabilities/fraud-prevention-strategy.md | Open question 3 decided for findings. |
| 16 (#102), 23 | tools/operations/fraud-prevention-strategy.yaml | Findings input note names the row; code removed; open note updated. Open questions: the findings row has no contract or event yet; `strategy-published` waits for a consumer in Finance; guarantee 8 points to the outside-investigation capability. |
| 16 (#52) | knowledge-catalog/contracts/compliance-to-organizational-well-being-health-and-safety-obligations.md (owner: Compliance) | The incident facts identify nobody (Risk & Compliance 7; Human Resources 16). Error row `mgmt.undecided.incident-facts-identifying-a-person` replaced by the existing, unused `mgmt.not-permitted.fact-identifies-a-person` (rule Risk & Compliance 7). Required table, Permitted interactions, Shared meaning, section text and open question 1 updated. Sources added. |
| 15 | knowledge-catalog/contracts/emergency-declaration-and-coordination.md | Open question 3: the code for an undecided closure is retired with no replacement; the closure is `record-emergency-closure`, guarantee 9. Source `CONFIRMATIONS.md (15, 23)` added. |
| 23 | tools/operations/emergency-declaration-and-coordination.yaml | Consumes three emergency referrals, each with operation `record-emergency-declaration`: `pt:event/emergency-referral-and-response/emergency-referred`, `bss:event/security-incident-escalation/emergency-referral` and `tech:event/emergency-referral-and-response/emergency-referral`. The open question names the consumers each emitted declaration event waits for. |
| 23 | tools/operations/obligations-register-publication.yaml | Consumes `bss:event/legal-obligation-tracking/new-or-changed-obligation` (operation `hand-over-identification-request`, contract `compliance-to-regulatory-compliance-advisory-legal-obligations`). Open question updated. |

## Graph changes needed

| Point | Change |
| --- | --- |
| 10 | Product Team graph: remove `pt:capability/release-deployment` `relates_to` `mgmt:subdomain/enterprise-risk`. This is the Product Team steward's change, recorded here because it is this domain's link. The Management edge from `mgmt:capability/enterprise-risk-register` to the Product Team's DevOps ("source of delivery risk") stays: Release planning and rollback sits in DevOps. |
| 16 (#77) | None proposed. Whether `mgmt:capability/investment-case-management` and `mgmt:capability/team-failure-determination` now `require` `mgmt:capability/enterprise-risk-register` is not named by Strategy & Governance 11; the `precedes` edges stay. |
| 16 (#99) | None proposed. The `precedes` edge from `dispute-settlement-and-resolution` to `mgmt:capability/supplier-payment` rests on the journey gap. Which Payables capability takes a payment due is for `mgmt-finance-investor-relations`. |

## Error codes needed

In `ontologies/management/knowledge-catalog/contracts/errors.md`. Retired rows keep their row and cite the deciding record (rule mgmt-099).

**Point 16, confirmed by this agent and to retire.** The steward's matches are confirmed for every code below. The "Still cited by" column shows where another domain must stop citing a code before it is retired.

| Code | Steward list row | Decision | Still cited by (other domains) |
| --- | --- | --- | --- |
| retire `mgmt.undecided.forecast-shortfall-escalation` | 1, #45 | Finance & Investor Relations 4; domain map "What follows when the reported risk position goes above the appetite?" | `payment-run-planning.md` table (`mgmt-finance-investor-relations`) |
| retire `mgmt.undecided.incident-facts-identifying-a-person` | 1, #52 | Risk & Compliance 7; Human Resources 16. Replaced by `mgmt.not-permitted.fact-identifies-a-person` | none in a table (`workplace-health-and-safety.md` mentions it in prose only) |
| retire `mgmt.undecided.disclosure-gate-two-halves` | 1, #55 | Strategy & Governance 10 | none in a table (`disclosure-policy.md` mentions it in prose only) |
| retire `mgmt.undecided.risk-signals-to-portfolio-not-agreed` | 1, #77 | Strategy & Governance 11 | none |
| retire `mgmt.undecided.risk-position-above-appetite` | 1, #78 | domain map rows of 7 December 2026 (who accepts; what follows). Replaced by `mgmt.not-permitted.risk-above-appetite-accepted` in risk assessment | none |
| retire `mgmt.undecided.risk-treatment-disagreement` | 1, #81 | Strategy & Governance other 18. Replaced by `mgmt.declined.risk-treatment-disagreement-to-governance` | none |
| retire `mgmt.undecided.audit-and-control-testing-split-not-defined` | 1, #92 | Risk & Compliance 9 (with 8; Strategy & Governance 8) | `certification-and-external-audits.md` table and `.yaml` (`mgmt-shared-operations`) |
| retire `mgmt.undecided.audit-shortfall-link-not-agreed` | 1, #93 | Risk & Compliance 9; Strategy & Governance 8 | `certification-and-external-audits.md` table, Related capabilities and `.yaml` (`mgmt-shared-operations`) |
| retire `mgmt.undecided.people-risk-aggregation-level` | 1, #94 | Risk & Compliance 7. Suggested replacement `mgmt.not-permitted.fact-identifies-a-person`. The size threshold is policy content (open question 13), so no `undecided` code is needed for it | `aggregate-people-risk-reporting`, `organizational-well-being-to-enterprise-risk-aggregate-people-risk`, `retention-risk-review` (contracts and `.yaml`, `mgmt-human-resources`). Agreement needed from `mgmt-human-resources`; if it keeps the code for the threshold, it stays |
| retire `mgmt.undecided.counsel-bought-through-procurement` | 1, #98 | Risk & Compliance 14; row Disputes & claims to Procurement | none |
| retire `mgmt.undecided.settlement-payment-not-defined` | 1, #99 | Risk & Compliance other 16 (= Finance & Investor Relations 4) | none |
| retire `mgmt.undecided.personal-data-for-an-inquiry` | 1, #101 | Risk & Compliance 11 | none |
| retire `mgmt.undecided.fraud-findings-link-not-agreed` | 1, #102 | Finance & Investor Relations 9; row Accounting & financial reporting to Compliance | none |
| retire `mgmt.undecided.fraud-findings-handover-not-agreed` | 1, #103 | mgmt2-031 and confirmation 20 | `financial-fraud-investigation.md` table and `.yaml` (`mgmt-finance-investor-relations`) |
| retire `mgmt.undecided.control-findings-to-governance-link-not-agreed` | Doubtful #77: confirmed by this agent | Risk & Compliance 9 ("Compliance's control status carries them to the register and the board"); row Compliance to Governance ("control status, for the board", decided under Risk & Compliance 8 and 9) | none |

**Point 15.** Retire `mgmt.undecided.emergency-closure`, with no replacement code: the closure is an input from Enterprise risk (`record-emergency-closure`, contract guarantee 9; Risk & Compliance 1; mgmt2-046, pt2-011). No Management contract table or tool design cites it. The last Management prose mention was reworded. The Technical and Product Team prose mentions and the `tech` vocabulary row belong to their stewards. Correct its "Raised by" column when the row is marked retired.

**New codes:**

| Code | Meaning | Raised by | Next | Retry | Rule |
| --- | --- | --- | --- | --- | --- |
| `mgmt.declined.risk-treatment-disagreement-to-governance` | The owning domain or team and Enterprise risk do not agree a treatment that does not meet a legal obligation; nothing is imposed and the disagreement goes to Governance, which gives direction. | `mgmt:catalog/contract/risk-assessment-and-treatment` | Take the matter to Governance and wait for its direction. | after change | Management decisions-steward-survey.md, Strategy & Governance other 18; CONFIRMATIONS.md (16) |
| `mgmt.not-permitted.risk-above-appetite-accepted` | A residual risk above the risk appetite is to be accepted for the corporation, by the owner or anyone else; nothing is accepted and the risk stays open in the register. | `mgmt:catalog/contract/risk-assessment-and-treatment` | Keep treating it with the owner; if it cannot be brought within appetite, Governance drafts a change to the appetite for the board. | no | Management domain map, Decisions from review, "Who accepts a residual risk that stays above the risk appetite after treatment?" (7 December 2026) |
| `mgmt.not-permitted.fraud-hold-notice-outside-compliance` | The hold notice for an outside fraud investigation, or more than what to preserve, is asked for by or is to go to Accounting & financial reporting; Compliance keeps the notice and Accounting & financial reporting is told only what to preserve. | `mgmt:catalog/contract/controller-fraud-outside-investigation` | Preserve what it was told to preserve. | no | ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (5) |

**"Raised by" corrections:** `mgmt.not-permitted.fact-identifies-a-person` is now raised by `mgmt:catalog/contract/compliance-to-organizational-well-being-health-and-safety-obligations` (it said "none yet"). `mgmt.declined.remediation-disagreement-to-governance` is now raised by `mgmt:catalog/contract/control-remediation-follow-up` (it said "none yet"). For both, the "Next" column can be filled from those contracts.

**Doubtful codes kept open.** No decision settles these, so they stay `undecided`: Management doubtful rows 26, 27, 47, 52, 54, 56, 65, 67, 68, 78, 79, 80, 81, 82, 83, 84, 87, 89 and 91, as the steward gives them. The Business Support doubtful row 64, `bss.undecided.security-incident-escalation-criteria`, also stays open: Data Management & Security 5 does not state the criteria.

## Context-map links implied

All in `ontologies/management/domain-models/context-map.md` and inside the Management Team. They are for the cartographer.

| Point | Row |
| --- | --- |
| 16 (#77) | Widen row "Product portfolio management – Enterprise risk (both ways)" (line 63), or add a row Enterprise risk to Product portfolio management: "Enterprise risk's register summary, for the portfolio review" (Strategy & Governance 11). |
| 16 (#99) | Widen row Disputes & claims to Payables (line 155) with "; a settlement, judgment or agency penalty the corporation owes, as a payment due" (Risk & Compliance other 16, same as Finance & Investor Relations 4). |
| 16 (#81) | Widen row 42 (Enterprise risk to Governance) with "; a risk treatment the owner and Enterprise risk do not agree, for Governance's direction" (Strategy & Governance other 18). The decision names Governance but not the row, so this is listed for confirmation. |
| 20 | Row 119 (Compliance to Governance): "notice that an outside investigation of the Financial controller is open" becomes "notice that an outside investigation of someone in Accounting & financial reporting is open". |
| 5, 20 | The cartographer's new Compliance to Accounting & financial reporting reader row (point 20) also carries "which records to preserve under a legal hold for an outside fraud investigation (never the hold notice)" (point 5). |

## Domain map

None. The Compliance line already carries the widened wording (point 4).

## Other domains' files

| Point | Owner | File | Change |
| --- | --- | --- | --- |
| 16 (#45) | `mgmt-finance-investor-relations` | `knowledge-catalog/contracts/payment-run-planning.md` (line 74) | Replace `mgmt.undecided.forecast-shortfall-escalation`: a shortfall above appetite starts Enterprise risk's immediate report (Finance & Investor Relations 4). |
| 16 (#103) | `mgmt-finance-investor-relations` | `knowledge-catalog/contracts/financial-fraud-investigation.md` (line 82), `tools/operations/financial-fraud-investigation.yaml` (line 145) | Replace `mgmt.undecided.fraud-findings-handover-not-agreed`: rows for each reader are drawn (confirmation 20). |
| 5 | `mgmt-finance-investor-relations` | `financial-fraud-investigation` entry and contract | On the controller-implicated branch, Accounting & financial reporting holds no hold notice and is told only what to preserve. |
| 16 (#92, #93) | `mgmt-shared-operations` | `knowledge-catalog/contracts/certification-and-external-audits.md` (lines 79, 80, 97), `tools/operations/certification-and-external-audits.yaml` (lines 52, 160) | Remove both codes. Certification findings reach Compliance as shortfalls over the row Standards to Compliance (Risk & Compliance 9). The "Not `requires` until a row carries them" note can be revisited. |
| 16 (#94) | `mgmt-human-resources` | `aggregate-people-risk-reporting`, `organizational-well-being-to-enterprise-risk-aggregate-people-risk`, `retention-risk-review` (contracts and tool designs) | Suggested replacement `mgmt.not-permitted.fact-identifies-a-person` (Risk & Compliance 7); the threshold stays policy content. Needs agreement from `mgmt-human-resources`. |
| 23 | `mgmt-strategy-governance` | `tools/operations/emergency-communications-coordination.yaml` | Consume `mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-communications` (contract `enterprise-risk-to-brand-corporate-communications-declared-emergencies`). |
| 23 | `mgmt-strategy-governance` | `tools/operations/board-reporting.yaml` | Consume `mgmt:event/risk-appetite-reporting/risk-appetite-reporting` (contract `enterprise-risk-to-governance-risk-appetite-reporting`). |
| 23 | `pt-management` (Product Team steward) | `ontologies/product-team/tools/operations/emergency-referral-and-response.yaml` | Consume `mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-product-team`. |
| 23 | `bss-data-management-security` | `ontologies/business-support/tools/operations/security-incident-escalation.yaml` | Consume `mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-security-operations`. |
| 23 | `tech-team-management` | `ontologies/technical/tools/operations/emergency-referral-and-response.yaml` | Consume `mgmt:event/emergency-declaration-and-coordination/emergency-declared-for-technical-team`. |
| 23 | `mgmt-finance-investor-relations` | `tools/operations/financial-fraud-controls.yaml` | Consume `mgmt:event/fraud-prevention-strategy/strategy-published` (contract `compliance-to-accounting-financial-reporting-fraud-prevention-strategy`). |
| 23 | `mgmt-human-resources` | `tools/operations/workplace-health-and-safety.yaml` | Consume `mgmt:event/health-and-safety-obligation-tracking/health-and-safety-obligations-published`. |
| 23 | `pt-go-to-market` or `pt-product-development` | the Product Team tool design that refers a prospective customer for screening | Consume `mgmt:event/sanctions-and-export-screening/screening-result` and `.../match-decision` (contract `compliance-to-product-engineering-trade-compliance-programme-and-screening`). The receiving subdomain is the open cross-team point below. |
| 10, 23 | `pt-product-development` (Product Team steward) | `ontologies/product-team/tools/operations/release-deployment.yaml` (event at line 217; output to Enterprise risk at line 168) | Remove the event `pt:event/release-deployment/delivery-risk-reported` and the output to `mgmt:subdomain/enterprise-risk`: their contract `pt:catalog/contract/devops-to-enterprise-risk-delivery-risk` is retired (point 10). Delivery risk travels as the periodic input from Release planning and rollback into the team's approved report. |

Already resolved (no action): `mgmt:event/obligations-register-publication/register-version-published` is consumed by Business Support's `legal-awareness-training`. `mgmt:event/trade-compliance-programme/programme-version-published` is consumed by the Product Team's `product-trade-classification`.

## Open points

| Point | Open |
| --- | --- |
| 23 | The sanctions-screening events name `pt:subdomain/product-engineering` as counterpart (the Product Team context map). Both graphs place the referral and the action on the result in Sales & customer contracts (cross-domain contract open question 1). Which Product Team agent consumes them is a cross-team point; this agent does not choose. |
| 23 | The Product Team's `team-risk-reporting` and the other teams' approved risk reports emit no event yet. The Risk & Compliance 5 rows into Enterprise risk have no cross-domain contract, so `record-risk-report` consumes no event for them. |
| 16 (#81) | Strategy & Governance other 18 says Governance gives direction on an unagreed treatment. It does not say whether that direction binds a Product Team or only returns the matter to it, or which row carries it. |
| 16 (#78, #81) | Guarantee 7 of risk appetite reporting and guarantees 9 and 10 of risk assessment and treatment have no specification scenario. None was added, because the decisions give the rule, not scenarios (compare confirmation 13). |
| 16 (#94) | The size below which a group is too small to hide a person stays policy content (Management open question 13). |
| 16 (#99) | Which Payables capability takes a payment due from Disputes & claims is not named. |
| 16 (#77) | What the register summary holds and how often it is sent are not decided, and no cross-domain contract exists for its row. |
| 20 | The context-map rows for the readers are the cartographer's. The files here cite confirmation 20 and do not repeat row numbers. |
| mgmt2-042 | Who reviews the binding decisions of a closed emergency is still a role question. |
| 15 | None. No replacement code is needed for `mgmt.undecided.emergency-closure`: FINAL-SET pt2-011 says none replaces it. |

## Proposals for The Board

None. Points 8 and 21 are for `pt-finance`, `pt-product-development` and `mgmt-shared-operations`.
