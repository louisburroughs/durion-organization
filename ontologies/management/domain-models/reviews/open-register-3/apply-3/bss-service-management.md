---
id: mgmt:review/open-register-3-apply-3/bss-service-management
status: draft
owner: Business Support Team (Service Management)
---

# Apply 3: `bss-service-management` (Service Management)

10 December 2026. Sources read: `APPLY-3.md`, `FINAL-SET.md` (sections 2 to 9), `BOARD-ANSWERS.md`, `REVISIT.md` by way of FINAL-SET section 2, and my round-1 and round-2 files. Items that touch Service Management: bss3-020, bss3-045, bss3-046, bss3-047, bss3-048 (T); P-05 (bss3-053) and P-15 (bss3-062); R-05 (bss3-073), R-06 (bss3-074) and R-09 (bss3-077); mgmt3-036 (consent only; Management's files); R2-4.17 and R2-4.19 (parked). The escalation path (E-0 to E-3) changes nothing in my domain's files: none of them sends a team's unresolved matter to Governance or The Board. One wording that may collide is listed below. No checks were run (no shell in this pass); the steward's run of the eight checks covers these files.

## Changed

| Source | File (all under `ontologies/business-support/`) | Change |
| --- | --- | --- |
| bss3-046, R-09 | `tools/operations/service-level-definition.yaml` | New `consumes` event `mgmt:event/service-agreement-management/service-agreement-made` on `propose-service-level` (existing event and contract; no new id). Input notes and open questions: a first agreement arrives as `service-agreement-made`; the Service catalog owner marks a provisional level agreed |
| bss3-020, bss3-046, R-09 | `knowledge-catalog/contracts/service-level-definition.md` | Source added; input row names both events; guarantee 10 names both events and the Service catalog owner as the role that marks a level agreed; the "settled" note says the old code is to be retired with no replacement, and that `bss.declined.service-level-out-of-step-with-agreement` applies once the agreement is in force; open question 2 closed |
| bss3-046, R-09 | `knowledge-catalog/capabilities/service-level-definition.md` | Source added; Roles line for marking a level agreed (R-09); exception names `service-agreement-made`; open question 2 closed |
| bss3-046, R-09 | `knowledge-catalog/specifications/service-level-definition.feature` | Header source and "not covered" list updated; new scenario "A first service agreement coming into force reaches the service level without anyone acting by hand" |
| bss3-045, bss3-048, P-15, R-09 | `tools/operations/team-usage-reporting.yaml` | Three more `emits` entries of the one event `bss:event/team-usage-reporting/usage-report`, one per new contract; new input "Whether the team has fewer than 5 members" (from `open`); `bss.undecided.confidential-service-use-in-usage-report` removed from `issue-usage-report`; guarantee 9 added to both operations; `read-usage-report` outputs to the three other receivers and callers `bss:role/bss-budget-steward`, `tech:role/team-budget-steward`, `mgmt:role/management-budget-steward`; notes and open questions updated |
| bss3-045, bss3-048, P-15, R-09 | `knowledge-catalog/contracts/team-usage-reporting.md` | Source added; reader input names the four budget stewards; new input (team size, open); output row cites the three contracts; new output "Business Support-wide total of confidential-service use" (destination open); **new guarantee 9** (no group under 5; a small team's confidential-service use only in one Business Support-wide total); error row for the confidential-service code removed and noted as to be retired; open questions 1, 2 and 5 closed, new 7 and 8; links to the three contracts |
| bss3-045 | `knowledge-catalog/contracts/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports.md` | **New** cross-domain contract (Business Support's own Team budget & profit-share allocation), copied from the Product Team's with only the receiver changed |
| bss3-045 | `knowledge-catalog/contracts/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports.md` | **New** cross-domain contract (Technical Team), same |
| bss3-045 | `knowledge-catalog/contracts/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports.md` | **New** cross-domain contract (Management Team), same |
| bss3-045, P-15, R-09 | `knowledge-catalog/contracts/service-usage-demand-reporting-to-team-budget-pl-usage-reports.md` | Exposed row: counted per team and per service, small-team rule, no personal data (Q-110); open questions 4 and 5 closed |
| bss3-045, P-15, R-09 | `knowledge-catalog/capabilities/team-usage-reporting.md` | Source added; "Where it sits" names the three contracts; receiving roles (R-09); exceptions for the small-team rule and the three contracts; open question 2 closed; personal-data line updated |
| P-15, R-09 | `knowledge-catalog/specifications/team-usage-reporting.feature` | Header updated; two new scenarios: "Each team's budget steward reads its own team's usage report" and "A small team's confidential-service use is counted only in a Business Support-wide total" |
| R-06 | `knowledge-catalog/capabilities/service-level-performance-reporting.md` | Source added; Roles: The Board chose the split (Service demand analyst accountable; Service catalog owner and Service request coordinator contribute); open question 1 closed. The graph already has these edges (`owned_by` the Service demand analyst at line 14499; `relates_to` from the other two) |
| P-05 | `knowledge-catalog/contracts/delegated-limits-publication.md` | Source added; **new guarantee 9**: no separate limit for Business Support's own outside help or outside training; the one outside-buying limit applies to every team, above it the above-limit route; no figure |
| P-05 | `knowledge-catalog/capabilities/delegated-limits-publication.md` | Source added; exception for the same |
| P-05 | `knowledge-catalog/specifications/delegated-limits-publication.feature` | Header source; new scenario "Business Support buys outside help within the one outside-buying limit" |
| P-05 | `tools/operations/delegated-limits-publication.yaml` | Guarantee 9 added to `publish-limits` |

Not changed, and why:

- **bss3-047:** decided "No"; `service-request-intake.yaml` does not consume the deal event, and none of my files says it should. Nothing to change. The optional usage-recording Proposal stays parked (R2-4.17).
- **mgmt3-036:** the follow-up check sits in Management's `service-standards-alignment`; the service catalog side is unchanged.
- **R-05 (bss3-073):** the graph stage "Reallocation or outside help" already lists `bss:role/bss-work-coordinator` first, with `bss:role/self-management-coach` and `bss:role/regulatory-advisor`. No catalog entry of mine covers the stage. See Collisions for the stage number.
- **Escalation (E-0 to E-3):** none of my capabilities sends a team's unresolved matter anywhere.

## Graph changes needed

Business Support graph (`ontologies/business-support/knowledge-graph/graph.yaml`):

1. **Three `relates_to` edges** (bss3-045) from `bss:capability/team-usage-reporting`, each with `props.role: "destination of the usage reports"`, mirroring the existing edge to `pt:subdomain/team-budget-pl`:
   - to `bss:subdomain/team-budget-profit-share-allocation`
   - to `tech:subdomain/team-budget-profit-share-allocation`
   - to `mgmt:subdomain/team-budget`
2. **Three `Document` nodes** for the new contracts, in the pattern of `bss:contract/service-usage-demand-reporting-to-team-budget-pl-usage-reports` (`props.kind: contract`, `contract_kind: cross-domain`, `status: draft`, `sources` the catalog id): `bss:contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports`, `bss:contract/service-usage-demand-reporting-to-tech-team-budget-profit-share-allocation-usage-reports`, `bss:contract/service-usage-demand-reporting-to-mgmt-team-budget-usage-reports`, with the same `documented_by` edges the existing cross-domain contract has.
3. **R-09 readers:** `relates_to` from `bss:role/bss-budget-steward`, `tech:role/team-budget-steward` and `mgmt:role/management-budget-steward` to `bss:capability/team-usage-reporting`, `props.role` "reads its own team's usage report (R-09)", if the steward records readers as contributing roles (the Product Team's Team finance steward is named only on the journey stage today). All three roles exist; no new role node.
4. **R-09 marker:** no edge change: `bss:role/service-catalog-owner` already owns `bss:capability/service-level-definition`.
5. **R-06:** none (the graph already matches).
6. **R-05:** none, unless the steward records the accountable role of a stage separately; the stage "Reallocation or outside help" of `bss:journey/capacity-shortfall-response` already names `bss:role/bss-work-coordinator` first.

No journey-stage change is needed by my items.

## Error codes needed

Business Support `knowledge-catalog/contracts/errors.md`:

| Code | Action | Note |
| --- | --- | --- |
| `bss.undecided.service-level-without-service-agreement` (line 774) | **Retire**, replacement none | bss3-020. Cite Q-111: a level with no agreement in force is published provisional; once the agreement is in force `bss.declined.service-level-out-of-step-with-agreement` applies. No contract table or tool design cites it (checked with grep; only prose notes and the decisions file). |
| `bss.undecided.confidential-service-use-in-usage-report` (line 151) | **Retire**, replacement none | bss3-048 says "retire when bss3-062 sets the rule"; P-15 sets it (no group under 5; a small team's confidential-service use only in a Business Support-wide total; guarantee 9 of `team-usage-reporting`). I removed the error-table row and the tool-design citation; only prose notes still name it. If the steward prefers the narrowing first (bss3-048 wording), it should be narrowed and retired in the same apply. |

No code to add or widen.

## Context-map links implied

None new. The three rows bss3-045 realizes are already drawn on both teams' maps (Business Support `context-map.md` lines 136, 317, 402; Technical line 251; Management line 419). The cartographer may add "cross-domain contract written" to their notes if the tables carry that; no label changes.

## Other domains' files

| Team and file | Change | Source |
| --- | --- | --- |
| Business Support `tools/operations/` (Team budget & profit-share allocation; `bss-team-management`) | Add a `consumes` of `bss:event/team-usage-reporting/usage-report` on the operation that reads the report beside the budget, citing `bss:catalog/contract/service-usage-demand-reporting-to-team-budget-profit-share-allocation-usage-reports`. The operation is not named in any source, so I name none | bss3-045 |
| Technical `tools/operations/` (Team budget & profit-share allocation; `tech-team-management`) | Same, citing `...-to-tech-team-budget-profit-share-allocation-usage-reports` | bss3-045 |
| Management `tools/operations/` (Team budget & profit-share allocation; `mgmt-team-management`) | Same, citing `...-to-mgmt-team-budget-usage-reports` | bss3-045 |
| Management `tools/operations/service-agreement-management.yaml` (`mgmt-shared-operations`) | Open question on line 331 can be closed: `service-agreement-made` is consumed by `bss:operation/service-level-definition/propose-service-level` | bss3-046 |

Until those consumers exist, `validate_tools.py` will warn that the three new emits have no consumer.

## Collisions with points to confirm

1. **R-05 stage number.** R-05 names "stage 4" of `bss:journey/capacity-shortfall-response` and means "Reallocation or outside help" (the work coordinator carries the remedy to the engagement owner). In the graph that stage is now the **fifth**: "Purchase of outside help" was inserted as stage 4 (open register bss-040). The roles at the fifth stage already match R-05; the stage 4 roles (budget steward, sourcing advisor, contract counsel, delegated contract signatory) are untouched. Confirm that R-05 applies to "Reallocation or outside help".
2. **P-15 and Enterprise risk.** P-15 merges the usage-report and people-risk questions. Its text says "a smaller group is merged or withheld, with the reason sent to Enterprise risk". For usage reports I applied only the sentence that names them ("Confidential-service use for teams under 5 goes into one Business Support-wide total") and the rule "no group under 5 is reported" for confidential services. Whether a reason must also go to Enterprise risk from Service usage & demand reporting is not said; no row runs there. If it must, a context-map row and a contract would follow. Also, "no group under 5 is reported", read literally for every service, would stop a team under 5 from getting a usage report at all, against guarantee 7 (every team receives one, Team Management other 17). I read it as applying to confidential services only. Confirm.
3. **R-09 and Team Management other 17.** R-09 says each team's budget steward reads its own team's report. Team Management other 17 says every team may read every team's report. I kept both (the steward reads its own; other teams may still read). Confirm R-09 does not narrow who may read.
4. **Escalation path and Service Management 6.** `service-catalog-publication` (entry, Exceptions; specification, scenario "A service change or withdrawal not accepted in the service agreements leaves the listing as it is") says a disagreement between Business Support and the Management Team's agreement owner "goes to escalation in Governance, which returns it to the two sides without deciding" (Service Management 6). This is a disagreement between two teams, not a team that cannot reach consensus, so E-0 to E-3 may not reach it; but if it is read as Business Support's unresolved matter, E-2 would make the Management Team's decision binding, and the Management Team is one of the two sides. I did not change it. Confirm whether E-0 to E-3 apply.

## Open points

1. Which subdomain supplies a team's size, so a usage report can apply the small-group rule (contract `team-usage-reporting` open question 7). No source names it; the input is marked `from: open`.
2. Where the Business Support-wide total of confidential-service use is published and who reads it (same contract, open question 8).
3. No consuming operation on the three new receiving sides (Other domains' files above).
4. The competency questions on *Responding to a capacity shortfall* (`bss-capacity-shortfall-01` to `-05`, Business Support `competency-questions.md` lines 1184 to 1236) carry retest flags (bss3-009) and cite "stage 4" for "Reallocation or outside help". They were proposed by the coaching agent and read three domains' files; I did not retest them in this pass. `bss-capacity-shortfall-02` gap (1) is answered by R-05 once the stage number is confirmed.
5. Parked, unchanged: bss3-047's optional usage-recording Proposal (R2-4.17); P-07 (a Product Team's own AI model provider account uses the outside-buying limit) is published under the same limit and needs no Service Management change; bss3-054 value 3 ("used across teams") stays open with `mgmt-shared-operations`.
