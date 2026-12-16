# Round 7 apply notes: bss-team-management-b

Files: the 12 on the worklist, all in `ontologies/business-support/tools/operations/`. Eight were edited (responsibility-cover-planning, team-decision-log, team-risk-reporting, tmlu-negotiation, tmlu-record-keeping, tmlu-review, vacancy-definition, work-to-commitment-matching). Four were not (staffing-needs-identification, team-capacity-planning, team-process-improvement, team-work-planning): no row asks for a change in them. No check could be run; each edited passage was read again.

Counts after the edits: 51 operations, 48 proposed and 3 decided (`staffing-needs-identification/approve-staffing-need`, `team-process-improvement/record-process-change`, `team-work-planning/approve-work-plan`); 4 events, 1 proposed (`bss:event/team-risk-reporting/team-risk-report-approved`) and 3 decided (the three `consumes` entries). The counts are those of the findings: no edit moved an operation or an event.

## What was applied

- Every kind 2 and kind 3 row of `findings/bss-team-management-b.md` that gives a text, with the exact text, except the comment line (see c).
- **B35**, on the four `open_questions` lines that said no flag review had been done (responsibility-cover-planning item 5, team-risk-reporting item 5, tmlu-record-keeping item 7, work-to-commitment-matching item 5): the sentence was replaced by the agreed text. The rest of each line was kept. In responsibility-cover-planning item 5 the first half was also changed as the findings row words it: "crosses a team boundary with no agreed message" -> "crosses a team boundary on a context-map row with no cross-domain contract".
- **B31**, on `tmlu-review/record-review-opened` and `tmlu-review/propose-commitment-flag`: no value changed; both stay proposed and `open: true`. One sentence was added to each `open_note`: "How far the rule that no AI agent reads the content of a TMLU reaches (recorded for the Technical Team, C-04, and for a Management Team member's read, K-09) is open."
- **A6, read again:** the three decided operations were checked row by row against their contracts' Inputs, Outputs, preconditions, guarantees and error rows. None cites a term or uses a row marked *Proposed* in whole or in part. No operation was left decided on a narrow reading.
- **A9:** every operation with `ai_agent: unattended` in the 12 files already has `on_behalf_of: required`. Nothing to fix.
- **A8, B33, B34:** the flag review (`findings/flags-bss-b.md`, `flags-bss-c.md`) has no kind 5 or kind 6 row on these files. No flag was changed.

## (a) Changes other files need

Assembled file `ontologies/business-support/tools/permissions.yaml`, hand-written descriptions in Team Management (rows from list a, on the worklist; not edited here):

- `bss:permission/consensus-decision-making/record-consensus-outcome`: "Record that the Business Support Team reached consensus on a matter, or that it stays undecided; touches ..." -> "Record that the Business Support Team reached consensus on a matter, that it stays undecided, or that the Management Team decided a matter the team escalated, kept apart from the team's own decision; touches ..."
- `bss:permission/escalation-to-management-team/record-escalation-outcome`: "record what the Management Team returned on an escalated issue so the team can take it up" -> "record what came back on an escalated issue (the Management Team's decision, the board's answer given on the Management Team's referral, or a notice that the matter has stalled) so the team can take it up"
- `bss:permission/hiring-under-corporate-procedures/check-hire-readiness`: "who the team selected, the open vacancy and its published role, and whether the budget for the hire is confirmed. Shows who the selected person is." -> "who the team selected, and the open vacancy and its published role. Shows who the selected person is."
- `bss:permission/responsibility-allocation/record-emergency-access-use`: "TODO" -> "Lets the holder record, with the team's own records, that emergency access the team asked for was used and the account handed to an authorised holder; it authorises nothing and carries no credentials." Mark `described: true`.

The other rows in that section of the worklist (Legal, Marketing & Analytics Enablement, Service Management) are not in Team Management and are left to their home agents.

No change is needed from these 12 files to an error vocabulary, a glossary, a graph or a context map. No hand-written description of a permission or access capability of these 12 files was found wrong; they were searched for replaced wording, not read one by one (B38).

## (b) Stale text met in accepted contracts or entries

None met in this apply. Read for it: the Inputs, Outputs, preconditions, guarantees and error rows of the contracts `staffing-needs-identification`, `team-process-improvement` and `team-work-planning`, and the event lines of the three Management contracts between domains the files cite.

## (c) Rows not applied, and why

- **Comment line "Draft." (all 12 files, kind 3).** Not applied: the consent file leaves it to the script (`consent/bss-team-management.md`, section 1). If the script does not rewrite it, the text is: `Draft.` -> `Accepted for its decided operations (approval round 7); mode, provider and realization stay proposals.`
- **`mgmt-shared-operations-a:116`, `tech:event/responsibility-cover-planning/emergency-access-requested`.** Not applied: its home is the Technical Team's file of the same name. The Business Support `responsibility-cover-planning.yaml` has no event entry (`events: []`) and nothing in it names this event.
- **`bss-coaching-advice:85` and `:86`, `pt:event/tmlu-negotiation/facilitation-requested` and `bss:event/tmlu-commitment-negotiation-support/facilitation-ended`.** Not applied: their home is the Product Team's `tmlu-negotiation.yaml`. The Business Support `tmlu-negotiation.yaml` neither emits nor consumes either event; its one event entry is the TMLU procedures in force. B8 (both events proposed) is for the two home files.
- **`tmlu-record-keeping/dispose-tmlu-record`, point for consent.** Not changed: it stays `open: true` and proposed, as the consent file says; its open point is its own (A3).
- **`team-risk-reporting/record-risk-insight`.** Left `open: true` and proposed, as found. For later work: the Management contract between domains says in its open question 2 that Business Support takes the insight in with `record-risk-insight` (bss4-061), while the operation's `open_note` still calls the operation's name a Proposal, and the remaining open point (the terms insight is given in) is the Management side's. Whether that makes the operation decided under A3 was not in the findings or the consent, so nothing was changed.
- **`team-work-planning/read-work-plan`.** No change. The pre-check lists no code against it, but the contract's error row for `bss.not-found.own-work-plan-not-found` is marked *Proposed* (A2); the mark's note names it beside guarantee 5.

## (d) `open: true` set to `false`

None. No `open_note` on these files names only settled points (A4), and no open point was found that is not the operation's own (A3).
