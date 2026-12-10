---
id: mgmt:domain-model/review/open-register-2/confirm-apply/bss-coaching-advice
status: draft
owner: Business Support Team
---

# Carrying through The Board's confirmations of 10 December 2026: bss-coaching-advice

Step 2 of [`BRIEF.md`](BRIEF.md), for the Coaching & Advice domain only (Team & individual coaching, Conflict coaching & advice, Consensus facilitation & escalation support, TMLU facilitation). Read: [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md), [`../LEFT-OPEN.md`](../LEFT-OPEN.md), the four `lists-*.md`. Only `lists-business-support.md` names this agent (point 16: settled 53 and 55, doubtful 20, 27, 31, 40, 41, 47, 52; point 15: one Management code named inside an `errors.md` row; point 23: three event warnings). `lists-management.md` repeats the `errors.md` row. The other two lists name nothing of this domain.

Points 1, 3, 4, 5, 9, 10, 13 and 20 change no file of this domain. Point 2 changes none either: TMLU facilitation holds no TMLU record and no file here speaks of original custody (`bss:catalog/policy/tmlu-facilitation-holds-no-tmlu-record`). Point 14 (d) is The Board's confirmation that `bss.undecided.consensus-facilitation-for-team-without-link` and `bss.undecided.tmlu-commitment-coaching-for-team-without-link` stay, so neither is retired here. Point 19 concerns Technical files: this domain's files cite Board answer 8 of the second register (tech2-017, "both rules stand"), not Technical Team Management 8, so there is nothing to supersede. Point 17 keeps this domain's three operations from bss2-002 as draft names; nothing to change. No file here says "Governance team" or relies on a founder hire. Paths are under `ontologies/business-support/` unless stated. Checks were not run: this pass had no shell. Every edit is to text or to an `errors` list.

## Changed

| Point | File | Change |
| --- | --- | --- |
| 16 (settled 55) | knowledge-catalog/contracts/escalation-readiness-guidance.md | Error row for `bss.undecided.escalation-path-not-published` removed. Open question 1 now says that nothing beyond the decided route is required (Coaching & Advice 1; Conflict 4) and that only the persistent-deadlock criteria stay open (`pt.undecided.persistent-deadlock-criteria`). The "Rules enforced" line now names the recorded decisions. Source `CONFIRMATIONS.md (point 16)` added |
| 16 (settled 55) | tools/operations/escalation-readiness-guidance.yaml | `issue-remaining-steps`: `bss.undecided.escalation-path-not-published` removed from `errors`, and the "named steps" input note and the `open_note` reworded the same way. The first `open_questions` entry says the code is no longer raised |
| 16 (settled 55) | knowledge-catalog/capabilities/escalation-readiness-guidance.md | Open question 1: nothing is required beyond the decided route, and only the persistent-deadlock criteria stay open. Source `CONFIRMATIONS.md (point 16)` added |

No file was changed for point 15 or point 23: the fixes are on the other side (see below).

## Graph changes needed

None for this domain from these points.

## Error codes needed

All are in `knowledge-catalog/contracts/errors.md` (Business Support steward).

