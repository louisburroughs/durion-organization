---
id: mgmt:review/open-register-3-apply-3/bss-people-enablement
status: draft
owner: Business Support Team
---

# Third open register, apply step 1: bss-people-enablement (10 December 2026)

Items carried through for People Enablement: bss3-022, bss3-024, bss3-025, bss3-026, bss3-027, bss3-028 (section 3); P-04 (bss3-052), P-05 (bss3-053), P-18 (bss3-065) (section 4); R-42 and R-48 (section 6); bss3-019 and R2-4.19 (section 8). The escalation path (E-0 to E-3): no catalog entry, specification, contract or tool design of this domain sends a dispute to Governance or The Board, so nothing changed for it. The one mention of Governance (`recruiting-partner-engagement-support.yaml`, a contract above the limits) is about signature, not a dispute.

## Changed

All files are under `ontologies/business-support/`.

- **bss3-024, bss3-025 (check results in the same hand-back).**
  - `knowledge-catalog/contracts/recruiting-partner-search.md`: input "Check results" names the event `bss:event/vendor-security-requirements/vendor-assessment-result-approved`; output "Fitting recruiting partners" now carries each check's result as passed, not passed or not yet done, with no assessment detail; guarantee 7 says so with a new scenario; open questions 1 and 3 updated (row to be drawn; privacy check result still has no event).
  - `knowledge-catalog/specifications/recruiting-partner-search.feature`: new scenario "Check results go back with the fitting partners and without assessment detail"; sources line.
  - `knowledge-catalog/capabilities/recruiting-partner-search.md`: Exceptions and open question 3 updated.
  - `tools/operations/recruiting-partner-search.yaml`: `approve-partner-recommendation` gets the check-results input and output (guarantee 7 added); `read-partner-recommendation` shows the check results; new `events` block consuming `bss:event/vendor-security-requirements/vendor-assessment-result-approved` (contract `bss:catalog/contract/vendor-security-requirements`, counterpart `bss:subdomain/security-policy-risk`); open questions updated.
  - `knowledge-catalog/contracts/recruiting-partner-engagement-support.md` and `tools/operations/recruiting-partner-engagement-support.yaml`: the vendor check result input names the same event; the yaml consumes it in `record-signed-contract`.
- **bss3-026 (edge wording).** `knowledge-catalog/contracts/recruiting-partner-search.md`, Related capabilities row to `vendor-security-requirements`: "The search's stage before the check at stage 3 (stage 2 of `recruiting-partner-engagement`, stage 1 of `recruiting-partner-sourcing-advice`)"; stays `precedes`.
- **bss3-027 and P-18 (non-hire records).**
  - `knowledge-catalog/contracts/non-hire-record-disposal.md`: input "End of the hiring" carries a reason (including "given up with nobody selected") and is sent only once the team's consensus is in its decision record; retention schedule input gives 2 years from the end of the hiring; precondition 3 now true; new guarantee 6 (retention starts on `hiring-ended`, whatever the reason; 2 years; legal hold); error row for `bss.undecided.candidate-record-retention-period` removed; Rules enforced gives P-18; open questions 3 and 7 updated.
  - `knowledge-catalog/specifications/non-hire-record-disposal.feature`: header; two new scenarios ("Retention starts when the hiring has ended, whatever the reason"; "Records are kept 2 years from the end of the hiring").
  - `knowledge-catalog/capabilities/non-hire-record-disposal.md`: Starts when, Rules it depends on (P-18), open question 1.
  - `tools/operations/non-hire-record-disposal.yaml`: event note with the reason; retention-schedule notes give 2 years; `bss.undecided.candidate-record-retention-period` removed from `check-disposal-due` and `dispose-non-hire-records`; guarantee 6 added to the three operations; open questions updated.
  - `knowledge-catalog/contracts/applicant-record-keeping.md`, open question 7: the code's citation replaced by the P-18 period.
