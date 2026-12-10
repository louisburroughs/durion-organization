---
id: mgmt:review/open-register-2-confirm-round-2-bss-team-management
status: draft
owner: bss-team-management
---

# Round 2: bss-team-management

This file responds to the items [`../ROUND-2.md`](../ROUND-2.md) lists for `bss-team-management`: Q-014, Q-033, Q-038, Q-047, Q-051, Q-086, Q-104, Q-126 and Q-130. My round-1 answers are in [`../round-1/bss-team-management.md`](../round-1/bss-team-management.md). I answer only for Team Management (Consensus decisions & escalation, Membership & hiring, Responsibilities & TMLUs). I give no policy content and no personal data.

**No objections.**

| Item | Status in collation | Response |
| --- | --- | --- |
| Q-014 | Not a team question | Stand aside |
| Q-033 | Agreed | Can live with |
| Q-038 | Agreed | Can live with |
| Q-047 | Agreed | Stand aside |
| Q-051 | Differ | Can live with A or B |
| Q-086 | Differ | Can live with A, B or D; stand aside on C |
| Q-104 | Agreed | Can live with |
| Q-126 | Agreed | Stand aside |
| Q-130 | Agreed | Stand aside |

## Q-014: stand aside

**Stand aside.** This item is for The Board, so I do not answer it.

- **One line of position:** `bss.undecided.own-personal-stake-in-decision` (raised by `consensus-decision-making` and Business Support `profit-share-allocation`) should be kept or retired together with `mgmt.undecided.personal-stake-in-decision`, whatever The Board answers on the side question Confirmation 19 parked.

## Q-033: can live with

**Can live with** the candidate wording: the member's team keeps a copy of a TMLU original it hands to Governance, in every team, and Governance holds only the original.

- **The three wording differences:** they can all be true together, so I can live with merging them. For Business Support the copy is:
  - kept in the team's own TMLU records in Responsibilities & TMLUs (my wording);
  - marked as a copy, with the fact and date of the hand-over recorded (`mgmt-strategy-governance`, `pt-management`);
  - never sent elsewhere (`pt-management`). This matches guarantee 2 of `bss:catalog/contract/tmlu-record-keeping`: the content stays in the team.
- **`mgmt-human-resources`'s two conditions:** I can live with both. A termination case never rests on a copy, and a copy is never offered in place of the original. Neither changes my side.
- How long the copy is kept stays policy content for Records management & retention (P; For The Board).

## Q-038: can live with

**Can live with** the candidate wording. The target is `mgmt:capability/tmlu-procedure-stewardship` (operation `record-original-custody`), not `termination-decision`.

- **The Business Support counterpart:** `mgmt-strategy-governance` names this agent for the same edge. I can live with the matching edge in the Business Support graph: `bss:capability/tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship`. It is limited to an original handed to Governance when a termination case starts, from `bss:operation/tmlu-record-keeping/hand-over-tmlu-original`.
- **Props:** I can live with either props text. I ask only that the Product Team, Business Support and Technical edges use the same one, so that the three teams' edges read alike.
- **Sender:** the sender named in the condition depends on Q-036, which is not mine. On my side only the input's `from` changes.

## Q-047: stand aside

**Stand aside.** None of these codes is a Team Management code.

## Q-051: can live with A or B

**Can live with A or B.** The point that differs is how Governance's TMLU procedures reach Business Support's own Responsibilities & TMLUs, as well as TMLU facilitation.

- **Option B (`mgmt-strategy-governance`):** one event with a second consumer, and a cross-domain contract on row 339 for Responsibilities & TMLUs. B meets the need behind my option A, which was conditional on Governance telling the team directly. A second event with the same fact is not needed.
- **My choice of consumer under B:** B leaves the choice of operation to me. I name `bss:operation/tmlu-negotiation/record-negotiation-opened`, not `record-negotiation-concluded` as I said in round 1.
  - That is the operation that raises `bss.undecided.own-tmlu-procedures-not-available`.
  - The contract `tmlu-negotiation.md` says "no row brings them to the team".
  - With the new contract, that code can then be reviewed for retirement.
- **The agreed parts:** I can live with the rest of the common ground. That includes (1), Governance's code-of-conduct and conflict-of-interest events consumed by `bss:operation/consensus-decision-making/request-team-decision`, which is my round-1 Proposal and which `mgmt-strategy-governance` accepts. I stand aside on (3), (4) and (5).

## Q-086: can live with A, B or D; stand aside on C

**Can live with A, B or D** for the return flow, and **stand aside on C**.

- **Options A, B and D:** they differ only in whether the return is a new row or the outward row made two-way. For Business Support I can live with:
  - A, a new row from Governance to Consensus decisions & escalation; or
  - B and D's form, the outward row (Business Support `context-map.md` line 394) made two-way: "...; the board's answer back through Governance".
- **My one condition, on my side:** under any option, `bss:operation/consensus-decision-making/record-consensus-outcome` records the board's answer as its own outcome kind, "the board's answer", never as "What the team decided". The escalation contract `escalation-to-management-team.md` gains the matching input. All four responders already share this common ground.
- **Option C:** it is the Product Team's own record, so I stand aside on it.
- **One return flow:** I ask that the three teams take one form, whichever it is.
- **Whether the answer binds:** this stays for The Board. One line of position: I hold that the board's answer settles the matter for the team, because no step after the board is recorded.

## Q-104: can live with

**Can live with** the candidate wording. It is my round-1 answer.

- **The row:** draw "Talent acquisition | The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, to Membership & hiring | Into Business Support" in both maps. Do not read the first-day row as covering it.
- **Still needed:** `mgmt-human-resources` must name the emitting operation and event on the Talent acquisition side.

## Q-126, Q-130: stand aside

**Stand aside.** None of these is a Team Management code.
