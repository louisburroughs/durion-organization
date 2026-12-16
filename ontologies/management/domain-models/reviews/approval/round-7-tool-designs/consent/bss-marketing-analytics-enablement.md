# Round 7 consent, round 1: bss-marketing-analytics-enablement

Short paths: "findings" is `findings/bss-marketing-analytics-enablement.md`; "brief" is `BRIEF.md`, section "Decided or proposed".

## 1. My own findings

Consent. I withdraw no row and change none. The counts stand: 10 tool designs, 55 operations (43 proposed, 12 decided), 5 events (1 proposed), 30 other findings.

The twelve operations I took as decided depend on readings A3 and A6 below. If the teams settle on the strict reading of A3, they move to proposed, as my findings already say (the line under the table "Operations taken as decided").

## 2. Part A

- **A1: strict.** A draft code is not used by any decided contract row: round 6 accepted every code a decided row uses (`round-6-contracts/ROUND-6.md`; CLAUDE.md, "Round 6 is done"). So an operation that cites a draft code cites a *Proposed* error row, and the brief says one proposed term among decided ones leaves the operation proposed. My review read it this way (findings rows for the four `approve-review-outcome` operations: "the decline code"). Putting those codes forward for acceptance would be a new decision, not part of this round.
- **A2: strict.** The contract row is the term, and the row is *Proposed* (brief: "cites one proposed term among decided ones is still proposed"). My review counted such a row as a reason (findings, `marketing-method-library/read-published-method`).
- **A3: narrow.** The brief says an operation is proposed when it "rests on" an open question, and that `open: true` "keeps its meaning: the contract leaves the point open". An open point the operation does not rest on (in my files, the archive's retention figure) leaves it decided and still `open: true`. This is my review's position (findings, the twelve decided operations: terms decided, codes accepted, rows decided, bss5-038, bss4-053, P-02).
- **A4: consent.** I proposed exactly this for `marketing-method-library/propose-review-outcome` (findings, kind 3 row; contract open question 5 is settled).
- **A5: no case in my files, so no reading from my review.** I can live with either. The brief gives the personal-data flags to Data Management & Security, which points to narrow; I leave it to that agent.
- **A6: narrow.** Round 6 marked terms "or parts of terms" *Proposed* where they stand, so the unmarked part is decided, and the brief counts "a decided contract term". My review used it once: `marketing-method-library/propose-review-outcome` uses only the decided part of G3. Where an operation states the proposed part, I marked it proposed (`approve-review-outcome`, `read-published-method`).
- **A7: literal.** The brief's test for an event names only the contract and the row. My four emitted events are decided though three of their emitting operations are proposed (findings, "Events").
- **A8: leave unflagged.** The brief says to say "open" where a fix is not plain from the record. An open contract cell settles nothing. Data Management & Security answers.
- **A9: no reading.** None of my review's rows turns on it. Data Management & Security and AI & Agent Engineering answer.

## 3. Part B

- **B22 (mine):**
  - *"Approved review outcome" to "Review marks"* in the four withdraw operations and the four approve operations' outputs: I hold it. The source is each accepted contract's Outputs row "Review marks" (findings, the four kind 2 rows). The lexicon changes with it when it is regenerated.
  - *The rewording that names the Privacy officer and the Regulatory advisor* (`marketing-compliance-guidance/approve-constraints`, `when_to_use`): I hold the proposal. It needs agreement from `bss-data-management-security` and `bss-legal`. The contract's Inputs rows name both roles; its P4 uses the subdomain wording. If either agent objects, the text stays as it is and I do not object.
  - *`register-version-published` is proposed:* I hold it. `bss-legal` (findings/bss-legal.md, rows for the same event) and `mgmt-risk-compliance` (findings/mgmt-risk-compliance-b.md, the event row) read the same Management contract row as *Proposed*. All three sides agree.
- **B37 (all):** consent to listing stale text in accepted contracts for later work, unchanged in this round. One item of mine belongs on that list: the analytics method library contract's open questions 3 and 4 still say the review marks and the legal referral have no context-map row, while its own Outputs rows and the context map carry them (findings, row for `open_questions` item 4).
- **B38 (all):** for my files it is enough. The `permissions.yaml` entries for my ten designs carry no hand-written description, and I read the `access-capabilities.yaml` descriptions and proposed two fixes (findings, the two kind 3 rows on the marketing training access bundles and "Not reviewed"). For other domains I have no view.

No other Part B point names this domain.

## 4. Other agents' findings

I read the rows Part B points to: `findings/bss-legal.md` and `findings/mgmt-risk-compliance-b.md` on `register-version-published`. Neither misstates this domain. No `flags-*.md` file carries a kind 5 or kind 6 row on my ten designs; `flags-pt-b.md` names marketing effectiveness analysis, which is the Product Team's.

## Objections

None.

## Round 2

No new evidence, so my round 1 readings stand. On each reading becoming the one reading for every domain:

- **A3-M: no objection.** I hold narrow, but the middle reading gives the same result for my files. The twelve operations I took as decided are `open: true` only for a point that is not their own (the archive's retention figure). At apply I move that point to each file's `open_questions`, set `open: false`, and the operations stay decided. If a point turns out to be the operation's own, that operation becomes proposed.
- **A5-D: no objection.** No case in my files. The flags are Data Management & Security's (brief, "Decided or proposed").
- **A6-N: no objection.** It is my round 1 reading (round 6 marked "terms or parts of terms" *Proposed*, `round-6-contracts/ROUND-6.md`).
- **A6-S: no objection.** I hold narrow but can live with strict: it approves nothing a decision does not settle. Its one effect in my files is that `marketing-method-library/propose-review-outcome` becomes proposed, with a note naming the *Proposed* part of G3; my counts then read 44 proposed and 11 decided.

B17 does not name this domain.
