---
id: mgmt:review/open-register-5-apply/bss-coaching-advice
status: draft
owner: Business Support Team, Coaching & Advice
---

# Fifth open register, apply step 1: bss-coaching-advice

Paths below are under `ontologies/business-support/`. No script was run.

## Changed

- **bss5-020** (applied). `knowledge-catalog/contracts/escalation-process-history.md`, precondition 1: now "An issue has been escalated: a team has escalated it to the Management Team, or the Management Team has referred its own deadlock to the CEO or the CTO". It is made true by `mgmt:capability/own-deadlock-handling` for the Management Team's case. The specification's `Given a team has escalated an issue to the Management Team` lines were left as they are, because the scenarios are about a team's escalation.
- **bss5-021 and mgmt5-038** (applied on Business Support's side).
  - `contracts/escalation-process-history.md`: the input "The Management Team's question" also names the Management Team's Consensus facilitator (`mgmt:role/management-consensus-facilitator`). Precondition 2 names the event `mgmt:event/own-deadlock-handling/steps-already-taken-requested`.
  - `tools/operations/escalation-process-history.yaml`, `issue-steps-already-taken`:
    - The Governance question input is now `conditional`.
    - A second "The Management Team's question" input from `mgmt:subdomain/consensus-decisions-escalation` was added (conditional, own deadlock only).
    - A `consumes` event was added for `mgmt:event/own-deadlock-handling/steps-already-taken-requested`, on the deadlock-coaching cross-domain contract.
    - The open-question text was updated.
  - `contracts/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md`:
    - New Required row "Request for the steps already taken" (the event, the matter's reference only).
    - The Exposed row "The steps already taken" now says it is available when that event arrives.
    - Source added.
- **bss5-057, option A** (applied: candidate wording A, the four points, word for word). It closes the unfulfilled-TMLU part of:
  - `capabilities/escalation-process-history.md`, open question 5
  - `contracts/escalation-process-history.md`, open question 5
  - `capabilities/consensus-facilitation.md`, open question 7. The phrase "an unfulfilled TMLU commitment in the Technical Team" was moved out of the uncovered list.

  `bss-team-management`'s optional sentence was not added, because A was consented "as written".
- **bss5-034, option C** (applied in my files).
  - `contracts/anonymised-pattern-sharing.md`:
    - Open question 3 is closed on the holder: Data protection impact checks, the Privacy officer. The coach hands over the pattern already stripped. "Needs evidence" on P-16 stays.
    - Two output rows were added: "Stripped pattern for the privacy check", to Privacy & data protection, and "Checked anonymised pattern", to the walk.
    - Guarantee 7's citation was updated.
  - `capabilities/anonymised-pattern-sharing.md`, open question 3: a sentence was added.
  - `tools/operations/anonymised-pattern-sharing.yaml`: the open-question text was updated. No operation was added, because no source names one.
- **bss5-035** (applied, the Proposal as written).
  - `contracts/kaizen-and-gemba-walk-organization.md`:
    - New conditional input "A checked anonymised pattern".
    - New precondition 3: only a pattern that passed the check goes in a walk plan.
    - New error row `bss.not-permitted.pattern-not-checked-for-walk` (*Proposed* shape).
    - Source added.
  - `tools/operations/kaizen-and-gemba-walk-organization.yaml`, `propose-walk-plan`: the optional input was added as `required: conditional` with the note "Optional input", because the tool check accepts only always, conditional or open. Precondition 3 and the new error were added.
  - `specifications/kaizen-and-gemba-walk-organization.feature`: new scenario "A pattern is shown at a walk only after the privacy check".
- **bss5-092, two-boards sweep** (applied in my files). Every human-team step "to The Board", "then The Board", "The Board weighs in", "The Board only when" and "name(s) The Board as" now says "the board of directors". Decision citations such as "(The Board, P-17 …)" and "The Board decided" are kept. Files changed:
  - `capabilities/consensus-facilitation.md`
  - `capabilities/escalation-process-history.md`
  - `capabilities/escalation-readiness-guidance.md`
  - `contracts/consensus-facilitation.md`
  - `contracts/escalation-process-history.md`
  - `contracts/escalation-readiness-guidance.md`
  - `contracts/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md`
  - `specifications/consensus-facilitation.feature`
  - `specifications/escalation-readiness-guidance.feature`
  - `tools/operations/escalation-process-history.yaml`
  - `tools/operations/escalation-readiness-guidance.yaml`

  One use was left as it is: `capabilities/anonymised-pattern-sharing.md` open question 3, "a journey-stage question for The Board". That is an agent question to the user.
- Front-matter `sources` gained `open-register-5/FINAL-SET.md (<ids>)` in each entry or contract changed for these items.

## Graph changes needed

- `bss:journey/anonymised-pattern-sharing`, stage 4 ("Check for re-identification risk before a pattern leaves Business Support"): replace the gap text. It should say that `bss:capability/data-protection-impact-checks` holds the check (fifth open register, bss5-034, option C), the coach hands over the pattern already stripped, and P-16 still needs evidence (bss5-075). The `uses` edge to `data-protection-impact-checks` at stage 4 already exists.
- The stage 5 walk now receives only a checked pattern (bss5-035). No new edge is named by a source, so none is asked for.
- No new role nodes.

## Error codes needed

- **Add** `bss.not-permitted.pattern-not-checked-for-walk`: "A pattern that has not passed the stage 4 re-identification check (Data protection impact checks) is put in a walk plan. It is not put in the plan; the host sends it to the check or leaves it out." (bss5-035; *Proposed* shape). Until it is in `errors.md`, `validate_catalog.py` and `validate_tools.py` will flag it.
- Retire: none. Widen: none.

## Context-map links implied

- **bss5-034**: Team & individual coaching (Business Support, Coaching & Advice) to Privacy & data protection (Business Support, Data Management & Security). Label: "Stripped coaching pattern for the re-identification check; check passed or not". Two-way, inside the Business Support Team, between two domains. No row exists today.
- **tech5-055 (A)**: Business Support to Technical Team, Team Management, open host service: "Facilitation, screening, training and financial advice, used by the team as a customer; advice only". Both teams' maps. For the cartographer.
- **mgmt5-038**: carried by the existing row "Consensus facilitation & escalation support ↔ Consensus decisions & escalation (Management Team), Coaching through the Management Team's own deadlocks, Two-way". No new row.
- **bss5-035**: none, because both capabilities sit in Team & individual coaching.

## Other domains' files

- `bss-data-management-security`: in `ontologies/business-support/knowledge-catalog/contracts/data-protection-impact-checks.md` and `tools/operations/data-protection-impact-checks.yaml`, add an input "A stripped pattern to check" (from Team & individual coaching, personal data "no", the coach's already-stripped pattern only) and an output "Check passed or not passed" (to Team & individual coaching), with no content kept (bss5-034; round-1 `bss-coaching-advice` "Needs agreement").
- `mgmt-team-management`: add `mgmt:operation/own-deadlock-handling/request-steps-already-taken` and emit `mgmt:event/own-deadlock-handling/steps-already-taken-requested` in `ontologies/management/tools/operations/own-deadlock-handling.yaml` and its contract (mgmt5-038). Business Support's `consumes` entry refers to this exact id.
- `knowledge-steward` (Business Support glossary): bss5-019 ("Help has ended" entry; widen "Steps already taken" to every matter) and the bss5-060 pointer entry "Deadlock (of the Management Team)". After that, the Shared meaning rows "Help has ended | none yet" and "Deadlock (of the Management Team) | none yet" in the deadlock-coaching contract need the new term ids. I will do that in Stage 2 if the ids are given.

## W rows done and not done

- bss5-020: done.
- bss5-021: done on Business Support's side (the Management operation is `mgmt-team-management`'s).
- bss5-092: done in my files.
- bss5-012: nothing to do. No TODO description in `permissions.yaml` or `access-capabilities.yaml` belongs to a Coaching & Advice capability. The ones left are delegated contract signing, IP recording, profit participation calculation and policy non-conformance handling.
- bss5-019: not done by me, because the W row says the steward writes it.
- bss5-001: nothing left to run (README).
- bss5-006: nothing to do (README: the wording is already in place).

## Open points

1. No source names the operation that hands the stripped pattern to Data protection impact checks, or the one that returns the result. None was added (`anonymised-pattern-sharing` contract, open question 3).
2. `capabilities/anonymised-pattern-sharing.md`, open question 3, says the home journey puts the check "at stage 2". The graph has it at stage 4. This was not changed here; it is for the steward.
3. C-01 (The Board: a Management Team matter counts as a deadlock "after direct discussion") bears on the Management glossary entry (bss5-060). That entry is the Management agents' and the steward's. Business Support only carries the pointer.
4. bss5-075 / E-01, E-02: P-16 stays "needs evidence". This waits on the research librarian.
5. The specification `escalation-process-history.feature` has no scenario for the Management Team's own deadlock request (event-driven). None was added, because no source gives wording.

## Stage 2

Rows applied:
- `steward-business-support` (not-applied row, term ids given): in `knowledge-catalog/contracts/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching.md`, Shared meaning rows "Help has ended" and "Deadlock (of the Management Team)" now cite Business Support, `bss:term/help-has-ended` and `bss:term/deadlock-of-the-management-team` (bss5-019, bss5-060) (applied).
- `steward-business-support` still open 3 (and my own open point 2): `knowledge-catalog/capabilities/anonymised-pattern-sharing.md` open question 3 now says the check is at stage 4, not stage 2, as the graph has it (bss4-063). The home-journey paragraph no longer says the graph has yet to follow or that the holder of the check is open; it names Data protection impact checks (bss5-034, option C) (applied).
- `bss-data-management-security`: contract `anonymised-pattern-sharing` open question 3, holder `data-protection-impact-checks` (applied, already done in step 1).
- `mgmt-team-management`: Required row, `consumes` entry on `issue-steps-already-taken`, Exposed row and second `emits` for `steps-already-taken` (applied: done in step 1 or already present from bss4-042).

Rows not applied: none.

Still needed from a steward: none from this domain. My step 1 open points 1 (no operation named for the hand-over to the check), 3, 4 and 5 stay open.
