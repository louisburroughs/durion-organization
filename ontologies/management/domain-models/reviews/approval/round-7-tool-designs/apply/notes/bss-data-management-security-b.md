# Round 7 apply notes: bss-data-management-security-b

Files edited: 13 of 16 (`retention-schedule-management.yaml`, `subscription-end-data-handling.yaml` and `security-policy-and-standards.yaml` had no row with text to apply). After the edits: 65 operations, 64 proposed and 1 decided (`security-incident-response/hand-over-breach-notification-triggers`); 18 event entries, 4 proposed and 14 decided.

## Where the result differs from the findings

- **`bss:event/security-incident-escalation/emergency-referral` is now decided** (findings: proposed). The only *Proposed* part of its contract row is the personal-data cell, so A5 applies. Its `personal_data: true` stays a proposal.
- **`bss:event/security-incident-response/joint-incident-handling` is now proposed** (findings: decided). This is the A6 re-read: the row "Coordination of a security incident affecting the product" has a "when it is available" cell that is *Proposed* in part ("how fast"), and A5 sends such a row to A6. It is the only item I had read narrowly. The other 13 decided event entries were checked again against their contract rows and stand.
- **`security-incident-response.yaml`, the fact "The report of the incident"** (findings row, kind 5, "open"): applied under A8 instead. The capability contract's cell is conditional ("no, unless the report names people affected") and the same report is `true` on the consumed event, so the input is now `personal_data: true` in `record-security-incident` and in `read-security-incident`. The flag stays a proposal.

## A9

- `security-incident-escalation/check-escalation-criteria` had `ai_agent: unattended` with `on_behalf_of: not_applicable`. No exception under rule 9 of the runtime-access policy is recorded for it (`ontologies/business-support/knowledge-catalog/policies/runtime-access-to-a-published-ontology.md`, rules 8 and 9), so it is now `on_behalf_of: required`. Every other unattended operation in the 16 files already had `required`.

## (a) Changes other files need

- **Assembled files** (`ontologies/business-support/tools/permissions.yaml`, `access-capabilities.yaml`): no hand-written description in this domain's part was found wrong (B38; they were not read in full). The two value changes above (`on_behalf_of` on `check-escalation-criteria`; the personal-data flag on the incident report) reach them only through regeneration.
- **Worklist rows on the assembled files:** none of the fourteen rows is in Data Management & Security's domain (they belong to Legal, Marketing & Analytics Enablement, Service Management and Team Management). Nothing to note from this part.
- **Event still missing** (findings row on `security-policy-and-standards`, "open"): the retirement notice goes to Technical standards as a decided row of `security-policy-risk-to-technical-standards-security-policies.md` ("Notice of a revision or retirement"), but `security-policy-retired` names Product engineering only. A second event needs an id; the record gives none, so nothing was added.
- **Error vocabulary** (`ontologies/business-support/knowledge-catalog/contracts/errors.md`): a team's request for an exception to a privacy requirement has no code (the contract between domains says "no code is defined yet"). No text is given in the record.

## (b) Stale text met in accepted contracts and entries (later work; not changed)

These are as my findings rows read them; the contracts were not read again in full in this step.

- `privacy-requirements-publication.md`: open question 1 (does the Privacy officer check revised materials) is settled by guarantee 7 (People Enablement 4).
- `security-testing.md`: open question 7 (who accepts a finding left unfixed) is settled by Data Management & Security 11.
- `security-risk-assessment.md`: open question 3 is settled in part by guarantee 7 (who accepts a risk left untreated).
- `privileged-access-register.md`: open question 6 is settled in part by guarantee 9 (who reads the register outside Identity & access management).
- Personal-data cells for later work: `security-operations-incident-response-to-sre-incident-handling.md`, Required, "The report of a suspected security incident" (bare "Open") beside the capability contract's conditional cell for the same report; and the Management contract `enterprise-risk-to-security-operations-incident-response-emergency-declaration-and-coordination.md`, Required, "The emergency referral" (*Proposed:* Open).

## (c) Rows not applied, and text left as it stands

- **Findings, `security-policy-and-standards` events row (kind 3, "open"):** no text given; see (a).
- **Findings, `vulnerability-tracking/read-vulnerability` `open_note` (kind 3, "open"):** the note cites contract open question 3 for who may read, and no open question covers that. No text given; left.
- **Worklist, `pt-finance:59`** (`vendor-assessment-result-approved` fact): the file already reads "(passed, not passed or not yet done)". Nothing to change.
- **Worklist, `bss-procurement-advisory:69` and `pt-finance:54`:** kind 1; both events are in the marks as proposed.
- **B6:** no change here. `vendor-security-requirements.yaml` still emits nothing to Recruiting partner sourcing; its first open question still says that subdomain "reads the same event for the hand-back (bss3-025)". Open, for later work.
- **B29:** open; nothing changed in `vulnerability-tracking.yaml`.
- **B35:** no line in these 16 files says only that Data Management & Security has not reviewed the flags, so the replacement text was used nowhere. Lines that say the flags are "to be reviewed against a privacy requirement" or "to be reviewed" were left, because they name a different review: `records-production.yaml` (last open question), `restricted-repository-management.yaml` (last open question, and the input note of `record-repository-rules`), `records-disposal.yaml` (`dispose-records-held` open note), `privacy-requirements-publication.yaml` (last open question), `subscription-end-data-handling.yaml` (last open question, and one input note), `vendor-security-requirements.yaml` (sixth open question), and the two lines reworded by findings rows in `security-incident-response.yaml` and `security-monitoring.yaml`.
- **A3 (moving a point that is not the operation's own):** nothing was moved. Every operation with `open: true` also cites a draft code or a *Proposed* term, or its open point is its own (`records-disposal/dispose-records-held`), so moving a point would decide none of them. The points stay in the operations' `open_note`.
- **Stale notes with no row and no agreed text (left):** `security-monitoring.yaml`, input "The published security policies", note "None is written yet."; `security-risk-assessment.yaml` and `security-testing.yaml`, the same input, "None is in the repository."; `vendor-security-requirements.yaml`, input note "None is in the repository yet (contract open question 7)." and the `open_note` of `propose-vendor-security-requirements`; `subscription-end-data-handling.yaml`, input notes "None is published yet." (retention periods and privacy requirements). The findings gave text for the same point in `security-awareness-guidance.yaml` only.
- **B15 and kind 4:** several `realization_note` lines and input notes in these files name kinds of technology. No row gives agreed text, so they stay; open.
- **`restricted-repository-management/check-repository-for-record-kind` and `record-deposit`:** the Candidate screener is still listed as a caller although applicant records are not kept here (People Enablement 2). The notes already leave this to the next tool review; no row asks for a change.

## (d) `open: true` set to `false`

None. No `open_note` in these files names only settled points.
