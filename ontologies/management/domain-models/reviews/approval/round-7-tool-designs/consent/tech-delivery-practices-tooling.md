# Round 7 consent, round 1: tech-delivery-practices-tooling

## 1. My own findings

I consent to `findings/tech-delivery-practices-tooling.md` as written: 19 tool designs, 81 of 90 operations and 4 of 22 events proposed, 24 other findings. I withdraw and change no row. The record gives no new evidence against any of them.

Eleven of my operations are "proposed in part" on one draft code only. They follow the reading of A1 that the team settles; under the strict reading, which I hold, they stay proposed.

## 2. Part A

- **A1. Strict.** Round 6 accepted every code a decided row uses, so a code still `draft` is used only by rows marked *Proposed* (ROUND-6; CLAUDE.md, "Round 6 is done"). Citing one is citing a *Proposed* term, and "an operation that cites one proposed term among decided ones is still proposed" (BRIEF, "Decided or proposed"). Putting the codes forward for acceptance changes the contracts, which is outside this round.
- **A2. Strict.** The error row is a term of the contract and it is marked *Proposed*; the same sentence of the brief applies. The code being accepted for another row does not settle this row.
- **A3. Strict.** The brief lists "an open question (`open: true`)" among what makes an operation proposed, and says `open: true` keeps its meaning. Where the open point is truly beside the operation, the fix is to move the note to the file's `open_questions` (kind 3), not to read the flag two ways.
- **A4. Consent.** I did this on `dependency-watch-tooling/publish-watch-tooling` and `ontology-check-integration/approve-pipeline-steps` (my rows, kind 3), each on a contract open question marked *Closed*.
- **A5. Strict.** An operation's inputs and outputs must be "decided rows", and an event needs "a decided row" (BRIEF). I listed two events on the SRE row as proposed in part because only "when it is available" is *Proposed* (my point 2). The note should name the cell, so the reader sees how little is open.
- **A6. Strict.** The brief's test is that the number cited is "not marked *Proposed*"; it has no test of which part an operation uses. My rows on "G1 part" follow it. The note names the part.
- **A7. Literal: the event is decided.** The brief's test for an event is the contract row alone. My 18 decided events were counted that way. The script's note may say that the emitting operation is proposed.
- **A8.** Not marked where the cell is open: "where no decision covers the case, do not flag it" (BRIEF, flag review). I defer to `bss-data-management-security`.
- **A9.** No reading of my own; none of my rows turns on it. I defer to `bss-data-management-security` and `tech-ai-agent-engineering`, and can live with what they agree.

## 3. Part B

- **B15 (mandatory-change tooling note). Consent.** The realization note describes following each team to the fixed date, which this capability does not do (my row on `realization_note`; the file's own comment block). The value is unchanged. The new wording is open and needs agreement from `tech-architecture-standards`.
- **B16 (`agent-observability-tooling-offered`). Consent.** The SRE row contract has no Exposed row for it (my row 19; `findings/pt-product-development-b.md`, row on the same event, agrees). The event is proposed on both sides. Adding the row is a contract point for later work.
- **B17 (`fault-warning-issued`). Consent to the consumes entry; objection to one sentence.** `findings/pt-product-development-a.md` (row on this event) says "The event is decided (a decided row)". The row of the accepted contract `ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md` marks the event id itself "*Proposed:* ... a Proposal, fifth open register, pt5-030". So the entry is added on `delivery-pipeline-operation/propose-pipeline-change`, and the event stays proposed on both sides until the contract drops that mark, as B5 does for its event. What would change my mind: a recorded decision that settles the id. The warning itself (operation `issue-fault-warning`, guarantee 7) is decided (tech4-055, tech4-056). I agree that a fault warning for the OpenAPI generation tooling has no row or event: open.
- **B29 (check result as accepted evidence). Consent.** Contract open question 1 is *Closed* by Delivery Practices & Tooling 6, so my open_note and open_questions item 2 go. `findings/mgmt-shared-operations-a.md` (row on `record-team-progress`) reads the same decision as decided, so the two sides agree. The Standards notes and the vulnerability rating are not mine; no objection.
- **B37. Consent.** Two more contract points from my review belong on that list: the capability contract of ontology check integration, open question 4 (still says no contract between domains exists), and the DevOps row contract's accepting role for the release practice (still *Proposed*, though R-09 settled it).
- **B38. Open on my side.** My findings carry no row on a hand-written description, and I cannot say I read them all in full. I can live with: they stay as they are, the wrong ones found are fixed, and the round's record says they were not read in full.

## 4. Other agents' findings on my domain

Only the sentence under B17. The three events proposed on my side (`agent-observability-tooling-offered`, `monitoring-tooling-version-offered`, `observability-practice-offered`) should carry the same mark in `production-ai-agent-oversight.yaml` and `reliability-monitoring.yaml` (home agent `pt-product-development`).

## Round 2

No new evidence reached me, so I hold my round 1 readings.

- **A3-M. No objection.** It is my round 1 reading: the flag is read strictly, and a point that is not the operation's own moves to the file's `open_questions` (a kind 3 fix by the home agent, citing why the point is not the operation's).
- **A5-D. No objection; I hold strict.** The personal-data cell has its own test, the flag review, settled under A8, so leaving it out of the decided-or-proposed test contradicts no sentence of the brief that I can cite. Retention and "when available" follow A6, which keeps my two SRE-row events proposed in part under A6-S.
- **A6-S. No objection.** It is my reading.
- **A6-N. Objection.** Source: BRIEF, "Decided or proposed": "an operation that cites one proposed term among decided ones is still proposed", and the test that the number cited is "not marked *Proposed*". The brief has no test of which part an operation uses, and The Board's method answer is "Decided parts only". What would change my mind: a recorded decision of The Board that a term *Proposed* in part is read part by part.
- **B17.** Not asked of me. I hold round 1: the consumes entry is added, and the event stays proposed on both sides (contract row marked *Proposed*, pt5-030).