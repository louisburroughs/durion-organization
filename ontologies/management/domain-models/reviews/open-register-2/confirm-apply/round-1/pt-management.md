---
id: mgmt:review/open-register-2-confirm-round-1-pt-management
status: draft
owner: pt-management
---

# Round 1, `pt-management` (Product Team, Management domain)

This file covers the Product Team's Management domain only: Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs and Project management. Before answering I read [`../ROUND-1.md`](../ROUND-1.md), [`../QUESTIONS.md`](../QUESTIONS.md), [`../stage3-product-team.md`](../stage3-product-team.md), this agent's step 2 notes ([`../pt-management.md`](../pt-management.md)), the notes of `mgmt-strategy-governance`, `bss-coaching-advice` and `bss-people-enablement`, [`../../CONFIRMATIONS.md`](../../CONFIRMATIONS.md), and the four teams' `decisions-steward-survey.md`.

The items that name this agent are Q-030, Q-033, Q-038, Q-045, Q-046, Q-048, Q-086, Q-087, Q-103, Q-112 and Q-113. The brief also asks about Q-014, Q-047, Q-126 and Q-130 where they cover codes in this domain.

Where an answer touches another domain, it is marked "needs agreement from `<agent>`". Names marked **Proposal** are draft names under Confirmation 17. No figures, periods, limits or rule text are given.

## Items naming this agent

### Q-030: does Governance's direction on an unagreed risk treatment bind a Product Team, and on which row?

**Answer** (a reading of two recorded decisions):

- **Binding.** Strategy & Governance other 18 (Management `decisions-steward-survey.md`, line 119) sends a treatment that is not agreed to Governance, "which gives direction". It makes two exceptions: a treatment that meets a legal obligation binds, and a risk above appetite is never accepted. Strategy & Governance 6 (line 107) uses the same shape for every escalated matter: direction that returns the matter to the team, binding only on a reserved matter. The risk appetite is in the board's reserved set (Strategy & Governance 1, line 102). Read together, Governance's direction on a treatment **returns the matter to the team**. It binds only:
  - where a legal obligation applies; or
  - where accepting the risk would put it above the board-approved appetite.

  In every other case the team must then agree the treatment itself, by consensus.
- **Rows.** No new row is needed:
  - The disagreement starts on the Project management row "The team's one approved risk report per cycle …; risk insight back" (Product Team `context-map.md`, line 275).
  - It goes to Governance on "Consensus decisions & escalation | limits, contract signature, escalations" (line 240). Strategy & Governance 7 puts a service complaint between teams on the same route.
  - Governance's answer comes back on "The outcome of an escalation, as direction, and notice that the matter has stalled" (line 258).

**What would change my mind:** Governance recording that a treatment direction is a reserved matter in itself.

**Needs agreement from:** `mgmt-strategy-governance` and `mgmt-risk-compliance`, which own the reading of their own rows.

### Q-033: does the team keep a copy when an original TMLU goes to Governance?

**Answer, Proposal:** yes. The Product Team keeps a copy in `pt:capability/tmlu-record-keeping` when it hands the original to Governance.

- **Content.** The copy is marked as a copy. The record shows the fact and date of the hand-over (the output "the fact of the hand-over" already exists in the contract). The copy is never sent anywhere else.
- **Grounds.**
  - Confirmation 2 says each team keeps its own originals. It does not take the team's record of its own commitments away.
  - The team still needs the copy for responsibility allocation and cover while the case runs.
  - The design is the same as the Management Team's and as Technical Team Management 10 ("custody of an original passes to Governance only when a termination case opens, and the team keeps a copy"; Technical `decisions-steward-survey.md`, line 140).
- **Retention and disposal** follow Records management & retention's rules. That is policy content, not given here.
- **What changes in my files:** guarantee 9 of `contracts/tmlu-record-keeping.md` and the output of `hand-over-tmlu-original`.

**Needs agreement from:** `mgmt-strategy-governance`, for point 6 of `mgmt:policy/tmlu-procedures-and-originals-sit-in-governance`.

### Q-038: the typed edge from `pt:capability/tmlu-record-keeping` to Governance's termination-case capability

**Answer, Proposal:** `pt:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship`.

- **Props:**
  - `basis: "open-register-2 CONFIRMATIONS.md (2)"`
  - `note: "Only for an original handed to Governance when a termination case starts (pt:operation/tmlu-record-keeping/hand-over-tmlu-original, then mgmt:operation/tmlu-procedure-stewardship/record-original-custody)."`
