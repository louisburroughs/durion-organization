---
id: mgmt:review/open-register-2-confirm-round-2-mgmt-human-resources
status: draft
owner: mgmt-human-resources
---

# Round 2: `mgmt-human-resources` (10 December 2026)

This file responds to the items [`../ROUND-2.md`](../ROUND-2.md) lists for this agent: Q-018, Q-019, Q-025, Q-031, Q-033, Q-036, Q-043, Q-044, Q-047, Q-048, Q-052, Q-104, Q-113, Q-126 and Q-130. Nothing here is a decision. There is no personal data and no policy content (no figures, limits, periods or rule text). Proposals are labelled.

Files checked besides `ROUND-2.md`: my round-1 file (`../round-1/mgmt-human-resources.md`); the round-1 files of `mgmt-strategy-governance` (Q-036), `bss-team-management` (Q-104), `tech-talent-development` (Q-126) and `pt-finance` (Q-130); `ontologies/management/knowledge-catalog/contracts/termination-decision.md` (precondition 3, guarantee 5); `ontologies/management/knowledge-catalog/contracts/bonus-payout.md` (guarantee 8, error row for `mgmt.withdrawn.bonus-allocation-withdrawn`); `ontologies/management/knowledge-catalog/contracts/errors.md` (`mgmt.not-permitted.fact-identifies-a-person`); `ontologies/management/tools/operations/new-hire-intake.yaml`; Management `decisions-steward-survey.md` (Human Resources 10 and 16); Product Team `decisions-steward-survey.md` (Management 15).

## Responses

| Item | Response | Note |
| --- | --- | --- |
| Q-018 | **Can live with** the candidate wording | `mgmt:capability/board-reporting` `precedes` `mgmt:capability/new-hire-intake`, condition "only for a successor CEO or CTO appointed by the board"; `team-hiring-within-procedures` does not pass the appointee. My round-1 question (which Governance capability) is answered by `mgmt-strategy-governance`. The event id stays Governance's to name. |
| Q-019 | **Can live with** the candidate wording | Point 6 of `hiring-within-corporate-procedures` binds only the opening of a team vacancy. Who sets the base pay of a successor CEO or CTO role stays the open question in my round-1 file (for The Board, parked in the Management domain map). |
| Q-025 | **Can live with** the record as already settled (Confirmation 20, two rows) | My Proposal stands for the part left to Human Resources: Employment & separation does not reinvestigate; `corrective-outcome-decisions` gains the main-branch input row. |
| Q-031 | **Can live with** the candidate wording | The event id `mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position` can stay as it is; consumed by `conditions-of-employment-publication/propose-condition`. I do not ask for a rename. |
| Q-033 | **Can live with** the candidate wording (a copy is kept, in every team) | For the wording differences, any of the three wordings is fine for me provided the two Employment & separation conditions stay in the merged text: a termination case never rests on a copy (`termination-decision` guarantee 5, `mgmt.not-ready.original-tmlu-not-obtained`), and a copy is never offered in place of the original. |
| Q-036 | **Can live with A. Objection to B as worded.** | See below. |
| Q-043 | **Can live with** the candidate wording | Retire both; no Management code added for `role-competency-definition` open question 7. |
| Q-044 | **Can live with A or B** | See below. |
| Q-047 | **Can live with** the candidate wording | My codes stay open, unchanged, for the kinds given in my round-1 file. |
| Q-048 | **Can live with** the candidate wording | `pt-management`'s hold is met: I confirm `mgmt:capability/leave-administration` is the capability that sends the fact, through `mgmt:operation/leave-administration/record-long-absence` (Human Resources 16, guarantee 7). Edge (1) still needs `mgmt-team-management`. |
| Q-052 | **Can live with** the candidate wording | The receiving operations are `pt-management`'s to choose. |
| Q-104 | **Can live with** the candidate wording (draw the row) | Emitting operations and events named below. |
| Q-113 | **Can live with** the candidate wording | The first-day hand-back case answered below. |
| Q-126 | **Stand aside** on the codes; one note on `tech-talent-development`'s need | See below. |
| Q-130 | **Stand aside** on the codes; one note on `pt-finance`'s need | See below. |

## Q-036: objection to option B as worded; can live with A

**Objection.** Option B makes Employment & separation's departure notice on row 331 the team's cue to hand the original TMLU to Governance. In a termination that notice goes "when the member is told", that is, of the termination. That is after the decision. But `termination-decision` precondition 3 requires the original to be obtained before deciding, and guarantee 5 forbids deciding on a copy. Confirmation 2 has Governance receive the original "once the case starts". Under B as worded the original arrives too late for the decision it is needed for, or the decision waits on its own announcement. B also sends a departure notice for a case that may end without any departure.

**What would change my mind (I could then live with B):** B amended so that:

1. Employment & separation sends the team a notice **at the start of the case**, after the member has been told the case has started (which keeps Product Team Management 15: the team never learns before the member);
2. the notice says only that a case under the TMLU procedures concerning the member has started and that the original is to be handed to Governance, never the grounds;
3. it is a distinct message from the departure notice (its own row, or row 331 widened with a separate clause), so that a case that ends without termination has produced no departure notice.

With those three, B and A carry the same fact at the same moment and differ only in the sender. I then have no objection to Employment & separation being the sender, and Governance sending no separate request. `request-original-tmlu` gains the same precondition under either: "the member has been told the case has started".