| Point | Code | Action |
| --- | --- | --- |
| 16 | `bss.undecided.escalation-path-not-published` | **Confirmed, retire.** Replacement: none. The decision is the steward survey's Coaching & Advice 1 (every matter goes to consensus facilitation, then to Governance; other earlier steps are information only) with Conflict 4 (the only step required or reported as required is consensus facilitation; any member may escalate once it has failed). Together they answer "which steps, in what order, and whether one is required". No contract or tool design cites the code now. `domain-models/competency-questions.md` line 1310 still mentions it: flag that line for retest |
| 16 | `bss.undecided.privacy-check-required` | **Match rejected for this domain's citation; do not retire.** Data Management & Security 12 and People Enablement 10 settle the check before a vendor or recruiting partner is chosen. They do not say whether a privacy check is required before an anonymised pattern is shared inside Business Support, which is what `contracts/anonymised-pattern-sharing.md` (error row, open question 3) and `tools/operations/anonymised-pattern-sharing.yaml` cite it for. Coaching & Advice 11 says which rule governs what a pattern may hold, not whether a check is needed. If `bss-data-management-security` confirms the match for its own `data-protection-impact-checks`, the row's meaning should be **narrowed** to "whether a privacy check is required before an anonymised pattern is shared inside Business Support", with its raised-by changed to `bss:catalog/contract/anonymised-pattern-sharing`. It should not be retired |
| 16 (doubtful 20) | `bss.undecided.tmlu-facilitation-note-content` | Kept open. Legal other 20 ("coaching … capabilities keep process facts and aggregates only") and People Enablement 19 say what leaves a record. Neither says whether a facilitator's note is a TMLU record in another form, nor that TMLU facilitation counts as a "coaching" capability |
| 16 (doubtful 27) | `bss.undecided.tmlu-needs-list-held-outside-team` | Kept open, for the same reason |
| 16 (doubtful 31) | `bss.undecided.outside-coaching-confidentiality-terms` | Kept open. Service Management 3 settles what passes to and from an outside coach. The confidentiality terms written into the provider's contract are not decided (`contracts/external-coach-engagement.md`, open question 3) |
| 16 (doubtful 40) | `bss.undecided.consensus-facilitation-end-and-note` | Kept open. The ending is settled: Business Support reports when help ends (Coaching & Advice 4). So is what may be told: never content, and never whether the people settled (Coaching & Advice 2). Whether an outcome counts as a "process fact" that may be *kept* inside Consensus facilitation & escalation support (Legal other 20) is not stated. The existing `bss.not-permitted.coaching-content-behind-confidentiality-wall` covers telling, not keeping, so it is not a replacement |
| 16 (doubtful 41) | `bss.undecided.consensus-facilitation-for-team-without-link` | Kept open: The Board confirmed on 10 December 2026 that it stays (CONFIRMATIONS point 14 A, reading (d)). Evidence for the next round is under Open points |
| 16 (doubtful 47) | `bss.undecided.escalation-readiness-guidance-for-team-without-link` | Kept open. Coaching & Advice 4 decides the route through Service request intake. The Product Team row in the Business Support context map ("Consensus facilitation on every matter … with a check of the remaining steps", section 4) now carries the guidance to Product Teams. No row names it for the Technical Team, the Management Team or Business Support's own Team Management. The steward may **narrow** the meaning to those three, dropping "every team today" |
| 16 (doubtful 52) | `bss.undecided.process-history-outside-team-escalation` | Kept open. The Business Support Team's own escalated issue now has a route: a Coaching & Advice member mediates, then Governance (domain map, 7 December 2026; context-map row 91). The Management Team's own deadlock goes to the CEO or the CTO, and no decision says whether or how the steps already taken are given there. The steward may **narrow** the meaning to the Management Team's own deadlock |
| 15 | `mgmt.undecided.management-tmlu-not-ratified` (Management code) | Named only in the "Related:" note of the `bss.undecided.tmlu-commitment-coaching-for-team-without-link` row (line 600). No Business Support contract or tool design cites it. When the Management steward retires it, drop it from that note or mark it "(retired)". No replacement is named by any decision, so none is chosen. The same row's source still names the deleted `bss:capability/tmlu-commitment-mediation` (re-pointing was asked in the earlier apply, bss2-006) |

## Context-map links implied

None new. Point 23's consumers below sit on rows that already exist: Management map "Business Support Team | Project management | Kaizen and gemba walks …"; Business Support map, Management Team table, "Consensus facilitation & escalation support | escalation: steps already taken …"; Business Support map, Product Teams table, "TMLU facilitation | TMLU negotiation & reviews …".

## Domain map

None.

## Other domains' files

Point 23. Each warning is "emitted, not consumed". The cross-domain contract on this domain's side exists in every case, so the missing part is the other side's `consumes` entry.

