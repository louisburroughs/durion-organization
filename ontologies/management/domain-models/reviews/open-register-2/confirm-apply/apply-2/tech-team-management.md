---
id: mgmt:review/open-register-2-confirm-apply-2-tech-team-management
status: draft
owner: tech-team-management
---

# Apply 2, step 1: tech-team-management

Scope: the Technical Team's Team Management domain (Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs, Project management, Team budget & profit-share allocation). Sources: `../BOARD-ANSWERS.md` (C-01 to C-06), `../ROUND-3-OUTCOME.md` (Q-036), `../ROUND-2-OUTCOME.md` (Q-005, Q-014, Q-016, Q-033, Q-038, Q-045, Q-054, Q-086, Q-087, Q-121, Q-126). Nothing was invented. No graph, `errors.md`, context map, glossary, decisions file or generated file was edited. I did not run the checks: this session had no shell.

## Changed

- `ontologies/technical/knowledge-catalog/contracts/tmlu-negotiation.md`: the error row for "do not reach negotiated commitments" now uses `tech.not-ready.tmlu-not-agreed-by-team`, which replaces `tech.undecided.tmlu-negotiation-not-concluded`. The intro sentence now records the retirement (Q-005).
- `ontologies/technical/tools/operations/tmlu-negotiation.yaml`: the errors of `record-negotiation-concluded` cite `tech.not-ready.tmlu-not-agreed-by-team`, and its `open_note` records the retirement (Q-005).
- `ontologies/technical/knowledge-catalog/contracts/escalation-to-management.md`:
  - New input "The board's answer" and new outputs "A matter sent to the board" (to Governance) and "The board's answer, as recorded".
  - Guarantee 10 now reads "to Governance, which puts it to The Board" (Q-087).
  - New guarantee 11: the board's answer comes back through Governance, is recorded apart from the team's consensus, and binds the team (Q-086, C-02).
  - New error row: a board's answer for a matter never sent to the board raises `tech.not-found.no-escalated-issue`.
  - The persistent-deadlock prose leftover is reworded (Q-045).
  - Open questions 5 and 9 are updated (the board's answer is closed; the row exists; `record-board-answer`). Sources are added.
- `ontologies/technical/tools/operations/escalation-to-management.yaml`:
  - `hand-over-escalation` `open_note`: "the persistent-deadlock criteria" is dropped (Q-045).
  - `record-escalation-outcome` `open_note`: the matter goes through Governance, and the board's answer is recorded elsewhere.
  - `record-board-referral`: the output now goes to `mgmt:subdomain/governance` instead of `mgmt:role/board-member`. `when_to_use` and `when_not_to_use` are reworded, and the `open_note` stays open on the role only (Q-087).
  - **New command** `tech:operation/escalation-to-management/record-board-answer` (C-06; Q-086 option D):
    - `ai_agent: none`, with the input from `mgmt:subdomain/governance` and the output to `tech:subdomain/consensus-decisions-escalation`.
    - Guarantee 11; error `tech.not-found.no-escalated-issue`.
    - Permission `tech:permission/escalation-to-management/record-board-answer`; caller is the candidate role `tech:role/consensus-facilitator`; `open: true` on the row and the role.
- `ontologies/technical/knowledge-catalog/specifications/escalation-to-management.feature`:
  - The header records Q-045, Q-086, Q-087 and C-02.
  - The Board scenario now sends the matter "to Governance, which puts it to The Board".
  - New scenario "The board's answer binds the team".
- `ontologies/technical/knowledge-catalog/capabilities/escalation-to-management.md`: one "Settled" bullet added (Q-087, Q-086, C-02, C-06).
- `ontologies/technical/knowledge-catalog/contracts/tmlu-record-keeping.md`:
  - Input "That a termination case has opened" now comes from Employment & separation. It is its own message, sent after the member has been told, and names no grounds; there is no routine Governance request (C-01, Q-036).
  - The original's output names `mgmt:capability/tmlu-procedure-stewardship` / `record-original-custody` (Q-038).
  - New output "The team's copy of a handed-over original" (Q-033).
  - New guarantee 10: the copy is marked as a copy with the fact and date of the hand-over, never sent elsewhere and never offered in place of the original; a case never rests on it; the retention of the copy is policy content (Q-033).
  - New guarantee 11: the notice comes from Employment & separation after the member has been told (C-01, Q-036).
  - Related capabilities: a new `precedes` row to `mgmt:capability/tmlu-procedure-stewardship` (Q-038).
  - Open question 3 is closed by C-04. Open question 6 notes C-01, Q-033 and C-05. Sources are added.
- `ontologies/technical/tools/operations/tmlu-record-keeping.yaml`:
  - `hand-over-tmlu-original` now takes its input `from` `mgmt:subdomain/employment-separation` (was Governance; Q-036 item 4).
  - The output now names the marked copy and the date (Q-033). Guarantees are now [3, 10, 11].
  - A comment records that the operation stays a draft Proposal (C-05).
- `ontologies/technical/knowledge-catalog/specifications/tmlu-record-keeping.feature`: the scenario "Custody of the original passes to Governance when a termination case opens" now has the Employment & separation notice after the member, and the marked copy that never goes elsewhere (C-01, Q-033).
- `ontologies/technical/knowledge-catalog/capabilities/tmlu-record-keeping.md`: open question 3 is closed by C-04; open question 6 notes C-01, Q-036, Q-033 and C-05.
- `ontologies/technical/knowledge-catalog/contracts/profit-share-allocation.md`:
  - Open question 6 is answered as work (Q-054).
  - Open question 8 is kept parked by C-03, and `mgmt.undecided.personal-stake-in-decision` stays (Q-014).
- `ontologies/technical/tools/operations/profit-share-allocation.yaml`: the `record-allocation-proposal` input note and the open questions name the event and the pending contract (Q-054). **The `consumes` entry was not added.** `validate_tools.py` fails on an event whose `cross_domain_contract` does not exist, and Business Support's proposed contract is not written yet.

No change was needed for these items:
- Q-016 / C-03: `tmlu-review` keeps open question 6 and `tech.undecided.tmlu-review-conduct-not-defined`.
- Q-121: the edge stays undrawn.
- Q-126: `tech.undecided.tracked-status-found-wrong-at-review` stays as narrowed.

## Graph changes needed

- **Technical graph, edge (W-23, Q-038):** `tech:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship`. Props:
  - `condition: "Only when a termination case concerning the member starts: the team hands the original before Governance records custody"`
  - `basis: "open-register-2 CONFIRMATIONS.md (2)"`
  - `note` naming `tech:operation/tmlu-record-keeping/hand-over-tmlu-original` and then `mgmt:operation/tmlu-procedure-stewardship/record-original-custody`.
  - Same text as the `pt:` and `bss:` edges.
- No new capability node in my domain.
- **Journey stage: none applied.** In round 1 I noted that the board's answer would add a stage to `tech:journey/unresolved-issue-escalation`. No source gives an exact stage change, so I list it rather than choose (Open points).

## Error codes needed

- **Retire** `tech.undecided.tmlu-negotiation-not-concluded` (Technical `errors.md` line 100).
  - Replacement: `tech.not-ready.tmlu-not-agreed-by-team`. Cite "second confirmation cycle, 10 December 2026, Q-005".
  - No Technical contract table or tool-design `errors` list cites it now. The Business Support files that mention the same slug carry no `tech.` prefix there.
- **Widen** `tech.not-ready.tmlu-not-agreed-by-team` (`errors.md` line 134). The wording is from round 1, consented in round 2:
  - Raised by: add `tech:catalog/contract/tmlu-negotiation`.
  - Meaning: "Negotiated commitments are not agreed by those affected (the member and affected colleagues); nothing stands or is recorded as the member's TMLU, and a current TMLU stands".
  - Retry: "Seek the agreement of those affected; a dispute goes to the team's consensus, then the Technical route".
- **Widen** `tech.not-found.no-escalated-issue` (line 109).
  - Meaning: add "or a board's answer is to be recorded for a matter the team has not sent to the board".
  - Source: add `escalation-to-management` guarantee 11 and the operation `record-board-answer`.
- **Retire (Management's and the Product Team's)** `mgmt.undecided.persistent-deadlock-criteria` and `pt.undecided.persistent-deadlock-criteria` (Q-045). No Technical file cites either in a table or an `errors` list.
- **Keep:** `mgmt.undecided.personal-stake-in-decision` (C-03; cited in `profit-share-allocation`), `tech.undecided.tmlu-review-conduct-not-defined` (C-03) and `tech.undecided.tracked-status-found-wrong-at-review` (Q-126).

## Context-map links implied

1. **Q-086 / W-10:** make the Technical row at `context-map.md` line 294 two-way: "...; the board's answer back through Governance". It is Consensus decisions & escalation (Technical) ⇄ Governance (Management), and the Management mirror changes to match.
2. **Q-036 / C-01:** a new row, Employment & separation (Management) → Responsibilities & TMLUs (Technical): "That a termination case concerning the member has started, and that the original TMLU is to be handed to Governance (never the grounds; after the member has been told; separate from the departure notice)". It goes in both maps.
   - The `from` in my tool design already names `mgmt:subdomain/employment-separation`.
   - Q-036 names the team but not the subdomain. I used Responsibilities & TMLUs, as the Product Team row does; confirm in the PR.
3. **Q-054 / W-19:** a mirror row in the Technical map's Business Support table: "Team budget & profit-share allocation | the team's calculated share of company profits for a period, from Profit participation calculation | Into the Technical Team". The Business Support side is already drawn.

## Other domains' files

- **`bss-financial-advisory`:**
  - Write `bss:catalog/contract/product-economics-profit-participation-to-team-budget-profit-share-allocation-profit-participation` (Q-054). After that, add a `consumes` entry to `ontologies/technical/tools/operations/profit-share-allocation.yaml`: event `bss:event/profit-participation-calculation/profit-participation-issued`, counterpart `bss:subdomain/product-economics-profit-participation`, operation `tech:operation/profit-share-allocation/record-allocation-proposal`.
  - This is a step I can take, or the Technical steward can take, once the contract exists.
- **`mgmt-strategy-governance`:** in `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml`, `hand-over-outcome` gains "the board's answer" as a second kind of outcome, with an output to `tech:subdomain/consensus-decisions-escalation` (Q-086). The input on the receiving side is `record-board-answer`.
- **`mgmt-human-resources`:** the termination-case notice (Q-036) needs an output to `tech:subdomain/responsibilities-tmlus` in its Employment & separation tool design. The input is in `tmlu-record-keeping.yaml` `hand-over-tmlu-original`.
- **Technical generated files:** run `python3 scripts/generate_tools.py`. It adds the permission `tech:permission/escalation-to-management/record-board-answer` to `permissions.yaml` and `access-capabilities.yaml`; the description stays TODO.

## Open points

- **Journey stage for the board's answer.** Adding a stage to `tech:journey/unresolved-issue-escalation` (send to the board through Governance; record the board's answer) changes a journey's stages. No source names the exact change, so it is not applied. For the steward.
- **Roles.** The roles that record the board referral and the board's answer are role questions (Management open question 13; tech2-083). `tech:role/consensus-facilitator` is a candidate.
- **Cross-domain contracts.** None is written yet for the matter sent to the board, the board's answer, the termination-case notice or the original's hand-over, so no events were written for them.
- **Retention of the copy.** How long the team keeps the copy of a handed-over original is policy content (P) for Records management & retention (Q-033).
- **Earlier leftover.** `profit-share-allocation.md` open question 5 and its `allocation-hand-over-to-payroll-not-defined` row still say no row carries the allocation, while the Technical map has "Bonus allocations | Out to the team" (line 285). I raised this in round 1, but no source settles it, so it was not changed.
- **Checks.** Not run (no shell): `validate_catalog.py`, `validate_tools.py`, `generate_tools.py`.
