# Round 7 apply notes: pt-management-a

Files changed: 9 of 13 (`commitment-and-capacity-matching`, `conflict-of-interest-handling`, `deadlock-escalation`, `emergency-referral-and-response`, `long-absence-cover`, `mandatory-change-planning`, `member-departure-handling`, `member-removal-from-team`, `member-selection-and-hiring`). Unchanged, because no row changes their text: `consensus-decision-making`, `cross-team-improvement-sharing`, `facilitation-and-mediation-requests`, `member-exchange`. Operations: 59 (46 proposed, 13 decided). Events: 28 (4 proposed, 24 decided). No operation or event was added or removed. I could run no check: the edited passages were read again, not validated by a script.

Decided operations (13), as in my findings: `consensus-decision-making/check-team-decision`; `cross-team-improvement-sharing/list-improvements-to-show` and `hand-over-walk-lesson-for-decision`; `deadlock-escalation/propose-escalation` and `hand-over-escalation`; `long-absence-cover/hand-over-uncovered-responsibility`; `member-departure-handling/record-departure-notice` and `read-departure`; `member-selection-and-hiring/check-selection-readiness`, `request-screening`, `request-training`, `record-hire-outcome` and `record-hiring-ended`. My review already read A6 strictly (consent file, part 2), so none was re-read against its contract in this apply.

A9: the four unattended operations in these files (`commitment-and-capacity-matching/propose-commitment-match`; `mandatory-change-planning/propose-plan`, `propose-progress-report` and `read-plan`) already have `on_behalf_of: required`. Nothing to fix.

## Two events changed against my findings (please confirm)

