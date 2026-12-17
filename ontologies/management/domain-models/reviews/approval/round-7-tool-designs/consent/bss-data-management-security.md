# Round 7 consent, round 1: bss-data-management-security

## 1. Own findings

Consent to `findings/bss-data-management-security-a.md` and `-b.md` as written, and to the fourteen `findings/flags-*.md`, with three changes. Each follows from the one reading given under A8 and A9 below.

| Row | Change | Source |
|---|---|---|
| `flags-mgmt-c`, `new-member-onboarding/read-onboarding-context` (kind 5) | Fix text withdrawn; the row becomes "open". The file follows its own accepted contract cell ("no"). | `new-member-onboarding.md`, Inputs, "The team's planned work" (accepted, round 6); BRIEF "What to flag": where a fix is not plain from the record, say "open" |
| `flags-mgmt-c`, `payroll-processing/record-employee-on-payroll` (kind 5) | Same: fix text withdrawn, "open". | `payroll-processing.md`, Inputs, "The team the employee is a member of" (cell "no", accepted) |
| `flags-mgmt-d`, the three rule 8 rows (kind 6) | Kept, with the fix read as under A9: `required`, unless a rule 9 exception is recorded. | Runtime-access policy, rules 8 and 9 |

My view as the home of Privacy & data protection, for the later work: which team a named employee belongs to, and one member's commitments, are facts about an identified person. The two cells and the two flags should change together, in a later round, with the home agents' agreement. Nothing changes in this round.

## 2. Part A

- **A1: strict.** A code is draft because no decided contract row uses it (round 6: only codes used by decided rows were accepted; `round-6-contracts/ROUND-6.md`). An operation that cites one rests on a row no decision settles (BRIEF, "Decided or proposed", "a *Proposed* term"). Putting codes forward for acceptance is contract work, not this round's.
- **A2: strict.** The error row is a *Proposed* term of the contract; "an operation that cites one proposed term among decided ones is still proposed" (BRIEF). My row `vulnerability-tracking/hand-over-exploited` reads it so.
- **A3: strict.** BRIEF names "an open question (`open: true`)" as a ground for proposed, with no exception for a point beside the operation. The note says which point, and names the decided part.
- **A4: consent.** Where the note names only settled points, `open: false` is a kind 3 fix and the operation is decided if nothing else stands against it (BRIEF, kind 3: "an `open_note` a decision has since settled").
- **A5: narrow.** The personal-data cell is a flag, not a term the operation rests on. The operation is decided; the flag alone stays a proposal (BRIEF, flag review: "the value stays a proposal"). My row `data-loss-recovery-support/hand-over-security-cause` reads it so. This holds only for the personal-data cell: the other side's retention or "when available" is a term, and follows A6.
- **A6: strict.** Same sentence of the BRIEF as A2. My row `data-catalog-maintenance/approve-catalog-change` reads it so ("proposed by the rule only").
- **A7: literal.** BRIEF: an event is decided when its contract between domains is accepted and carries the fact in a decided row. It names no condition on the emitting operation. My list b counts 4 proposed events of 18 beside 64 proposed operations of 65.
- **A8: one reading, five cases** (it holds across the fourteen flag files; the two rows changed above were the only departures):
  1. *Decided cell, "yes" or "no":* the mark follows the cell. A departure is kind 5 with a fix.
  2. *Conditional cell* ("Open: yes where it names a person", "depends on the matter; yes for ..."): mark `true`. The contract itself says yes in the named case, and the fact may carry it. The mark stays a proposal with the cell.
  3. *The same fact marked two ways in one file:* make it agree with the file's `true` mark. A proposal if the cell is open or *Proposed*.
  4. *Bare "Open" or a *Proposed* cell with nothing more:* no kind 5 and no fix. The mark stays as it is, a proposal (BRIEF: "where no decision covers the case, do not flag it").
  5. *A decided "no" that a neighbouring contract contradicts:* "open", no fix. The accepted cell is round 6 text and is not changed here (B37). A file that marks stricter than its cell keeps the stricter mark.
- **A9: broad on scope, with the fix stated in full.** Rule 8 and The Board's answer speak of every operation "with no person behind it" (`runtime-policies/OUTCOME.md`, row "Unattended operations"); rule 7 ties the policy to what "its tool design marks as callable by an AI agent". So rule 8 reaches every `ai_agent: unattended` operation. Such an operation either acts for a named person (`on_behalf_of: required`) or is a system process listed as an exception under rule 9. No exception is recorded for the three operations, and only Security policy & risk grants one, on a risk assessment (rule 9). So the fix is `required`. Three of my flag files already read it broadly (`flags-pt-a`, `flags-tech-c`, `flags-mgmt-d`). Needs agreement from `tech-ai-agent-engineering`: the template says `on_behalf_of` carries a *role*, while rule 8 asks for a named *person*; whether the field is enough to carry rule 8 is theirs, and the template stays a proposal.

