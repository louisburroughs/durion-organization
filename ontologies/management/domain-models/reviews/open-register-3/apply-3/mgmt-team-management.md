# Third open register, apply: mgmt-team-management (Team Management)

Draft notes. Sources: `FINAL-SET.md` (section 2 with `REVISIT.md` E-0 to E-3, which supersede the earlier escalation decisions; sections 3 to 8), `BOARD-ANSWERS.md` (R-01 to R-55). Only Team Management's own files were changed. No graph, context map, generated file or `errors.md` was edited. No checks were run (this agent has no shell): the steward should run all eight.

## Changed

All under `ontologies/management/`. "Contract", "entry", "spec" and "tool" mean `knowledge-catalog/contracts/`, `knowledge-catalog/capabilities/`, `knowledge-catalog/specifications/` and `tools/operations/`.

**Escalation (E-0 to E-3; D-02, C-02, C-32 where still standing)**

- `common-consensus-decision-making`: contract (guarantees 3 and 8 now state E-0 to E-3; error row for `mgmt.undecided.persistent-deadlock-criteria` removed, since a team no longer sends a matter to The Board and no criteria are needed; open questions 2 and 12 rewritten); entry (Exceptions "No consensus"; open questions 3 and 13); spec (header comments only).
- `own-deadlock-handling`: contract (P-28: no weight test, every matter coaching has not resolved may be referred; error row for `mgmt.undecided.deadlock-decider-not-set` removed; new guarantee 17: still no consensus after the CEO's or CTO's direction goes to The Board, whose answer binds except on a hiring decision, where it is direction; input "The Board's answer"; open questions 1 and 6 updated, new 9); entry (Exceptions, open questions 1, 2, 5); spec (3 scenarios added); tool (deadlock-decider code removed from two operations; two operations added: `mgmt:operation/own-deadlock-handling/refer-matter-to-board` and `mgmt:operation/own-deadlock-handling/record-board-answer`, both `open: true`).
- `decision-conflict-handling`: contract guarantees 10 (P-40: a member who stands aside gives facts, then leaves) and 11 (P-27); entry; spec (1 scenario); tool (`record-personal-stake` guarantees).
- `team-hiring-within-procedures`: contract new input "The outcome at intake" (mgmt3-057: approval, decline on a condition, the selected person's withdrawal), open question 6 answered by R-33; tool (conditional input on `hand-over-selected-member`; no event entry, since no cross-domain contract names the Management receiver).
- `member-selection` (binding entry): open questions 2 (bss3-028), 4 (P-28), new 6 and 7.
- Deadlock route now ends with The Board in: `team-risk-reporting`, `profit-share-allocation`, `corporate-capital-spending-planning`, `team-spending-decisions` (contracts; entries where they state the route).

**TMLUs (mgmt3-013, mgmt3-060, mgmt3-061, P-27, P-29, P-44, R-17, R-41)**

- `member-tmlu-agreement`: contract (input: procedures version in force when the negotiation opened; guarantee 2 agreed by the team's consensus; new guarantees 6, version, and 7, the member does not count in the consent on the member's own TMLU); entry (open questions 4, 5, 6, 8); spec (3 scenarios); tool (`record-tmlu-agreed`: version input and a second consumes entry for `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force`).
- `member-tmlu-record-keeping`: contract (retention code replaced by `mgmt.declined.member-tmlu-record-retention-not-ended`; guarantees 9, kept 3 years after the member left or the TMLU was replaced, P-29, and 10, every Management Team member may read every TMLU's content, R-17; copy for termination cases kept as long as the record, P-44); entry; spec (3 scenarios); tool (dispose operation errors and guarantees; new operation `mgmt:operation/member-tmlu-record-keeping/read-member-tmlu-content`, `open: true`, no AI agent; commitment facts output added to `check-member-tmlu-record`).
- `commitment-matching`, `responsibility-coverage-review`: contract, entry, tool. Commitment facts now come from Member TMLU record keeping, always (mgmt3-061 B).
- `member-departure-handover`: contract, entry, tool. Reads the work plan only; the TMLU record is not read.

**Team risk (P-32, P-15, R-30)**

- `team-risk-reporting`: contract (guarantee 9: reported quarterly, P-32; guarantee 10: no figure for a group under 5, P-15; cycle error row removed; `team-risk-not-defined` narrowed); entry (Roles per R-30; Starts when); spec (3 scenarios); tool (cycle code removed, guarantees added).

**Money (P-39, P-42, R-23)**

- `profit-share-allocation`: contract (guarantee 9; P-42 reworded error row; open question 7 partly settled, new 9); entry (open question 1); tool (note).
- `corporate-capital-spending-planning`: contract (P-39 line as guarantee 7 and input; error row `mgmt.undecided.routine-or-larger-capital-item` removed; open question 1 settled); entry (Exceptions, open question 1); spec (1 scenario and 1 scenario outline with 3 examples); tool (line input now `required: always` from `mgmt:subdomain/team-budget`; code removed from two operations).
- `team-spending-decisions`: contract open question 1 notes that P-39 draws the board line, not the line for items needing no collective decision, so it stays open.

## Graph changes needed

- `mgmt:capability/team-risk-reporting` `owned_by` `mgmt:role/management-work-coordinator`; `mgmt:role/management-responsibilities-steward` and `mgmt:role/management-consensus-facilitator` `relates_to` it (R-30). Whether the budget steward also contributes is not decided.
- Typed edges for mgmt3-061: `mgmt:capability/commitment-matching` `requires` `mgmt:capability/member-tmlu-record-keeping`, and `mgmt:capability/responsibility-coverage-review` `requires` `mgmt:capability/member-tmlu-record-keeping`. The decision says the facts come from the record; it does not name the edge type, so the type is for the steward to confirm.
- `mgmt:capability/member-departure-handover`: any `requires` edge to `mgmt:capability/member-tmlu-record-keeping` should be removed, if one exists.
- `mgmt:journey/mgmt-key-person-dependency`, stage 5 (mgmt3-025): the aggregate capability's outcome wording, for the steward; no capability changes.
- Tool assembly: run `python3 scripts/generate_tools.py` for three new permissions: `mgmt:permission/own-deadlock-handling/refer-matter-to-board`, `mgmt:permission/own-deadlock-handling/record-board-answer`, `mgmt:permission/member-tmlu-record-keeping/read-member-tmlu-content` (the last touches personal data).

## Error codes needed

Retire (no contract or tool design here cites them any more; older review notes and `competency-questions.md` still do):

- `mgmt.undecided.persistent-deadlock-criteria` (E-0 to E-3: no criteria are needed).
- `mgmt.undecided.deadlock-decider-not-set` (P-28 and E-1: the route is set). `competency-questions.md` still cites it.
- `mgmt.undecided.member-tmlu-record-retention-period` (P-29: 3 years).
- `mgmt.undecided.team-risk-reporting-cycle-not-defined` (P-32: quarterly).
- `mgmt.undecided.routine-or-larger-capital-item` (P-39). `competency-questions.md` line 1870 still cites it.

Add:

- `mgmt.declined.member-tmlu-record-retention-not-ended`: disposal of a member's TMLU record was asked for before 3 years had passed since the member left or the TMLU was replaced. The record is kept. Retry after the period ends. Raised by `member-tmlu-record-keeping`.

Narrow:

- `mgmt.undecided.team-risk-not-defined`: now only "what counts as a team risk".
- `mgmt.undecided.personal-stake-in-decision`: now only "what counts as a personal stake" (Governance's rule). Cited in 24 files.
- `mgmt.undecided.management-profit-share-not-set`: now only the percentage (P-42).

Widen:

- `mgmt.undecided.no-consensus-after-direction`: Raised by should add `own-deadlock-handling` `record-board-answer`, and its meaning should say the matter then goes to The Board (E-1).
- mgmt3-014 check: the `mgmt.declined.consensus-not-reached` "what next" cell should add "if consensus fails, the Management Team's own route (coaching, CEO or CTO, The Board)". `mgmt.not-permitted.fact-identifies-a-person`: Raised by should add `team-risk-reporting` (P-15).

## Context-map links implied

- Membership & hiring (Management) to Candidate screening support (Business Support, People Enablement), "Screening request for a Management Team hire"; and to People-practice training & materials (Business Support), "Hiring-practice training request" (bss3-028). Both teams' maps.
- Talent acquisition (Management, Human Resources) to Membership & hiring (Management), widened label: "Approval, decline on a condition, or the selected person's withdrawal" (mgmt3-057).
- Team budget & profit-share allocation (Management) to Pricing, budgeting & expense advisory (Business Support), "Profit participation query" (bss3-035; no row in R2-4.5). Both teams' maps.
- Consensus decisions & escalation (Management) and Consensus facilitation & escalation support (Business Support): the coaching row's label adds "help has ended" (bss3-042). Both teams' maps.
- Advancement & transfer pathways (Technical) to Membership & hiring (Management), "Move to the Management Team, where such a move is agreed" (tech3-037). Both teams' maps.
- Consensus decisions & escalation (Management) to The Board (external party, through an anti-corruption layer), "A Management Team matter still without consensus after the founders' direction" (E-1). Management side only.

## Other domains' files

- `mgmt-human-resources`: `ontologies/management/tools/operations/new-hire-intake.yaml` should emit the intake outcome events to `mgmt:subdomain/membership-hiring`, and a cross-domain contract naming the Management receiver is needed (mgmt3-057). Then `team-hiring-within-procedures.yaml` can add a consumes entry.
- `bss-coaching-advice`: a cross-domain contract and the event `bss:event/consensus-facilitation/help-ended` for the Management coaching row (bss3-042). Then `own-deadlock-handling.yaml` `record-coaching-outcome` can consume it.
- `mgmt-strategy-governance`: confirm that `mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force` carries a version id (R2-4.15, needed by `member-tmlu-agreement` guarantee 6); define what counts as a personal stake; say which capability holds the yearly Management profit-share proposal (P-42).
- `mgmt-finance-investor-relations`: whether "the annual operating budget" in P-39 includes the corporation's own capital spending; the portfolio capital policy (`knowledge-catalog/policies/portfolio-capital-apart-from-corporate-own-spending.md`) should carry the P-39 line.
- Steward: `errors.md` changes above; domain map row for C-14 (mgmt3-020); competency question retests (mgmt3-021); permission descriptions (mgmt3-023).

## Collisions with points to confirm

1. R-17 (every Management Team member reads every TMLU's content) and mgmt2-064, the personal-data rule in `CLAUDE.md`: applied as R-17 says. The read operation is `open` and allows no AI agent. Whether R-17 reaches beyond the Management Team's own members' TMLUs is to confirm.
2. E-0 and `own-deadlock-handling` guarantee 7: for another team's matter escalated to the Management Team, does the Management Team's own route (CEO or CTO before The Board) apply when the Management Team cannot agree, or straight to The Board as E-2 reads? Kept as open question 9.
3. E-2 and Strategy & Governance 6 (mgmt-085, reserved matters): E-2 makes the Management Team's decision binding; the reserved-matters list may already route some matters to the board.
4. R-41 was given on a Product Team item; it is applied to the Management Team's originals for termination cases. Reading to confirm.
5. P-27 and P-40: on a member's own TMLU the member may give views (P-27); on any other personal stake the member gives facts, then leaves (P-40). Both are applied; whether they are meant to differ is to confirm.
6. P-15 (no figure for a group under 5) and the Management Team's key-person aggregate: the team may be under 5, so the figure would always be withheld.

## Open points

- `member-selection` is a binding entry with no tool design, so bss3-028's screening and training requests have no operation to sit in.
- Which role records a referral to The Board and The Board's answer on the Management side (E-3 names none). The new operations name the consensus facilitator as a candidate caller only.
- A hiring decision still without consensus after The Board's direction: what then is not decided.
- Team risk reporting: P-32's list of what is reported and the capability's inputs (work and budget) do not match one to one.
- `team-spending-decisions`: which items need no collective decision is still not set (P-39 does not answer it).
- Whether the board-approved annual budget in P-39 is the one `operating-budget-planning` sets.
- No checks run; no permissions, access capabilities or lexicon regenerated.
