# Round 7 apply notes: bss-people-enablement

Files edited: 11 of 14 (not changed: `application-intake.yaml`, `recruiting-partner-performance-review.yaml`, `role-and-pay-framework-alignment.yaml`, `screening-criteria-definition.yaml`). Operations: 55 (43 proposed, 12 decided). Events: 31 (3 proposed, 28 decided). No operation or event was removed or added. No check could be run; each edited passage was read again.

Decided operations (12): `hiring-and-interviewing-training/approve-materials-release` and `/record-release-under-revision`; `non-hire-record-disposal/check-disposal-due`; `onboarding-and-feedback-materials/record-release-under-revision`; `people-practice-materials-feedback/record-materials-feedback`, `/record-training-gap`, `/read-materials-feedback` and `/dispose-expired-feedback`; `recruiting-partner-engagement-support/request-engagement-support` and `/request-partner-recheck`; `role-and-pay-framework-alignment/hand-over-framework-fault-referral`; `screening-criteria-definition/read-screening-criteria`.

**A6, re-read (strict).** My findings and consent said no decided operation of mine turned on A6. On the re-read one does: `recruiting-partner-search/hand-over-partner-requirements` uses only the input row "Hiring need", which the contract marks *Proposed* in part ("what makes a partner 'fit' is Open"; `contracts/recruiting-partner-search.md`, Inputs). Under A6 it is now **proposed** (13 decided in the findings, 12 now). The other 12 were read again against their contracts' input, output and error rows: none uses a row marked *Proposed* in whole or in part.

## (a) Changes other files need

- `ontologies/business-support/tools/access-capabilities.yaml`, `bss:access/satisfaction-result-reading` (B30; People Enablement 6; contract `service-satisfaction-measurement`, guarantee 4). Description: "Reading the reported satisfaction result for a service, to review the catalog and service levels or the people-practice materials. The People-practice trainer's reading rests on the journey map only; no context-map row carries the result to People Enablement." -> "Reading the reported satisfaction result for a service, to review the catalog and service levels." Roles: remove `bss:role/people-practice-trainer` (it is not a caller of `read-satisfaction-result`). How an assembled bundle loses a role is for whoever regenerates the file.
- `ontologies/business-support/tools/permissions.yaml` and `access-capabilities.yaml`: the permission and any bundle entry for `onboarding-and-feedback-materials/record-release-under-revision` may name Candidate screening support as a receiver of the mark; the output to `bss:subdomain/candidate-screening-support` was removed from the operation (below). I did not read the assembled text; regenerate and check.
- `lexicon.yaml` and any index of events: the fact of `bss:event/recruiting-partner-search/partner-recommendation-approved` is now "Fitting recruiting partners, with the sourcing advice and the check results" (B7). The Product Team's consumes entry already reads so.
- The other rows on the team's assembled files in my worklist (Legal, Marketing & Analytics Enablement, Service Management, Team Management) are not in my domain; I checked none of them.
- B38: the hand-written descriptions of my domain in `access-capabilities.yaml` were not read in the review; only the one above was found wrong. The record should not say they were reviewed.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

