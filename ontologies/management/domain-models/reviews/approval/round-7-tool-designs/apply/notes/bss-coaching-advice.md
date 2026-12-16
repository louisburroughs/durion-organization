# Round 7 apply notes: bss-coaching-advice

Files changed: 10 of 16 (`ontologies/business-support/tools/operations/`): complaint-route-signposting, consensus-facilitation, escalation-readiness-guidance, external-coach-engagement, mediation-suitability-screening, quarterly-tmlu-review-facilitation, team-coaching, tmlu-commitment-negotiation-support, tmlu-procedure-guidance, unresolved-issue-handover. All 15 kind 2 and 3 rows of my findings that give a text were applied with the row's exact text. No operation or event was added or removed, and no value of `open`, a flag, a caller or an approval block was changed.

Result: 65 operations, 52 proposed and 13 decided; 10 event entries, 1 proposed and 9 decided.

## (a) Changes other files need

- **`ontologies/business-support/tools/access-capabilities.yaml`, `bss:access/satisfaction-result-reading`** (B30; not my domain's bundle, repeated here because the worklist carries it): the fix is `bss-service-management`'s row 45. Nothing in Coaching & Advice depends on it.
- **Assembled files, Coaching & Advice descriptions (B38):** I found no wrong hand-written description for a Coaching & Advice permission or access bundle, and I did not read them all in full. The worklist's rows on the assembled files belong to Legal, Marketing & Analytics Enablement, Service Management and Team Management; none is in my domain.
- **Error vocabulary, glossary, graph, context map:** no change needed by my edits.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

- `ontologies/management/knowledge-catalog/contracts/` cross-team improvement sharing contract: its open question on member work shown at a walk is still open, while the Business Support contracts withhold it (`contracts/kaizen-and-gemba-walk-organization.md`, output "That the walk was held" and the row for `bss.not-permitted.walk-material-withheld`; FINAL-SET.md, bss-116). B24, B37.
- `ontologies/business-support/knowledge-catalog/contracts/kaizen-and-gemba-walk-organization.md`, Inputs row "An improvement offered to show": "Business Support Team: no context-map row, open question 1", while its open question 1 is closed (FINAL-SET.md, bss-066). The tool design's input notes on request-walk and propose-walk-plan repeat "for which no context-map row exists"; no findings row gives a fix, so the text was left.
- `ontologies/business-support/knowledge-catalog/contracts/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews.md`, open question 6: the id of `pt:event/tmlu-negotiation/facilitation-requested` is still to be agreed and Business Support's consumes entry is not written (B8).
- In the four consensus-facilitation contracts between domains, the row "That the help has ended" names the emitting operation in words marked *Proposed*; `consensus-facilitation/record-help-ended` exists and is decided, so the mark is out of date.

## (c) Rows not applied, and why

- **B8, `pt:event/tmlu-negotiation/facilitation-requested`:** open. No consumes entry was added to `tmlu-commitment-negotiation-support.yaml`: the id is not agreed with `pt-management` and no source names the consuming operation. `facilitation-ended` stays proposed (marks file).
- **B9, `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force`:** open. No consumes entry was added: no source names the Coaching & Advice operation that consumes it. Only the two open_questions lines were reworded, as my findings rows give.
- **Findings row on `kaizen-and-gemba-walk-organization/issue-walk-invitation`:** a note, not a change. Under A9 it already has `on_behalf_of: required`; its `ai_agent: unattended` and after-effect approval rest on FINAL-SET.md, bss-047.
- **Worklist rows `mgmt-team-management-b:33` and `:34`:** both say decided; no change. The five event entries stay decided under A7.
- **Worklist row `pt-management-b:52`:** agrees with my own row; the event is in the marks file, no file change.
- **Worklist rows on the assembled files:** not my domain's permissions or bundles; not edited (rule 5).

## (d) `open: true` set to `false`

None. Readings applied:

- **A3:** no open point was moved. For each operation with `open: true` and no undecided term or code in the pre-check, the open point is its own: `consensus-facilitation/issue-facilitation-offer` (the source of its input), `escalation-process-history/read-steps-already-taken` (which Management role asks, which is its caller), `external-coach-engagement/read-engagement-status` (what its output shows the work coordinator), `quarterly-tmlu-review-facilitation/request-review-reminders` (how long its dates are held), `tmlu-procedure-guidance/issue-facilitator-help` (what makes a case unusual). The second half of the read-steps-already-taken note (whether the escalating team may read it) is a "who else may read" point; it was left in the note because the operation stays `open: true` on its first half, and it is not yet in the file's `open_questions`: later work.
- **A4:** no `open_note` names only settled points.
- **A6 (strict), re-read of the 13 operations my review left decided:** all 13 stay decided. Each cites only decided terms (pre-check "-") and uses only decided rows. One row is *Proposed* in part: `contracts/tmlu-procedure-guidance.md`, Inputs "The team's question", whose only *Proposed* part is in its personal-data cell (where it is held), so under A5 `tmlu-procedure-guidance/request-facilitator-help` stays decided. `issue-procedure-explanation` also uses the output row "That the procedures do not answer the question", *Proposed* in part (the destination Governance); it was already proposed and its mark now names the part.
- **A8:** no flag changed; no row of the flag review is on my files.
- **A9:** the six unattended operations (escalation-readiness-guidance issue-remaining-steps and request-facilitator-conversation; kaizen issue-walk-invitation; tmlu-procedure-guidance check-procedures-received, issue-procedure-explanation and request-facilitator-help) all have `on_behalf_of: required`. No change.
- **B35:** one line, `external-coach-engagement.yaml`, open_questions item 5. Old: "Facts about the need are marked personal data because they concern a named team or colleague; to be reviewed by Data Management & Security." New: the first clause kept as a sentence, then the B35 text in full. The first clause was kept because it says why the flags are set, which the B35 text does not replace.
- **B31, B36:** no value changed. The operations that touch TMLU or coaching content were already proposed and `open: true`.

Decided operations (13): consensus-facilitation record-help-ended, read-facilitation-status; disagreement-mediation record-help-ended, read-conflict-coaching-status; individual-management-coaching record-help-ended, read-coaching-status; kaizen-and-gemba-walk-organization request-walk, issue-walk-invitation, record-walk-held, list-walks; mediation-suitability-screening read-kind-of-matter; team-coaching record-help-ended; tmlu-procedure-guidance request-facilitator-help.

Decided events (9): the four consensus-facilitation help-ended entries; disagreement-mediation help-ended; the two escalation-process-history steps-already-taken entries and the consumed steps-already-taken-requested; kaizen walk-invitation.

Not checked by me: no script was run, so the YAML was checked by reading each edited passage only.
