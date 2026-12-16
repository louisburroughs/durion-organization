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

**Done.** All 44 worklists were applied to the tool designs. Three operations were removed (the two approve operations and the hand-over of a team's budget), with the events that named them; a few consumes entries were added where the consent settled them. Sixteen unattended operations now carry `on_behalf_of: required`. A script then set, on every file: `status: accepted`, `version: 1.0.0`, the capability entry's steward, `decision` naming the Management domain map row of 16 December 2026, a header comment saying what the approval covers, and `proposed: true` with a `proposed_note` on each operation and event the home agent listed.

| | All | Proposed | Decided |
| --- | --- | --- | --- |
| Operations | 3,007 | 2,783 | 224 |
| Events | 758 | 239 | 519 |

In 537 of the 695 tool designs every operation is proposed. A script's pre-check of the cited terms and codes found no operation the agents had left decided against the one reading. Ten event entries were marked proposed to match their other side ([`apply/RECONCILE.md`](apply/RECONCILE.md)).

`scripts/tool_models.py` now allows `decision` on a file and `proposed` and `proposed_note` on an operation and an event. `scripts/generate_tools.py` gives the assembled files the status of the team's operations files; the three files of each team were regenerated and are `accepted`.

The changes the apply noted for other files are in `apply/FOLLOW-UP-<team>.md`. Carried out: 23 hand-written permission descriptions and 12 access-bundle descriptions corrected as the notes gave them, the People-practice trainer removed from the satisfaction-result bundle (People Enablement 6), and four error codes retired that no contract, specification or tool design cites any more (the marketing disclosure-gate code; requirements definition at contract drafting; the agent-tooling validation route; observation evidence attribution). Parked: the difference on delegated limit values (Business Support domain map), whether `on_behalf_of` names a role or a person (Technical domain map), and The Board's three open points (Management domain map, open question 18).

All ten checks pass, with `export_rdf.py`, `catalog_models.py` and `tool_models.py`.

## Later work

Approval leaves these open; none blocks it.

- **The proposed operations and events.** Each stays a proposal until a recorded decision settles it and its mark is removed. Most rest on a *Proposed* contract term or a draft error code, so they follow the contracts' later work (round 6).
- **Mode, provider and realization**, and what follows only from them (approval blocks, `ai_agent` values, callers no decision names), are not approved.
- **The Board's open points:** the reach of the rule on unattended charges; the reach of the rule on AI agents and TMLU content; where a venture's funding envelope is set (Management domain map, open question 18).
- **Four personal-data cells of accepted contracts** the flag review doubts: members' commitments (new-member onboarding), the employee's team (payroll processing), role and team (advancement outcome intake), engagement signals (engagement measurement). Each is for its contract's steward. In engagement measurement the tool design keeps the stricter `true` mark, which Data Management & Security held in consent, until the cell is settled.
- **Changes one team's notes ask of another team's tool design** and the agents' points to confirm (a few judgement calls on whether an open point is the operation's own; wording the agents wrote where no row gave text, mostly the sentence that a rule's reach is open and the flag-review line): listed in each `apply/FOLLOW-UP-<team>.md`.
- **Stale text in accepted contracts and entries** the agents met (B37): listed in the same files; not changed in this round.
- **Events with no consuming entry, or no id** (B9, B10, B18, B27, B28), and the vendor-advice events that cite a *Proposed* contract row (B19): open.
- **Hand-written descriptions** in `permissions.yaml` and `access-capabilities.yaml` were not read in full; some still read TODO, and the tool check warns on them.
- **The flag review** checked the rows a script or a reviewer marked doubtful against the contracts, not every row.
- **Realization notes** that name a kind of technology, or say an outside service is instructed through Legal, where no agreed text exists (B15).
