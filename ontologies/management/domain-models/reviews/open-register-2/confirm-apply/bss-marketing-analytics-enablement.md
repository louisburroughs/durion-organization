---
id: mgmt:domain-model/review/open-register-2/confirm-apply/bss-marketing-analytics-enablement
status: draft
owner: Management Team (Governance)
---

# Confirm-apply, step 2: `bss-marketing-analytics-enablement`

Sources: [`BRIEF.md`](BRIEF.md), [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md), [`lists-business-support.md`](lists-business-support.md) (the other three lists name this agent nowhere).

Points 1, 2, 3, 5, 9, 10, 13, 14, 19 and 20 touch no file of Marketing & Analytics Enablement: no file of this domain cites `bss.not-ready.materials-release-under-revision` (point 13) or `bss.declined.financing-documents-not-drafted-in-contract-support` (point 14), and none concerns hiring, TMLU custody, the budget-check rule, the hold notice, extra funding, release deployment, Technical Team Management 8 or fraud findings. Point 15: no point-15 code is cited in any file of this domain (list 2). The work was points 16 and 23.

## Changed

| Point | File (under `ontologies/business-support/`) | Change |
| --- | --- | --- |
| 16 (#23) | `knowledge-catalog/contracts/business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards.md` | Error row "no standard published": "meanwhile `bss.undecided.p-l-report-definitions-not-defined` applies" replaced by "builds its P&L view on the interim method stated in the view, labelled provisional (Financial Advisory 2)". Sources: Financial Advisory 2, CONFIRMATIONS point 16. |
| 16 (#77) | `knowledge-catalog/contracts/marketing-method-library.md` | Error row `bss.undecided.method-review-service-catalog-handover` removed; output "Approved review outcome" and input "Usage and satisfaction evidence" now name the context-map rows that exist (review marks to Service catalog & service levels; usage evidence from Service usage & demand reporting; the row does not name satisfaction evidence); related-capability row to `service-catalog-publication` reworded (edge stays `precedes`); open question 2 marked settled. Source: CONFIRMATIONS point 16. |
| 16 (#77) | `tools/operations/marketing-method-library.yaml` | `approve-review-outcome`: code removed from `errors`; `open_note` and one file-level open question updated (row exists; no event written because the row has no cross-domain contract and no Service Management design consumes the marks). |
| 16 (#88) | `knowledge-catalog/contracts/marketing-method-library.md`, `tools/operations/marketing-method-library.yaml` | Open question 6 and the file-level open question on the superseded-constraint notice marked settled: teams are told by the flag on the published method, on the published-once row "marketing methods, templates, training", Out to the team. |
| 16 (#88) | `knowledge-catalog/contracts/marketing-compliance-guidance.md` | Error row `bss.undecided.template-update-notice-to-teams` removed; output "Superseded-constraint flag" names the out-to-team row; open question 4 settled. The confirmation inputs and open question 2 now name the existing rows "confirmation of new or changed constraints" (BSS context map) instead of "no row". Sources: Legal 14, CONFIRMATIONS point 16. |
| 16 (#88) | `tools/operations/marketing-compliance-guidance.yaml` | `approve-constraints`: code removed from `errors`; `open_note` and the two confirmation input notes updated as above. |
| 16 (#88) | `knowledge-catalog/contracts/marketing-template-provision.md` | Error row removed; open question 2 settled (route), open question 3 settled (rows name templates; review marks row exists). Source: CONFIRMATIONS point 16. |
| 16 (#88) | `tools/operations/marketing-template-provision.yaml` | `approve-template-release`: code removed from `errors`; `open_note` updated. |
| 16 (#88, #81) | `knowledge-catalog/contracts/marketing-methods-training-to-marketing-marketing-methods-training.md` | Error row `bss.undecided.template-update-notice-to-teams` removed; the exposed superseded-constraint flag is stated as how teams are told, on this row; open question 3 settled; open question 5 now says `bss.undecided.compliant-path-handover-message` is settled by bss-064 and retired (Legal's own files stay with `bss-legal`); open question 1 notes that both maps now read "marketing methods, templates, training" while this contract's `carries` value and quotations still read the older wording. Source: CONFIRMATIONS point 16. |
| 16 (#88) | `knowledge-catalog/capabilities/marketing-compliance-guidance.md` | Open question 5 settled; the "Not settled" bullet on the route removed. Open question 6 notes that `bss.undecided.obligation-view-handover-message` stays open here (see Open points). |
| 16 (#60) | `knowledge-catalog/contracts/goal-and-measure-setting-methods.md` | Error row `bss.undecided.method-revision-or-retirement` removed; new guarantee 5 (revision by a new approved release, retirement by an approved mark at the scheduled method library review, a retired method readable, marked retired, for a notice period; Marketing & Analytics Enablement 4); rule line added; open question 3 settled, naming what stays open (which capability marks it, the notice period bss2-036, who marks bss2-038, review point bss2-039). |
| 16 (#60) | `tools/operations/goal-and-measure-setting-methods.yaml` | `propose-method`: code removed from `errors`, guarantee 5 added, `when_not_to_use`, `open_note` and one file-level open question updated. |
| 16 (#60, #61) | `knowledge-catalog/contracts/market-and-competitor-research-methods.md` | Error row `bss.undecided.method-revision-or-retirement` removed; new guarantee 5 (as above); rule line added; open question 3 settled; input, output, Links and open question 1 now say the row to Strategy is drawn in both maps (no cross-domain contract yet) and that `bss.undecided.research-methods-for-corporate-market-intelligence` is retired. |
| 16 (#60, #61) | `tools/operations/market-and-competitor-research-methods.yaml` | `propose-method`: code removed from `errors`, guarantee 5 added, `when_not_to_use`, `open_note`, an input note and two file-level open questions updated. |
| 16 (#60) | `knowledge-catalog/capabilities/goal-and-measure-setting-methods.md` | Open question 3 settled (Marketing & Analytics Enablement 4); the journey gap is left for the steward. |
| 16 (#60, #61) | `knowledge-catalog/capabilities/market-and-competitor-research-methods.md` | Open question 2 (row to Strategy now drawn; code retired) and open question 4 (revision and retirement settled) updated. |

No specification changed: no scenario in this domain cites a code dealt with here. Guarantee 5 of the two methods contracts has no scenario yet (stated in each contract).

## Point 16: confirmation of the steward's matches

| # | Code | Steward's list | My answer | Reason |
| --- | --- | --- | --- | --- |
| 23 | `bss.undecided.p-l-report-definitions-not-defined` | settled (co-owned with `bss-financial-advisory`) | Confirm | Financial Advisory 2: the view is built on an interim method and labelled provisional; `product-p-l-reporting` already says the code is no longer raised. My citation is replaced. |
| 51 | `bss.undecided.obligation-view-handover-message` | settled (co-owned with `bss-legal`) | **Reject for my files** | Legal 14 makes Compliance's register the single source and has Regulatory & compliance advisory pass changes to Compliance, and only says Privacy & data protection reads the register. No decision names a row by which Marketing methods & training reads the register or receives Legal's explanation (People-practice training & materials has one, from People Enablement 3; Marketing has none). The rows "confirmation of new or changed constraints" carry confirmations, not the obligation or the explanation. Kept in `marketing-compliance-guidance` (contract and tool design); the contract's error row now names Legal 14 as the settled source. |
| 59 | `bss.undecided.method-check-before-publication` | settled | Confirm | Marketing & Analytics Enablement 1; `analytics-method-library` entry open question 3 already says settled. No contract or tool design cites it. |
| 60 | `bss.undecided.method-revision-or-retirement` | settled | Confirm | Marketing & Analytics Enablement 4: revision and retirement are marks at the method library review; retired methods stay readable for a notice period. Which capability marks the goal and research methods follows their existing open question on publication through the library (not a new undecided condition). |
| 61 | `bss.undecided.research-methods-for-corporate-market-intelligence` | settled | Confirm | Marketing & Analytics Enablement 12; the row to Strategy is drawn in both maps. No contract or tool design cites it. |
| 77 | `bss.undecided.method-review-service-catalog-handover` | settled | Confirm | Marketing & Analytics Enablement 4, and the rows "Marketing methods & training / Business analytics methods & training → Service catalog & service levels, review marks" are in the Business Support map. |
| 81 | `bss.undecided.compliant-path-handover-message` | settled (co-owned with `bss-legal`) | Confirm | bss-064 / Marketing & Analytics Enablement 15: one team-level row. My file cited it only in an open question, now updated. Legal's `compliant-path-design` contract and tool design still cite it. |
| 87 | `bss.undecided.marketing-template-publication-route` | settled | Confirm | Marketing & Analytics Enablement 5; the out-to-team rows in all three maps now name templates. No contract or tool design cites it. |
| 88 | `bss.undecided.template-update-notice-to-teams` | settled | Confirm, on a reading | Marketing & Analytics Enablement 3 says teams are told; the route is the published-once row "marketing methods, templates, training", Out to the team, which already exposes the superseded-constraint flag. Reading: being told is the flag on the published method or template; no separate notice operation. If The Board wants a separate notice, the code's question reopens. |

Doubtful (list 1b), kept open:

| # | Code | Answer | Reason |
| --- | --- | --- | --- |
| 12 | `bss.undecided.privacy-requirements-handover-message` | Keep open | Privacy & data protection → Marketing methods & training carries confirmations only; no row carries the published privacy requirements to this subdomain (People-practice has one). Kept in `marketing-compliance-guidance`. |
| 14 | `bss.undecided.service-request-handover-message` | Keep open | Coaching & Advice 4 and People Enablement 1 cover coaching and screening only; kept in `marketing-training-delivery` and `analytics-training-delivery`. |
| 49 | `bss.undecided.team-practice-sharing` | Keep open | Coaching & Advice 11 governs walks and anonymised patterns, not a team's product-specific or competitively sensitive practice offered for the method libraries. Kept in both method library contracts and tool designs. |
| 73 | `bss.undecided.reporting-standard-company-wide-scope` | Keep open | Marketing & Analytics Enablement 10 says company-wide standards go to Standards, not who decides a standard is company-wide (a role question). Kept in `reporting-standards-definition`. |

## Graph changes needed

| Graph | Change | Basis |
| --- | --- | --- |
| `ontologies/business-support/knowledge-graph/graph.yaml` | The stage gaps on telling teams and on retirement may now be closed: `bss:journey/marketing-rule-change-update` stage 4 (route of the notice), `bss:journey/marketing-method-lifecycle` stage 7 and `bss:journey/analytics-method-lifecycle` stage 6 (versioning and retirement). For stage 7 and stage 6 the decision (Marketing & Analytics Enablement 4) names the method library review but not which capability carries the goal and research methods; the steward should close only the gap text and add no `uses` edge unless the steward reads the library as the capability. | Marketing & Analytics Enablement 3 and 4; CONFIRMATIONS point 16 |

No node or edge changes otherwise.

## Error codes needed

In `ontologies/business-support/knowledge-catalog/contracts/errors.md`, status `retired`, "Settled and retired" with the decision:

- retire `bss.undecided.method-check-before-publication` (Marketing & Analytics Enablement 1)
- retire `bss.undecided.method-revision-or-retirement` (Marketing & Analytics Enablement 4)
- retire `bss.undecided.research-methods-for-corporate-market-intelligence` (Marketing & Analytics Enablement 12)
- retire `bss.undecided.method-review-service-catalog-handover` (Marketing & Analytics Enablement 4)
- retire `bss.undecided.marketing-template-publication-route` (Marketing & Analytics Enablement 5)
- retire `bss.undecided.template-update-notice-to-teams` (Marketing & Analytics Enablement 3, on the reading above)
- retire `bss.undecided.p-l-report-definitions-not-defined` (Financial Advisory 2), once `bss-financial-advisory` confirms; no file of this domain cites it any more
- retire `bss.undecided.compliant-path-handover-message` (bss-064), once `bss-legal` removes it from `compliant-path-design`

Not to be retired (my side): `bss.undecided.obligation-view-handover-message`, and the four doubtful codes above.

No new code is needed.

## Context-map links implied

None. Every row these changes rely on already exists: Business Support map rows 96 to 99 (review marks, usage evidence), 102 and 103 (confirmations), 227 and 228 / 325 and 326 (out to the teams, naming templates), 365 (research methods for Strategy); Product Team map row "Marketing | marketing methods, templates, training"; Management map rows "Brand & corporate communications | Marketing methods, templates and training" and "Strategy | Market and competitor research methods".

## Domain map

None.

## Other domains' files

| Owner | File | What |
| --- | --- | --- |
| `bss-legal` | `ontologies/business-support/knowledge-catalog/contracts/compliant-path-design.md`, `tools/operations/compliant-path-design.yaml` | Remove `bss.undecided.compliant-path-handover-message` (confirmed settled by bss-064) so the steward can retire it. |
| `bss-financial-advisory` | `ontologies/business-support/knowledge-catalog/contracts/product-p-l-reporting.md` (and its errors.md row) | Confirm #23 so `bss.undecided.p-l-report-definitions-not-defined` is retired; my citation is gone. |
| `bss-financial-advisory` | `ontologies/business-support/tools/operations/product-p-l-reporting.yaml` | Point 23: add a `consumes` event for `bss:event/reporting-standards-definition/reporting-standard-published` (cross-domain contract `business-analytics-methods-training-to-product-economics-profit-participation-reporting-standards`), on the operation that reads the input "Reporting standards". |
| `mgmt-strategy-governance` | `ontologies/management/tools/operations/market-intelligence-gathering.yaml` | Point 23: consume `bss:event/analytics-method-library/analytics-method-published` (contract `business-analytics-methods-training-to-strategy-analytics-methods-training`); the design already has the input "Analytics methods and training" and `events: []`. |
| `mgmt-strategy-governance` | `ontologies/management/tools/operations/corporate-performance-measurement.yaml` | Point 23: consume `bss:event/goal-and-measure-setting-methods/goal-and-measure-method-approved` (same contract); the design has the input "Analytics methods and common metric definitions", `events: []`, and a note "Open: which Management subdomain uses them" that mgmt-086 has settled (Strategy). |
| `mgmt-strategy-governance` | `ontologies/management/tools/operations/corporate-brand-stewardship.yaml` (or `corporate-communications.yaml`, whichever the owner chooses) | Point 23: consume `bss:event/marketing-training-delivery/marketing-training-approved` (contract `marketing-methods-training-to-brand-corporate-communications-marketing-methods-training`, counterpart Brand & corporate communications); `corporate-brand-stewardship` already reads "Published marketing methods and approved marketing training". |
| Business Support steward | `ontologies/business-support/domain-models/competency-questions.md`; `ontologies/product-team/domain-models/competency-questions.md` (lines citing `method-revision-or-retirement`, `marketing-template-publication-route`, `template-update-notice-to-teams`) | The competency questions still cite codes retired here; they are outside this step's file scope. |

## Point 23: events with no other side

| Tool design (mine) | Event | Missing side | Fix in my files |
| --- | --- | --- | --- |
| `analytics-method-library` | `bss:event/analytics-method-library/analytics-method-published` | consumer: `mgmt:capability/market-intelligence-gathering` (Strategy), named in the cross-domain contract's Links | none needed; the id and contract are consistent |
| `goal-and-measure-setting-methods` | `bss:event/goal-and-measure-setting-methods/goal-and-measure-method-approved` | consumer: `mgmt:capability/corporate-performance-measurement` (Strategy), named in the same contract's Links | none; whether the event belongs to the Analytics method library instead stays open (contract open question 2) |
| `marketing-training-delivery` | `bss:event/marketing-training-delivery/marketing-training-approved` | consumer: Brand & corporate communications, `mgmt:capability/corporate-brand-stewardship` or `mgmt:capability/corporate-communications` (both named in the contract's Links; the owner chooses) | none |
| `reporting-standards-definition` | `bss:event/reporting-standards-definition/reporting-standard-published` | consumer: `bss:capability/product-p-l-reporting` (Product economics & profit participation), which reads "Reporting standards" | none |

All four are "emitted, not consumed"; the fix is on the consumer side, listed above.

## Open points

1. **`bss.undecided.obligation-view-handover-message` for Marketing methods & training** (my side rejected; the code stays). Options for The Board: (a) a row "Compliance → Marketing methods & training: the published obligations register, read directly", as People-practice training & materials has (People Enablement 3); (b) Regulatory & compliance advisory passes the explanation of a changed marketing obligation to Marketing methods & training on a new row; (c) leave open. Needs agreement from `bss-legal` and `mgmt-risk-compliance`. Recommendation: (a), since it follows Legal 14 (the register is the single source) and the precedent already drawn.
2. **Reading for #88**: "teams are told" is read as the flag on the published method or template, on the out-to-team row. If a separate notice is wanted, the code's question reopens.
3. Older text in this domain still says "no context-map row" where rows now exist, outside the codes handled here (for example the review-marks notes in `analytics-method-library.yaml`, `analytics-training-delivery.yaml` and `marketing-training-delivery.yaml`, and the `carries` value of the Marketing cross-domain contract). Not changed in this step; to be tidied in a later pass.
4. Unchanged and still open: the notice period (bss2-036), the jurisdictions for identifiable customer data (bss2-037), who marks a method to retire (bss2-038), the scheduled review point (bss2-039).

## Proposals for The Board

None. Points 8 and 21 do not concern this agent.
