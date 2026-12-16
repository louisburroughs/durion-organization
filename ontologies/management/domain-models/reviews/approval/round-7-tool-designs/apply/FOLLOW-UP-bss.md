# Round 7 follow-up: Business Support (bss)

Source: `apply/CHANGES.md` and `apply/notes/bss-*.md`. `generate_tools.py --check` says the files are up to date.

## Carried

`ontologies/business-support/tools/permissions.yaml` (description only):

- `bss:permission/legal-obligation-tracking/propose-obligation-view-change` and `.../approve-obligation-view-change` (bss-legal).
- `bss:permission/service-catalog-publication/read-service-catalog`, `service-usage-recording/record-service-usage`, `team-usage-reporting/read-usage-report` (bss-service-management).
- `bss:permission/consensus-decision-making/record-consensus-outcome`, `escalation-to-management-team/record-escalation-outcome`, `hiring-under-corporate-procedures/check-hire-readiness`, `member-selection/request-screening`, `member-selection/request-training`, `responsibility-allocation/request-emergency-access` (bss-team-management-a and -b).
- `bss:permission/responsibility-allocation/record-emergency-access-use`: `TODO` replaced with the given text and `described: true` (bss-team-management-a and -b).

`ontologies/business-support/tools/access-capabilities.yaml`:

- `bss:access/legal-obligation-tracking` and `bss:access/contract-obligations-contribution` (bss-legal).
- `bss:access/analytics-training-content-contributor` and `bss:access/marketing-training-content-contributor` (bss-marketing-analytics-enablement).
- `bss:access/satisfaction-result-reading`: description shortened and `bss:role/people-practice-trainer` removed (B30; People Enablement 6; bss-people-enablement and bss-service-management).

`ontologies/business-support/knowledge-catalog/contracts/errors.md`:

- `bss.undecided.requirements-definition-at-contract-drafting`: Status `draft` -> `retired`. Only `errors.md` and review notes cite it. Decision: contract open question 1 of `purchase-requirements-definition` is settled, round 4b (bss-procurement-advisory).

## Not carried

- `lexicon.yaml`: not touched; the notes ask only for regeneration. `generate_tools.py --check` passes.
- `bss.undecided.expense-advice-found-wrong-at-review`: not retired. `contracts/expense-advice.md` still cites it, and the note gives no decision (bss-financial-advisory).
- `bss.undecided.service-level-without-service-agreement`: not retired. The note only says the contract calls it "to be retired" and names no decision (bss-service-management).
- Request for a new error code for a privacy-requirement exception: no text in the record (bss-data-management-security-b).
- `mgmt.undecided.ip-record-holder` is in the Management `errors.md`, outside this task (bss-legal).
- Other descriptions: the notes say the other hand-written descriptions were searched or not read, so no further fix was asked.

## For other teams' files

- `ontologies/technical/tools/operations/profit-share-allocation.yaml`, consumed `profit-participation-issued`: "(for the Technical Team: its share of total company profits for the period, one per period)" -> "(for the Technical Team: its share of company-wide distributable profit for the financial year, once a year; P-12)" (bss-financial-advisory).
- `ontologies/technical/tools/operations/research-partnership-coordination.yaml`, event `tech:event/research-partnership-coordination/research-agreement-requested`: `personal_data: false` -> `personal_data: true`; needs `tech-experimentation-innovation` (bss-legal).
- Mark the same as Business Support (proposed): the consumes entries for `privacy-check-result-approved` in the People Enablement recruiting-partner files, and the Product Team `incident-response.yaml` entry for `bss:event/out-of-hours-security-response/product-team-reached` (bss-data-management-security-a). Also the emitting side of `bss:event/purchase-requirements-definition/vendor-contract-facts`, the Management and Technical designs of `team-members-resignation` and `profit-participation-issued`, and the Management side of `own-hiring-decision-escalated` (bss-legal, bss-team-management-a, bss-financial-advisory).
- `pt:event/tmlu-negotiation/facilitation-requested` has an id not yet agreed with `pt-management` (B8, bss-coaching-advice).
- Business Support domain map, open questions (not edited here): B12, a relative-form limit against "no limit has a value" (bss-service-management); B14, the personal-data flag on team books and actuals (bss-financial-advisory).
- `ontologies/management/tools/operations/team-and-consolidated-bookkeeping.yaml`: emits `team-books-and-actuals` with no `operation` field (bss-financial-advisory).
- `ontologies/management/` design for `matter-escalated`: no Management design consumes it (bss-team-management-a).
- Long-absence input in `member-departure-handover/list-open-responsibilities-and-work` still says `from: "open"` (B24; bss-team-management-a; a Business Support file).

