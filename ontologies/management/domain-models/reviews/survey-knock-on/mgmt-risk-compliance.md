---
id: mgmt:domain-model/review/survey-knock-on/mgmt-risk-compliance
status: draft
owner: Management Team (Governance)
---

# Steward survey knock-on, pass 1: Risk & Compliance

The decisions are those of `ontologies/management/domain-models/decisions-steward-survey.md`, rows "Risk & Compliance 1" to "Risk & Compliance 15". Rows 16 to 20 ("Other") were left alone: 16, 18 and 20 are "Same as" rows, and 17 and 19 concern other domains. Every changed entry, specification, contract and tool design keeps `status: draft` and cites the decision in its sources. Files are under `ontologies/management/knowledge-catalog/` (capabilities, specifications, contracts) and `ontologies/management/tools/operations/`, each named by the capability's slug.

## Changed

| Decision | File | What changed |
| --- | --- | --- |
| Risk & Compliance 1, 2, 3 | emergency-declaration-and-coordination (entry, spec, contract, operations) | Binding decisions taken by the CEO or the CTO by the emergency's domain, the other acting if one is unavailable, for the emergency's duration only. Enterprise risk declares, closes and coordinates, and decisions are reviewed afterwards. Referral goes through Consensus decisions & escalation or from the incident-role holder or Security operations, without waiting for the Privacy officer; a second referral joins the open case. The loss notice goes to Insurance programme management. 7 scenarios and guarantees 8 to 10 added; the emergency-closure undecided row removed; record-binding-decision callers now include the CEO and CTO roles. |
| Risk & Compliance 1, 7 | continuity-plan-exercising (entry, contract, operations) | An exercise runs only after an emergency is closed; findings name responsibilities, never people. Two undecided rows removed (emergency-closure, personal-data-in-exercise-findings), and the same two codes dropped from record-findings. |
| Risk & Compliance 5, 7 | corporate-continuity-planning (entry, contract) | Continuity input arrives in each team's approved report and names responsibilities only (guarantee 8). |
| Risk & Compliance 3, 14 | insurance-programme-management (entry, spec, contract, operations) | Insurance programme management is the single capability that faces insurers: it takes notice of any loss that may be insured, from any team. Insurers' conditions go to Talent acquisition, and Risk assessment and treatment supplies the risk-position conditions. It also runs the consent-terms check for counsel and for settlement of an insured claim. Guarantees 6 to 8 and 3 scenarios added. |
| Risk & Compliance 4, 5, 6, 7 | enterprise-risk-register (entry, spec, contract, operations) | A data-loss case gets a first report and a final report, and the case passes to the security journey if a security cause emerges. Each team sends one approved report per cycle, saying "no risk" when there is none. A risk is in the register before it is assessed. Only aggregates arrive, and small groups are merged or withheld. Guarantees 8 to 11 and 4 scenarios added. |
| Risk & Compliance 6 | risk-insight-sharing (entry, spec, contract, operations) | Insight goes back to every reporter over agreed rows (guarantee 6, 1 scenario). |
| Risk & Compliance 3, 6 | risk-assessment-and-treatment (entry, spec, contract, operations) | Only a risk that is in the register is assessed. Risk-position conditions go to Insurance programme management. Guarantees 7 and 8 and 1 scenario added. |
| Risk & Compliance 7, 8, 9 | control-remediation-follow-up (entry, spec, contract, operations) | An outside auditor's result stands. A failed retest keeps the same shortfall open under a revised fix. A fix that meets a legal obligation binds; other disagreements go to Governance. Certification findings, refusal or loss come in from Standards as shortfalls. Named evidence stays in Human Resources. Guarantees 6 to 11 and 4 scenarios added; two undecided rows and their codes removed (fix-disagreement-with-operating-domain, failed-retest-not-defined). |
| Risk & Compliance 7, 8, 9 | control-testing (entry, spec, contract, operations) | Evidence carries no personal data. The auditor's result stands and is recorded only. Control status carries certification shortfalls to the register and the board. Guarantees 7 to 9 and 2 scenarios added. |
| Risk & Compliance 10 | regulatory-filings-and-inspections (entry, spec, contract, operations) | Routine filings and health and safety reports go through here with one approval of the whole filing (guarantees 8 and 9, 3 scenarios). |
| Risk & Compliance 7, 10 | health-and-safety-obligation-tracking (entry, spec, contract, operations) | The report goes through Regulatory filings and inspections. Incident facts identify no one. Error rows were replaced with existing codes, two undecided rows were removed, approve-health-and-safety-content is marked "To be removed", and 2 scenarios were added. |
| Risk & Compliance 10 | regulator-relationship-management (entry, spec header, contract, operations) | This capability keeps the record only; delivery to the regulator now uses the existing `mgmt.declined.regulator-dealing-not-conducted-here`. |
| Risk & Compliance 10, 11, 13, 14 | government-inquiry-response (entry, spec, contract, operations) | An assessment, enquiry or audit runs here (the tax case is a concrete case of it). Compliance requests holds, may widen one, and requests release at closure. A privacy review happens only when personal data is found. Counsel is instructed from Disputes & claims, and an agency penalty is decided by the delegated limits. Guarantees 8 to 13 and 4 scenarios added; four undecided rows and their codes removed. |
| Risk & Compliance 12 | sanctions-and-export-screening (entry, spec, contract, operations) | Contract drafting waits for the party's screening result, and a team's vendor is screened at selection on request (guarantee 7, 2 scenarios). The supplier-checks row is replaced with `mgmt.not-ready.screening-match-not-decided`. |
| Risk & Compliance 12 | outbound-disclosure-compliance-check (entry, spec, contract, operations) | The check is a step of a sale's stage 7 and release waits for it (guarantee 7, 1 scenario). |
| Risk & Compliance 12 | obligations-register-publication (entry, spec, contract, operations) | Translation into standards starts only after publication (guarantee 7, 1 scenario). |
| Risk & Compliance 13, 14 | dispute-settlement-and-resolution (entry, spec, contract, operations) | The decision depends on size. Within delegated limits it is taken in Disputes & claims. Above a limit the CEO decides once Governance lists it, and the settlement is signed in Governance. A material matter goes to the board. A service credit is decided by Customer success & accounts within the team pricing limit. An insured claim follows the policy's consent terms. Preconditions 4 and 5, guarantees 6 to 8, 3 inputs, 3 outputs and 5 scenarios added. |
| Risk & Compliance 14, 15 | outside-counsel-instruction (entry, spec, contract, operations) | Counsel for disputes and inquiries is instructed from Disputes & claims and bought through Corporate purchasing. Counsel for an insured claim follows the consent terms. Once counsel is instructed, the case rests on counsel's analysis. Guarantees 7 to 9 and 2 scenarios added; the `mgmt.undecided.counsel-bought-through-procurement` row and code removed. |
| Risk & Compliance 13, 14, 15 | defence-direction (entry, spec, contract, operations) | The case rests on counsel's analysis, with Legal supplying history and earlier advice. The defence of an insured claim follows the consent terms. Settlement decisions are passed on under the delegated limits. Guarantees 6 to 8 and 1 scenario added. |
| Risk & Compliance 13, 15 | supplier-claim-pursuit (entry, spec, contract, operations) | Pursuit is decided by the delegated limits (CEO above a limit, the board for a material matter). A fraud-loss finding comes straight from Accounting & financial reporting. Guarantee 6 and 1 scenario added. |
| Risk & Compliance 15 | lawsuit-and-claim-intake (entry, spec, contract, operations) | Direct inputs from Customer success & accounts, Employment & separation and Accounting & financial reporting. Intake runs beside Legal's first reading. Guarantees 8 and 9 and 2 scenarios added. |
| Risk & Compliance 15 | fraud-prevention-strategy (entry, spec, contract, operations) | Fraud implicating the Financial controller is investigated under Compliance with an outside investigator (guarantee 8, 1 scenario); no operation added. |

