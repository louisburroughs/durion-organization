# Round 7 consent, round 1: pt-product-development

## 1. My own findings

I consent to `findings/pt-product-development-a.md` and `findings/pt-product-development-b.md` as written. I withdraw no row and change none: the record gives no new evidence since the review.

One note on wording, not a change. File b says "Proposed in part" on many rows. That means the operation is proposed (BRIEF.md, "Decided or proposed": "An operation that cites one proposed term among decided ones is still proposed"), and the row names the decided part. If Part A settles on a narrow reading, the rows that would move are the ones each file marks "Proposed only for ..." or "Proposed in part: the not-found code is draft" (22 in file a by its own count).

## 2. Part A

- **A1: strict.** BRIEF.md, "Decided or proposed": an operation is proposed when it rests on "a *Proposed* term", and its error row is one. A draft code outside the `undecided` class sits on an error row round 6 left *Proposed*. I can live with the team putting those codes forward for acceptance, but that is a new decision on the contracts, not a reading of this brief.
- **A2: strict.** Same sentence of the brief: the row is the term, and it is *Proposed* in its own contract. A code accepted elsewhere does not decide this row (file a, "Point for the team's consent": four of my operations).
- **A3: strict.** BRIEF.md names `open: true` in its list of what makes an operation proposed, with no exception for a point beside what the operation does.
- **A4: agree.** BRIEF.md, kind 3: "an `open_note` a decision has since settled". Set `open: false`; the operation is then decided if nothing else stands against it. My rows do this (file a: `architecture-and-framework-selection/request-standards-exception`, `automated-testing/record-test-run`; file b: `product-trade-classification/read-classification`).
- **A5: narrow for an event, strict for an operation.** An event is decided when the contract "carries the fact in a decided row" (BRIEF.md): the fact is decided where only the personal-data cell or the timing is *Proposed* (file a, "Decided events"). An operation's inputs and outputs must be "decided rows", so an operation using such a row is proposed. The flag itself is for Data Management & Security.
- **A6: strict.** BRIEF.md: "An operation that cites one proposed term among decided ones is still proposed; say which term in the note." The brief does not split a term by the part used.
- **A7: literal.** BRIEF.md defines a decided event by its contract row alone, not by the operation that emits it. File a counts 29 decided events beside 74 proposed operations on that reading.
- **A8: no reading of my own.** I left every personal-data flag to Data Management & Security (file a, "Not flagged"). BRIEF.md, flag review: "Where no decision covers the case, do not flag it." An open cell is a case no decision covers.
- **A9: no reading of my own.** It turns on rule 8 of the runtime-access policy, which is outside my domain. I follow the answer of `bss-data-management-security` and `tech-ai-agent-engineering`.

## 3. Part B

- **B16: consent.** `accessibility-practice-offered` is proposed: the design-systems contract's Exposed table has only "An offered design method" and "A released design system version" (file a, accessibility-design row). `agent-observability-tooling-offered` is proposed: no Exposed row names agent observability tooling (file b, row on that event). Whether a row is added is open; it needs agreement from `tech-architecture-standards` and `tech-delivery-practices-tooling`. I did not review `decision-record-practice-approved`: open for me.
- **B17: consent, my own point.** No Product Team file consumes `tech:event/contract-compatibility-checking/fault-warning-issued` (file a, "Other side" and the delivery-pipeline-operation row). Add the consumes entry to delivery-pipeline-operation. Needs agreement from `tech-delivery-practices-tooling` that DevOps is the receiver it means.
- **B18: consent, my own point; the fix is open.** The classification back to Compliance is a decided row of the accepted Management contract (Q-032, Legal 15) with no event (file b, closing point 3). The event id is for `mgmt-risk-compliance`; I give no text.
- **B35: consent to removal.** In my files the sentence "have not been reviewed by Data Management & Security" can go once the flag review is applied (file a, "Not flagged"). What replaces it is for `bss-data-management-security`: open.
- **B37: consent.** List for later work, change nothing now. My stale contract text is in file a ("Outside this round's files"): architecture-and-framework-selection open question 5, customer-integration-building Links and open question 3, feature-implementation and automated-testing Links, accessibility-design Links.
- **B38: stated, not decided by me.** I searched my descriptions for settled wording and found none; I did not read them one by one (file a). BRIEF.md says the descriptions "are reviewed by the home agents with their own files". I can live with either answer; if a full read is required, mine is still to do.

## 4. Other agents' findings

I read only the points Part B names for me. Nothing in B16, B17 or B18 misstates Product Development. I did not read the flag files (B34 names home agents in `findings/flags-*.md`); if one names a Product Development operation, my position is open until I have read the row.

## Objections

None. On A1, A2, A3 and A6 I hold strict; a narrow reading would need a source in the brief or the record that I have not been shown.

## Round 2

- **A3-M: no objection.** It keeps my round 1 reading: `open: true` always means proposed. Moving a point that is not the operation's own to the file's `open_questions` is a correction of the file by its home agent, not a narrower reading of the field. The fix should name the point moved, per operation, as A4 does.
- **A5-D: no objection; I hold another reading for operations.** In round 1 I read an operation's inputs and outputs as needing "decided rows" (BRIEF.md, "Decided or proposed"). New since then: Data Management & Security, whose flags these are, states that the flag review covers the personal-data cell (CONSENT.md, "Round 1: outcome", A5 and A8). That is its side, and I do not block on it. Retention and "when available" following A6 matches my reading.
- **A6-S: no objection.** It is my round 1 reading.
- **A6-N: I object.** Source: BRIEF.md, "Decided or proposed": "An operation that cites one proposed term among decided ones is still proposed; say which term in the note", and an operation's inputs and outputs must be "decided rows". A row that is *Proposed* in part is not a decided row, and the brief does not split a term by the part used. No new evidence has been shown since round 1. What would change my mind: a recorded decision, or a change to the brief by The Board, saying that a row's decided part can be cited on its own. The personal-data cell under A5-D is a different case: a separate review in this round covers it.
- **B17: I accept that `fault-warning-issued` stays proposed on both sides.** New evidence, checked: the Exposed table of `ontologies/technical/knowledge-catalog/contracts/ci-cd-practices-pipeline-tooling-to-devops-pipeline-tooling-ci-checks.md`, last row, marks the event id "*Proposed:* ... a Proposal, fifth open register, pt5-030". By A7 as settled, an event whose id the contract marks *Proposed* is proposed. The consumes entry is still added to delivery-pipeline-operation, as a proposed entry whose note names the event id as the proposed term. Delivery Practices & Tooling consents to the entry, so the agreement I asked for in round 1 is given.
