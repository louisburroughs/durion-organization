# Round 7 consent, round 1: pt-customer-experience

## 1. Own findings

Consent to `findings/pt-customer-experience-a.md` and `-b.md` as written, with one row to recheck:

- `pt:operation/feedback-collection-and-consolidation/list-feedback` (list a, kind 1). Its only grounds are `open: true` and a *Proposed* personal-data cell. My own header in list a says a *Proposed* personal-data cell alone does not make an operation proposed. If A3 and A5 are both read narrowly, I withdraw this row and the operation is decided, still `open: true`. If either is read strictly, the row stands.
- `bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding` (list a, kind 1) rests only on a *Proposed* "when it is available" cell. It follows whichever reading of A5 holds. `pt:event/customer-need-synthesis/need-stated` stands either way: its *Proposed* part rests on the mode (BRIEF.md, "Decided or proposed", line 24).

No other row is withdrawn or changed.

## 2. Part A

- **A1: strict.** I marked operations proposed for a draft "not found", "not ready" or "declined" code, and named a decided operation only where every code is `accepted` (list b, the three decided operations). Source: BRIEF.md, "Decided or proposed": an operation is decided when what it does follows from the record, and proposed when it rests on "anything else". A draft code is not a decided term. Putting those codes forward for acceptance is a separate step I would not object to, but no decision has done it.
- **A2: strict.** The row is the contract's term, and round 6 marked it *Proposed*. BRIEF.md line 24: "cites one proposed term among decided ones is still proposed".
- **A3: narrow.** `pt:operation/incident-intake-and-reporting/issue-emergency-message` is decided and stays `open: true`: The Board's answer C-24 and pt3-037 settle what it does, and only the confirmation back is open (list b, header). BRIEF.md "Fields": `open: true` keeps its meaning, the contract leaves a point open.
- **A4: consent.** Where the note names only settled points, set `open: false`; the operation is decided if nothing else stands against it. My kind 3 rows on settled open_notes are of this sort (for example `support-issue-pattern-capture/issue-suspected-catalog-error`, pt5-055).
- **A5: narrow for the personal-data cell.** It is left to Data Management & Security's flag review (BRIEF.md, "Review"; list a, header). For "when it is available" I marked the event proposed; I hold no source that separates the two cases and will take the one reading.
- **A6: strict.** I marked operations proposed that cite a guarantee *Proposed* in part (for example `customer-discovery-research/record-research-question`, guarantee 2). BRIEF.md line 24. The file cites a number, not a part of a term.
- **A7: literal.** BRIEF.md line 28 gives the event its own test: the contract between domains and its row. `improvement-feedback-evidence-issued` is decided (event id accepted, pt5-054) while its operation is proposed (list a).
- **A8: no position.** I left such rows unflagged. Data Management & Security answers.
- **A9: no position.** Outside my domain. Data Management & Security and AI & Agent Engineering answer.

## 3. Part B

- **B27, the correction notice: open.** The contract between domains exposes the notice in a decided row (Product Ontology 13; pt-106), and `ontology-grounded-answering/list-answers-on-entry` takes it as an input (list b, kind 2 row). I do not object to an event. But no source names an event id on either side, and the brief says to invent nothing. If `pt-product-ontology` adds an emits entry in `catalog-error-correction.yaml`, Customer Experience mirrors it with a consumes entry on `list-answers-on-entry`. Until then it stays open.
- **B27, `hand-over-quality-results`:** not my domain. No position.
- **B27, help-content-currency: consent.** Add the consumes entry as my list a row gives it (operation `check-content-currency`). Needs agreement from `pt-product-ontology`.
- **B27, customer-training-delivery: open.** No operation there is triggered by the change (list a, same row), so no consumes entry can be written from the record.
- **B34: consent.** `findings/flags-pt-b.md` holds no kind 5 or kind 6 finding for a Customer Experience file. Its note on `customer-off-boarding/record-off-boarding-complete` is not a finding: the contract cell is open, so neither value is decided.
- **B35: open, for Data Management & Security.** Whatever replaces the line must state the review's limit. `findings/flags-pt-b.md` (line 7) says only the doubtful rows were checked against their contracts and "the other rows were not checked". A line saying the flags "have been reviewed" with no limit would overstate that.
- **B37: consent.** List for later work; change nothing in this round.
- **B38: the descriptions stay as they are, with the wrong ones found fixed.** List b did not read the hand-written descriptions in `permissions.yaml` and `access-capabilities.yaml` (list b, "Not reviewed here"). I consent only if the round's record says they were not read in full, so their status follows the files without a claim that each was reviewed.

## 4. Other agents' findings

`findings/pt-product-ontology-a.md` (the `catalog-error-correction` row and point 4) and `findings/flags-pt-b.md` do not misstate Customer Experience's side. I read no other agent's findings.

## Objections

None that blocks. Two conditions, both stated above: B35 (the replacement line states the review's limit) and B38 (the record says the descriptions were not read in full).

## Round 2

No new evidence; my round 1 positions stand.

- **A3-M: no objection.** I held narrow. The middle reading gives the same result where the open point is not the operation's own: for `incident-intake-and-reporting/issue-emergency-message` the confirmation back moves to the file's `open_questions`, `open` becomes `false`, and the operation is decided (C-24, pt3-037).
- **A5-D: no objection.** It is my round 1 reading for the personal-data cell. "When it is available" follows A6.
- **A6-S: no objection.** It is my round 1 reading.
- **A6-N: object.** Source: BRIEF.md, "Decided or proposed", line 24: an operation that "cites one proposed term among decided ones is still proposed". An operations file cites a guarantee by number, not a part of it, so the file cannot show which part is used. What would change my mind: a recorded decision that a finding may split a term, or a field in the operations file that names the part.
- **B17:** not asked of me.

Effect on my rows, if A3-M, A5-D and A6-S hold:

- `feedback-collection-and-consolidation/list-feedback`: the *Proposed* personal-data cell no longer counts. The row is withdrawn only if its open point is not the operation's own and moves to `open_questions`; I have not rechecked that, so it stands until apply.
- `bss:event/subscription-end-data-handling/data-rules-for-customer-off-boarding` stays proposed (A6-S).