## Graph changes needed

| Decision | Team graph | Change |
| --- | --- | --- |
| Risk & Compliance 1 | Management | Remove the emergency-closure gap in the emergency journey; closing sits with `mgmt:capability/emergency-declaration-and-coordination`. Add `relates_to` from `mgmt:role/chief-executive-officer` and `mgmt:role/chief-technology-officer` to that capability (binding decisions). (applied) |
| Risk & Compliance 2 | Management | The emergency referral stage uses Consensus decisions & escalation as a contributing capability, beside a direct referral from the incident-role holder or Security operations & incident response. (applied) |
| Risk & Compliance 4 | Management | `mgmt:journey/customer-data-loss-risk-report`: put the duty-to-notify check before customers are told; add a first report and a final report; add a hand-over to the security journey when a security cause emerges. (applied) |
| Risk & Compliance 6 | Management | `mgmt:capability/risk-assessment-and-treatment` `requires` `mgmt:capability/enterprise-risk-register` (the risk is in the register before it is assessed). (applied) |
| Risk & Compliance 3 | Management | `mgmt:capability/delegated-limit-setting` `requires` `mgmt:capability/risk-assessment-and-treatment` (risk-position conditions), as the insurance and risk contracts now state. (applied) |
| Risk & Compliance 9 | Management | Control-testing cycle, stage 3: a gap for certification shortfalls from Standards; `mgmt:capability/control-remediation-follow-up` `relates_to` `mgmt:subdomain/standards`. (applied) |
| Risk & Compliance 10 | Management | The health and safety reporting journey, stage 3, uses `mgmt:capability/regulatory-filings-and-inspections`. (applied) |
| Risk & Compliance 10 | Management | The tax assessment or audit journey `is_a` the inquiry journey that `mgmt:capability/government-inquiry-response` runs (a concrete case). (not applied: `validate_graphs.py` allows a journey `is_a` only an abstract journey, and the inquiry journey is not abstract; tried and reverted) |
| Risk & Compliance 12 | Management | `mgmt:journey/obligation-adoption`: publication (stage 5) before translation into standards (stage 4); reorder. (applied) |
| Risk & Compliance 12 | Business Support | `bss:capability/contract-drafting` `requires` `mgmt:capability/sanctions-and-export-screening`. (applied) |
| Risk & Compliance 12 | Product Team | `pt:capability/outside-service-contracting` `requires` `mgmt:capability/sanctions-and-export-screening` (screening at selection, on request). (applied) |
| Risk & Compliance 12 | Management | `mgmt:journey/product-sale-or-spin-off`, stage 7, uses `mgmt:capability/outbound-disclosure-compliance-check`. (applied) |
| Risk & Compliance 13, 14 | Management | The inquiry journey uses `mgmt:capability/outside-counsel-instruction` and `mgmt:capability/dispute-settlement-and-resolution` (counsel; agency penalty). (applied) |
| Risk & Compliance 13 | Management | `mgmt:capability/dispute-settlement-and-resolution` `triggers` `mgmt:capability/above-limit-contract-signature` (a settlement above a limit). Add a stage or gap for the board on material matters in `mgmt:journey/lawsuit-defence`, stage 7. (applied) |
| Risk & Compliance 13 | Management | A "Disputes and claims lead" role: either relabel `mgmt:role/disputes-and-claims-coordinator` or add a role. This is a role question, so it is parked (Open points). (not applied: a role question, parked as the row says) |
| Risk & Compliance 13 | Management, Product Team | `mgmt:journey/customer-dispute-claim`, stage 5: fill the gap with the Product Team's service-credit capability in Customer success & accounts (needs `pt-customer-success` or the owning agent to name it). (applied) (not applied: product-team (the capability is not named)) |
| Risk & Compliance 14 | Management | `mgmt:capability/outside-counsel-instruction` `triggers` `mgmt:capability/corporate-purchasing` (replaces `parallel_with`). `mgmt:capability/outside-counsel-instruction` and `mgmt:capability/dispute-settlement-and-resolution` each `requires` `mgmt:capability/insurance-programme-management` for an insured claim (the consent check). (applied) |
| Risk & Compliance 15 | Management | A capability for investigating fraud that implicates the Financial controller, placed under Compliance, with an outside investigator (or a deviation of `mgmt:capability/financial-fraud-investigation`); `mgmt:journey/suspected-financial-fraud` would need a branch. (not applied: names no exact capability id or label to add) |
| Risk & Compliance 15 | Management | `mgmt:capability/lawsuit-and-claim-intake` `relates_to` `mgmt:subdomain/employment-separation`, `mgmt:subdomain/accounting-financial-reporting` and `pt:subdomain/customer-success-accounts` (direct rows). (applied) |