| Event | Missing other side | Agent / file | What is asked |
| --- | --- | --- | --- |
| `bss:event/escalation-process-history/steps-already-taken` (cross-domain contract `bss:catalog/contract/consensus-facilitation-escalation-support-to-governance-escalation-steps-already-taken`) | Consumer in Governance | `mgmt-strategy-governance`: `ontologies/management/tools/operations/escalated-deadlock-resolution.yaml` | Add an `events` entry `direction: consumes` for this id, operation `mgmt:operation/escalated-deadlock-resolution/record-steps-already-taken`, whose input "The steps already taken" already comes from `bss:subdomain/consensus-facilitation-escalation-support`. Its `open_questions` line "No event is defined" changes. Mismatch to settle: the emitter marks the event `personal_data: true` (the steps concern a named team's members) and the consumer's input is `false`. Data Management & Security's flag review applies |
| `bss:event/kaizen-and-gemba-walk-organization/walk-invitation` (cross-domain contract `bss:catalog/contract/team-individual-coaching-to-project-management-kaizen-and-gemba-walks`) | Consumer in the Management Team's Project management | `mgmt-team-management`: `ontologies/management/tools/operations/cross-team-improvement-sharing.yaml` | Add `direction: consumes` for this id on `mgmt:operation/cross-team-improvement-sharing/hand-over-improvement-to-walk` (input "That a kaizen and gemba walk is organized, and when"). Its notes and `open_questions` say no cross-domain contract exists for the walk row, but one does (named at left) |
| `bss:event/tmlu-commitment-negotiation-support/facilitation-ended` (cross-domain contract `bss:catalog/contract/tmlu-facilitation-to-responsibilities-tmlus-tmlu-negotiation-reviews`) | Consumer in a Product Team's Responsibilities & TMLUs | `pt-management`: `ontologies/product-team/tools/operations/tmlu-negotiation.yaml` | Add an input "That the facilitation has ended" from `bss:subdomain/tmlu-facilitation` and a `direction: consumes` event for this id. The natural operation is the one that follows `request-facilitation`, or `record-negotiated-commitments`; which one is `pt-management`'s choice. `tmlu-review.yaml` and `tmlu-record-keeping.yaml` say no cross-domain contract exists for the "TMLU negotiation & reviews" row. One exists for negotiation; reviews are outside its slice |

Information for other owners (no change asked of them by this domain):

- `bss-team-management`: point 2 B ("each team keeps its own originals; Governance receives one only when a termination case starts, from the member's team; Business Support follows the same rule") may close the stage 5 gap of `bss:journey/unfulfilled-commitment-resolution` ("How the team passes the original TMLU to the Management Team … is not described"). It may also settle `bss.undecided.own-original-tmlu-custody` (list 1, row 32). The same journey's stage 3 gap (whether a conflict coach from the same team may coach the team's own member) is answered by Team Management 16 and Coaching & Advice 6: yes, if the coach is a member not party to the matter.
- `bss-team-management`: `tools/operations/cross-team-improvement-sharing.yaml` line 158 says this domain's walk design "would be the other side" of the Project management to Team & individual coaching row (open register bss-066). This domain's `request-walk` takes a request as an input fact; once that team names an event id, this domain adds the matching `consumes` entry.

## Open points

| Point | Item |
| --- | --- |
| 16 / 14 (d) | `bss.undecided.consensus-facilitation-for-team-without-link`: Coaching & Advice 4 decides the route for every team "with a context-map row in both teams' maps". The rows are now drawn: Business Support map, Product Teams table ("Consensus facilitation on every matter …"), and Technical Team table ("Consensus facilitation when the Technical Team's own consensus fails on any matter …"). The condition the code names can therefore no longer arise. The Board confirmed the code stays (point 14 A), so it is not retired here. **Question for The Board** (with `pt-management`, whose `pt.undecided.facilitation-request-route-not-agreed` is its counterpart): may both codes be retired in the next carry-through? If so, the stale text "the context-map rows are not yet recorded" in `contracts/consensus-facilitation.md` (input row, error row, Links, open question 1), `capabilities/consensus-facilitation.md` and `tools/operations/consensus-facilitation.yaml` would be reworded at the same time |
| 16 (47) | The same stale text "no context-map row carries this guidance to any team" is in `contracts/escalation-readiness-guidance.md` (input row, error row, Links, open question 2) and the tool design. It was left as it is because the code stays open. It is reworded when the code's meaning is narrowed or the code is retired |
| 16 (53) | `bss.undecided.privacy-check-required` serves two questions: the vendor or partner check (settled) and the anonymised-pattern check (open). Retirement depends on the steward narrowing or splitting the code (Error codes needed) |
| — | Not in these points, noted only: stage 3 of `bss:journey/consensus-facilitation` still has the gap "When Business Support facilitates its own team's decision, independence of the facilitator is not addressed". The domain map decision of 7 December 2026 and Coaching & Advice 6 settle it (a Coaching & Advice member not party to the matter). The outcome of `bss:journey/escalation-support` lists the earlier steps without consensus facilitation, which Coaching & Advice 1 makes the required one. Both are graph text for the Business Support steward in a later pass |
| Earlier | `capabilities/tmlu-commitment-negotiation-support.md` open question 1 (bss2-008) is still as reported in `LEFT-OPEN.md`. It is not among these points and was not changed |

## Proposals for The Board

None. Points 8 and 21 are not this agent's.
