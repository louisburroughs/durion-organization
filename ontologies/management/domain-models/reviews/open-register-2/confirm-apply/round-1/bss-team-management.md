---
id: mgmt:review/open-register-2-confirm-round-1-bss-team-management
status: draft
owner: bss-team-management
---

# Round 1: bss-team-management

This file answers the T items in [`../QUESTIONS.md`](../QUESTIONS.md) that name `bss-team-management`: Q-033, Q-051, Q-086 and Q-104. It also covers Q-014, Q-047, Q-126 and Q-130 as far as they touch Team Management codes. Before answering I checked the recorded decisions: Business Support, Management and Technical `decisions-steward-survey.md`, [`../../CONFIRMATIONS.md`](../../CONFIRMATIONS.md), [`../../FINAL-SET.md`](../../FINAL-SET.md) and [`../../BOARD-ANSWERS.md`](../../BOARD-ANSWERS.md). I give no policy content, no role answers and no personal data.

## Q-033: does the team keep a copy of a TMLU original it hands to Governance?

**Answer (Proposal): yes, for the Business Support Team's own members.** When `bss:operation/tmlu-record-keeping/hand-over-tmlu-original` passes the original to Governance, the team keeps a copy in its own TMLU records in Responsibilities & TMLUs.

- **What it builds on:**
  - Confirmation 2 (CONFIRMATIONS row 2; Business Support `decisions-steward-survey.md` line 319). Each team keeps its own originals, and Business Support follows the same rule as the other teams.
  - Technical `decisions-steward-survey.md`, Team Management 10 (line 140): "the team keeps a copy".
  - Management mgmt2-065, read in FINAL-SET line 71: the copy stays in the Management Team's Responsibilities & TMLUs.
  - Board answer 10.

  Keeping a copy brings all three non-Product teams into line. The team still needs the record while the case runs, for example for the facts that `read-commitment-facts` gives and for the handover of the member's responsibilities.
- **Exact changes, if adopted:**
  - Contract `ontologies/business-support/knowledge-catalog/contracts/tmlu-record-keeping.md`, guarantee 10: add "The team keeps a copy of the original in its own TMLU records; the copy's content stays in the team (guarantee 2)."
  - Same contract, outputs: add the row "A copy of the original, kept in the team's TMLU records", to Responsibilities & TMLUs, personal data yes.
  - Same contract, open question 7: mark it settled.
  - Tool design `tmlu-record-keeping.yaml`, operation `hand-over-tmlu-original`: add the same output and remove the copy question from `open_note`.
  - Policy `business-support-team-keeps-its-own-tmlu-records.md`: close open question 1.
  - Graph `bss:journey/unfulfilled-commitment-resolution`, stage 5 `gap`: delete the clause "whether a copy stays with the team is not decided".
  - No new error code.
- **Still open, not answered here:**
  - How long the copy is kept and when it is disposed of. That is policy content (P) for Records management & retention (`bss-data-management-security`).
  - What happens to the original after the case. That is Management's code `mgmt.undecided.original-tmlu-after-case`.
- **What would change my mind:** a decision by Governance (`mgmt-strategy-governance`) that the original must be the only record once a termination case starts. I know of none.
- **Needs agreement from:** `mgmt-strategy-governance` (its side receives the original only; the copy does not affect it). `pt-management` answers the same question for Product Teams.

**Related item that is not mine (Q-036):** my operation takes its input from `mgmt:subdomain/employment-separation`, as a draft. If Governance is named instead as the side that tells the team a termination case has started, I will change only the input's `from` and the context-map row. I need `mgmt-human-resources` and `mgmt-strategy-governance` to name the sender.

## Q-051: Business Support `consumes` rows needing an operation

I answer only for the rows into my subdomain, Consensus decisions & escalation.

**Answer (Proposal):**
- `mgmt:event/code-of-conduct-stewardship/code-in-force-for-business-support` and `mgmt:event/conflict-of-interest-rule-setting/rule-in-force-for-business-support` are both consumed by `bss:operation/consensus-decision-making/request-team-decision`, with `counterpart: "mgmt:subdomain/governance"`. The cross-domain contract is `mgmt:catalog/contract/governance-to-bss-consensus-decisions-escalation-code-of-conduct-and-conflict-of-interest-rule`.
- **Why this operation:**
  - `request-team-decision` is where the team puts a matter to itself and where a personal stake is raised (`bss.undecided.own-personal-stake-in-decision`). Strategy & Governance 3 says the deciding team applies the check itself.
  - The contract `consensus-decision-making.md` already lists "The code of conduct and the conflict-of-interest rule" as an input from Governance.
  - Board answer 9 says every team uses one conflict-of-interest shape until Governance's rule exists.
- **Exact changes:**
  - In `ontologies/business-support/tools/operations/consensus-decision-making.yaml`, replace `events: []` with two entries, `direction: consumes`, with the facts "The code of conduct in force" and "The conflict-of-interest rule in force", `personal_data: false`, and the contract and counterpart named above.
  - Add a conditional input of the same two facts to `request-team-decision`, from `mgmt:subdomain/governance`.
  - Reword the first `open_questions` entry, which says no event is written.