- `pt:event/emergency-referral-and-response/emergency-referred`: my findings held it proposed. It is now **decided** under A5: the only *Proposed* part of its contract row ("The emergency referral", Required) is the personal-data cell. The flag stays `true` (A8, a *Proposed* cell: change nothing). The Management side's consumes entry is not in `marks/mgmt-risk-compliance-a.md`, so the two sides agree.
- `pt:event/member-departure-handling/team-members-resignation`: my findings held it decided. It is now **proposed** under A5 read with A6: the row "The member's resignation" of `pt:catalog/contract/membership-hiring-to-employment-separation-team-members-resignation` is *Proposed* in part, in its kind-of-fact cell (what else it holds) and in its when-available cell (any time limit). The Business Support Team's like event is marked the same way (`marks/bss-team-management-a.md`). **The two sides differ:** `marks/mgmt-human-resources-b.md` does not list the consumes entry for this event in `offboarding`. One of the two marks has to change; I did not touch the other side.
- `bss:event/consensus-facilitation/help-ended` stays **decided**, as the worklist row gives (`mgmt-team-management-b:34`) and as the emitting side holds it. Its contract row is also *Proposed* in part (the name of Business Support's emitting operation). I followed the row because the part is not the fact, the id or when it is available; if the strict reading is meant to reach it, it is proposed on both sides.

## (a) Changes other files need

`ontologies/product-team/tools/permissions.yaml` (hand-written descriptions, my own domain; not edited by me):

- `pt:permission/member-selection-and-hiring/check-selection-readiness`: "See whether the team has agreed it needs a new member and whether a vacancy is open, before selection starts." -> "See whether a vacancy the team agreed by consensus to open is open, before selection starts."
- `pt:permission/member-selection-and-hiring/request-partner-search`: "TODO" -> "Ask Business Support to find recruiting partners that fit a hiring need; it chooses no partner and buys nothing." Then `described: true`.
- `pt:permission/member-selection-and-hiring/request-partner-engagement-help`: "TODO" -> "Ask Business Support for help engaging the recruiting partner the team chose by consensus; it signs nothing and commits no spending." Then `described: true`.

The four description rows at the end of my worklist (`pt-go-to-market-b:100` to `103`) are Go-to-Market's permissions, not in my domain; I carry none of them. The descriptions were not read in full (B38).

Error vocabulary, glossary, graph, context map: no change needed by this part's edits. No error code was added to or removed from any operation.

## (b) Stale text met (later work; not changed)

- `ontologies/product-team/tools/operations/cross-team-improvement-sharing.yaml`, comment block ("No events: no cross-domain contract exists yet for the walk row") and `open_questions` item 1: a contract between domains for the walk row now exists (`bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks`). No row gives the fix or names an event, so the text was left.
- `ontologies/product-team/knowledge-catalog/contracts/emergency-referral-and-response.md`: the tool design's note says P-23 states what outlasts closure "and the contract is to cite it". Whether the accepted contract now cites it was not checked.
- `ontologies/product-team/tools/operations/long-absence-cover.yaml` cites contract open question 1 ("no context-map row carries it yet") in three input notes, while its own `open_questions` item 1 says the row is drawn by the cartographer (pt-097). Not checked against the context map; left.

## (c) Rows not applied, and why

- `findings/pt-management-a.md`, row on `member-selection-and-hiring` `open_questions` item 7 (the assembled files "still show the earlier caller until regenerated"): **open, no text given.** The sentence can go once the assembled files are regenerated and show no Team finance steward on `check-selection-readiness`.
- `mgmt-strategy-governance-a:131` and `:132`: **not applied to my file.** They concern the two return events on the Business Support and Technical contracts. My entries cite `pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations`, whose rows for the decision and the board of directors' answer carry no *Proposed* mark. Both stay decided here.
- `tech-team-management:119`: **open, nothing changed** (B10). It concerns the Technical Team's side.
- My own "other side" rows 81 and 82 are on the Management and Business Support files. Both already read as the rows ask (`escalated-deadlock-resolution.yaml`, "set out in P-35's six items"; `notes/bss-people-enablement.md`, B7).
- B31, `commitment-and-capacity-matching/propose-commitment-match`: **no value changed.** `ai_agent: unattended` stays; the operation stays proposed and `open: true`. One sentence was added to its `open_note`, since B31 asks that the note say the reach is open and no row gives text: "The rule that no AI agent reads the content of a TMLU is recorded for the Technical Team (C-04) and for a Management Team member's read (K-09); how far that rule reaches is open." The wording is mine, drawn from CHANGES.md B31; please confirm or replace it.
- B35, applied with one judgement, as `mgmt-team-management-a` did: in three `open_questions` lines (`conflict-of-interest-handling`, `member-departure-handling`, `member-removal-from-team`) I kept the first clause, which says what the data is, ended it with a full stop, and replaced only the review clause with the B35 text. In `member-selection-and-hiring/read-fitting-recruiting-partners`, first input note, the sentence "The personal_data flag is unreviewed by Data Management & Security." was replaced by the B35 text.
- B15: no row gives new text for a realization note of these files. Four notes name a kind of platform (`commitment-and-capacity-matching`, `cross-team-improvement-sharing`, `emergency-referral-and-response`, `member-selection-and-hiring`: "open-source ... platform"); none names a vendor or product. Left as they are.
- A3 was used once (section d). Every other operation with `open: true` has an open point of its own.

## (d) `open: true` set to `false`

- `member-selection-and-hiring/record-hiring-ended`: A4. Its note names only settled points and already cites them: bss3-027 (third open register), P-18 and R-42; the command itself is C-06. Contract guarantee 11 is not *Proposed*. **Decided.**
- `deadlock-escalation/record-escalation-outcome`: A3. The one open point, the name of the Management side's stall operation (`issue-stall-notice` against the agreed `send-stall-notice`), is not this operation's own; `mgmt-strategy-governance` holds it open on its own operation. The sentence was moved to the file's `open_questions` (a new last item) and the `open_note` keeps only the settled points (pt4-038; bss4-059; C54; P-09; pt5-042, X23; E-0 to E-3; K-03, K-04). **It stays proposed** under A1: `pt.not-found.no-escalated-issue` is draft and its error row is *Proposed*. This row was not in my findings; I applied A3 as CHANGES.md states it.

## Other points

- `emergency-referral-and-response/record-management-answer`: the two rewordings of row 79 were applied in the folded text; the line breaks moved by a few words, nothing else.
- `commitment-and-capacity-matching/approve-commitment-match`: its `open_note` still says "no role id" for the approver, which agrees with R-34; left.