## Later work

- `contracts/expense-advice.md` (guarantee 10, Outputs row 4) and the `pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets` contract still describe the removed hand-over (bss-financial-advisory).
- `contracts/profit-participation-calculation.md`, decline row and error row 10: leave out the third test (bss-financial-advisory).
- `contracts/legal-obligation-tracking.md`: code and fact still name the retired "view" (bss-legal); `contract-drafting.md` and the regulatory-to-disputes contract carry the working remark "Code needed: see the survey knock-on notes" (bss-legal).
- Codes still to be defined: a missing screening result, case question after counsel, filing before executed assignment, template held for a law change, firm standing in for roles, no compliant alternative (bss-legal).
- `contracts/policy-non-conformance-handling.md` (no context-map row, open question 5), `access-revocation.md` (no row "The agreed move"), `privacy-requirements-publication.md` (open question 1), `security-testing.md` (open question 7), `security-risk-assessment.md` (open question 3), `privileged-access-register.md` (open question 6) (bss-data-management-security-a and -b).
- `data-protection-impact-checks.md` carries an event with no contract between domains; a decision is needed whether to write one or change the reading (A7; bss-data-management-security-a).
- `out-of-hours-security-response/check-out-of-hours-triage` and `notify-out-of-hours-responder`: `on_behalf_of: required` set under A9; a named accountable person or a rule 9 exception is open (bss-data-management-security-a). Same for `security-incident-escalation/check-escalation-criteria` (bss-data-management-security-b).
- `security-policy-retired` names Product engineering only; a second event for Technical standards needs an id (bss-data-management-security-b).
- Kaizen contracts: the open question on walk material and "no context-map row, open question 1" are stale; four consensus-facilitation contracts mark `record-help-ended` *Proposed* (bss-coaching-advice).
- `contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`, open question 6 (bss-coaching-advice).
- Marketing and analytics contracts: stale open questions and missing rows (`analytics-method-library.md`, `reporting-standards-definition.md`, `marketing-compliance-guidance.md`, four missing "Proposed review outcome" rows) (bss-marketing-analytics-enablement).
- The ten archive operations stay `open: true` for the retention figure; if the figure is not their own point, they become decided (bss-marketing-analytics-enablement, point for the coordinator).
- `recruiting-partner-sourcing-to-membership-hiring-fitting-partners.md` still calls the event id a Proposal (B7); `vendor-security-requirements.md` names no reader in Recruiting partner sourcing (B6) (bss-people-enablement).
- Seven procurement capability contracts still call the sourcing and vendor advice row one-way; `vendor-security-requirements-guidance` open question 4 is stale (bss-procurement-advisory).
- `demand-and-capacity-planning.md` (usage record naming the person), `delegated-limits-publication.md` (open question 5), `service-request-intake.md` (three outputs missing), `service-level-definition.md` ("draft" link) (bss-service-management).
- `escalation-to-management-team.md` (`send-stall-notice` -> `issue-stall-notice`), `operating-budget-management.md` precondition 3 (an "Open:" clause with no *Proposed* mark; if it counts, two operations become proposed), `budget-to-actuals-tracking.md` output row, `membership-hiring-to-employment-separation-team-members-resignation.md` (no event id) (bss-team-management-a).
- Questions to confirm: three events held proposed by A5/A6 reading in team-management-a, the `help-ended` reading, and whether a service-level mark alone is "when available" in financial advisory; whether `open-source-licence-advice/read-licence-advice` and `trade-compliance-advice/read-trade-advice` (receiver `open`) go back to proposed (bss-legal); `access-provisioning/decline-access-request` second look (bss-data-management-security-a); the "Draft." comment line in all team-management files if the script does not rewrite it (bss-team-management-a and -b).