**For The Board (one line of position):** whether the member is told at the start of a termination case at all is The Board's to confirm. Both A and the amended B rest on it.

## Q-044: can live with A or B

- **A** (replace the citations with `mgmt.not-permitted.fact-identifies-a-person`): I can live with it. That code's meaning already covers "a group is too small to hide one" (`errors.md`, Risk & Compliance 7), so my round-1 concern (a live condition left with no code) is met. The apply would widen its "raised by" to `aggregate-people-risk-reporting`, `retention-risk-review` and `organizational-well-being-to-enterprise-risk-aggregate-people-risk`, and its handling to "merged or withheld, with the reason given to Enterprise risk". That is work the choice implies, not a condition of my consent.
- **B** (my Proposal, `mgmt.not-permitted.group-too-small-to-report`): still acceptable to me. I no longer prefer it over A, since A reuses a code with the same meaning.
- **C** (keep the code narrowed to "the size threshold is not set"): stand aside. I cannot show a precondition in my two capabilities that is untestable until the threshold is set: the merge-or-withhold step works with whatever threshold is published. The threshold stays P (open question 13).

## Q-104: the emitting operations and events (Talent acquisition)

For the Business Support Team's own hire, intake runs on the same operations as a Product Team's (`ontologies/management/tools/operations/new-hire-intake.yaml`):

| Outcome | Emitting operation | Event |
| --- | --- | --- |
| Approval at intake | `mgmt:operation/new-hire-intake/approve-hire` | `mgmt:event/new-hire-intake/hire-approved` |
| Decline on a published condition | `mgmt:operation/new-hire-intake/decline-hire` | `mgmt:event/new-hire-intake/hire-declined-on-condition` |
| The selected person's withdrawal | none today: the tool design lists `mgmt.withdrawn.selected-person-withdrew` with no operation to record it (open question 8 of the tool design) | none today |

The apply would add `bss:subdomain/membership-hiring` as a `to` on the first two operations' outputs, beside `pt:subdomain/membership-hiring`.

**Proposal (withdrawal, builds on `new-hire-intake.yaml` open question 8 and `bss-team-management`'s row):** a new command `mgmt:operation/new-hire-intake/record-withdrawal`, emitting `mgmt:event/new-hire-intake/selected-person-withdrew` to the handing-over team's Membership & hiring, carrying only that the selected person withdrew. To adopt it: the steward accepts a new operation in Talent acquisition; what the team does next stays its own (Product Team Management 2 returns it to selection). Until then the withdrawal part of the row has no emitter, and the apply should list it rather than choose one.

## Q-113: the first-day hand-back case

The selected person has been "taken on" when Talent acquisition emits `mgmt:event/new-hire-intake/employee-handed-back` (operation `hand-over-employee`, on the first day, after eligibility is verified; Human Resources 6). That is the event after which `record-hiring-ended` may run for the "taken on" case. A hire approved at intake is not yet taken on: the person may still withdraw before the first day. Which operation consumes `employee-handed-back` is `pt-management`'s.

## Q-126: note on `tech-talent-development`'s needs

Stand aside on every code. On the two positions that name me:

- **Member transfer handover for every agreed move the member consents to, to the team the member joins:** from Human Resources' side I can live with it. Human Resources 10 already has Advancement outcome intake receive every agreed move (exchanges, rebuilds and moves to the Management Team included), with the member's agreement and withdrawal before the move takes effect. That is all I need; who decides an exchange or a move to the Management Team is not mine.
- **Transfer candidate availability serving Product portfolio management:** stand aside (`mgmt-strategy-governance` and `pt-management`). Human Resources 10's consent rule applies whichever way it goes.

## Q-130: note on `pt-finance`'s need (`pt.undecided.profit-share-split-revision`)

Stand aside on every code. On what a revision after hand-over means for a bonus already in payroll: before payment, a correction replaces the allocation (`bonus-payout` guarantee 8, Product Team Finance 4). What is recorded for an allocation already taken into a pay run is open in `bonus-payout` (error row for `mgmt.withdrawn.bonus-allocation-withdrawn`). Whether a bonus already paid may be recovered from or set against later pay depends on wage-deduction law in the state where the employee works (and in Canada on provincial employment standards). That law is not in the RAG and the states are not listed. So it is evidence (E) and then policy content (P), not a team design choice, and `pt-finance`'s code should stay open until it is answered. I propose no rule.

## Cross-team conflicts

- **Q-036, option B against `termination-decision` precondition 3 and guarantee 5 and Confirmation 2** (`ontologies/management/knowledge-catalog/contracts/termination-decision.md`; `mgmt-strategy-governance`'s round-1 file, which names the same tension). It would change a specification's outcome (when the original is obtained relative to the decision) and the sender of three cross-team rows. It is not parked.

## Open questions and knock-on effects

- Q-104: no operation records a selected person's withdrawal (Proposal above).
- Q-130: state wage-deduction law for recovering a paid bonus is evidence still needed; the states are an open question.
- Files a choice would touch, beyond those in my round-1 file: `new-hire-intake.yaml` and `contracts/new-hire-intake.md` (Q-104 outputs to Business Support, and the withdrawal Proposal); `errors.md` (Q-044 under A, the "raised by" and handling of `fact-identifies-a-person`).