## Error codes needed

| Decision | Team | Code | Meaning |
| --- | --- | --- | --- |
| Risk & Compliance 1 | Management | `mgmt.not-permitted.emergency-binding-decision-not-by-founder-role` | A binding emergency decision is offered by someone other than the CEO or the CTO (by the emergency's domain); it does not bind. (applied) |
| Risk & Compliance 1 | Management | `mgmt.undecided.emergency-declaring-authority` (meaning update) | The emergency touches both the CEO's and the CTO's domains and who decides is not decided. (applied) |
| Risk & Compliance 1 | Management | `mgmt.undecided.emergency-closure` (retire after `enterprise-risk-to-brand` is updated) | Closing is now decided (Enterprise risk). It is still used in that cross-domain contract. (not applied: still used outside errors.md, so kept: undecided.emergency-closure) |
| Risk & Compliance 2 | Management | `mgmt.declined.emergency-already-open` | A second referral of a situation already open joins that case rather than opening a new one. (applied) |
| Risk & Compliance 5 | Management | `mgmt.not-ready.team-risk-report-not-received` | A team's approved report for the cycle has not arrived (no "no risk" report either). (applied) |
| Risk & Compliance 5 | Management | `mgmt.declined.team-risk-report-already-received` | A second report for the same cycle from the same team. (applied) |
| Risk & Compliance 7 | Management | `mgmt.not-permitted.fact-identifies-a-person` | A fact sent to Risk & Compliance identifies a person, or a group is too small to hide one. It is refused, with the reason. (applied) |
| Risk & Compliance 7 | Management | Retire `mgmt.undecided.personal-data-in-exercise-findings` and `mgmt.undecided.incident-facts-identifying-a-person` | Now decided. (not applied: still used outside errors.md, so kept: undecided.incident-facts-identifying-a-person; the others in the row are retired or not defined) |
| Risk & Compliance 8 | Management | `mgmt.declined.remediation-disagreement-to-governance` | A disagreement over a fix that does not meet a legal obligation is passed to Governance. (applied) |
| Risk & Compliance 8 | Management | Retire `mgmt.undecided.fix-disagreement-with-operating-domain` and `mgmt.undecided.failed-retest-not-defined` | Now decided. (applied) |
| Risk & Compliance 8, 9 | Management | `mgmt.undecided.audit-and-control-testing-split` (meaning update) | The outside auditor's result stands. Only certification versus control testing remains. (applied) |
| Risk & Compliance 10 | Management | Retire `mgmt.undecided.health-and-safety-report-route`, `mgmt.not-ready.health-and-safety-report-not-approved` and `mgmt.declined.health-and-safety-report-not-accepted` | The report goes through Regulatory filings and inspections. Check each code's other users first. (applied) |
| Risk & Compliance 10 | Management | `mgmt.undecided.delivery-to-regulator-from-history` (meaning update or retire) | Regulator relationship management keeps the record only. One row in its contract still cites the code. (applied) |
| Risk & Compliance 10, 11 | Management | Retire `mgmt.undecided.personal-data-for-an-inquiry` | Now decided: a privacy review only when personal data is found. (not applied: still used outside errors.md, so kept: undecided.personal-data-for-an-inquiry) |
| Risk & Compliance 10 | Management | `mgmt.undecided.legal-hold-release-not-defined` (meaning update) | Release is decided for inquiries (Compliance requests it at closure). It stays open for disputes, where the code is still used. (applied) |
| Risk & Compliance 13 | Management | Retire `mgmt.undecided.agency-penalty-or-settlement-authority` | Now decided by the delegated limits. (applied) |
| Risk & Compliance 13 | Management | `mgmt.undecided.settlement-decision-authority` and `mgmt.undecided.claim-pursuit-decision-authority` (meaning update) | The delegated limit is not set, or the CEO's decision is not yet on Governance's list. (applied) |
| Risk & Compliance 13 | Management | `mgmt.undecided.settlement-signature-route` (meaning update) | Only signature within limits is open; above a limit, the settlement is signed in Governance. (applied) |
| Risk & Compliance 13 | Management | `mgmt.not-ready.settlement-awaits-ceo-decision` | A settlement or pursuit above a limit has no CEO decision yet. (applied) |
| Risk & Compliance 13 | Management | `mgmt.not-ready.service-credit-not-decided` | A settlement includes a service credit that Customer success & accounts has not decided. (applied) |
| Risk & Compliance 14 | Management | Retire `mgmt.undecided.inquiry-counsel-instruction` and `mgmt.undecided.counsel-bought-through-procurement` | Now decided. (not applied: still used outside errors.md, so kept: undecided.counsel-bought-through-procurement; the others in the row are retired or not defined) |
| Risk & Compliance 14 | Management | `mgmt.undecided.insurer-control-of-defence` (meaning update) | The policy's consent terms for an insured claim are not recorded, so they cannot be checked. (applied) |
| Risk & Compliance 14 | Management | `mgmt.not-ready.insurer-consent-not-checked` | Counsel or a settlement for an insured claim has not been through the consent check. (applied) |
| Risk & Compliance 12 | Management | Check `mgmt.undecided.supplier-checks-before-choice` | It was removed from sanctions-and-export-screening. It may still be used by vendor sourcing. (not applied: still used in management/knowledge-catalog/policies/trade-compliance-programme-and-screening-sit-in-compliance.md, so kept) |

## Context-map links implied

| Decision | From | To | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| Risk & Compliance 2 | Consensus decisions & escalation (Management; and each team's Team Management) | Enterprise risk | Referral of a possible emergency | customer/supplier (applied: technical, already present) (applied: product-team, already present) (applied: business-support) (applied: management, already present) |
| Risk & Compliance 2 | Security operations & incident response (Business Support) | Enterprise risk | Referral of a possible emergency | customer/supplier (applied: business-support, already present) (applied: management, already present) |
| Risk & Compliance 3 | Any team or subdomain | Enterprise risk | Notice of a loss that may be insured | open host service (applied, already present) |
| Risk & Compliance 3 | Enterprise risk | Talent acquisition | Insurers' conditions for the published conditions of employment | customer/supplier (applied, already present) |
| Risk & Compliance 4 | Product Team (the domain that reports data loss) | Enterprise risk | First and final report of customer data loss | customer/supplier (applied: product-team) (applied: management, already present) |
| Risk & Compliance 5 | Each team's Team Management; the Technical Team's technical risk reporting | Enterprise risk | One approved risk report per cycle ("no risk" when none), with key-person dependency and continuity input | customer/supplier (applied: technical) (not applied: product-team: names no Product Team subdomain for the risk report) |
| Risk & Compliance 6 | Enterprise risk | Every reporting team | Risk insight back to the reporter | open host service (applied: product-team, already present) (applied: management, already present) |
| Risk & Compliance 8 | Compliance | Governance | A remediation disagreement that does not rest on a legal obligation | customer/supplier (applied, already present) |
| Risk & Compliance 9 | Standards | Compliance | Certification findings, refusal or loss, as shortfalls | customer/supplier (applied, already present) |
| Risk & Compliance 9 | Compliance | Governance | Control status, for the board | customer/supplier (applied, already present) |
| Risk & Compliance 10 | Compliance | Records management & retention (Business Support) | Requests to widen or release a legal hold | customer/supplier (existing hold row widened) (applied: business-support) (applied: management, already present) |
| Risk & Compliance 11 | Privacy & data protection (Business Support) | Compliance | Privacy review when personal data is found in an inquiry | customer/supplier (applied: business-support) (applied: management, already present) |
| Risk & Compliance 12 | Compliance | Regulatory & compliance advisory (Business Support, Contract drafting) | The party's screening result | published language (applied: business-support) (applied: management, already present) |
| Risk & Compliance 12 | Purchasing & outside services (Product Team) | Compliance | A request to screen a vendor at selection | customer/supplier (applied: product-team) (applied: management, already present) |
| Risk & Compliance 13 | Disputes & claims | Governance | A settlement or pursuit above a limit for the CEO's decision and signature; a material matter for the board | customer/supplier (applied, already present) |
| Risk & Compliance 13 | Disputes & claims | Customer success & accounts (Product Team) | Request for a service-credit decision in a settlement; the decision back | customer/supplier (a service to the team, not a gate) (applied: product-team) (applied: management, already present) |
| Risk & Compliance 14 | Disputes & claims | Procurement | Engagement of outside counsel as a corporate purchase | customer/supplier (applied, already present) |
| Risk & Compliance 14 | Compliance | Disputes & claims | Request for counsel in a government inquiry | shared kernel (same domain; no context-map row needed) (not applied: same domain, shared kernel; the row says no row is needed) |
| Risk & Compliance 15 | Customer success & accounts (Product Team) | Disputes & claims | A customer dispute that has become a claim | customer/supplier (applied: product-team) (applied: management, already present) |
| Risk & Compliance 15 | Employment & separation | Disputes & claims | A claim by an employee or former employee | customer/supplier (applied, already present) |
| Risk & Compliance 15 | Accounting & financial reporting | Disputes & claims | A fraud finding that caused a loss | customer/supplier (applied, already present) |
| Risk & Compliance 15 | Compliance | Outside investigator (external party) | Instruction to investigate fraud implicating the Financial controller | anti-corruption layer (applied: management, already present) |

## Domain map

| Decision | Team | Open question closed, or text that now states an old position |
| --- | --- | --- |
| Risk & Compliance 1 | Management | Who decides in an emergency is closed by The Board's row of 7 December 2026. Still open: who decides when both the CEO's and the CTO's domains are touched, and where the after-review sits. (applied: open question 6 already carries the closed and the still-open parts) |
| Risk & Compliance 6 | Management | Already recorded in the domain map's Decisions from review (row 210); nothing to change. (applied: nothing to change) |
| Risk & Compliance 13 | Management | The Disputes & claims description says nothing of delegated limits; it may need a sentence on decisions within and above limits and the board's part. (applied) |
| Risk & Compliance 15 | Management | The Compliance description could add investigation of fraud implicating the Financial controller, with an outside investigator. The "Who owns employee expenses, company cards and financial fraud?" row states investigation in Accounting & financial reporting without this exception. (applied) |
| Risk & Compliance 14 | Management | External parties: "external legal counsel" connects to Disputes & claims and Compliance. Counsel for inquiries is now instructed from Disputes & claims, so the Compliance link should read as advice only. (not applied: external parties are in the context map, not the domain map) |

## Other domains' files

| Decision | Agent | File | What it needs |
| --- | --- | --- | --- |
| Risk & Compliance 1 | `mgmt-strategy-governance` | `ontologies/management/knowledge-catalog/contracts/enterprise-risk-to-brand-*` (cross-domain) | It still raises `mgmt.undecided.emergency-closure`; closing is now decided. |
| Risk & Compliance 2 | `mgmt-team-management` | Consensus decisions & escalation entries and contracts | A referral to Enterprise risk, and the incident-role exception to consensus. (applied) |
| Risk & Compliance 2, 4 | `bss-data-management-security` | Security operations & incident response; Privacy & data protection | A direct referral without waiting for the Privacy officer; the duty-to-notify check before customers are told. |
| Risk & Compliance 3 | `mgmt-human-resources` | Talent acquisition (published conditions of employment) | Insurers' conditions as an input. (applied) |
| Risk & Compliance 5 | `pt-team-management`, `tech-*` (technical risk reporting) | Team Management and technical risk reporting entries | One approved report per cycle; "no risk" when none; aggregates only. |
| Risk & Compliance 7 | `mgmt-human-resources` | Organizational well-being; HR aggregate reporting | Named health and safety and control-test evidence stays in HR; send aggregates, merge or withhold small groups. (applied) |
| Risk & Compliance 9 | `mgmt-shared-operations` | Standards (certification) | Findings, refusal or loss go to Compliance as shortfalls; certifications to pursue are proposed to the Management Team. |
| Risk & Compliance 10 | `mgmt-finance-investor-relations` | Tax & statutory filings; tax assessment or audit journey | Routine questions on a filed return stay in Tax; an assessment runs the inquiry journey. |
| Risk & Compliance 12 | `bss-legal` | `bss:capability/contract-drafting` (entry, contract) | Contract drafting requires the party's screening result. |
| Risk & Compliance 12 | `pt-*` owning Purchasing & outside services | `pt:capability/outside-service-contracting` | A request to screen a vendor at selection. |
| Risk & Compliance 12 | `mgmt-shared-operations` | Standards (regulatory requirement to standard) | Translation starts only after publication. |
| Risk & Compliance 12 | `mgmt-strategy-governance` | Product portfolio (sale or spin-off, stage 7) | The outbound disclosure check is a step of stage 7. |
| Risk & Compliance 13 | `mgmt-strategy-governance` | `above-limit-contract-signature`; policy `contracts-above-delegated-limits-signed-in-governance`; the list of CEO decisions | Settlements above a limit are listed for the CEO and signed in Governance; the board decides material matters. |
| Risk & Compliance 13 | Product Team agent for Customer success & accounts | Service-credit capability | Decides a service credit in a settlement within the team pricing limit. |
| Risk & Compliance 14 | `mgmt-shared-operations` | `corporate-purchasing` (entry, contract) | Engagement of outside counsel from Disputes & claims. |
| Risk & Compliance 15 | `mgmt-human-resources` | Employment & separation | A row straight to Disputes & claims for claims by employees and former employees. (not applied: a context-map row is the cartographers' work, and no Employment & separation capability is named to send the claim) |
| Risk & Compliance 15 | `mgmt-finance-investor-relations` | `financial-fraud-investigation`; Accounting & financial reporting | A row straight to Disputes & claims for a fraud loss; fraud implicating the Financial controller is not investigated there. |
| Risk & Compliance 15 | `bss-legal` | `dispute-case-support`; the cross-domain contract to Disputes & claims | Once counsel is instructed, Legal supplies history and earlier advice, not the case analysis; the first reading runs beside intake. |
| Risk & Compliance 4 (Other: Finance 4 "Same as") | `mgmt-finance-investor-relations` | Payables | How a settlement or judgment is paid (`mgmt.undecided.settlement-payment-not-defined`). |

## Open points

| Decision | Why it could not be carried through |
| --- | --- |
| Risk & Compliance 1 | Who decides when an emergency touches both founders' domains, and where the after-review sits, are not decided. No operation closes an emergency, because a new operation needs a permission in `permissions.yaml`. |
| Risk & Compliance 2 | No operation joins a second referral to an open case; it needs a new permission. |
| Risk & Compliance 5 | What follows a team report that does not come is not stated. |
| Risk & Compliance 10 | Operations to widen or release a legal hold from Compliance need new permissions; none were added. Health and safety's approve operation is marked "To be removed" but stays until `permissions.yaml` is reassembled. |
| Risk & Compliance 13 | The delegated limits and what makes a matter material have no values. "Disputes and claims lead" is a role question and is parked; the files name the candidate coordinator role. No operation hands an above-limit settlement or pursuit to Governance, or a service credit to Customer success & accounts. Refunds in a settlement are not covered. |
| Risk & Compliance 14 | No insurance policy's consent terms are recorded, so the check has nothing to check against. No operation takes Compliance's request for counsel in an inquiry. |
| Risk & Compliance 15 | No capability, operation or external-party entry exists for the investigation under Compliance with an outside investigator. What passes back to Employment & separation for an employee's claim is not stated. |
| All | The validators (`scripts/validate_catalog.py`, `scripts/validate_tools.py`) could not be run in this pass, because no shell was available to this agent. Every code used in the changed files was already used or defined before, and every guarantee and precondition number cited by an operation exists in its contract. A run is still needed. |

## Pass 2: rows from other domains

Rows addressed to `mgmt-risk-compliance` in the other agents' "Other domains' files" sections. Paths are under `ontologies/management/`. No shell was available, so the validators were not run.

| From | Decision | File | What changed, or why not |
| --- | --- | --- | --- |
| `bss-data-management-security` | DMS 5 | knowledge-catalog/capabilities/emergency-declaration-and-coordination.md | Already there: an unanswered out-of-hours alert comes to the emergency route as a referral; source cited |
| `bss-data-management-security` | DMS 7 | knowledge-catalog/capabilities/government-inquiry-response.md | Already there: a data protection authority's later inquiry into a breach is led here; source cited |
| `bss-data-management-security` | DMS 13 | knowledge-catalog/capabilities/government-inquiry-response.md; capabilities/lawsuit-and-claim-intake.md | Already there: each lifts only its own holds, through its own capabilities |
| `bss-legal` | Legal 14 | contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md; capabilities, contracts and tools/operations/obligations-register-publication | Already there: the register is the single source, `mgmt.undecided.register-and-advisory-view-differ` no longer raised, changes in the law arrive from Legal |
| `bss-legal` | Legal 6, 14 | knowledge-catalog/policies/mandatory-cross-team-change-declared-in-shared-services-management.md | Not applied: the policy and its capability sit in Shared services management (Shared Operations' file), and the row itself notes a conflict between that and Compliance. Left as an open point for the steward |
| `bss-legal` | Legal 15 | capabilities, contracts, specifications, policies and tools/operations of trade-compliance-programme | Already there: a classification is recorded as given, naming the product and the programme version (scenario, guarantee 5) |
| `bss-people-enablement`, `bss-legal` | People Enablement 17; Legal 17 | capabilities/outside-counsel-instruction.md; contracts/outside-counsel-instruction.md | Already there: one outside counsel relationship (guarantee 10) |
| `bss-legal` | Legal 7 | capabilities/lawsuit-and-claim-intake.md | Already there: a dispute that grew out of an obligation question is passed whole. The two journeys' stages are in the graph, not here |
| `bss-people-enablement` | People Enablement 3 | contracts/obligations-register-publication.md | Already there: People-practice training & materials reads the register directly (guarantee 8, outputs, two proposed `triggers` rows). The graph edges are the knowledge steward's |
| `mgmt-finance-investor-relations` | Finance 4 | capabilities and contracts risk-appetite-reporting | Already there: a shortfall above appetite triggers the immediate report |
| `mgmt-finance-investor-relations` | Finance 9 | capabilities/fraud-prevention-strategy.md; contracts/fraud-prevention-strategy.md | Already there: anonymised findings, and a named hand-over for an outside investigator |
| `mgmt-finance-investor-relations` | Finance 14 | capabilities and contracts outbound-disclosure-compliance-check, government-inquiry-response | Already there: every outward raise document passes the check; securities regulators' inquiries are taken over here |
| `mgmt-shared-operations` | SO3 | capabilities, contracts and specifications enterprise-risk-register; capabilities and contracts control-remediation-follow-up | Register: input row, guarantee 12 and a scenario for the risk of an accepted exception or open shortfall; source added to entry, contract and specification. Control remediation: certification findings were already carried (Risk & Compliance 9); source added to entry and contract |
| `mgmt-shared-operations` | SO5 | capabilities/corporate-continuity-planning.md; contracts/corporate-continuity-planning.md | Entry exception and contract guarantee 9 (no scenario): the Management Team decides a shared vendor's exit by consensus after Enterprise risk has checked the continuity plan; sources added. The "risk appetite to Procurement" part is not applied: the row names no message, and the appetite is set in Governance and reported to it |
| `mgmt-strategy-governance` | SG8 | contracts/control-remediation-follow-up.md; capabilities/control-remediation-follow-up.md | The outside auditor's findings come from Governance; input row, exception line and open question 6 changed; sources added. The context-map row from Governance to Compliance is the cartographers' |
| `pt-go-to-market` | GTM 2 | capabilities, contracts and specifications sanctions-and-export-screening | Already there: a pending match lets negotiation go on; signing and activation wait (guarantee 8) |
| `pt-go-to-market` | GTM 17 | capabilities/lawsuit-and-claim-intake.md | Already there: a handed-back chargeback is recorded as a claim on the hand-back alone |
| `mgmt-team-management`, `mgmt-human-resources` | R&C 2; R&C 3, 7, 15 | none | Not rows for this agent: they report what those agents applied from this file's own rows |