- **Alternative I considered:** a separate read operation, like the Technical Team's `read-conduct-code-and-rule`. I did not choose it because Business Support has no conduct-application capability, and adding one would be a new capability that no decision names.
- **Rest of Q-051, not mine:**
  - `tmlu-procedures-in-force`: its counterpart is `bss:subdomain/tmlu-facilitation`, which belongs to `bss-coaching-advice`. If Governance also tells the team's own Responsibilities & TMLUs directly, as Technical Team Management 10 says for the Technical Team, I ask for a second event to `bss:subdomain/responsibilities-tmlus`. Its consumer would then be `bss:operation/tmlu-negotiation/record-negotiation-concluded`. That needs `mgmt-strategy-governance` first.
  - `limits-set`, `service-agreement-changed`, `frameworks-published-for-training` and the People Enablement request rows: I stand aside.

## Q-086: what comes back from the board, and does it bind the team?

**Answer:**
- **The return flow (Proposal, my side):** draw a row from Governance (Management Team) to Consensus decisions & escalation (Business Support Team) carrying "The board's answer on a matter the team could not agree, returned through Governance". It goes in both context maps, with the pattern "Into Business Support".
  - This mirrors the outward route of Confirmation 6 (CONFIRMATIONS row 6).
  - `bss:operation/consensus-decision-making/record-consensus-outcome` would record the answer as a new outcome kind, "the board's answer", kept apart from "What the team decided" so that it is never recorded as the team's consensus.
  - The escalation contract `escalation-to-management-team.md` would gain the matching input.
- **Whether the answer binds (my position, not my decision):**
  - I hold that the board's answer settles the matter for the team.
  - No later step exists. FINAL-SET tech-066 and pt-116 rule out a second escalation and leave the status quo standing until The Board answers. The board sits above the Management Team, whose direction already binds on a reserved matter (Strategy & Governance 6).
  - Whether a board answer binds is a question of reserved authority, so it belongs to `mgmt-strategy-governance`. If that agent cannot give it from the record, it is a **B** item for The Board.
- **What would change my mind:** a Governance answer that the board gives direction only. In that case my side would record "direction", the status quo would stand, and I would ask what then ends the matter, because nothing after the board is recorded.
- **Needs agreement from:** `mgmt-strategy-governance`. Consistency with `pt-management` and `tech-team-management` (Q-087) is needed so that all three teams use one return flow.
- **No personal data:** the answer goes back as an answer on the matter. The members' positions sent out with the escalation are not repeated in the return.

## Q-104: own hire approval, decline or withdrawal coming back

**Answer: draw a row. Do not read the first-day row as covering it.**
- **New row:** "Talent acquisition | The outcome of a hire the team handed over: approval at intake, a decline, or the selected person's withdrawal, to Membership & hiring | Into Business Support". It goes in both maps: Business Support `context-map.md` near line 393, and Management `context-map.md` near line 406.
- **Why:**
  - The existing row (Business Support line 393, Management line 406) carries "The hire handed over on the first day". A decline or a withdrawal never reaches a first day, so reading that row as covering them would change its meaning.
  - The Product Team's equivalent is already two-way (Management `context-map.md` line 295: "hires the team has selected back, approved at intake against those conditions only").
- **Knock-on effects:**
  - Retire `bss.undecided.own-hire-handover-message`, with replacement "none (row drawn)".
  - In `hiring-under-corporate-procedures.yaml`, `record-hire-outcome` stops citing that code and takes its input from `mgmt:subdomain/talent-acquisition` on this row.
  - Settle open question 1 of the contract `hiring-under-corporate-procedures.md`.
- **Needs agreement from:** `mgmt-human-resources` (Talent acquisition is the sending side and must name the emitting operation and event). The `context-map-cartographer` draws the row.

## Q-014, Q-047, Q-126, Q-130 (codes in my domain)

**Stand aside.** None of these items covers a Team Management code:
- Q-014 covers `mgmt.undecided.personal-stake-in-decision` and the Technical code.
- Q-047 covers Management codes, Q-126 Technical codes and Q-130 Product Team codes.

Two notes:
- My parallel code `bss.undecided.own-personal-stake-in-decision` (raised by `consensus-decision-making` and Business Support `profit-share-allocation`) depends on the same side question parked by Confirmation 19 ("does every member have a stake in a profit-share split"). It should be retired or kept together with the Management code, whatever answer Q-014 gets.
- The ten doubtful Team Management codes I kept open are listed in my step 2 notes ([`../bss-team-management.md`](../bss-team-management.md), "Point 16"). No item in this register covers them, and I do not reopen them here.

## Not in this round

Q-125 is a **B** item, but it names this agent for the same operation in Business Support. When it reaches The Board, my position is to keep `bss:operation/tmlu-record-keeping/hand-over-tmlu-original` as a draft Proposal, the same as `tech-team-management`.
