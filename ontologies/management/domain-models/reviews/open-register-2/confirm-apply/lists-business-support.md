---
id: mgmt:domain-model/review/open-register-2/confirm-apply/lists-business-support
status: draft
owner: Management Team (Governance)
---

# Step 1 lists: Business Support Team (knowledge-steward, 10 December 2026)

Prepared from [`BRIEF.md`](BRIEF.md), [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md) (points 15, 16, 23) and [`../LEFT-OPEN.md`](../LEFT-OPEN.md). Nothing is changed here; this is a worklist for the Business Support domain agents' pass (step 2). Nothing is invented: a match is listed only where a recorded decision answers the code's own question, and the rest is separate as doubtful. The owning agent is taken from the capability of each citing file (for a cross-domain contract, the sending subdomain's domain; for a code no file contains, from the contracts named in its `errors.md` row).

Abbreviations. **SS** = `ontologies/business-support/domain-models/decisions-steward-survey.md` (the row named, by its question label, or by the register item id in the open-register tables). **DM** = `ontologies/business-support/domain-models/domain-map.md`, "Decisions from review" (row named by its question). Contract and tool-design names are file names without extension; names with a prefix (`pt:`, `mgmt:`, `tech:`) are in that team's catalog.

Method note: `knowledge-catalog/contracts/errors.md` has 407 `bss.undecided.*` rows; 27 are already marked `retired`, which leaves **380** to check (the 380 include codes the survey did not touch). The match is by meaning against the Business Support tables only; decisions in other teams' tables that may also answer a code are named in the doubtful list where noticed, not searched exhaustively.

## Counts

| List | Count |
| --- | --- |
| 1. Point 16, settled codes (matches) | 95 |
| 1b. Point 16, doubtful (not matched, listed separately) | 73 |
| 1c. Not listed: no recorded decision answers the code (stays open) | 212 |
| 2. Point 15, codes of this team to retire now | 0 (see list 2: none of the point's codes carries the `bss.` prefix; one is mislabelled) |
| 3. Point 23, warnings for this team's tool designs | 60 (all "event not consumed" 56, "event not emitted" 4); plus 2 Management files and 1 Technical file noted |

## List 1: Point 16, settled `bss.undecided.*` codes

Each row: the decision that answers the code, why, the files that cite it, and the owning domain agent for the confirm-and-retire step. "also" lists capability entries, specifications and competency questions that mention the code (not contracts or tool designs; reviews and `errors.md` itself are left out). Retirement should follow the row style already used in `errors.md` (status `retired`, "Settled and retired: ..." in the source column).

| # | Code | Decision | Why it answers the code | Cited in | Owning agent |
| --- | --- | --- | --- | --- | --- |
| 1 | `bss.undecided.no-product-results-baseline` | SS: Financial Advisory 5 | Advice goes out without product results, as partial advice on the budget effect naming the missing inputs. (Covers budget and expense advice; the P&L, cost-driver and credit citations need the owner to confirm.) | contracts: pricing-budgeting-expense-advisory-to-team-budget-pl-advice, expense-advice, cost-driver-analysis, funding-and-phasing-options, product-p-l-reporting, pricing-budgeting-expense-advisory-to-customer-success-accounts-advice-on-the-financial-effect, credit-and-refund-advice, budget-planning-advice; tool designs: cost-driver-analysis, credit-and-refund-advice; also: competency-questions(doma) | `bss-financial-advisory` |
| 2 | `bss.undecided.access-requester-not-defined` | DM: row "Where does granting a new employee's access sit" (4 Dec 2026); SS: Conflict 1 | Joiner setup triggers access provisioning, and joiner-and-leaver-setup sends the one signal to Identity & access management, so no requester role is needed. | contracts: access-provisioning; tool designs: access-provisioning; also: competency-questions(doma) | `bss-data-management-security` |
| 3 | `bss.undecided.own-hire-handover-message` | SS: open register bss-067 (b); Team Management other 18 | The team sends the selected person to Talent acquisition on a named row (Candidate screening support to Talent acquisition, sender the team). | contracts: hiring-under-corporate-procedures; tool designs: hiring-under-corporate-procedures; also: competency-questions(doma) | `bss-team-management` |
| 4 | `bss.undecided.own-candidates-screened-by-team-member` | SS: Team Management 3 | The member who screened takes part in selection as an ordinary member. | no contract or tool design contains the code (errors.md row names: member-selection); also: competency-questions(doma) | `bss-team-management (from errors.md row)` |
| 5 | `bss.undecided.own-persistent-deadlock-criteria` | SS: Conflict 4; Coaching & Advice 1; DM: rows of 5 Dec and 7 Dec 2026 | Any member may escalate once consensus facilitation has failed; facilitation then escalation to Governance is the procedure. | contracts: escalation-to-management-team, consensus-decision-making; tool designs: consensus-decision-making, escalation-to-management-team; also: competency-questions(doma) | `bss-team-management` |
| 6 | `bss.undecided.obligation-change-message` | SS: Legal 14; People Enablement 3 | Regulatory & compliance advisory passes changes to Compliance, which updates the register; People-practice training & materials reads the register directly. | contracts: legal-constraint-explanation; tool designs: legal-constraint-explanation | `bss-legal` |
| 7 | `bss.undecided.listing-change-notice-message` | SS: People Enablement 5 | People-practice training & materials publishes, versions and tells teams itself; the service catalog only lists the service, so no notice to the catalog is needed. | no contract or tool design contains the code (errors.md row names: service-catalog-publication); also: competency-questions(doma) | `bss-service-management (from errors.md row)` |
| 8 | `bss.undecided.materials-publication-and-versioning` | SS: People Enablement 5 | Publishing, versioning and marking releases belong to People-practice training & materials, not the service catalog. | no contract or tool design contains the code (errors.md row names: service-catalog-publication); also: competency-questions(doma) | `bss-service-management (from errors.md row)` |
| 9 | `bss.undecided.privacy-check-of-materials` | SS: People Enablement 4 | The trainer works from the published privacy requirements, asks the Privacy officer when unsure and checks a release against them at approval; no separate check capability. | no contract or tool design contains the code (errors.md row names: privacy-requirements-publication); also: competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 10 | `bss.undecided.screener-feedback-collection` | SS: People Enablement 6; second register bss2-040 | Feedback from teams and screeners sits in the new people-practice materials feedback capability. | no contract or tool design contains the code (errors.md row names: service-satisfaction-measurement) | `bss-service-management (from errors.md row)` |
| 11 | `bss.undecided.usage-report-for-non-product-team` | SS: Team Management other 17 | Every team receives a usage report. | contracts: team-usage-reporting; tool designs: team-usage-reporting; also: competency-questions(doma) | `bss-service-management` |
| 12 | `bss.undecided.usage-report-readers` | SS: Team Management other 17 | Every team may read usage reports (counted per team and service, no individuals); subject to confirmation by Data Management & Security. | contracts: service-usage-demand-reporting-to-team-budget-pl-usage-reports, team-usage-reporting; tool designs: team-usage-reporting; also: competency-questions(doma) | `bss-service-management` |
| 13 | `bss.undecided.handover-and-revocation-order` | SS: Conflict 2 | Access is revoked when the departure takes effect; the handover is planned to finish before then and otherwise continues from preserved records and break-glass custody. | contracts: member-departure-handover | `bss-team-management` |
| 14 | `bss.undecided.handover-without-the-member` | SS: Conflict 2 | An unfinished handover continues from preserved records and break-glass custody. | contracts: member-departure-handover; tool designs: member-departure-handover | `bss-team-management` |
| 15 | `bss.undecided.identity-retirement-before-access-removed` | SS: Data Management & Security 8 | Identity retirement requires access revocation. | no contract or tool design contains the code (errors.md row names: identity-lifecycle-management); also: competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 16 | `bss.undecided.leaver-signal-not-defined` | SS: Conflict 1; Data Management & Security 8 | Human Resources publishes the fact to joiner-and-leaver-setup, which sends the one signal; joiner and leaver setup triggers revocation. | contracts: identity-lifecycle-management; tool designs: identity-lifecycle-management; also: competency-questions(doma) | `bss-data-management-security` |
| 17 | `bss.undecided.privileged-access-left-without-holder` | SS: Data Management & Security 9 | The team names sole-held access and finds a second holder before removal; single holders are flagged to the holding team. | no contract or tool design contains the code (errors.md row names: privileged-access-register); also: competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 18 | `bss.undecided.responsibility-no-member-takes` | SS: Team Management 9 | With no present member able to cover, the team decides by consensus between a staffing need and outside help. | contracts: member-departure-handover, responsibility-allocation; tool designs: member-departure-handover, responsibility-allocation; also: responsibility-allocation(capa) | `bss-team-management` |
| 19 | `bss.undecided.shared-secret-handover-on-departure` | SS: Data Management & Security 9 | Identity & access management changes shared secrets at revocation; the team names them in its handover. | no contract or tool design contains the code (errors.md row names: privileged-access-register); also: competency-questions(doma), mgmt:competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 20 | `bss.undecided.shared-secrets-handover` | SS: Data Management & Security 9 | Same: the team names shared secrets in its handover; Identity & access management changes them at revocation. | contracts: member-departure-handover; tool designs: member-departure-handover; also: competency-questions(doma) | `bss-team-management` |
| 21 | `bss.undecided.single-holder-flag-handover-message` | SS: Data Management & Security 9; open register bss-058 | The flag goes to the holding team (Membership & hiring); the break-glass reader is Workplace technology & support. | contracts: privileged-access-register; tool designs: privileged-access-register; also: competency-questions(doma) | `bss-data-management-security` |
| 22 | `bss.undecided.cost-allocation-method-not-defined` | SS: Financial Advisory 2 | Until the method is agreed the P&L view is produced on an interim method stated in the output and labelled provisional. | contracts: profit-participation-calculation, product-p-l-reporting, pt:product-p-l-review; tool designs: pt:product-p-l-review; also: competency-questions(doma), pt:product-p-l-review(capa) | `bss-financial-advisory`, `pt-finance` |
| 23 | `bss.undecided.p-l-report-definitions-not-defined` | SS: Financial Advisory 2 | Same: interim method until report definitions are agreed. | contracts: business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards, product-p-l-reporting; also: competency-questions(doma) | `bss-financial-advisory`, `bss-marketing-analytics-enablement` |
| 24 | `bss.undecided.p-l-view-from-open-period` | SS: Financial Advisory 1 | The P&L view is built once for each closed period from the books. | contracts: profit-participation-calculation, product-p-l-reporting; also: competency-questions(doma) | `bss-financial-advisory` |
| 25 | `bss.undecided.first-responsibilities-of-transferred-member` | SS: Team Management 5 | First responsibilities are allocated by consensus first, then the first TMLU is negotiated. | no contract or tool design contains the code (errors.md row names: tmlu-negotiation); also: competency-questions(doma) | `bss-team-management (from errors.md row)` |
| 26 | `bss.undecided.own-tmlu-negotiation-not-concluded` | SS: Team Management 6; Conflict 20; open register bss-118 | Without agreement nothing is recorded; mediation by a Coaching & Advice member outside the debate, then Governance, then back to the team. | contracts: tmlu-negotiation; tool designs: tmlu-negotiation; also: competency-questions(doma) | `bss-team-management` |
| 27 | `bss.undecided.legal-hold-notice-handover-message` | SS: Data Management & Security 14; open register bss-059 | Legal hold handling notifies every holder; the notice routing carries a list of holders per team. | contracts: legal-hold-handling, licence-clearance-recording, mgmt:equipment-disposal, pt:production-ai-agent-oversight; tool designs: licence-clearance-recording, legal-hold-handling, mgmt:equipment-disposal, pt:production-ai-agent-oversight; also: competency-questions(doma) | `bss-data-management-security`, `bss-legal`, `mgmt-shared-operations`, `pt-product-development` |
| 28 | `bss.undecided.legal-hold-on-departure` | DM: row "Who may request a legal hold" | Only Legal, Disputes & claims and Compliance may request a hold; a departure alone is not a request. | contracts: legal-hold-handling; tool designs: legal-hold-handling; also: competency-questions(doma) | `bss-data-management-security` |
| 29 | `bss.undecided.legal-hold-release-requester` | SS: Data Management & Security 13 | Only the requester that placed a hold may ask to lift it. | no contract or tool design contains the code (errors.md row names: legal-hold-handling); also: competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 30 | `bss.undecided.own-cover-no-member-able` | SS: Team Management 9 | The team decides by consensus between a staffing need and outside help, after its own budget check. | contracts: responsibility-cover-planning; also: competency-questions(doma) | `bss-team-management` |
| 31 | `bss.undecided.own-allocation-consensus` | SS: Team Management 4 and 5 | Allocation of responsibilities is agreed by the team's consensus. | contracts: responsibility-allocation; tool designs: responsibility-allocation | `bss-team-management` |
| 32 | `bss.undecided.own-original-tmlu-custody` | SS: second open register, points confirmed, point 2 (B, 10 Dec 2026) | Each team keeps its originals; Governance receives an original only when a termination case starts, from the member's team; Business Support follows the same rule. (LEFT-OPEN point 2(a) read this before the answer.) | contracts: tmlu-record-keeping; tool designs: tmlu-record-keeping; also: competency-questions(doma) | `bss-team-management` |
| 33 | `bss.undecided.own-planning-and-matching-order` | SS: Team Management 8 | Work is planned first, then matched. | contracts: work-to-commitment-matching; also: competency-questions(doma) | `bss-team-management` |
| 34 | `bss.undecided.own-tmlu-agreement-before-recording` | SS: Conflict 20; Coaching & Advice 12 | A TMLU is recorded only after the agreement of those affected. | contracts: tmlu-record-keeping; also: competency-questions(doma) | `bss-team-management` |
| 35 | `bss.undecided.own-tmlu-commitments-for-matching` | SS: Team Management 8; second register bss2-060 | Matching reads commitment facts only, never TMLU content. | contracts: tmlu-record-keeping | `bss-team-management` |
| 36 | `bss.undecided.own-work-plan-approval-by-team` | SS: Team Management 4 | The work plan is agreed by the team's consensus. | no contract or tool design contains the code (errors.md row names: team-work-planning); also: competency-questions(doma) | `bss-team-management (from errors.md row)` |
| 37 | `bss.undecided.contract-ending-outside-product-ending` | SS: Legal 11 | Contract ending and transfer support covers any contract ending, a single vendor exit included. | no contract or tool design contains the code (errors.md row names: contract-ending-and-transfer-support) | `bss-legal (from errors.md row)` |
| 38 | `bss.undecided.cost-allocation-of-planned-cost` | SS: Financial Advisory 1 | Planned costs, a planned pay adjustment included, go through Pricing, budgeting & expense advisory, not cost allocation. | contracts: cost-allocation; also: competency-questions(doma) | `bss-financial-advisory` |
| 39 | `bss.undecided.outside-counsel-as-capacity-remedy` | SS: Legal 17 | Outside counsel may take more of the work in a capacity shortfall; a Business Support role still instructs and approves. | contracts: outside-counsel-engagement; also: competency-questions(doma) | `bss-legal` |
| 40 | `bss.undecided.outside-counsel-buying-and-budget` | SS: Service Management 1 | Business Support buys outside help from its own team budget within its limits, through a purchase stage including signature routing. | contracts: outside-counsel-engagement; tool designs: outside-counsel-engagement; also: competency-questions(doma) | `bss-legal` |
| 41 | `bss.undecided.own-plan-adjustment-after-divergence` | SS: Team Management 10 | Project management adjusts the work plan; any change to the budget is agreed by the team's consensus. | contracts: budget-to-actuals-tracking | `bss-team-management` |
| 42 | `bss.undecided.price-outside-pricing-limit` | SS: Legal 10 | A price beyond the Management pricing limit goes to Governance as a request. | no contract or tool design contains the code (errors.md row names: pricing-advice); also: pt:competency-questions(doma) | `bss-financial-advisory (from errors.md row)` |
| 43 | `bss.undecided.pricing-advice-for-proposed-product` | SS: Financial Advisory 10 | Pricing advice is given from cost estimates and comparables, checked against the team pricing limit as it would apply. | contracts: pricing-advice; tool designs: pricing-advice; also: competency-questions(doma) | `bss-financial-advisory` |
| 44 | `bss.undecided.build-or-buy-routing-of-buying-request` | SS: Procurement Advisory 4 | Teams reach the Technical Team's build-or-buy evaluation by service request. | contracts: sourcing-options-advice, purchase-requirements-definition | `bss-procurement-advisory` |
| 45 | `bss.undecided.delegated-signature-authority-holder` | SS: Legal 1; Conflict 10; open register bss-013 | A Contract support role on Governance's list of signatories signs within the limit (delegated-contract-signing). | no contract or tool design contains the code (errors.md row names: signature-routing); also: competency-questions(doma) | `bss-legal (from errors.md row)` |
| 46 | `bss.undecided.vendor-assessment-required-before-signature` | SS: Legal 2; Data Management & Security 12 | Vendor security applies to vendors and its check comes before the team's choice, results reaching contract drafting. | no contract or tool design contains the code (errors.md row names: vendor-security-requirements); also: competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 47 | `bss.undecided.vendor-non-conformance-handling` | SS: Legal 3 | "Not met" is a risk handled by an exception, a compensating control or not buying. | contracts: security-policy-risk-to-vendor-management-vendor-security-requirements, vendor-security-requirements-guidance, policy-non-conformance-handling; tool designs: vendor-security-requirements-guidance, policy-non-conformance-handling, vendor-security-requirements; also: competency-questions(doma) | `bss-data-management-security`, `bss-procurement-advisory` |
| 48 | `bss.undecided.vendor-security-requirements-for-non-vendor-contract` | SS: Legal 2 | Vendor security applies to vendors only. | contracts: vendor-security-requirements; tool designs: vendor-security-requirements; also: competency-questions(doma) | `bss-data-management-security` |
| 49 | `bss.undecided.security-risk-treatment-and-acceptance` | SS: Data Management & Security 11; DM row of 7 Dec 2026 | The owning team accepts a risk only within appetite, in writing and time-limited; nobody accepts above appetite. | contracts: security-policy-risk-to-enterprise-risk-security-risk, security-risk-assessment, vulnerability-tracking, policy-non-conformance-handling; tool designs: policy-non-conformance-handling, vulnerability-tracking, security-risk-assessment; also: competency-questions(doma) | `bss-data-management-security` |
| 50 | `bss.undecided.vendor-check-before-choice` | SS: Data Management & Security 12 | Security and privacy checks come before the team's choice. | no contract or tool design contains the code (errors.md row names: vendor-selection-guidance); also: competency-questions(doma) | `bss-procurement-advisory (from errors.md row)` |
| 51 | `bss.undecided.obligation-view-handover-message` | SS: Legal 14 | Regulatory & compliance advisory passes changes to Compliance; others read Compliance's register. | contracts: marketing-compliance-guidance, legal-obligation-tracking; tool designs: legal-obligation-tracking, marketing-compliance-guidance; also: marketing-compliance-guidance(capa), competency-questions(doma) | `bss-legal`, `bss-marketing-analytics-enablement` |
| 52 | `bss.undecided.obligation-question-turned-dispute` | SS: Legal 7 | The question passes whole to Disputes & claims; Contract support continues only as dispute case support. | contracts: contract-obligation-advice; also: competency-questions(doma) | `bss-legal` |
| 53 | `bss.undecided.privacy-check-required` | SS: Data Management & Security 12; People Enablement 10 | Privacy checks come before the choice and are conditions of engaging a recruiting partner handling personal data. | contracts: data-protection-impact-checks, anonymised-pattern-sharing; tool designs: data-protection-impact-checks, anonymised-pattern-sharing; also: anonymised-pattern-sharing(capa), competency-questions(doma) | `bss-coaching-advice`, `bss-data-management-security` |
| 54 | `bss.undecided.vendor-check-holder` | SS: open register bss-041 | The vendor security check is held by `vendor-security-requirements` in Security policy & risk; privacy check in Privacy & data protection. | contracts: vendor-security-requirements-guidance; tool designs: vendor-security-requirements-guidance | `bss-procurement-advisory` |
| 55 | `bss.undecided.escalation-path-not-published` | SS: Conflict 4; Coaching & Advice 1 | The only required step is consensus facilitation; any member may escalate once it has failed. | contracts: escalation-readiness-guidance; tool designs: escalation-readiness-guidance; also: competency-questions(doma) | `bss-coaching-advice` |
| 56 | `bss.undecided.quote-comparison-against-budget-and-limits` | SS: Procurement Advisory 2 | Budget and limit guidance is its own stage after the comparison; missing limits or budget are recorded as "not given, values missing". | contracts: quote-comparison; also: competency-questions(doma) | `bss-procurement-advisory` |
| 57 | `bss.undecided.quote-comparison-found-wrong-at-review` | SS: Procurement Advisory 3 | A wrong comparison is corrected and the team notified even after ordering. | contracts: quote-comparison; also: competency-questions(doma) | `bss-procurement-advisory` |
| 58 | `bss.undecided.quote-not-comparable` | SS: Procurement Advisory 1 | A quote that does not fit is shown as it is, gaps flagged, with advice to query the vendor. | contracts: quote-comparison; also: competency-questions(doma) | `bss-procurement-advisory` |
| 59 | `bss.undecided.method-check-before-publication` | SS: Marketing & Analytics Enablement 1 | A method is published only after its compliance or data-use check passes. | no contract or tool design contains the code (errors.md row names: analytics-method-library); also: competency-questions(doma) | `bss-marketing-analytics-enablement (from errors.md row)` |
| 60 | `bss.undecided.method-revision-or-retirement` | SS: Marketing & Analytics Enablement 4 | A library review marks keep, revise or retire; a retired method stays readable, marked, for a notice period. | contracts: market-and-competitor-research-methods, goal-and-measure-setting-methods; tool designs: goal-and-measure-setting-methods, market-and-competitor-research-methods; also: competency-questions(doma), pt:competency-questions(doma) | `bss-marketing-analytics-enablement` |
| 61 | `bss.undecided.research-methods-for-corporate-market-intelligence` | SS: Marketing & Analytics Enablement 12 | The research methods serve corporate market intelligence, with a new row to Strategy. | no contract or tool design contains the code (errors.md row names: market-and-competitor-research-methods); also: competency-questions(doma) | `bss-marketing-analytics-enablement (from errors.md row)` |
| 62 | `bss.undecided.cost-driver-analysis-handover-to-team` | SS: Financial Advisory 3 | Financial Advisory's analyses reach a Product Team as one message landing in Team budget & P&L. | contracts: cost-driver-analysis | `bss-financial-advisory` |
| 63 | `bss.undecided.cost-driver-analysis-period` | SS: Financial Advisory 1 | Cost driver analysis rests on the P&L view of a closed period. | contracts: cost-driver-analysis; also: competency-questions(doma) | `bss-financial-advisory` |
| 64 | `bss.undecided.cost-driver-definition` | SS: Financial Advisory 2 | Same: cost driver analysis proceeds on an interim, provisional basis until drivers are defined. | contracts: cost-driver-analysis; also: competency-questions(doma) | `bss-financial-advisory` |
| 65 | `bss.undecided.results-explanation-destination` | SS: Financial Advisory 3 | Explanations land in Team budget & P&L. | contracts: product-results-explanation | `bss-financial-advisory` |
| 66 | `bss.undecided.applicant-record-in-restricted-repository` | SS: People Enablement 2 | Candidate screening support holds the applicant record during screening. | contracts: restricted-repository-management; also: competency-questions(doma) | `bss-data-management-security` |
| 67 | `bss.undecided.renewal-advice-for-customer-contract` | SS: Legal 8 | Advice on a customer renewal sits in Contract support. | contracts: renewal-and-exit-advice; tool designs: renewal-and-exit-advice; also: competency-questions(doma) | `bss-procurement-advisory` |
| 68 | `bss.undecided.departure-from-off-boarding-process` | SS: Legal 13 | Data rules, holds and contract obligations in the process bind; the rest may be departed from with a recorded reason. | contracts: contract-support-to-customer-success-accounts-customer-off-boarding-process, off-boarding-process-development; also: competency-questions(doma) | `bss-legal` |
| 69 | `bss.undecided.outside-training-adoption-decision` | SS: People Enablement 9 | The people-practice trainer role decides fit and buys within limits. | no contract or tool design contains the code (errors.md row names: external-training-programme-sourcing); also: competency-questions(doma) | `bss-people-enablement (from errors.md row)` |
| 70 | `bss.undecided.dependency-advice-after-vendor-loss` | SS: open register bss-086; Procurement Advisory 8 | Renewal and exit advice covers a vendor already failing. | contracts: vendor-dependency-advice; tool designs: vendor-dependency-advice; also: competency-questions(doma) | `bss-procurement-advisory` |
| 71 | `bss.undecided.reporting-standard-agreement-route` | SS: Marketing & Analytics Enablement 10 | Reporting standards are shared definitions adopted by choice; only company-wide ones go to Standards. | contracts: mgmt:standards-publication-and-versioning; also: mgmt:competency-questions(doma) | `mgmt-shared-operations` |
| 72 | `bss.undecided.own-unfulfilled-commitment-not-defined` | SS: Team Management 7 | Any member, the member concerned included, may raise a commitment missed by its agreed date. | no contract or tool design contains the code (errors.md row names: tmlu-review); also: competency-questions(doma) | `bss-team-management (from errors.md row)` |
| 73 | `bss.undecided.authoritative-licence-clearance-record` | SS: Procurement Advisory 6; Marketing & Analytics Enablement other 16 | Two records, each authoritative for its own, linked by component. | no contract or tool design contains the code (errors.md row names: licence-clearance-recording); also: competency-questions(doma), tech:competency-questions(doma) | `bss-legal (from errors.md row)` |
| 74 | `bss.undecided.data-loss-support-in-vendor-preparation` | SS: Procurement Advisory 8 | Data loss recovery support leaves stage 4 of vendor dependency preparation. | no contract or tool design contains the code (errors.md row names: data-loss-recovery-support); also: competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 75 | `bss.undecided.security-policy-exception-route` | SS: Data Management & Security 11 | Exceptions sit in Security policy & risk. | contracts: security-policy-and-standards, policy-non-conformance-handling, security-policy-risk-to-product-engineering-security-policies, pt:secure-coding; tool designs: policy-non-conformance-handling, security-policy-and-standards, pt:secure-coding | `bss-data-management-security`, `pt-product-development` |
| 76 | `bss.undecided.corporate-brand-in-marketing-methods` | SS: Marketing & Analytics Enablement 9 | Brand rules are advice for Business Support's methods unless approved as a standard. | contracts: mgmt:brand-usage-rules, mgmt:corporate-brand-stewardship; also: competency-questions(doma), mgmt:competency-questions(doma) | `mgmt-strategy-governance` |
| 77 | `bss.undecided.method-review-service-catalog-handover` | SS: Marketing & Analytics Enablement 4 | Service catalog & service levels receives all three review marks. | contracts: marketing-method-library; tool designs: marketing-method-library; also: competency-questions(doma) | `bss-marketing-analytics-enablement` |
| 78 | `bss.undecided.service-level-without-service-agreement` | SS: Marketing & Analytics Enablement 14 | A service level may be published before its agreement is in force, marked provisional. | contracts: service-level-definition; tool designs: service-level-definition | `bss-service-management` |
| 79 | `bss.undecided.authority-follow-up-route` | SS: Data Management & Security 7 | Later inquiries are led from Compliance with Privacy & data protection supplying facts. | contracts: privacy-request-handling; tool designs: privacy-request-handling; also: competency-questions(doma) | `bss-data-management-security` |
| 80 | `bss.undecided.lifting-hold-placed-by-another-requester` | SS: Data Management & Security 13; open register bss-048 | Same: only the placing requester asks to lift; Legal does not lift a hold Disputes & claims or Compliance placed. | contracts: legal-hold-requests, regulatory-compliance-advisory-to-records-management-retention-legal-hold-requests; also: competency-questions(doma) | `bss-legal` |
| 81 | `bss.undecided.compliant-path-handover-message` | SS: open register bss-064 | One team-level row: compliant alternatives to the team subdomain that asked. | contracts: compliant-path-design, marketing-methods-training-to-marketing-marketing-methods-training; tool designs: compliant-path-design | `bss-legal`, `bss-marketing-analytics-enablement` |
| 82 | `bss.undecided.customer-data-ownership-meaning` | SS: Data Management & Security 16 | Customer data inside a product is recorded as the Product Team's. | no contract or tool design contains the code (errors.md row names: business-data-ownership-assignment); also: competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 83 | `bss.undecided.vulnerability-component-records-handover` | SS: Data Management & Security 6; open register bss-057 | Adopters are found from each team's shipped-component inventory. | contracts: vulnerability-tracking; tool designs: vulnerability-tracking | `bss-data-management-security` |
| 84 | `bss.undecided.vulnerability-notice-handover-message` | SS: Data Management & Security 6; open register bss-057 | One notice from Security operations & incident response to Reusable frameworks & components. | contracts: vulnerability-tracking; tool designs: vulnerability-tracking | `bss-data-management-security` |
| 85 | `bss.undecided.training-participant-record` | SS: Marketing & Analytics Enablement 6 | Only a count of participants per team and session, no named participants. | contracts: legal-awareness-training; tool designs: legal-awareness-training | `bss-legal` |
| 86 | `bss.undecided.security-monitoring-scope` | SS: Data Management & Security 1 | Security operations & incident response watches products, corporate systems and AI agent activity; holders send agreed events. | contracts: security-monitoring; tool designs: security-monitoring | `bss-data-management-security` |
| 87 | `bss.undecided.marketing-template-publication-route` | SS: Marketing & Analytics Enablement 5 | Template provision is its own capability at lifecycle stage 5; cross-domain rows carry templates. | no contract or tool design contains the code (errors.md row names: marketing-template-provision, marketing-methods-training-to-marketing-marketing-methods-training); also: competency-questions(doma), pt:competency-questions(doma) | `bss-marketing-analytics-enablement (from errors.md row)` |
| 88 | `bss.undecided.template-update-notice-to-teams` | SS: Marketing & Analytics Enablement 3 | Teams are told when a built-in rule changes and re-check their own material. | contracts: marketing-compliance-guidance, marketing-methods-training-to-marketing-marketing-methods-training, marketing-template-provision; tool designs: marketing-compliance-guidance, marketing-template-provision; also: competency-questions(doma), pt:competency-questions(doma) | `bss-marketing-analytics-enablement` |
| 89 | `bss.undecided.non-conformance-path-not-followed` | SS: Data Management & Security 11; DM row of 7 Dec 2026 | An unfollowed path goes to consensus facilitation, then Governance; the policy keeps binding. | no contract or tool design contains the code (errors.md row names: policy-non-conformance-handling); also: competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 90 | `bss.undecided.legal-change-to-mandatory-change` | SS: Conflict 13 | Compliance declares a mandatory change from a legal obligation; Shared services management publishes it. | contracts: legal-awareness-training; tool designs: legal-awareness-training; also: competency-questions(doma) | `bss-legal` |
| 91 | `bss.undecided.own-improvement-showable-content` | SS: Team Management 14 | A walk shows only the process, nothing identifying a member unless the member agrees. | no contract or tool design contains the code (errors.md row names: cross-team-improvement-sharing); also: competency-questions(doma) | `bss-team-management (from errors.md row)` |
| 92 | `bss.undecided.own-improvement-showing-consent` | SS: Coaching & Advice 10; Team Management 4 | Only changes a team offers reach a walk; adopting a process change is the team's consensus. | no contract or tool design contains the code (errors.md row names: cross-team-improvement-sharing); also: competency-questions(doma) | `bss-team-management (from errors.md row)` |
| 93 | `bss.undecided.own-walk-handover-route` | SS: open register bss-066 | Row drawn: Project management to Team & individual coaching, request for a walk. | contracts: cross-team-improvement-sharing; tool designs: cross-team-improvement-sharing; also: competency-questions(doma) | `bss-team-management` |
| 94 | `bss.undecided.corporate-data-quality-fix-route` | SS: Data Management & Security 16 | Management data is fixed in its owning subdomain. | no contract or tool design contains the code (errors.md row names: data-quality-management); also: competency-questions(doma) | `bss-data-management-security (from errors.md row)` |
| 95 | `bss.undecided.breach-decision-to-team-handover-message` | SS: Data Management & Security 7 | A new row carries the decision to the team's Customer success & accounts. | contracts: breach-notification; tool designs: breach-notification | `bss-data-management-security` |

### List 1b: doubtful (not to be retired without the owner's confirmation)

A recorded decision touches the code but answers only part of it, answers a neighbouring case, or sits in another team's table. Listed so the owning agent can decide; none is proposed for retirement.

| # | Code | Nearest decision | Why doubtful | Owning agent |
| --- | --- | --- | --- | --- |
| 1 | `bss.undecided.corporate-budget-procedures-not-defined` | Management Team decisions on the hiring budget check (Management domain map, 5 Dec 2026), not this team's | Other team's table; applies to the team's own hire only by analogy. | `bss-financial-advisory`, `bss-team-management` |
| 2 | `bss.undecided.screening-criteria` | SS: Team Management 2 | Settles how criteria are checked, not how they are set. | `bss-people-enablement` |
| 3 | `bss.undecided.applicant-record-access-rules` | SS: People Enablement 2 | Settles who holds the record, not who else may see it. | `bss-people-enablement` |
| 4 | `bss.undecided.candidate-privacy-requirements` | SS: People Enablement 18 | Privacy requirements are a separate publication, but their content is not decided. | `bss-data-management-security`, `bss-people-enablement` |
| 5 | `bss.undecided.demand-view-handover-message` | SS: Team Management other 17 | Concerns usage reports, not the demand view. | `bss-service-management` |
| 6 | `bss.undecided.intake-without-screening-request` | SS: Team Management 1 | Settles the team's own roles only; another team's role is not covered. | `bss-people-enablement` |
| 7 | `bss.undecided.own-vacancy-opening-step` | Management domain map hiring decisions (5 Dec 2026) | Other team's decision; whether it answers the own-team opening step is for the owner. | `bss-team-management` |
| 8 | `bss.undecided.changed-obligation-content-for-materials` | SS: People Enablement 3 | Settles the route, not what the materials must state. | `bss-people-enablement` |
| 9 | `bss.undecided.legal-explanation-handover-message` | SS: People Enablement 3 | Settles that explanation is asked on need; a row or contract is not stated. | `bss-legal` |
| 10 | `bss.undecided.materials-revised-during-use` | SS: People Enablement 5; second open register point 13 | Release marked under revision, but point 13 removed the notice rows; which release applies is not stated. | `bss-people-enablement` |
| 11 | `bss.undecided.privacy-requirement-exception` | SS: Data Management & Security 11 | Exceptions to security policy are decided; exceptions to a privacy requirement are not named. | `bss-data-management-security` |
| 12 | `bss.undecided.privacy-requirements-handover-message` | SS: People Enablement 18; open register bss-061 | Rows for some receivers only. | `bss-data-management-security`, `bss-marketing-analytics-enablement` |
| 13 | `bss.undecided.request-closure-not-defined` | SS: Coaching & Advice 4 | Covers coaching requests; other services not named. | `bss-service-management` |
| 14 | `bss.undecided.service-request-handover-message` | SS: Coaching & Advice 4; People Enablement 1 | Row for coaching and for screening only. | `bss-marketing-analytics-enablement`, `bss-service-management` |
| 15 | `bss.undecided.confidential-service-use-in-usage-report` | SS: Team Management other 17 | Counts per team and service, no individuals; confidential services not named. | `bss-service-management` |
| 16 | `bss.undecided.access-change-order-on-move` | SS: Data Management & Security 8; Conflict 2 | A move triggers revocation, but the order against the new grant is not stated. | `bss-data-management-security` |
| 17 | `bss.undecided.access-on-member-exchange` | SS: Data Management & Security 8 | A move triggers revocation; member exchange and return are not named. | `bss-data-management-security` |
| 18 | `bss.undecided.confidential-service-use-in-usage-record` | SS: Team Management other 17 | Same. | `bss-service-management` |
| 19 | `bss.undecided.service-usage-readers` | SS: Team Management other 17 | Concerns usage reports; recorded usage not named. | `bss-service-management` |
| 20 | `bss.undecided.tmlu-facilitation-note-content` | SS: Legal other 20; People Enablement 19 | Process facts and aggregates only; whether a note is a TMLU record in other form is not stated. | `bss-coaching-advice` |
| 21 | `bss.undecided.p-l-view-readers` | SS: Financial Advisory 3 | Says where the explanation lands, not who may read the view. | `bss-financial-advisory`, `pt-finance` |
| 22 | `bss.undecided.team-budget-handover-to-sourcing` | SS: Financial Advisory 7; Procurement Advisory 2 | Team shares with its advisor; what passes to Sourcing is not stated. | `bss-financial-advisory`, `bss-procurement-advisory` |
| 23 | `bss.undecided.resignation-receiver-not-defined` | DM: row "Where is a team member's resignation handled" | Says where (Membership & hiring); who receives is a role question. | `bss-team-management` |
| 24 | `bss.undecided.own-cover-and-departure-handover-split` | DM: row on long absence; SS: Team Management 9 | Where cover sits is decided; the split between two capabilities is not. | `bss-team-management` |
| 25 | `bss.undecided.own-first-responsibilities-not-agreed` | SS: Team Management 5; Conflict 20 | Agreement route given; the no-agreement step for responsibilities is not named. | `bss-team-management` |
| 26 | `bss.undecided.own-unmatched-work-next-step` | SS: Team Management 8 and 9 | Unmatched work may fall under 9; not stated. | `bss-team-management` |
| 27 | `bss.undecided.tmlu-needs-list-held-outside-team` | SS: Legal other 20; People Enablement 19 | Same. | `bss-coaching-advice` |
| 28 | `bss.undecided.ip-assignment-decision-return-message` | SS: Conflict 11 | PPM approves assignments; the return message is not stated. | `bss-legal` |
| 29 | `bss.undecided.ip-assignment-need-message` | SS: Conflict 11 | Same. | `bss-legal` |
| 30 | `bss.undecided.cost-allocation-from-open-period` | SS: Financial Advisory 1 | Stated for the P&L view, not for cost allocation. | `bss-financial-advisory` |
| 31 | `bss.undecided.outside-coaching-confidentiality-terms` | SS: Service Management 3 | What passes is settled; the confidentiality terms are not. | `bss-coaching-advice` |
| 32 | `bss.undecided.own-profit-share-allocation-handover-to-payroll` | SS: People Enablement 20 | About bonus allocations, not profit share. | `bss-team-management` |
| 33 | `bss.undecided.limit-route-to-teams` | DM: row on who sets limits | Management sets, Business Support publishes; which route a team relies on is not stated. | `bss-service-management` |
| 34 | `bss.undecided.published-limits-handover-message` | SS: open register bss-016 | Covers the row to Contract support only. | `bss-service-management` |
| 35 | `bss.undecided.purchase-requirements-found-wrong-at-review` | SS: Procurement Advisory 3 | Covers a wrong comparison, not wrong requirements. | `bss-procurement-advisory` |
| 36 | `bss.undecided.request-without-vendor-security-requirements` | SS: Data Management & Security 12 | Which requirements apply is set by classification; the no-published-requirements case is not named. | `bss-procurement-advisory` |
| 37 | `bss.undecided.signature-limit-for-contract-change-or-ending` | SS: Legal 1 | Sale terminations and assignments go to Management signature; renewals, amendments, notices not named. | `bss-legal` |
| 38 | `bss.undecided.standard-template-publication` | SS: Legal 4 | Templates are part of drafting; where they are published is not stated. | `bss-legal` |
| 39 | `bss.undecided.vendor-security-requirements-handover-message` | SS: People Enablement 10; open register bss-041 | Rows for some receivers only. | `bss-data-management-security`, `bss-procurement-advisory` |
| 40 | `bss.undecided.consensus-facilitation-end-and-note` | SS: Coaching & Advice 2 | Never whether people settled; engagement end not stated. | `bss-coaching-advice` |
| 41 | `bss.undecided.consensus-facilitation-for-team-without-link` | DM: row of 5 Dec 2026; SS: Coaching & Advice 3; LEFT-OPEN 14(d) | LEFT-OPEN says no item names it; the rows may now cover it. | `bss-coaching-advice`, `pt-management` |
| 42 | `bss.undecided.security-risk-assessment-required-before-contract` | SS: Legal 2; Data Management & Security 12 | Conditions of signature named; a security risk assessment is not named for provider contracts. | `bss-data-management-security` |
| 43 | `bss.undecided.vendor-sanctions-screening-route` | SS: Legal 2 | Sanctions screening follows Compliance's programme; the route is not stated. | `bss-procurement-advisory` |
| 44 | `bss.undecided.no-compliant-path-found` | SS: Marketing & Analytics Enablement 15 | Stated for method help; the code is also cited for data protection impact checks. | `bss-data-management-security`, `bss-legal` |
| 45 | `bss.undecided.shared-vendor-pointer-source` | SS: Legal other 19 | Procurement determines "shared" by a published rule; the rule does not exist yet. | `bss-procurement-advisory` |
| 46 | `bss.undecided.vendor-check-required` | SS: People Enablement 10 | A changed requirement starts a re-check; renewal and adaptation not named. | `bss-people-enablement`, `bss-procurement-advisory` |
| 47 | `bss.undecided.escalation-readiness-guidance-for-team-without-link` | SS: Coaching & Advice 1; Conflict 4 | Guidance kept; whether a row carries it is not stated. | `bss-coaching-advice` |
| 48 | `bss.undecided.records-disposal-handover-message` | SS: Data Management & Security 14 | Rows for holds and holders; disposal evidence not stated. | `bss-data-management-security` |
| 49 | `bss.undecided.team-practice-sharing` | SS: Coaching & Advice 11 | Governs what may be shown or shared; competitively sensitive practice not named. | `bss-marketing-analytics-enablement` |
| 50 | `bss.undecided.disputed-figure-route` | SS: Financial Advisory 9 | Settles disputes about figures that feed pay, not results explanations. | `bss-financial-advisory`, `pt-finance` |
| 51 | `bss.undecided.results-explanation-for-other-teams` | open register bss-069 | Rows exist for an explained change, not for a results explanation. | `bss-financial-advisory` |
| 52 | `bss.undecided.process-history-outside-team-escalation` | SS: Conflict 4; Coaching & Advice 2 | Management Team's own deadlock not named. | `bss-coaching-advice` |
| 53 | `bss.undecided.licence-advice-handover-message` | open register bss-068 | Row Intellectual property support to Component sourcing exists; other receivers not. | `bss-legal`, `pt-product-development` |
| 54 | `bss.undecided.own-key-person-dependency-risk-reporting` | DM: row on key-person dependency; SS: Procurement Advisory open point 2 | Each team manages its own; whether it reports to Enterprise risk is not stated. | `bss-team-management` |
| 55 | `bss.undecided.off-boarding-data-rules-handover-message` | DM: row on off-boarding subdomains; SS: Data Management & Security 15 | Rows for some holders only. | `bss-data-management-security` |
| 56 | `bss.undecided.tmlu-commitment-coaching-for-team-without-link` | SS: Coaching & Advice 8; open register bss-065; LEFT-OPEN 14(d) | LEFT-OPEN says no item names it. | `bss-team-management` |
| 57 | `bss.undecided.off-boarding-process-scope` | DM: off-boarding rows; SS: Legal 13 | Binding parts settled; scope across products and non-payment stops is not. | `bss-legal` |
| 58 | `bss.undecided.off-boarding-under-way-on-revision` | SS: Legal 13 | Stage 1 reads the published process at each ending; revision during an ending not named. | `bss-legal` |
| 59 | `bss.undecided.case-analysis-service-or-dispute-counsel` | SS: People Enablement 17 | One counsel relationship; whose analysis a case rests on is not stated. | `bss-legal` |
| 60 | `bss.undecided.credit-or-refund-outside-pricing-limit` | DM: rows on credits and refunds | Credits and refunds fall under the team pricing limit; the outside case is not routed. | `bss-financial-advisory` |
| 61 | `bss.undecided.critical-vendor-not-defined` | SS: Legal other 19 | A published rule decides "shared"; "critical" is not defined. | `bss-procurement-advisory` |
| 62 | `bss.undecided.notifying-party-under-contract` | SS: Data Management & Security 7 | Who notifies authorities and customers is decided; the contract party case is not. | `bss-data-management-security`, `pt-customer-experience` |
| 63 | `bss.undecided.security-incident-classification` | SS: Data Management & Security 5 | Triage confirms an incident; the criteria do not exist. | `bss-data-management-security`, `pt-product-development` |
| 64 | `bss.undecided.security-incident-escalation-criteria` | SS: Data Management & Security 5 | No answer escalates to the Management Team's emergency route; criteria not stated. | `bss-data-management-security`, `mgmt-risk-compliance` |
| 65 | `bss.undecided.data-catalog-coverage-of-other-holders` | SS: Data Management & Security 16 and 17 | Catalog owns business data assets; coverage of others' data not stated. | `bss-data-management-security` |
| 66 | `bss.undecided.data-catalog-format` | SS: Data Management & Security 17; LEFT-OPEN 14(a) | Kept deliberately; owners differ. | `bss-data-management-security`, `tech-knowledge-engineering` |
| 67 | `bss.undecided.own-plan-deviation-not-defined` | SS: Team Management 7 and 10 | Progress tracking shows deviations; what counts as one is not defined. | `bss-team-management` |
| 68 | `bss.undecided.service-level-after-method-retirement` | SS: Marketing & Analytics Enablement 13 and 4 | A declined or pending review keeps the last level; retirement not named. | `bss-service-management` |
| 69 | `bss.undecided.privacy-inquiry-facts-handover` | SS: Data Management & Security 7 | Stated for breach inquiries. | `bss-data-management-security` |
| 70 | `bss.undecided.reserved-matter-referral` | SS: Conflict 4 | "Reserved matters are referred"; the route is not named. | `bss-legal` |
| 71 | `bss.undecided.out-of-hours-corporate-systems-route` | DM: row on break-glass access; SS: Data Management & Security 5 | Break-glass sits in Workplace technology & support; the out-of-hours row is not named. | `bss-data-management-security` |
| 72 | `bss.undecided.ip-record-report-to-owner` | SS: Conflict 11 | PPM owns the IP; the report row is not stated. | `bss-legal` |
| 73 | `bss.undecided.reporting-standard-company-wide-scope` | SS: Marketing & Analytics Enablement 10 | Company-wide ones go to Standards; who decides it is company-wide is not stated. | `bss-marketing-analytics-enablement` |

### List 1c: not listed

The other 212 `bss.undecided.*` codes not marked retired have no recorded decision I could match (they ask for limits, periods, retention values, role holders, jurisdictions, readers of records, rating scales, definitions and similar content, which are policy, role or evidence items under Management open question 13, or are not answered anywhere in the tables). They stay.

## List 2: Point 15, codes to retire now

Point 15 of `LEFT-OPEN.md` names codes with four prefixes. **None of them is a `bss.` code defined in this team's `errors.md`**:

- The only `bss.`-prefixed code in point 15 is `bss.undecided.promised-service-levels-to-customer-support-not-agreed` (the "also still defined and cited" sentence). It does not exist anywhere in the repository under that prefix. The code with that name is `pt.undecided.promised-service-levels-to-customer-support-not-agreed`, defined in `ontologies/product-team/knowledge-catalog/contracts/errors.md` and cited in the Product Team's `support-service-design` contract and in `ontologies/product-team/domain-models/decisions-steward-survey.md`. `LEFT-OPEN.md` "Not applied" (`bss2-064`) also calls it a Product Team code. It belongs to the Product Team steward; no Business Support file cites it. Suggested correction of the label in the point 15 text: `pt.`, not `bss.`.
- The codes of other teams in point 15 that Business Support files still mention (for the owning agents of those files to replace, no replacement code named by any decision or notes row I found):

| Code (other team) | Business Support files that cite it | Owning agent of the citing file | Replacement named |
| --- | --- | --- | --- |
| `mgmt.undecided.management-tmlu-not-ratified` | `knowledge-catalog/contracts/errors.md`, line 600, the `bss.undecided.tmlu-commitment-coaching-for-team-without-link` row (the Management code is named inside that row's text); review notes `domain-models/reviews/person-access-lifecycle.md` and `domain-models/reviews/tmlu-establishment-for-new-member.md` (history, no change needed) | `bss-coaching-advice` (the row's capability is `tmlu-review`; the code is owned in Management by `mgmt-team-management`) | no replacement named |
| `mgmt.undecided.emergency-closure` | `domain-models/competency-questions.md` line 2746 (a gap note in a competency question) | `bss-data-management-security` (security incident escalation; competency questions are each domain agent's own) | no replacement named in my reading; the contracts of other teams name the decided closure (guarantee 9, operation `record-emergency-closure`), which is Management's to confirm |

No other point 15 code (`tech.undecided.standards-consultation-before-submission`, `pt.not-ready.proposed-ontology-not-approved`, `pt.undecided.ci-rejection-of-stale-documentation`, `tech.undecided.tmlu-negotiation-not-concluded`, `tech.declined.too-few-members-to-select`, `tech.undecided.ontology-preservation-measure-not-defined`, `pt.undecided.escalation-procedure-not-defined`) is cited in any file of `ontologies/business-support/`.

Also relevant to point 15 for this team: the Business Support codes left in place by `LEFT-OPEN.md` point 14(d) (`bss.undecided.tmlu-commitment-coaching-for-team-without-link` and `bss.undecided.consensus-facilitation-for-team-without-link`) and point 14(a) (`bss.undecided.data-catalog-format`) are in list 1b above as doubtful, because point 15 B ("retire them all now") is about the point 15 codes only. Their owners are `bss-coaching-advice` (the first two) and `bss-data-management-security`.

## List 3: Point 23, events with no other side

Source: `python3 scripts/validate_tools.py` run on 10 December 2026 (537 warnings in all; 296 are the TODO descriptions of point 17/housekeeping, not point 23). Of the other 241, 62 mention Business Support: **60 are in Business Support's own tool designs** (below), 2 are Management files whose event ids end in `-for-business-support` (`mgmt:event/code-of-conduct-stewardship/code-in-force-for-business-support`, `mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-business-support`; for `mgmt-strategy-governance` and `mgmt-shared-operations` to place, listed here only because they name this team). One further warning concerns a Business Support event in a Technical file: `ontologies/technical/tools/operations/registry-and-data-catalog-alignment.yaml` consumes `bss:event/data-catalog-maintenance/data-asset-retired`, which no tool design emits (the emitter is in `data-catalog-maintenance`, `bss-data-management-security`; `LEFT-OPEN.md` point 23 and `tech2-051`; the other side to name is Business Support's, so the question is which operation of `data-catalog-maintenance` carries it).

Reading the rows: **emitted, not consumed** means the Business Support tool design emits the event and no tool design consumes it; the event id names only the emitting team (Business Support), so the consuming team is not named by the id. **consumed, not emitted** means the design consumes an event no tool design emits; the team in the event id prefix is the team whose agent would be the other side (the emitter).


### `bss-coaching-advice` (3 warnings)

| Tool design | Event id | Warning | Other side |
| --- | --- | --- | --- |
| `escalation-process-history` | `bss:event/escalation-process-history/steps-already-taken` | emitted, not consumed | consumer not named by the id |
| `kaizen-and-gemba-walk-organization` | `bss:event/kaizen-and-gemba-walk-organization/walk-invitation` | emitted, not consumed | consumer not named by the id |
| `tmlu-commitment-negotiation-support` | `bss:event/tmlu-commitment-negotiation-support/facilitation-ended` | emitted, not consumed | consumer not named by the id |

### `bss-data-management-security` (11 warnings)

| Tool design | Event id | Warning | Other side |
| --- | --- | --- | --- |
| `out-of-hours-security-response` | `bss:event/out-of-hours-security-response/product-team-reached` | emitted, not consumed | consumer not named by the id |
| `policy-non-conformance-handling` | `bss:event/policy-non-conformance-handling/open-risk-reported` | emitted, not consumed | consumer not named by the id |
| `privacy-requirements-publication` | `bss:event/privacy-requirements-publication/privacy-requirements-published` | emitted, not consumed | consumer not named by the id |
| `security-incident-escalation` | `bss:event/security-incident-escalation/emergency-referral` | emitted, not consumed | consumer not named by the id |
| `security-incident-response` | `bss:event/security-incident-response/joint-incident-handling` | emitted, not consumed | consumer not named by the id |
| `security-policy-and-standards` | `bss:event/security-policy-and-standards/security-policy-published` | emitted, not consumed | consumer not named by the id |
| `security-policy-and-standards` | `bss:event/security-policy-and-standards/security-policy-published-to-technical-standards` | emitted, not consumed | consumer not named by the id |
| `security-policy-and-standards` | `bss:event/security-policy-and-standards/security-policy-retired` | emitted, not consumed | consumer not named by the id |
| `security-risk-assessment` | `bss:event/security-risk-assessment/security-risk-rated` | emitted, not consumed | consumer not named by the id |
| `subscription-end-data-handling` | `bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding` | emitted, not consumed | consumer not named by the id |
| `vendor-security-requirements` | `bss:event/vendor-security-requirements/vendor-security-requirements-published` | emitted, not consumed | consumer not named by the id |

### `bss-financial-advisory` (10 warnings)

| Tool design | Event id | Warning | Other side |
| --- | --- | --- | --- |
| `budget-planning-advice` | `bss:event/budget-planning-advice/budget-advice` | emitted, not consumed | consumer not named by the id |
| `budget-planning-advice` | `pt:event/operating-budget-planning/budget-advice-request` | consumed, not emitted | emitter in Product Team (the event id names `operating-budget-planning`) |
| `credit-and-refund-advice` | `bss:event/credit-and-refund-advice/financial-effect-advice` | emitted, not consumed | consumer not named by the id |
| `expense-advice` | `bss:event/expense-advice/expense-advice` | emitted, not consumed | consumer not named by the id |
| `expense-advice` | `bss:event/expense-advice/team-budget-for-sourcing` | emitted, not consumed | consumer not named by the id |
| `funding-and-phasing-options` | `bss:event/funding-and-phasing-options/alternatives-set-out` | emitted, not consumed | consumer not named by the id |
| `pricing-advice` | `bss:event/pricing-advice/pricing-options-given` | emitted, not consumed | consumer not named by the id |
| `product-results-explanation` | `bss:event/product-results-explanation/team-p-l-explained` | emitted, not consumed | consumer not named by the id |
| `profit-participation-calculation` | `bss:event/profit-participation-calculation/calculated-allocation-returned` | emitted, not consumed | consumer not named by the id |
| `profit-participation-calculation` | `bss:event/profit-participation-calculation/profit-participation-issued` | emitted, not consumed | consumer not named by the id |

### `bss-legal` (12 warnings)

| Tool design | Event id | Warning | Other side |
| --- | --- | --- | --- |
| `compliant-path-design` | `bss:event/compliant-path-design/compliant-alternatives-given` | emitted, not consumed | consumer not named by the id |
| `contract-drafting` | `bss:event/contract-drafting/contract-draft-for-deal` | emitted, not consumed | consumer not named by the id |
| `contract-drafting` | `bss:event/contract-drafting/shared-vendor-contract-draft` | emitted, not consumed | consumer not named by the id |
| `contract-obligation-advice` | `bss:event/contract-obligation-advice/approved-obligation-advice` | emitted, not consumed | consumer not named by the id |
| `dispute-case-support` | `bss:event/dispute-case-support/case-support-handed-over` | emitted, not consumed | consumer not named by the id |
| `ip-assignment-preparation` | `bss:event/ip-assignment-preparation/prepared-ip-assignment-for-approval` | emitted, not consumed | consumer not named by the id |
| `legal-hold-requests` | `bss:event/legal-hold-requests/hold-lifting-requested` | emitted, not consumed | consumer not named by the id |
| `legal-hold-requests` | `bss:event/legal-hold-requests/legal-hold-request-made` | emitted, not consumed | consumer not named by the id |
| `legal-obligation-tracking` | `bss:event/legal-obligation-tracking/new-or-changed-obligation` | emitted, not consumed | consumer not named by the id |
| `off-boarding-process-development` | `bss:event/off-boarding-process-development/off-boarding-process-for-automation` | emitted, not consumed | consumer not named by the id |
| `off-boarding-process-development` | `bss:event/off-boarding-process-development/published-off-boarding-process` | emitted, not consumed | consumer not named by the id |
| `signature-routing` | `bss:event/signature-routing/contract-above-delegated-limit` | emitted, not consumed | consumer not named by the id |

### `bss-marketing-analytics-enablement` (4 warnings)

| Tool design | Event id | Warning | Other side |
| --- | --- | --- | --- |
| `analytics-method-library` | `bss:event/analytics-method-library/analytics-method-published` | emitted, not consumed | consumer not named by the id |
| `goal-and-measure-setting-methods` | `bss:event/goal-and-measure-setting-methods/goal-and-measure-method-approved` | emitted, not consumed | consumer not named by the id |
| `marketing-training-delivery` | `bss:event/marketing-training-delivery/marketing-training-approved` | emitted, not consumed | consumer not named by the id |
| `reporting-standards-definition` | `bss:event/reporting-standards-definition/reporting-standard-published` | emitted, not consumed | consumer not named by the id |

### `bss-people-enablement` (6 warnings)

| Tool design | Event id | Warning | Other side |
| --- | --- | --- | --- |
| `hiring-and-interviewing-training` | `bss:event/hiring-and-interviewing-training/current-materials` | emitted, not consumed | consumer not named by the id |
| `hiring-and-interviewing-training` | `bss:event/hiring-and-interviewing-training/training-delivered` | emitted, not consumed | consumer not named by the id |
| `hiring-and-interviewing-training` | `pt:event/hiring-and-interviewing-training/training-request` | consumed, not emitted | emitter in Product Team (the event id names `hiring-and-interviewing-training`) |
| `non-hire-record-disposal` | `pt:event/non-hire-record-disposal/end-of-hiring` | consumed, not emitted | emitter in Product Team (the event id names `non-hire-record-disposal`) |
| `preliminary-candidate-screening` | `bss:event/preliminary-candidate-screening/screened-candidates` | emitted, not consumed | consumer not named by the id |
| `preliminary-candidate-screening` | `pt:event/preliminary-candidate-screening/screening-request` | consumed, not emitted | emitter in Product Team (the event id names `preliminary-candidate-screening`) |

### `bss-procurement-advisory` (10 warnings)

| Tool design | Event id | Warning | Other side |
| --- | --- | --- | --- |
| `budget-and-limit-guidance` | `bss:event/budget-and-limit-guidance/budget-and-limit-guidance` | emitted, not consumed | consumer not named by the id |
| `purchase-requirements-definition` | `bss:event/purchase-requirements-definition/purchase-requirements-drafts` | emitted, not consumed | consumer not named by the id |
| `purchase-requirements-definition` | `bss:event/purchase-requirements-definition/vendor-contract-facts` | emitted, not consumed | consumer not named by the id |
| `quote-comparison` | `bss:event/quote-comparison/quote-comparison` | emitted, not consumed | consumer not named by the id |
| `renewal-and-exit-advice` | `bss:event/renewal-and-exit-advice/renewal-and-exit-advice` | emitted, not consumed | consumer not named by the id |
| `sourcing-options-advice` | `bss:event/sourcing-options-advice/sourcing-options` | emitted, not consumed | consumer not named by the id |
| `vendor-dependency-advice` | `bss:event/vendor-dependency-advice/vendor-dependency-advice` | emitted, not consumed | consumer not named by the id |
| `vendor-performance-review-guidance` | `bss:event/vendor-performance-review-guidance/vendor-performance-review-guidance` | emitted, not consumed | consumer not named by the id |
| `vendor-security-requirements-guidance` | `bss:event/vendor-security-requirements-guidance/vendor-check-result` | emitted, not consumed | consumer not named by the id |
| `vendor-selection-guidance` | `bss:event/vendor-selection-guidance/vendor-selection-guidance` | emitted, not consumed | consumer not named by the id |

### `bss-service-management` (2 warnings)

| Tool design | Event id | Warning | Other side |
| --- | --- | --- | --- |
| `delegated-limits-publication` | `bss:event/delegated-limits-publication/published-limits` | emitted, not consumed | consumer not named by the id |
| `team-usage-reporting` | `bss:event/team-usage-reporting/usage-report` | emitted, not consumed | consumer not named by the id |

### `bss-team-management` (2 warnings)

| Tool design | Event id | Warning | Other side |
| --- | --- | --- | --- |
| `escalation-to-management-team` | `bss:event/escalation-to-management-team/own-hiring-decision-escalated` | emitted, not consumed | consumer not named by the id |
| `resignation-receipt` | `bss:event/resignation-receipt/team-members-resignation` | emitted, not consumed | consumer not named by the id |

Counts for list 3: 56 emitted, not consumed; 4 consumed, not emitted (all four with `pt:` ids: budget-planning-advice, hiring-and-interviewing-training, non-hire-record-disposal, preliminary-candidate-screening); total 60.