- **bss3-028 (other teams ask for screening and training).** Open questions marked "settled in part" (rows decided, not drawn; no contract or event yet, so no `consumes` entry written) in `knowledge-catalog/contracts/candidate-screening-support-to-membership-hiring-screened-candidates.md` (5), `knowledge-catalog/contracts/preliminary-candidate-screening.md` (8 and Links), `knowledge-catalog/capabilities/preliminary-candidate-screening.md` (11), `tools/operations/preliminary-candidate-screening.yaml` (open note and open questions; R-42 named for the Product Team caller), `knowledge-catalog/contracts/hiring-and-interviewing-training.md` (new open question 6), `tools/operations/hiring-and-interviewing-training.yaml` (open question), `knowledge-catalog/policies/screening-is-advisory.md` (open question 1).
- **P-04 (feedback review and keeping).** `knowledge-catalog/capabilities/people-practice-materials-feedback.md` (Exceptions, Rules, open questions 1 and 3); `knowledge-catalog/contracts/people-practice-materials-feedback.md` (guarantees 5 and 6, Rules enforced, open questions 1 and 3); `knowledge-catalog/specifications/people-practice-materials-feedback.feature` (header; scenarios "Feedback is reviewed every quarter" and "Feedback is deleted after 2 years and its summary kept with the materials version"); `tools/operations/people-practice-materials-feedback.yaml` (read operation used at the quarterly review, guarantee 5; open question: no deleting operation yet).
- **P-05 (no separate limit).** `knowledge-catalog/capabilities/external-training-programme-sourcing.md` (open question 3), `knowledge-catalog/contracts/external-training-programme-sourcing.md` (open question 3), `tools/operations/external-training-programme-sourcing.yaml` (input note), `knowledge-catalog/contracts/recruiting-partner-engagement-support.md` (limits input and open question 2, with R2-4.19 and R-31), `tools/operations/recruiting-partner-engagement-support.yaml` (open question), `knowledge-catalog/capabilities/recruiting-partner-search.md` (open question 2). No figure added beyond P-31's.
- **R-48.** `knowledge-catalog/capabilities/onboarding-and-feedback-materials.md`: stale "Used by" line for `tech:journey/talent-practice-review` stage 2 removed (the Technical graph has no such `uses` edge); open question 8 records R-48.

## Graph changes needed

- `ontologies/business-support/knowledge-graph/graph.yaml`, edge `bss:capability/recruiting-partner-search` `precedes` `bss:capability/vendor-security-requirements` (line about 25525): `props.note` to "The search's stage before the check at stage 3 (stage 2 of `bss:journey/recruiting-partner-engagement`, stage 1 of `bss:journey/recruiting-partner-sourcing-advice`). The partners to check come from the search, but a team may name a vendor itself, so this is not `requires`."; add "open-register-3/FINAL-SET.md (bss3-026)" to `props.basis` (bss3-026).
- `ontologies/technical/knowledge-graph/graph.yaml`, `tech:journey/talent-practice-review` stage 2 ("Collection of member feedback"): remove `bss:role/people-practice-trainer` from `roles`; the accountable role is `tech:role/talent-pathway-steward`, with `tech:role/capability-assessor` contributing (R-48). Whether `mgmt:role/reward-and-retention-specialist` stays is not said by R-48.
- No new role node, no new capability.

## Error codes needed

- **Retire** `bss.undecided.candidate-record-retention-period` (replacement: none; The Board set the period, P-18; third open register, 10 December 2026). Removed from every People Enablement contract table and tool design. Still mentioned, in prose only: `ontologies/business-support/knowledge-catalog/contracts/retention-schedule-management.md` line 75 (`bss-data-management-security`) and `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml` line 343 `open_note` (`pt-management`). No contract error table or `errors` list cites it any more.
- **Widen** `bss.not-found.no-vendor-check-result`: its "raised by" column names only `vendor-security-requirements-guidance`; `bss:catalog/contract/recruiting-partner-engagement-support` and `record-signed-contract` also raise it. Its meaning ("none has been signed off in Security policy & risk") already meets the bss3-022 condition; no rewording needed.
- **Narrow, for the code's owner** `bss.undecided.delegated-limit-values`: P-31 and P-05 give the limits relative to the team's yearly budget; only the upper dollar cap is unset. Suggested meaning: "The upper dollar cap on the delegated limits is not set, so a fee or contract cannot be placed against it." The steward decides, with the agent whose domain defines the code.
- No new code.

## Context-map links implied

- **Recruiting partner sourcing (Business Support, People Enablement) to Membership & hiring (Product Team)**, both maps (bss3-025): "fitting recruiting partners with the sourcing advice and the check results (passed, not passed or not yet done); the team's request for a search or for engagement help". Two-way.
- **Security policy & risk (Business Support, Data Management & Security) to Recruiting partner sourcing (Business Support, People Enablement)**, Business Support map (bss3-024): "vendor check result for a recruiting partner (passed or not passed; no assessment detail)", if no row already carries it. The cartographer should check first.
- **bss3-028, new rows** (each to Candidate screening support and to People-practice training & materials, Business Support, People Enablement), each team's map and the Business Support map:
  - Membership & hiring (Business Support, Team Management): "request for screening; screened candidates" and "request for training; training and materials".
  - Membership & hiring (Technical Team, Team Management): the same two labels.
  - Membership & hiring (Management Team, Team Management): the same two labels.