- `contracts/recruiting-partner-sourcing-to-membership-hiring-fitting-partners.md`, Exposed, row "Fitting recruiting partners, with the sourcing advice": still calls the event id "a Proposal id, pt4-041" and marks "each recommendation approved" *Proposed*. While it stands, the event is proposed on both sides (B7).
- `contracts/vendor-security-requirements.md`, Outputs, "The approved assessment result": names no reader in Recruiting partner sourcing, though bss3-024 and bss4-055 A have my two designs read it there (B6, open; Data Management & Security's file).
- `contracts/applicant-record-keeping.md` and `contracts/non-hire-record-disposal.md`: open question 2 of the second is marked settled (the selected person's record goes to Talent acquisition on context-map rows), but the tool design's first open question and `record-screening-step`'s `open_note` still say "no context-map row" and "the receiving subdomain is to be confirmed". Whether a contract between domains or an event now carries the notice and the record is not in the record, so no text was written (see (c)).
- `contracts/external-training-programme-sourcing.md`, Inputs, "Training gap": "the new capability for feedback on the materials and their upkeep" is no longer new; the capability and its tool design exist.
- `contracts/candidate-screening-support-to-bss-`, `-mgmt-` and `-tech-membership-hiring-screened-candidates.md`, Required, "End of the hiring": *Proposed*, the team's end event is not named. No consumes entry is written for those three teams.

## (c) Rows not applied, and why

- Findings row on `applicant-record-keeping` open_questions 1st and `record-screening-step` `open_note` ("open, no text given"): not changed; the record gives no replacement text.
- Findings row on `recruiting-partner-engagement-support` open_questions 2nd ("each warns 'consumed, not emitted' until its owner emits it"): out of date for the privacy check event, open for the vendor check event (B6). The row gives no exact text, so the sentence stands.
- `recruiting-partner-search` open_questions 2nd ("The event warns 'consumed, not emitted' until `approve-vendor-assessment-result` emits it"): no row covers it; B6 leaves the emitting side open. Not changed.
- `pt-finance:59` (`fact`: "(passed, not passed)" -> "(passed, not passed or not yet done)"), listed on both recruiting-partner files: not applicable. Neither file's entry for `vendor-assessment-result-approved` holds that text (the facts are "Vendor security check result" and "Check results for a partner who will handle personal data"); the row is about the Product Team's own consumes entry.
- B7, operations: only the event's `fact` was reworded, as my consent file agreed. The output fact "Fitting recruiting partners, with the sourcing advice" on `approve-partner-recommendation` and `read-partner-recommendation` is the contract's row name and stands; both already list the check results as a separate output.
- B10 and the other-side rows (`bss-team-management-a:86`, `mgmt-team-management-a:73` to `75`, `tech-team-management:119`): open, nothing changed. My emits of `screened-candidates`, `training-delivered` and `current-materials` stand; which Team Management operation takes them in is not named for the Management and Technical Teams.
- A3, not used. `external-training-programme-sourcing/record-fit-judgment`: its open point (no hand-over of the judgment is designed) is not the operation's own and is already the file's fourth open question, but the operation stays proposed anyway, because the contract's output row "Judgment of fit" is *Proposed* in part (A6). I left `open: true` and the note as they are. The same holds for `applicant-record-keeping/read-applicant-record`, `external-training-programme-sourcing/list-outside-programmes`, `onboarding-and-feedback-materials/read-current-materials`, `recruiting-partner-performance-review/read-partner-performance-summary` and `training-provider-review/read-provider-performance-summary`: each names a "who else may read" point, and each is proposed on a *Proposed* term or a draft code whatever the field says. If the script wants `open: false` on these, the point is already in each file's `open_questions` or the contract's.
- A7, for confirmation. The two consumes entries for `bss:event/data-protection-impact-checks/privacy-check-result-approved` cite a capability contract read-only (bss4-054), not a contract between domains. I hold them **decided**: that accepted contract carries the fact in a decided output row that names Recruiting partner sourcing as reader and the event id, and the home design emits it. If A7 is read to require a contract between domains by kind, both become proposed.
- A8, A9: no flag row was written on my files. No operation of mine has `ai_agent: unattended` with `on_behalf_of: not_applicable`.
- B35: no line in my files only says the flags are unreviewed. Two open questions that wait on unwritten privacy requirements (`preliminary-candidate-screening`, 7th; `recruiting-partner-performance-review`, 4th) stand.
- Wording (BRIEF kind 4): the realization notes of several files describe a kind of platform without naming a product or a vendor; no row asks for a change and none was made.

## (d) `open: true` set to `false`

- `people-practice-materials-feedback/dispose-expired-feedback` (A4). The note names only settled points and already cites them: third open register P-04 (the 2-year period and deletion) and fifth open register bss5-053 (a legal hold pauses it), with bss5-030 for the schedule entry; contract guarantees 6 and 7 are decided and `bss.declined.records-under-legal-hold` is accepted. The note was kept unchanged.

## Edits made, by file

- `applicant-record-keeping.yaml`: `record-screening-step`, input "End of the hiring", note; open_questions 3rd.
- `external-training-programme-sourcing.yaml`: `record-provider-comparison`, input "Training gap", note; the comment above the operations (the sentence on the dropped permission removed).
- `hiring-and-interviewing-training.yaml`: `record-training-delivered`, two input notes; open_questions 1st (two clauses removed) and 7th (one sentence removed).
- `non-hire-record-disposal.yaml`: `record-end-of-hiring`, `open_note`.
- `onboarding-and-feedback-materials.yaml`: `record-release-under-revision`, the output to `bss:subdomain/candidate-screening-support` removed; open_questions 3rd and 4th.
- `people-practice-materials-feedback.yaml`: `dispose-expired-feedback`, `open: false`; open_questions 4th.
- `preliminary-candidate-screening.yaml`: `propose-screening-result`, two input notes; open_questions 1st (two clauses removed).
- `recruiting-partner-engagement-support.yaml`: `request-engagement-support`, input note; open_questions 1st and 8th.
- `recruiting-partner-search.yaml`: `propose-partner-recommendation`, input note; the `fact` of the emitted event `partner-recommendation-approved`; open_questions 1st and 6th.
- `training-provider-review.yaml`: open_questions 1st removed (the four codes are defined in `errors.md`).
