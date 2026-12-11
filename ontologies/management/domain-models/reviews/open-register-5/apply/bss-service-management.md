---
id: mgmt:review/open-register-5-apply/bss-service-management
status: draft
owner: bss:subdomain/service-catalog-service-levels
---

# Apply 5: `bss-service-management` (Service Management)

Step 1 of [`../APPLY.md`](../APPLY.md). Files changed are under `ontologies/business-support/`.

## Changed

| File | Change | Source |
| --- | --- | --- |
| `knowledge-catalog/contracts/team-usage-reporting.md` | Input "Whether the team has fewer than 5 members": the role is no longer open; each team's membership role gives the count (`pt:role/membership-coordinator`, `tech:role/membership-coordinator`, `mgmt:role/management-membership-steward`, `bss:role/bss-membership-coordinator`), and the Service demand analyst uses it only for the small-group rule. Open question 7 closed. | R-01 A (bss5-070) |
| same | New guarantee 11: a merge sends no reason; a reason goes to Enterprise risk only when the line is withheld after a number of periods not yet set; it gives the periods and "withheld under P-15" only, never a count or a team. New output row "The reason a confidential-service line is withheld" to `mgmt:subdomain/enterprise-risk` (operation, event, receiving role and context-map row marked not named). Open question 8: second half closed; still open: the number of periods, the operation and event, the row. | P-16 A (bss5-065, C15, X19) |
| `knowledge-catalog/capabilities/team-usage-reporting.md` | Same two answers in Exceptions; the two open bullets replaced by one (the figure, operation, event and row); source line for `BOARD-ANSWERS.md` added. | R-01, P-16 |
| `knowledge-catalog/specifications/team-usage-reporting.feature` | Header: sources and "Not covered" updated. Member-count scenario: "given by that team's membership role". Merge scenario: "no reason is sent to Enterprise risk for the merge". New scenario "A confidential-service line that is withheld sends its reason to Enterprise risk". | R-01, P-16 |
| `tools/operations/team-usage-reporting.yaml` | Notes only (four member-count notes, the `issue-usage-report` open_note, two design notes): role given; merge sends no reason; withheld line sends one; no operation or event yet. No output added, because no source names the operation or event. YAML parses. | R-01, P-16 |
| `knowledge-catalog/contracts/service-catalog-publication.md` | Guarantee 7: "then The Board" to "then the board of directors"; the Management code is now `mgmt.declined.service-agreement-change-not-agreed`, replacing the retired `mgmt.undecided.service-agreement-disagreement`. | bss5-092; mgmt5-029 B |
| `knowledge-catalog/capabilities/service-catalog-publication.md`, `knowledge-catalog/specifications/service-catalog-publication.feature` | "then The Board" to "then the board of directors" (a step in the Management Team's own route). | bss5-092 |
| `knowledge-catalog/contracts/delegated-limits-publication.md` (open question 5), `knowledge-catalog/capabilities/delegated-limits-publication.md` (open question 1) | One sentence: nothing more chosen now; the limits stay relative; the dollar cap is set at the first operating budget. No figure given. Source line added to the capability. | P-05 A (mgmt5-045, bss5-069 D), P-02 A |
| `domain-models/competency-questions.md` | Retest bullet on `bss-usage-03` (the old lines 373 and 374): partly, closer to yes. | bss5-013 |

## Graph changes needed

- `relates_to` edges from `bss:role/bss-membership-coordinator`, `pt:role/membership-coordinator`, `tech:role/membership-coordinator` and `mgmt:role/management-membership-steward` to `bss:capability/team-usage-reporting` (label: gives the member count at the end of the reporting period). All four roles exist. Each team's steward adds its own role's edge if its graph holds role-to-capability edges that way. (R-01)
- No new role. The receiver of the withheld-line reason in Enterprise risk is not named; no node to add.

## Error codes needed

None. `mgmt.undecided.service-agreement-disagreement` is no longer cited in Business Support's `service-catalog-publication` contract (mgmt5-029; the Management steward retires it).

## Context-map links implied

| From | To | Teams | Label | Source |
| --- | --- | --- | --- | --- |
| Service usage & demand reporting (`bss:subdomain/service-usage-demand-reporting`) | Enterprise risk (`mgmt:subdomain/enterprise-risk`) | Business Support to Management | The reason a confidential-service line is withheld (the periods and "withheld under P-15", no count, no team); none on a merge | P-16 A |
| Membership & hiring of the Product, Technical and Management Teams | Service usage & demand reporting | each team to Business Support | Member count at the end of the reporting period, a number only, no names (given by the team's membership role) | bss4-056, R-01. The Business Support internal row exists (context map line 101); check the other three |

## Other domains' files

| Team and file | Change | Source |
| --- | --- | --- |
| Business Support `tools/operations/budget-to-actuals-tracking.yaml` (`bss-team-management`) | `events` entry: `id: bss:event/team-usage-reporting/usage-report`, `direction: consumes`, `cross_domain_contract: bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports`, `counterpart: bss:subdomain/service-usage-demand-reporting`, `operation: bss:operation/budget-to-actuals-tracking/record-budget-comparison`, `personal_data: false`. Not there yet. | bss5-024 |
| Technical `tools/operations/budget-tracking.yaml` (`tech-team-management`) | Same, contract `...-to-tech-team-budget-profit-share-allocation-usage-reports`, on `tech:operation/budget-tracking/record-spend-against-budget` (by analogy; owner confirms). Not there yet. | bss5-024 |
| Management `tools/operations/budget-spend-tracking.yaml` (`mgmt-team-management`) | Same, contract `...-to-mgmt-team-budget-usage-reports`, on `mgmt:operation/budget-spend-tracking/record-spend-against-budget` (by analogy; owner confirms). Not there yet. | bss5-024 |
| Membership & hiring tool designs in all four teams (`pt-management`, `tech-team-management`, `mgmt-team-management`, `bss-team-management`) | Output "member count at the end of the reporting period, a number only, no names" to `bss:subdomain/service-usage-demand-reporting`, caller the team's membership role (R-01). The operation is still not named in any source. | bss4-056, R-01 |
| Business Support Contract support tool design (`bss-legal`) | `bss:operation/contract-drafting/report-deal-request-count` with the count to `bss:subdomain/service-usage-demand-reporting`. Once its kind and any event id exist, I add the receiving side (Stage 2). | bss5-043 |
| Business Support `domain-models/domain-map.md` open questions (steward) | Take C15 off the parked list (settled by P-16 A); park the number of periods instead, as a figure still open. | P-16 |
| Management `enterprise-risk` side (`mgmt-risk-compliance`) | Receiving side for the withheld-line reason: the operation or input and the role. No source names them. | P-16 |

## W rows done and not done

| Row | Status |
| --- | --- |
| bss5-092 (two-boards sweep) | Done in my 38 files: three "then The Board" changed (above). The other mentions are decision citations, kept. |
| bss5-013 | Done for my question `bss-usage-03`. The capacity-shortfall questions are not mine (Coaching & Advice). |
| bss5-024 | Not done: the three `consumes` entries are in other domains' files (above). My side was done in apply 4. |
| bss5-009 | Nothing to do (already gone, as the row says). |

## Open points

1. The number of periods after which a merged confidential-service line is withheld (P-16; a figure still open).
2. Which operation and event send the withheld-line reason to Enterprise risk, and which role there receives it. No source names them, so no operation is added to `team-usage-reporting.yaml`.
3. The Business Support work coordinator is still not a caller of `read-usage-report` (competency question `bss-usage-03`). No row reaches Project management for the capacity review.
4. The deal-request count's kind and event (bss5-043, `bss-legal`). My receiving side follows in Stage 2.
5. Dollar cap and limit values: set at the first operating budget (P-02); `bss.undecided.delegated-limit-values` stays until then.

## Stage 2

Rows applied:

| Row (from) | File | Change |
| --- | --- | --- |
| bss5-043 (`apply/bss-legal.md`, Other domains' files) | `ontologies/business-support/tools/operations/service-usage-recording.yaml`, input "Count of deal requests" note | "Which Contract support operation sends it is bss-legal's to name." replaced by the sender `bss:operation/contract-drafting/notify-deal-request-count` (bss5-043), marked as a Proposal name still to be confirmed (bss-legal Open point 1). (applied) |
| W bss5-024 (`apply/tech-team-management.md`, Changed) | `ontologies/business-support/knowledge-catalog/contracts/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports.md` | Open question 2 closed; Owner section names the consumer `tech:operation/budget-tracking/record-spend-against-budget`; source `README.md (W bss5-024)` added. (applied) |

Rows not applied:

- `knowledge-catalog/capabilities/service-usage-recording.md` (deal-requests point) and `knowledge-catalog/contracts/service-usage-recording.md` (input row) still say "Which Contract support capability sends the count is not named". No row names this change, and the operation's name is still a Proposal (bss-legal Open point 1). (not applied: no row; update once the name is confirmed)
- `knowledge-catalog/contracts/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports.md` open question 2 (no Management consumer written): `apply/mgmt-team-management.md` says `record-spend-against-budget` in `budget-spend-tracking.yaml` now consumes the usage report, but no row addresses this contract. (not applied: no row; candidate for the same closure as the Technical contract)
- Business Support budget-to-actuals `events` entry (bss5-024) and membership member-count operations (R-01): other domains' files, listed in step 1. (not applied: not mine)

Checks: `validate_tools.py` reports 2 errors, neither in my files (`quote-comparison.yaml` autonomy, `break-glass-access-custody.yaml` verb `reassign`). `validate_catalog.py`: 0 errors.

Still needed from a steward: nothing new. Step 1's graph and error-code items stand.