## Other domains' files

- `ontologies/business-support/tools/operations/member-selection.yaml` line 149 (`bss-team-management`): delete "Asking for screening or training is not an operation here: the requests belong to the People Enablement capabilities' own designs." (bss3-028).
- `ontologies/business-support/knowledge-catalog/contracts/vendor-security-requirements.md` line 100 (`bss-data-management-security`): reword the Why cell to "The search's stage before the check at stage 3 (stage 2 of `recruiting-partner-engagement`, stage 1 of `recruiting-partner-sourcing-advice`). The partners to check come from the search, but a team may name a vendor itself, so not `requires`" (bss3-026).
- `ontologies/business-support/tools/operations/vendor-security-requirements.yaml` (`bss-data-management-security`): emit `bss:event/vendor-security-requirements/vendor-assessment-result-approved` from `approve-vendor-assessment-result` (bss3-024); until then the two new `consumes` entries in People Enablement warn "consumed, not emitted".
- `ontologies/business-support/knowledge-catalog/contracts/retention-schedule-management.md` line 75 (`bss-data-management-security`): drop `bss.undecided.candidate-record-retention-period` from the list and add the non-hire period, 2 years from the end of the hiring (P-18), to the schedule.
- `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml` (`pt-management`): add a reason to `hiring-ended` and to `record-hiring-ended`, including "given up with nobody selected", sent only once the team's consensus is in its decision record (bss3-027); reword the `open_note` at line 343 (the case now has an end event; P-18 sets the period); line 415 is stale (Business Support already consumes `hiring-ended`). Also bss3-019: add the emitters so the three renamed ids stop warning.
- `ontologies/product-team/knowledge-catalog/contracts/member-selection-and-hiring.md` (`pt-management`): line 57 output adds "nobody selected and the vacancy given up" and the reason; line 119 ("has no end event yet (open question 8)") and open question 8 to follow bss3-027 / pt3-036 B.
- The Technical and Management Teams' selection tool designs (`tech-team-management`, `mgmt-team-management`): add `request-screening` and `request-training` operations and events as the Product Team has (bss3-028); event ids are theirs to name.

## Collisions with points to confirm

- None of section 9's points (R-16, R-17, R-13, R-27, R-03, E-2, CLAUDE.md wording) touches this domain's files.
- P-18 is marked "needs evidence", and `bss-data-management-security` preferred another option. Applied as given. The evidence (bss3-089) is still owed and state law is not checked (E-01 parked).
- P-04 starts from "feedback may be about named people". This domain's contract guarantees that feedback held here names no member. Both stand: the keeping period applies to whatever is held. No change to guarantee 1.
- P-04 (Business Support's feedback: 2 years) and P-72 (Technical Team's member feedback: 12 months) differ. They cover different records, so this is not a conflict, but the Technical Team's aggregated report held here follows P-04 once it arrives.

## Open points

1. The cross-domain contracts and event ids for the bss3-028 rows (three teams, two subdomains each) and for the bss3-025 row are not written. A source names the rows but not the contract ids or event ids, so none is guessed.
2. No event carries the privacy impact check result to Recruiting partner sourcing (`bss-data-management-security`).
3. The `consumes` entries for `vendor-assessment-result-approved` cite `bss:catalog/contract/vendor-security-requirements`, the contract bss3-024 names for read-only use. If the steward wants a People Enablement to Security policy & risk contract instead, only that id changes.
4. No operation deletes materials feedback after 2 years (P-04). Adding one needs a permission and `generate_tools.py`.
5. Competency questions of this domain flagged for retest (bss3-009) and the TODO descriptions in the generated tool files (bss3-008) are not done in this pass. No check script was run: this pass had no shell. The steward should run `validate_tools.py`, `validate_catalog.py`, `generate_tools.py --check` and `generate_catalog_index.py --check`.
6. The Business Support domain map's scope decision on screening names only Product Teams. Rewording it to match bss3-028 is for the Business Support steward (policy `screening-is-advisory`, open question 1).
7. R2-4.19 is met by P-05: a recruiting partner is engaged under the same outside-buying limit as Procurement Advisory applies.