- **Why this capability.** Governance's side is `tmlu-procedure-stewardship`, not `mgmt:capability/termination-decision`:
  - stages 2 and 3 of `mgmt:journey/termination-tmlu-custody` use it;
  - `record-original-custody` receives the original;
  - `termination-decision` is `part_of` Employment & separation, not Governance.
- **Why `precedes`, not `requires`.** `requires` (from Governance's capability) would claim the whole stewardship capability needs the team's record keeping first. It does not: setting the procedures needs none.

**Needs agreement from:** `mgmt-strategy-governance`, which names its own capability.

### Q-045: retire `pt.undecided.persistent-deadlock-criteria`?

**Answer:** retire it, once `bss-coaching-advice`'s four citations go. There is no replacement code.

- **Basis.** Strategy & Governance 7: any member may escalate once consensus facilitation has failed. No other criterion is a condition of escalation.
- **Where facilitation was not tried,** `pt.not-ready.consensus-facilitation-not-tried` already covers it, for every matter.
- **Business Support's own rows agree.** Business Support retired its own `bss.undecided.own-persistent-deadlock-criteria` on the same reading: "No criteria for a persistent deadlock are needed before escalation" (`bss-team-management` notes, line 15; Conflict 4, Coaching & Advice 1).
- **The two Business Support contracts** (`consensus-facilitation`, `escalation-readiness-guidance`) would say the same in their open question 1: nothing is required beyond the decided route.
- **Domain map open question 2** (pt2-067, kind P): whatever criteria remain stay parked there as policy content. An undecided code raised by an operation should not stand in for policy content.

**What would change my mind:** a recorded decision that makes some criterion beyond failed facilitation a condition of escalation. Even then the gap would be policy content, held as a P item, not a `pt.` code raised in Business Support's operations.

**Management code** (`mgmt.undecided.persistent-deadlock-criteria`): its owners are `mgmt-team-management` and `tech-team-management`. I stand aside on it, but the same reading applies.

### Q-046: `pt.undecided.escalation-without-failed-consensus`

**Answer:** retire it. As the owning agent I confirm the match with Strategy & Governance 7 ("a reserved matter is referred, not escalated").

- **Replacement for the row in** `contracts/deadlock-escalation.md` and `tools/operations/deadlock-escalation.yaml` (`propose-escalation` and `hand-over-escalation`):
  - for a reserved matter: the existing `pt.not-permitted.matter-reserved-outside-team`, next step "take it to where it is reserved (referred, not escalated)";
  - for any other matter without a failed consensus: the existing `pt.not-ready.consensus-facilitation-not-tried`.
- **Knock-on effects:** the entry's open question 8 and the contract's open question 8 are settled.
- **Not this domain's:** the stage 6 gap of `bss:journey/compliant-path-design` is Business Support's graph text. Needs agreement from `bss-legal`.

### Q-048: the edge from `leave-administration` to `long-absence-cover`

**Answer** (Product Team half only):

- **The change:**
  - remove `mgmt:capability/leave-administration` `precedes` `pt:capability/long-absence-cover` (Management graph, line 31919);
  - add `pt:capability/long-absence-cover` `requires` `mgmt:capability/leave-administration`, with `basis: "Management steward survey, Human Resources 16"`.
- **Why.** Human Resources 16 has Payroll & benefits tell the team the fact of a long absence at its start. Precondition 1 of `contracts/long-absence-cover.md` rests on that fact, and `pt.not-ready.long-absence-not-known` is raised without it.
- **Why not `triggers`.** Starting leave administration does not always start cover; a short leave starts none.
- **Condition.** The edge holds only if `mgmt-human-resources` confirms that `leave-administration` is the Payroll & benefits capability that sends the fact. Precondition 1 says the sender is for that agent to name.

**Stand aside:** `responsibility-deputy-cover` is the Management Team's own capability.

**Needs agreement from:** `mgmt-human-resources`.

### Q-086: what comes back from the board, and does its answer bind the team?

**Answer** (Product Team side):

- **What comes back.** The board's answer returns through Governance on the existing row "Consensus decisions & escalation | The outcome of an escalation, as direction, and notice that the matter has stalled" (line 258), widened to "…, and the board's answer on a matter put to it". No new row is needed.
- **On the Product Team side,** `pt:operation/deadlock-escalation/record-escalation-outcome` records it as the team's decision record of the matter.

**Proposal, on binding:** the board's answer binds the team on that matter.

- It is the last step of the route in Confirmation 6. If it only returned direction, the route would have no end for a team that still cannot agree.
- Principle 10 forbids a tie-breaker inside the team, not outside it.

Whether it binds is a question of reserved authority, so it is for `mgmt-strategy-governance` and The Board, not this domain.

**What would change my mind:** Governance recording that the board, too, gives only direction on a non-reserved matter. The Product Team would then need a recorded end state for a matter still unagreed after the board, for example that the status quo stands. That is a decision for The Board, not one I would make.

**Needs agreement from:** `mgmt-strategy-governance`, and the context-map row change from `context-map-cartographer`.

### Q-087: who holds the step "refer an unresolved matter to The Board"?

**Answer:** both, split by Confirmation 6 ("through Governance, which puts the matter to the board").

- **Product Team side (Proposal):** hand the unresolved matter to Governance. New operation in `deadlock-escalation.yaml`:
  - **Operation:** `pt:operation/deadlock-escalation/hand-over-unresolved-matter` (command).
  - **Inputs:**
    - the escalation outcome already recorded;
    - the team's record that it still cannot agree;
    - each member's position (personal data: names members).
  - **Output:** to `mgmt:subdomain/governance`.
  - **Event emitted:** `pt:event/deadlock-escalation/unresolved-matter-handed-over`, on the existing row at line 284 ("A matter the team still cannot agree … put to the board through Governance").
  - **Errors:**
    - `pt.not-ready.consensus-facilitation-not-tried`, when facilitation was not tried;
    - a code for "no escalation outcome recorded yet", whose name is for the steward (none exists).
  - **Callers:** the caller is a role, which stays a role question (Management open question 13); `ai_agent: none`.
- **Governance side:** putting the matter to the board is Governance's step, with an operation that `mgmt-strategy-governance` names.
- **Technical Team:** its direct referral (`record-board-referral`, guarantee 10 and open question 9 of `escalation-to-management.md`) is for `tech-team-management` to reword the same way.

**Needs agreement from:** `mgmt-strategy-governance` and `tech-team-management`.

### Q-103: retire `pt.undecided.facilitation-request-route-not-agreed` and `bss.undecided.consensus-facilitation-for-team-without-link`?

- **Product Team code: already settled.** It was retired with no replacement on the basis of Product Team Management 11 and Confirmation 16 (`stage3-product-team.md`, Applied 1, "With no replacement"). This agent asked for the retirement (`pt-management.md`, Error codes needed).
- **Business Support code:** the Product Team row now exists in both maps, so from this side the condition it names cannot arise, and I have no objection to retiring it. It is `bss-coaching-advice`'s code, and The Board confirmed it stays (point 14 A), so retiring it is a Board confirmation, not mine.

### Q-112: is a team's request for training or screening an event the Product Team emits, or an input with no event?

**Answer: an event the Product Team emits.**

- **Why.** People Enablement 1 (Business Support `decisions-steward-survey.md`, line 121) sends a team's screening request straight to Candidate screening support. That makes it a message crossing between teams, and only agreed messages cross. It should be designed the same way as this capability's `selected-hire-handed-over`.
- **Proposal, in `ontologies/product-team/tools/operations/member-selection-and-hiring.yaml`:**

  | Operation | Event emitted | Output to |
  | --- | --- | --- |
  | `pt:operation/member-selection-and-hiring/request-screening` | `pt:event/member-selection-and-hiring/screening-requested` | `bss:subdomain/candidate-screening-support` |
  | `pt:operation/member-selection-and-hiring/request-training` | `pt:event/member-selection-and-hiring/training-requested` | People-practice training (`bss-people-enablement`'s subdomain) |

  - The open question "Asking for screening or training is not an operation here" is closed.
  - Both operations name the existing cross-domain contracts.
- **Business Support then renames** its two `consumes` ids to these. The current `pt:event/preliminary-candidate-screening/…` and `pt:event/hiring-and-interviewing-training/…` ids name no Product Team capability.
- **Not decided here:** whether a screening request needs the team's consensus or the vacancy's consensus covers it. That is a design point for the specification, not given here.

**Needs agreement from:** `bss-people-enablement`.

### Q-113: which Product Team operation tells Candidate screening support that a hiring has ended?

**Answer, Proposal:** a new command, `pt:operation/member-selection-and-hiring/record-hiring-ended`, emitting `pt:event/member-selection-and-hiring/hiring-ended` to `bss:subdomain/candidate-screening-support`.

- **Content:** the vacancy only; no personal data about the candidates.
- **When it runs:**
  - (a) when the hire is handed back on the first day (`mgmt:event/new-hire-intake/employee-handed-back`, which is already consumed by `new-member-onboarding/record-member-arrival`). It must not run at `hand-over-selected-hire`: a decline at intake or a withdrawal returns the hiring to selection (Product Team Management 2), so the other candidates are not yet non-hires;
  - (b) when the team gives up the vacancy by consensus, once contract open question 8 of `member-selection-and-hiring` allows that.
- **Business Support** replaces `pt:event/non-hire-record-disposal/end-of-hiring` with this id.
- **Knock-on effects:** contract open question 7's "no operation tells Business Support" is closed. The start of the retention period is Records management & retention's rule.

**Needs agreement from:** `bss-people-enablement`, and `mgmt-human-resources` for the use of its hand-back event.

## Items covering codes (Q-014, Q-047, Q-126, Q-130)

### Q-014: stand aside

`mgmt.undecided.personal-stake-in-decision` is a Management code. This domain already retired its own `pt.` counterpart, replaced by `pt.not-permitted.member-with-stake-stands-aside`.

For the owners, one piece of information: Product Team Management other 18 (Product Team `decisions-steward-survey.md`, line 93) already says that "a decision every decider shares in, such as a bonus allocation, goes ahead with every stake declared". That answers Confirmation 19's parked side question for Product Teams. Whether it reaches the Management Team's profit-share split is for its owners.

### Q-047: stand aside

All the codes are Management codes.

### Q-126: stand aside

All the codes are Technical codes.

### Q-130: this domain's doubtful codes

| Code | Position |
| --- | --- |
| `pt.undecided.work-plan-approval-by-members` | **Answer:** retire. Shared Operations other 18 (Management `decisions-steward-survey.md`, line 99) is asked about Product Teams. A plan that binds the team needs the team's consensus; a match that changes one member's commitments needs that member's agreement. Where a row is needed, the replacement is a not-ready code for a plan the team has not agreed (**Proposal** name `pt.not-ready.work-plan-not-agreed-by-team`). What would change my mind: `pt-product-development` reading the work plan as routine internal work under Strategy & Governance other 19. |
| `pt.undecided.membership-return-point` | Keep. Strategy & Governance 12 says only "until the team can reach consensus", not on what showing or at what point. |
| `pt.undecided.tmlu-procedures-undefined` | Keep. Strategy & Governance 4 has interim procedures issued, but their content is Governance's and not recorded (P). |
| `pt.undecided.tmlu-review-conduct-not-defined` | Keep. Part of it is Confirmation 19's parked side question. |
| `pt.undecided.known-stakes-not-defined` | Keep. These are the content of Governance's conflict-of-interest rule (P). |
| `pt.undecided.undeclared-or-late-stake` | Keep. Management Team Management 10 gives the shape, but not what follows a late stake. |
| `pt.undecided.hand-back-on-return-not-defined` | Keep. No decision settles it. |
| `pt.undecided.budget-input-from-matching` | Keep. No decision settles it. |
| `pt.undecided.trade-off-budget-effect-handover` | Keep. No decision settles it. |
| `pt.undecided.removal-referral-not-agreed` | Keep. No decision settles it. |
| `pt.undecided.planned-work-handover-not-agreed` | Keep. No decision settles it. |
| `pt.undecided.action-pending-emergency-declaration` | Keep. No decision settles it. |
| `pt.undecided.security-incident-referral-route` | Keep. This is the rejected match: Product Development 2 does not name who refers. |

## Cross-team conflicts

- **Q-045, with `bss-coaching-advice`.** The disagreement stands until that agent answers. The repository evidence (Business Support's own retired code) favours retiring.
  - What its answer would change: a specification's outcome (whether an escalation can be held for want of criteria).
- **Q-086, with `mgmt-strategy-governance`.** Whether the board's answer binds the team.
  - What its answer would change: a specification's outcome (the end state of `deadlock-escalation`).
