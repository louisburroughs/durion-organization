# Round 7 consent, round 1: tech-team-management

## 1. My own findings

I consent to `findings/tech-team-management.md` as written. I withdraw no row. Three points in it depend on Part A and may change with the reading the teams agree:

- The 18 operations "proposed in part" follow the narrow reading of A6 (the rule stated at the top of my findings).
- `tech:event/emergency-referral-and-response/emergency-referral` (kind 1) follows the strict reading of A5. If the narrow reading holds, the row falls away and the event is decided.
- `emergency-referral-and-response/record-emergency-outcome` (`open_note`, kind 3): I left "whether `open` stays true" open. If A4 holds, it becomes `open: false`.

## 2. Part A

- **A1: strict.** BRIEF.md, "Decided or proposed": an operation's error rows are contract terms, and a term must be decided (round 6: 2,375 codes stay draft). My review marked every operation citing a draft code as proposed. Putting such codes forward for acceptance is a separate step; I do not object to it, but it is not this round's reading.
- **A2: strict.** BRIEF.md: "An operation that cites one proposed term among decided ones is still proposed." The row is *Proposed* in the accepted contract, whatever the code's own status (my rows on `placed-person-admission/dispose-decline-record` and `work-coordination/record-decision-dependencies`).
- **A3: strict.** BRIEF.md names "an open question (`open: true`)" among what makes an operation proposed, and gives no exception for a point beside the operation.
- **A4: consent.** Where the note names only settled points, `open: false` is a kind 3 fix (BRIEF.md, kind 3: "an `open_note` a decision has since settled"). The operation is then decided only if nothing else stands against it.
- **A5: strict.** BRIEF.md: an event is decided when its contract "carries the fact in a decided row"; a row with a *Proposed* cell is not wholly decided, and the personal-data flag is what the event carries. I can live with narrow if Data Management & Security holds it, since the flag review is theirs.
- **A6: narrow.** An operation is proposed only where it depends on the proposed part; the row is named each time (my findings, line 9). BRIEF.md asks that the number "still means what the operation needs", which is a test of what the operation uses.
- **A7: literal.** BRIEF.md defines the event's test apart from the operation's: the contract exists, is accepted, and carries the fact in a decided row.
- **A8: leave unflagged.** BRIEF.md, flag review: "Where no decision covers the case, do not flag it." An open cell is no decision. Data Management & Security answers.
- **A9: no reading from my review.** None of my rows turns on it. I leave it to Data Management & Security and AI & Agent Engineering and will not object to either reading.

## 3. Part B (points that name me)

- **B10: consent, they stay open.** For `screened-candidates`, `training-delivered` and `current-materials`, no decision names a Technical receiving operation (`member-selection.yaml`, `open_questions` 2; my findings, line 119). The same holds for the other events listed against the Technical Team Management designs. No consumes entry is invented.
- **B15: consent.** The emergency-referral `realization_note` ("to outside emergency services") contradicts the contract, which sends the referral to Enterprise risk (`contracts/emergency-referral-and-response.md`; my findings, line 35). The fix stays open: the note is the Component sourcing agent's. Needs agreement from `tech-architecture-standards`. The realization value is not touched.
- **B25: I hold my row.** "For an incident in its own tooling" in `emergency-declaration-and-coordination.yaml` rests on no decision; what kind of matter the Technical Team can refer is open (`contracts/emergency-referral-and-response.md`, open question 1). Fix as in my findings, line 120. Needs agreement from `mgmt-risk-compliance`. The missing event to Business Support's Consensus decisions & escalation is for `bss-team-management` and `mgmt-risk-compliance`; open.
- **B26: consent.** Placed person admission (`tech:capability/placed-person-admission`, leftovers L1) is where the admission is recorded; `placed-person-admission.yaml` exists. The old -> new text in `findings/tech-talent-development.md`, line 77, is right for my side.
- **B31: consent to the four Technical kind 6 rows** (`findings/flags-tech-c.md`, lines 11 to 14), on the source they cite: C-04 (AI agents are not allowed readers of a TMLU's content) and the error row `tech.not-permitted.tmlu-content-stays-in-the-team`.
  - `tmlu-review/check-commitment-evidence`: the fix is open between `none` and a note limiting the agent to facts about the record and evidence of delivered work. No decision picks one.
  - `responsibility-cover-planning/list-single-holder-dependencies`: I agree the note should limit the agent to the allocation and facts about a TMLU record. Exact text: open; the contract cell itself names TMLU records as the source.
  - `team-risk-reporting/list-team-risks` and `propose-team-risk-report`: open. The contract row does not say whether the agent reads the matches or the commitments.
  - `commitment-matching/propose-commitment-match` (raised, not flagged): consent that it stays a proposal with the mode; the input row is *Proposed* and open question 4 stands (`findings/flags-tech-a.md`, line 21).
  - The Management and Business Support rows are for those agents.
- **B37: consent.** Listed for later work, not changed in this round.
- **B38: open, with a fact.** My findings hold no row on a hand-written description in `permissions.yaml` or `access-capabilities.yaml`. They were not read in full for my 22 files, so I cannot say they are right. I can live with "they stay as they are, with the wrong ones found fixed", provided the record says they were not reviewed in full. I would object to recording them as reviewed.

## 4. Other agents' findings that misstate my domain

None found in the files Part B names for me (`findings/tech-talent-development.md`, line 77; `findings/flags-tech-a.md`; `findings/flags-tech-c.md`). `findings/mgmt-risk-compliance.md` was searched for the emergency referral only, not read in full.

One point of my own is still open for all teams (my findings, line 118, kind 4): fact names and `when_to_use` text in all 22 files write a subdomain as acting, copied from the accepted contracts' rows. Fix: open. Changing it here alone would break the match with the contracts.

## Round 2

No new evidence; my round 1 positions stand. On each reading as the one reading for every domain:

- **A3-M: no objection.** It keeps the strict reading of the field that I hold (BRIEF.md: `open: true` makes an operation proposed). Moving a point that is not the operation's own to `open_questions` is the home agent's fix, named per operation. In my files, `emergency-referral-and-response/record-emergency-outcome` is covered by A4, not by this.
- **A5-D: no objection.** I hold strict, and said in round 1 that I can live with narrow if Data Management & Security holds it; it does, for the personal-data cell only. Effect on my findings: the kind 1 row on `tech:event/emergency-referral-and-response/emergency-referral` falls away if the row's only *Proposed* part is its personal-data cell; if retention or "when available" is also *Proposed*, it follows A6.
- **A6-S: I hold narrow but do not object.** Strict decides nothing that a decision does not settle; it only leaves more operations as proposals. Effect on my findings if it is adopted: the 18 operations "proposed in part" become proposed, each note naming the part (the rows are already named in my findings).
- **A6-N: no objection.** It is my round 1 reading, with the same test: the finding names the decided part the operation uses.
- **B17:** not put to me.