## 3. Part B

- **B6: hold, open.** No row of the contract names Recruiting partner sourcing as a reader, and `vendor-security-requirements.yaml` emits nothing to it. For `bss-people-enablement` to give a source or drop the two consumes entries.
- **B14: open.** Both cells are undecided ("until decided"), so A8 case 4 applies: each mark follows its own contract cell, as a proposal. Which cell is right needs a decision; park it in the Business Support domain map. It changes no journey stage, capability owner or specification outcome.
- **B22: consent** to naming the Privacy officer (an accepted role), as long as the role acts and not the subdomain. The fact rename and `register-version-published` are not mine.
- **B23: consent on the flag.** A8 cases 2 and 3: the input says `true` "where a named signatory is a person", so the event `research-agreement-requested` is marked `true` on both sides. It stays a proposal; the event is proposed anyway (`findings/bss-legal.md`, row 155). Needs agreement from `tech-experimentation-innovation` for its own file.
- **B29: open.** I found no record that vulnerability tracking waits for the rating input. My vulnerability-tracking findings stand as written.
- **B31: hold, all five kind 6 rows, as "open" with no text.** Source: C-04 (AI agents are not allowed readers of a TMLU's content), K-09 and privacy requirement 12. Whichever wording the home agents choose, my condition is one: no AI agent call takes the content of a TMLU; facts about the record are allowed. The points raised but not flagged (commitment matching read unattended; TMLU review `with_person`) stay proposals with the mode: the contracts leave them open.
- **B32: hold as "open"; I do not decide the reach.** The four rows cite Shared Operations 15 and conflict 15 as written. Whether the decision reaches a recurring fee raised by rule, a refund at a wind-down, or an operation outside Shared Operations is for `mgmt-shared-operations` and `mgmt-finance-investor-relations`, and for The Board if they cannot settle it. Until then the values stay proposals and each `open_note` names the decision.
- **B33: consent to the point; rows changed as in section 1.**
  - New-member onboarding, payroll processing, advancement outcome intake: "open", no fix (A8 case 5).
  - Engagement measurement: the stricter `true` mark is kept, no fix (A8 case 5).
  - The five board-reporting rows: held. The cells are conditional ("depends on the matter", "yes for a matter about a person"), so A8 case 2 applies and the fix does not contradict them. Needs agreement from `mgmt-strategy-governance`; if it objects with a source, the rows become "open".
  - The host-agreement fact: "open"; two accepted contracts differ, for later work (B37).
- **B34: hold.** Each row is A8 case 1 (delegated signing record, the two facilitation requests), case 2 (hold lifting, the IP files, off-boarding feedback) or case 3 (spend divergence, own deadlock handling, above-limit signature). The fixes are exact; the home agents apply them.
- **B35: proposal** (wording is mine; the home agents apply it as kind 3):
  - Where the line only says the flags are unreviewed, replace it with: "Data Management & Security reviewed the personal-data and AI-agent flags in approval round 7 (16 December 2026). A flag whose contract cell is open or *Proposed* stays a proposal."
  - Where the line waits for this domain to *decide* an open cell (for example the spend report, `team-spend-reporting` open question 5), keep the open question and reword only the reason: "No decision settles this flag; the round 7 review left it a proposal."
  - The same lines inside accepted contracts are not changed in this round (B37).
- **B36: consent.** The coaching-wall policy's open question 3 leaves undecided what AI may be given of what is said in coaching or a facilitated discussion. The `with_person` values stay proposals with the mode (`flags-bss-a`, "Checked and not flagged").

## 4. Other agents' findings

Only the rows Part B names were read. None misstates this domain.

## Objections

None. Three points need another agent's agreement and are not objections: A9 (`tech-ai-agent-engineering`), the board-reporting rows (`mgmt-strategy-governance`), and B32's reach (`mgmt-shared-operations`, `mgmt-finance-investor-relations`).

## Round 2

No new evidence; the round 1 positions stand.

- **A3-M: no objection.** It keeps the strict reading of the field (`open: true` is always proposed; BRIEF, "Decided or proposed"). Moving a point that is not the operation's own to `open_questions` is a kind 3 fix by the home agent. One condition, from the BRIEF and not new: the moved point stays open, and a flag it concerns stays a proposal.
- **A5-D: no objection.** It is this domain's round 1 reading (BRIEF, flag review: "the value stays a proposal").
- **A6-S: no objection.** It is the reading I hold.
- **A6-N: I hold strict but do not object.** The BRIEF sentence speaks of an operation that *cites* a proposed term. Where the finding names the decided part used and the *Proposed* part is plainly not used, the operation cites no proposed term, so I have no source against it. Retention and "when available" are never "plainly not used" by an operation that keeps or sends the fact: there the operation stays proposed.
- **B17:** not put to this agent.
