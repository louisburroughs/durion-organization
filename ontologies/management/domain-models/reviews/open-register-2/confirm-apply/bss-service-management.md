---
id: mgmt:domain-model/review/open-register-2/confirm-apply/bss-service-management
status: draft
owner: Management Team (Governance)
---

# Step 2 notes: `bss-service-management` (Service Management, Business Support Team)

10 December 2026. Carries The Board's confirmations ([`../CONFIRMATIONS.md`](../CONFIRMATIONS.md)) into the Service Management domain's own files only, from [`lists-business-support.md`](lists-business-support.md). Nothing invented; the graph, `errors.md`, glossaries, domain map and context maps are not edited here.

Points 1, 2, 3, 5, 9, 10, 13, 14, 19 and 20 do not touch any Service Management catalog entry, specification, contract or tool design (checked by search for the codes and subjects they name); nothing to apply. Point 15: no Service Management file cites any of its codes.

## Changed

- `ontologies/business-support/knowledge-catalog/contracts/team-usage-reporting.md`: carries Team Management other 17 (point 16, codes 11 and 12). Summary, inputs and outputs now cover every team; guarantee 2 widened (every team may read every team's report); new guarantees 7 (every team receives a report) and 8 (counts per team and per service, no named individual, subject to confirmation by Data Management & Security); the rows for `usage-report-readers` and `usage-report-for-non-product-team` removed from Error behaviour, with a note that both are settled; the confidential-service row narrowed to what is still open; open questions 1, 2 and 5 rewritten; decision added to `sources`.
- `ontologies/business-support/tools/operations/team-usage-reporting.yaml`: `usage-report-for-non-product-team` removed from `issue-usage-report` and `usage-report-readers` from `read-usage-report`; guarantees 7 and 8 added to the operations; input, `when_to_use` and open notes updated; point 23 note added (see below).
- `ontologies/business-support/knowledge-catalog/specifications/team-usage-reporting.feature`: three scenarios added that restate the decision text only ("Every team receives a usage report", "Every team may read every team's usage report", "A usage report counts per team and per service and names no one"); header "Not covered" narrowed. Scenario count +3.
- `ontologies/business-support/knowledge-catalog/contracts/service-usage-demand-reporting-to-team-budget-pl-usage-reports.md` (cross-domain, sending side Service usage & demand reporting): the `usage-report-readers` error row removed with a settled note; the Product Team may read any team's report; open questions 3 (closed), 4, 5 updated and 6 added (point 23).
- `ontologies/business-support/knowledge-catalog/contracts/delegated-limits-publication.md`, `.../capabilities/delegated-limits-publication.md` and `ontologies/business-support/tools/operations/delegated-limits-publication.yaml`: the doubtful code `published-limits-handover-message` narrowed, not retired. The row to Contract support exists (open register bss-016), so the error row, the output, open question 1 (contract) and 2 (entry) and the tool design's notes no longer list Contract support as open; the code stays for Pricing & subscriptions and Customer success & accounts. Point 23 note added to contract (open question 8) and tool design.
- `ontologies/business-support/knowledge-catalog/contracts/service-level-definition.md` and `ontologies/business-support/tools/operations/service-level-definition.yaml`: open question 4 closed (the review-marks rows from both method subdomains are now in the context map); the `service-level-after-method-retirement` row narrowed to the level of a retired method during its notice period (new open question 10). `service-level-without-service-agreement` left as it was (rejected match, below).
- `ontologies/business-support/knowledge-catalog/contracts/service-request-intake.md`: the `service-request-handover-message` row notes that screening requests do not pass through intake (People Enablement 1); code kept open.

## Graph changes needed

- None from this pass. (The context-map rows below may need matching `relates_to` edges from `bss:capability/team-usage-reporting` to the three Team budget & profit-share allocation subdomains if the steward draws them; listed for confirmation, not asked.)

## Error codes needed

Point 16, settled list, owning agent `bss-service-management`:

| # | Code | Verdict | Action |
| --- | --- | --- | --- |
| 7 | `bss.undecided.listing-change-notice-message` | Confirmed (People Enablement 5: the catalog changes only if the service changes) | retire `bss.undecided.listing-change-notice-message` (no contract or tool design cites it) |
| 8 | `bss.undecided.materials-publication-and-versioning` | Confirmed (People Enablement 5) | retire `bss.undecided.materials-publication-and-versioning` (no contract or tool design cites it) |
| 10 | `bss.undecided.screener-feedback-collection` | Confirmed (People Enablement 6; `service-satisfaction-measurement` guarantee 4 already says so) | retire `bss.undecided.screener-feedback-collection` (no contract or tool design cites it) |
| 11 | `bss.undecided.usage-report-for-non-product-team` | Confirmed (Team Management other 17: every team receives a report) | retire `bss.undecided.usage-report-for-non-product-team`; citations removed |
| 12 | `bss.undecided.usage-report-readers` | Confirmed (Team Management other 17: readable by every team). The decision's "subject to confirmation by Data Management & Security" concerns personal data, not readers; kept as an open question in the contracts | retire `bss.undecided.usage-report-readers`; citations removed |
| 78 | `bss.undecided.service-level-without-service-agreement` | **Rejected.** Marketing & Analytics Enablement 14 covers the method offer only; the contract already raises the code only for other services, which no decision covers | keep open; move to the doubtful list |

Point 16, doubtful list, owning agent `bss-service-management`: all kept open.

| # | Code | Verdict |
| --- | --- | --- |
| 5 | `bss.undecided.demand-view-handover-message` | Keep: Team Management other 17 concerns usage reports, not the demand view |
| 13 | `bss.undecided.request-closure-not-defined` | Keep: Coaching & Advice 4 closes coaching requests only (already narrowed in `service-satisfaction-measurement`) |
| 14 | `bss.undecided.service-request-handover-message` | Keep: rows for coaching (Coaching & Advice 4); screening bypasses intake (People Enablement 1); other providing domains open. My half only; `bss-marketing-analytics-enablement` owns the two training contracts citing it |
| 15 | `bss.undecided.confidential-service-use-in-usage-report` | Keep, narrowed: counts per team and service with no names are decided; whether a count can still point at the coached person is not |
| 18 | `bss.undecided.confidential-service-use-in-usage-record` | Keep: the decision concerns the report, not the record |
| 19 | `bss.undecided.service-usage-readers` | Keep: the decision concerns reports, not recorded usage |
| 33 | `bss.undecided.limit-route-to-teams` | Keep: which route a team relies on is not stated (needs `mgmt-strategy-governance`) |
| 34 | `bss.undecided.published-limits-handover-message` | Keep, narrowed: Contract support settled by bss-016; Pricing & subscriptions and Customer success & accounts open. Suggest rewording its `errors.md` meaning to drop Contract support |
| 68 | `bss.undecided.service-level-after-method-retirement` | Keep, narrowed: a change on an approved review follows Marketing & Analytics Enablement 13; the level of a retired method during its notice period (Marketing & Analytics Enablement 4) is not decided. Suggest rewording its `errors.md` meaning to that |

## Context-map links implied

Team Management other 17 (every team receives a usage report) implies rows the maps do not yet hold. The decision names teams, not subdomains; the subdomains below are those with the same label in each graph, listed for confirmation:

- Business Support map: Service usage & demand reporting → Team budget & profit-share allocation (`bss:subdomain/team-budget-profit-share-allocation`), "usage reports" (inside the team, between domains).
- Business Support and Technical maps: Service usage & demand reporting → Team budget & profit-share allocation (`tech:subdomain/team-budget-profit-share-allocation`), "usage reports", Out to the team.
- Business Support and Management maps: Service usage & demand reporting → Team budget & profit-share allocation (`mgmt:subdomain/team-budget`), "usage reports", Out to the team.
- Project management (Team Management) as reader for the capacity review stays open (contract open question 2); no row asked.

## Domain map

- Nothing to change in the Business Support domain map for this pass.

## Other domains' files

- `pt-finance`, point 23: `ontologies/product-team/tools/operations/budget-tracking-and-variance.yaml` should declare `consumes` `bss:event/team-usage-reporting/usage-report` (operation `record-budget-comparison`, which already takes the usage report as an input fact; cross-domain contract `bss:catalog/contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports`).
- `pt-finance`, point 23: `ontologies/product-team/tools/operations/product-purchasing.yaml` should declare `consumes` `bss:event/delegated-limits-publication/published-limits` (operation `check-purchase-fit`, which already reads the published outside-buying limit; cross-domain contract `bss:catalog/contract/service-catalog-service-levels-to-purchasing-outside-services-service-catalog`). Its line `events: []` changes.
- Business Support steward, `errors.md`: retire the five confirmed codes (7, 8, 10, 11, 12) in the existing retired-row style; move 78 to doubtful; reword the meanings of 34 and 68 as above.
- `bss-marketing-analytics-enablement`: `analytics-training-delivery` and `marketing-training-delivery` still cite `bss.undecided.service-request-handover-message`; if a row from Service catalog & service levels to the two method subdomains for training requests is wanted, it is theirs and mine to agree.
- Competency questions (`ontologies/business-support/domain-models/competency-questions.md`) citing the retired codes (lines near 272, 299, 323, 373, 374, 440) are not updated here (steward's retest).

## Open points

- `bss.undecided.service-level-without-service-agreement`: the steward's match is rejected; whether a level may be published before an agreement for services other than the method offer still needs a decision.
- Data Management & Security's confirmation that usage reports hold no personal data (Team Management other 17) is still awaited; needs agreement from `bss-data-management-security`.
- Which roles of the Technical, Management and Business Support Teams read usage reports is a role question, parked in Management open question 13.
- Point 23: both of this domain's warnings are fixed only when `pt-finance` adds the two `consumes` rows; no event id on my side was wrong.
- Carried over: `bss2-056` (which Technical subdomain drafts a Technical service's levels); `bss2-046`, `bss2-071`, `bss2-072`.

## Proposals for The Board

None: points 8 and 21 are not for this agent.
