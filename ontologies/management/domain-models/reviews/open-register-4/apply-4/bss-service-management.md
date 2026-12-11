---
id: mgmt:review/open-register-4-apply-4/bss-service-management
status: draft
owner: Business Support Team (Service Management)
---

# Apply 4: `bss-service-management` (Service Management)

11 December 2026. Sources read: `APPLY-4.md`, `FINAL-SET.md`, `BOARD-ANSWERS.md` by way of FINAL-SET section 3 and `CHOICES.md`, `ROUND-2-OUTCOME.md` (sections 2, 3 and 6), `ROUND-3-OUTCOME.md`, the README's W rows, my round-1 to round-3 files and `open-register-3/apply-3/bss-service-management.md`.

Items that touch Service Management: mgmt4-036 (option A), mgmt4-039, mgmt4-053, bss4-056, bss4-057, bss4-058, bss4-064, pt4-046 with C34, C14, C15, C24 and C25; P-03, P-06 and P-17 (the limits and agreements I publish or follow); R-14 (the Product Team's reader of usage reports); W rows bss4-011, bss4-012, bss4-015 and bss4-017. No checks were run in this pass; the steward's run covers these files.

## Changed

All paths under `ontologies/business-support/`.

| Source | File | Change |
| --- | --- | --- |
| bss4-056 | `knowledge-catalog/contracts/team-usage-reporting.md` | Input "Whether the team has fewer than 5 members": source is now the team's own Membership & hiring (`pt:`, `tech:`, `mgmt:`, `bss:subdomain/membership-hiring`), member count at the end of the period, a number only with no names; only yes or no enters the report. Open question 7 closed; which role gives the count stays open (role question, `bss-team-management`) |
| bss4-057 | same file | Output "Business Support-wide total of confidential-service use": destination now "published with the period's usage reports, as one line", readable by every team that may read usage reports, used by the Service demand analyst; counts from service request counts only. **New guarantee 10**: the line is published only when it covers two or more teams with fewer than 5 members, otherwise merged into the next period's line. Open question 8: first half closed; C15 kept open (parked) |
| bss4-056, bss4-057 | `knowledge-catalog/specifications/team-usage-reporting.feature` | Header sources and "not covered" list updated. Three new scenarios: "Whether a team has fewer than 5 members comes from its own Membership & hiring as yes or no"; "The confidential-service line is published only when it covers two or more small teams"; "A confidential-service line that would cover only one small team is merged into the next period's line" |
| bss4-056, bss4-057, bss4-058 | `knowledge-catalog/capabilities/team-usage-reporting.md` | Source added; three settled exceptions (team size, where the line goes, Contract support's deal-request count); open list now holds the role question and C15 |
| bss4-056, bss4-057, bss4-015 | `tools/operations/team-usage-reporting.yaml` | The one `from: open` team-size input replaced by four conditional inputs, one from each team's Membership & hiring; new output "The Business Support-wide total of confidential-service use" to `bss:subdomain/service-usage-demand-reporting`; guarantee 10 added to both operations; `open_note` and open questions updated; the open question on consumers now names the three proposed consuming operations (see Other domains' files) |
| bss4-058 | `knowledge-catalog/contracts/service-usage-recording.md` | Source added; new input "Count of deal requests" from Contract support (one count per team per period, no deal terms, customer names, values or wording); precondition 1 widened; **new guarantee 9**; Related capabilities note (no sending capability named, so no edge) |
| bss4-058 | `knowledge-catalog/specifications/service-usage-recording.feature` | Header source; new scenario "A team's deal requests are recorded as one count per period" |
| bss4-058 | `knowledge-catalog/capabilities/service-usage-recording.md` | Source added; new settled exception "Deal requests"; "Nothing to record" now names two exceptions |
| bss4-058 | `tools/operations/service-usage-recording.yaml` | New conditional input "Count of deal requests" from `bss:subdomain/contract-support`; `when_to_use` widened; guarantee 9 added; open question on why no event is written |
| mgmt4-036 A, C14, C24, bss4-017 | `knowledge-catalog/capabilities/service-catalog-publication.md` | The exception for a change the agreement owner does not accept no longer says "escalation (Governance), which returns the matter to the two sides rather than deciding". It now says: the current agreement stays in force and nothing is withdrawn; a Coaching & Advice member with no part in the service helps the two sides (K-01); if they still disagree, the Management Team's own route (E-1): the CEO or the CTO, whose answer is direction, then The Board; E-2 does not apply. Open question 9 also notes mgmt4-039's event and that this capability does not consume it now |
| mgmt4-036 A, C14, C24, bss4-017 | `knowledge-catalog/specifications/service-catalog-publication.feature` | The step "goes to escalation in Governance, which returns it to the two sides without deciding" replaced by the facilitation step; new scenario "A service-agreement disagreement that facilitation does not settle takes the Management Team's own route"; header source |
| mgmt4-036 A, C14, C24 | `knowledge-catalog/contracts/service-catalog-publication.md` | Guarantee 7 gains the same route, matching guarantee 9 of `mgmt:catalog/contract/service-agreement-management`; the "no error code" note names the Management side's `mgmt.undecided.service-agreement-disagreement` |
| P-03, P-17, C25 | `knowledge-catalog/contracts/delegated-limits-publication.md` | Source added; open question 5 records that The Board settled how the dollar cap is formed (P-03, a Management Team rule, K-18) and how "one month's fees" is measured (P-17); they arrive with the limit as set and are published as set; no figure exists, so `bss.undecided.delegated-limit-values` still applies; C25 noted |
| P-03, P-17, C25 | `knowledge-catalog/capabilities/delegated-limits-publication.md` | Source added; open question 1 updated the same way |
| P-06, mgmt4-039 | `knowledge-catalog/contracts/service-level-definition.md` | Source added; open question 3 records P-06 (an agreement whose yearly review was not held carries on unchanged for up to 3 months, then renews for 12 months from the end of the original term; a Management rule) and that `agreement-realigned` (mgmt4-039, Proposed id) is not consumed here now |

Not changed, and why:

- **bss4-064:** the three usage-report contracts already list `bss:term/service-usage` and `bss:term/usage-report` in their "Shared meaning" tables. The edges are graph work (below). My optional receiving-side budget-term Proposal was not adopted by any source, so no table changes.
- **mgmt4-039:** consent says Service catalog publication need not consume `agreement-realigned` now; I only noted it.
- **mgmt4-053:** the edge kept is in the Management graph; nothing on my side.
- **R-14:** The Board chose `pt:role/team-finance-steward`, the role my files already name as the Product Team's reader. Nothing to change.
- **R-04:** usage reports bring a method's review forward after six months without use; the steward reads the reports it already may. No change on my side.
- **pt4-046 and C34:** checked. The Business Support graph has no edge from `pt:capability/opportunity-management` to `service-request-intake`, and neither the intake entry nor its contract names Opportunity management. Stage 1 of `bss:journey/contract-request-to-signature` uses both, but for two different paths: a deal (Opportunity management, straight to Contract support, bss3-047) and an outside purchase (Outside service contracting, whose `triggers` edge to intake is kept). That is consistent with bss3-047, so nothing is removed and C34 has nothing left to park.

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`); no new node, no new role, no journey-stage change.

1. bss4-056: four `relates_to` edges from `bss:capability/team-usage-reporting`, each `props.role: "source of the member count for the small-group rule (yes or no only)"`, to `pt:subdomain/membership-hiring`, `tech:subdomain/membership-hiring`, `mgmt:subdomain/membership-hiring` and `bss:subdomain/membership-hiring`.
2. bss4-058: one `relates_to` edge from `bss:capability/service-usage-recording` to `bss:subdomain/contract-support`, `props.role: "source of the count of deal requests per team per period"`.
3. bss4-064: `relates_to` edges (`props.role: "shared-meaning"`) from each of `bss:contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports`, `bss:contract/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports` and `bss:contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports` to `bss:term/service-usage` and `bss:term/usage-report` (six edges).
4. pt4-046: nothing to remove in the Business Support graph (see above).

## Error codes needed

None to add, retire or widen in Business Support's `errors.md`. The Management code `mgmt.undecided.service-agreement-disagreement` is reworded (or retired, if the route is now decided) on the Management side (below).

## Context-map links implied

Both rows rest on settled items and name both subdomains.

| From | To | Teams | Label | Source |
| --- | --- | --- | --- | --- |
| Membership & hiring (each Product Team) | Service usage & demand reporting | Product Team and Business Support (both maps) | Member count at the end of the reporting period, as a number only with no names, for the small-group rule; only yes or no ("fewer than 5") enters the usage report | bss4-056 |
| Membership & hiring (Technical Team) | Service usage & demand reporting | Technical and Business Support (both maps) | same | bss4-056 |
| Membership & hiring (Management Team) | Service usage & demand reporting | Management and Business Support (both maps) | same | bss4-056 |
| Membership & hiring (Team Management) | Service usage & demand reporting (Service Management) | Business Support only (between two of its domains) | same | bss4-056 |
| Contract support (Legal) | Service usage & demand reporting (Service Management) | Business Support only (between two of its domains) | Count of deal requests per team per period; never deal terms, customer names, values or the request's wording | bss4-058 |

No row from Service usage & demand reporting to Enterprise risk: C15 stays parked.

## Other domains' files

| Team and file | Change | Source |
| --- | --- | --- |
| Management `knowledge-catalog/contracts/service-agreement-management.md` (`mgmt-shared-operations`, `mgmt-strategy-governance`) | Guarantee 9 to option A of mgmt4-036, the same wording as Business Support's `service-catalog-publication` guarantee 7: agreement stays in force, nothing withdrawn; K-01 facilitation by a Coaching & Advice member with no part in the service; then the Management Team's own route (E-1): the CEO or the CTO (direction), then The Board; E-2 does not apply. The error row already carries a note "to be reworded" | mgmt4-036, C14, C24 |
| Management `knowledge-catalog/contracts/errors.md` line 1227 (`mgmt.undecided.service-agreement-disagreement`) | Reword "what follows is not recorded" to the route above, or retire it with a code that names the route, as the Management steward decides; it is also cited by `shared-services-management-to-service-catalog-service-levels-service-agreements` | mgmt4-036 |
| Business Support `tools/operations/budget-to-actuals-tracking.yaml` (`bss-team-management`) | Add `events` entry: `id: bss:event/team-usage-reporting/usage-report`, `direction: consumes`, `cross_domain_contract: bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports`, `counterpart: bss:subdomain/service-usage-demand-reporting`, `operation: bss:operation/budget-to-actuals-tracking/record-budget-comparison`, `personal_data: false`. The operation is proposed by analogy with the Product Team's `record-budget-comparison`; the owning agent confirms | bss4-015 |
| Technical `tools/operations/budget-tracking.yaml` (`tech-team-management`) | Same, citing `...-to-tech-team-budget-profit-share-allocation-usage-reports`, on `tech:operation/budget-tracking/record-spend-against-budget` (proposed; the owner confirms) | bss4-015 |
| Management `tools/operations/budget-spend-tracking.yaml` (`mgmt-team-management`) | Same, citing `...-to-mgmt-team-budget-usage-reports`, on `mgmt:operation/budget-spend-tracking/record-spend-against-budget` (proposed; the owner confirms) | bss4-015 |
| Membership & hiring tool designs in all four teams (`pt-management`, `tech-team-management`, `mgmt-team-management`, `bss-team-management`) | An output "member count at the end of the reporting period, a number only, no names" to `bss:subdomain/service-usage-demand-reporting`. The operation is not named in any source; the role is open | bss4-056 |
| Business Support Contract support tool design (`bss-legal`) | An output "count of deal requests per team per period" to `bss:subdomain/service-usage-demand-reporting`. The sending capability and operation are not named in any source | bss4-058 |
| Business Support `domain-models/domain-map.md` Open questions 1 (steward) | Take the parked usage-recording Proposal (bss3-047, R2-4.17) off: settled as A by bss4-058. Park C15 there (P-15's "reason to Enterprise risk" and the merged confidential-service line). C34 needs no parking (checked, nothing to fix) | bss4-058, C15, C34 |
| Management domain map and the P-31 row (`mgmt-strategy-governance`, with the mgmt4-014 and mgmt4-015 sweep) | Name the Management Team, not The Board, as the body that sets the dollar cap (K-18), before the cap is published in the service catalog | C25 |

## W rows done and not done

| Row | Status |
| --- | --- |
| bss4-011 | Done for my domain: every permission and access capability of the nine Service Management capabilities is already `described: true`; no `TODO` is left in them. The remaining `TODO`s belong to the other five agents named |
| bss4-012 | Not done by me. No question flagged for retest is Service Management's own: the capacity-shortfall questions (`bss-capacity-shortfall-01`, `-03`, `-05`) were proposed by the coaching agent and cite retired Coaching & Advice codes; `bss-capacity-shortfall-02` (the one that reads my Service level performance reporting) carries no retest flag and still holds. Lines 373 and 374 of `competency-questions.md` cite `usage-report-readers` and `usage-report-for-non-product-team`, both retired (Team Management other 17): they should be retested against `team-usage-reporting` as it now stands. The file is the team's, not one of my capability files |
| bss4-015 | Done on my side (the open question names the consumers); the three `consumes` entries are in other domains' files, listed above |
| bss4-017 | Done for my files: `service-catalog-publication` entry, specification and contract. No other Service Management file names Governance or the board as where a dispute ends ("Governance" in `delegated-limits-publication` names where limits are set, which is correct). The service-agreement contract's guarantee 9 is the Management Team's (listed above). The research agenda is not a Service Management file |

## Open points

1. Which role in each team's Membership & hiring gives the member count (bss4-056; role question for `bss-team-management` and the other team-management agents).
2. C15, parked: whether P-15's "reason sent to Enterprise risk" applies when the confidential-service line is merged. Only The Board can say it applies; a row from Service usage & demand reporting to Enterprise risk would follow.
3. Which Contract support capability and operation send the deal-request count (bss4-058; `bss-legal`). No cross-domain contract is needed between two Business Support domains unless the steward wants one; today none is written.
4. The three consuming operations proposed for bss4-015 are by analogy only; each owner confirms or names another.
5. The dollar cap (P-03) and the measure of "one month's fees" (P-17) are published only once the Management Team sets the figures and passes them on as `limits-set`; until then `bss.undecided.delegated-limit-values` stands, and the cap waits for the C25 wording fix.
6. mgmt4-036 "partly R": which roles act on the Management Team's route stays outside this apply; my files cite E-1 as recorded.
