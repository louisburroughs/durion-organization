# Approval round 7: tool designs

The method is in [`BRIEF.md`](BRIEF.md) (The Board, 16 December 2026): approval covers only the operations and events a decision settles; mode, provider and realization stay proposals; a tool design's steward is its capability entry's; each home domain's agent reviews its own tool designs, an event that crosses to another domain also goes to the other side's agent, and Data Management & Security reviews the personal-data and AI-agent flags; the template and the method stay a Technical Team proposal, not an approved standard. Nothing is implemented, built or bought by this round.

**Scope:** 695 tool designs (`ontologies/<team>/tools/operations/*.yaml`) with 3,010 operations and 752 events, and the assembled `permissions.yaml`, `access-capabilities.yaml` and `lexicon.yaml` of each team.

## Step 1a: review

The 29 domain agents' lists were split into 44 parts of at most 24 tool designs (`lists/`), and the flag review into 14 lists (`lists/flags-*.md`). Each part wrote its findings as it went (`findings/`). Every tool design was read against its accepted contract and the error vocabularies; a script's pre-check named the cited terms and codes that are not decided.

| Kind | Findings |
| --- | --- |
| 1, proposed operation or event | 2,944 |
| 2, contradiction or stale reference | 269 |
| 3, header or out-of-date text | 720 |
| 4, wording | 61 |
| 5, personal-data flag | 33 |
| 6, AI-agent value | 12 |

The counts are a script's reading of the Kind column; about a hundred rows in a few files use another layout and were read at the apply.

## Step 1b: team consent

All 29 domain agents answered in two rounds ([`CONSENT.md`](CONSENT.md), `consent/`). No objection was left, and no facilitation or escalation was needed. The reviewers had not all read the brief the same way, so one reading was settled for every domain:

- **A1, A2 (strict).** An operation that cites a draft error code, or an accepted code on an error row its contract marks *Proposed*, is proposed.
- **A3 (middle reading).** `open: true` always means proposed. Where the open point is not the operation's own, it moves to the file's `open_questions`, `open` becomes `false`, and the operation is decided if nothing else stands against it. A figure still to be set, or evidence the operation rests on, is the operation's own point.
- **A4.** `open: true` becomes `open: false` where the note names only settled points, citing the decision.
- **A5.** A contract row whose only *Proposed* part is its personal-data cell does not make an operation or event proposed; the flag stays a proposal.
- **A6 (strict).** An operation that cites a term or uses a row that is *Proposed* in part is proposed, and its note names the part.
- **A7.** An event is decided by its own contract row. An event whose id the contract marks *Proposed* is proposed.
- **A8 (flags).** A decided contract cell: the mark follows it. A conditional cell: `true`, as a proposal. The same fact marked two ways in one file: `true`. A bare open cell: no flag. A decided "no" that a neighbouring contract contradicts: open, no fix.
- **A9.** Rule 8 of the runtime-access policy reaches every unattended operation, so `on_behalf_of` is `required` unless a rule 9 exception is recorded. Whether the field names a role or a person is parked in the Technical domain map.

The 38 points between agents (Part B) were consented, corrected or left open as `CONSENT.md` records. Among them: the two approve operations their own files mark "to be removed" are removed (the tool check does not require an approve operation); the hand-over of a team's budget from expense advice is removed (round 6: the team carries its own budget line); the marketing disclosure-gate code five operations still cited is retired.

## Step 2: Governance

The six Management agents agreed for Governance, with no objection (`governance/`).

## Step 3: The Board

The Board confirmed the round on 16 December 2026 and chose the recommended option on every point:

- **Tool designs:** all 695 accepted, covering their decided operations and events only; the others are marked proposed and stay proposals; the agents' findings are applied with the consent rounds' changes; the two approve operations are removed.
- **The reading rules A1 to A8:** confirmed as the agents settled them.
- **A9:** confirmed: every unattended operation needs a person it acts for, unless an exception is recorded.
- **Hand-written descriptions** in `permissions.yaml` and `access-capabilities.yaml`: the wrong ones found are fixed, the rest stay, and the status follows. They were not read in full.
- **Unattended billing operations** (issue invoice, record payment collection, chargeback response, credit or refund; Shared Operations 15, conflict 15): left open. The four values stay proposals, and the reach of the rule is an open question for Finance & Investor Relations and Shared Operations.
- **AI agents and the content of a TMLU** (C-04, K-09): left open beyond what the two decisions state. The operations that turn on it stay proposed, and the reach of the rule is an open question for the four Team Management domains and Data Management & Security.
- **Personal-data cells of accepted contracts that the flag review doubts** (the employee's team on the payroll, role and team on advancement, engagement signals, members' commitments): the tool design follows the accepted contract cell, and the four cells go to the later-work list.
- **A venture's funding envelope** (two accepted contracts differ): left open, later work for Strategy & Governance and Finance & Investor Relations.

## Step 4: apply

Each domain agent applies every findings row on its own tool designs, from its own review, the other side's and the flag review, with the changes in [`apply/CHANGES.md`](apply/CHANGES.md); the worklists are in `apply/`. Each part lists the operations and events that are proposed after the apply (`apply/marks/`) and notes changes to other files (`apply/notes/`). A script then sets the fields.
