---
id: mgmt:review/open-register-2-confirm-round-1-bss-coaching-advice
status: draft
owner: bss-coaching-advice
---

# Round 1: bss-coaching-advice (10 December 2026)

Domain: Coaching & Advice (Team & individual coaching, Conflict coaching & advice, Consensus facilitation & escalation support, TMLU facilitation). I answered alone, per [`../ROUND-1.md`](../ROUND-1.md). Read: [`../QUESTIONS.md`](../QUESTIONS.md), [`../stage3-business-support.md`](../stage3-business-support.md), my step 2 notes [`../bss-coaching-advice.md`](../bss-coaching-advice.md), [`../../CONFIRMATIONS.md`](../../CONFIRMATIONS.md), and the Business Support and Management `decisions-steward-survey.md`. Paths are under `ontologies/business-support/` unless stated.

T items that name me: Q-001, Q-045, Q-051, Q-052, Q-102, Q-103, Q-115. Q-114 (B) and Q-116 (W) also name me but are not in this round. Q-014, Q-047, Q-126 and Q-130 cover no code of my domain.

## Answers

### Q-001: `mgmt.undecided.management-tmlu-not-ratified`

**Answer: (a)**, the same as `mgmt-team-management`. Management Team members have TMLUs agreed by consensus, with a record-keeping capability in Responsibilities & TMLUs (Business Support `decisions-steward-survey.md`, Coaching & Advice 13). That is the decision that answers the code, so no replacement is needed. The code and its preconditions belong to `mgmt-team-management`. My only citation is the "Related:" note of the `bss.undecided.tmlu-commitment-coaching-for-team-without-link` row in `knowledge-catalog/contracts/errors.md`. The Business Support steward already marked the code there as retired (stage3-business-support.md, Applied 1, "1 note"). That note is correct under (a). Under (b) or (c) it would have to be changed back to "still open".

### Q-045: `pt.undecided.persistent-deadlock-criteria` in Business Support files

**Answer: retire the citations in my domain, with no replacement.** This reverses what I said at step 2 (`../bss-coaching-advice.md`, rows for point 16 (settled 55)), where I kept the criteria as "still to define". I changed my mind for two reasons:

- Under Conflict 4 and Coaching & Advice 1 (Business Support `decisions-steward-survey.md`), the only step required before escalation is consensus facilitation, and any member may escalate once facilitation has failed. Strategy & Governance 7 (Management `decisions-steward-survey.md`) says the same. Nothing in consensus facilitation or escalation readiness guidance therefore has to establish whether a deadlock is "persistent". The condition row describes a check that no decided route performs.
- `bss-team-management` has already retired the Business Support Team's own counterpart, `bss.undecided.own-persistent-deadlock-criteria`, on the same reasoning (`knowledge-catalog/contracts/consensus-decision-making.md`, open question 2; `capabilities/escalation-to-management-team.md`, "No persistent-deadlock criteria are needed"). Keeping the citation in my domain would contradict my own team.

Changes for the Business Support steward:

- `knowledge-catalog/contracts/consensus-facilitation.md`: remove the error-table row "It must be known whether a failed consensus has become a persistent deadlock". Reword open question 7: no criteria are needed, because escalation follows failed facilitation (Conflict 4; Coaching & Advice 1).
- `knowledge-catalog/contracts/escalation-readiness-guidance.md`: remove the same row. Reword open question 1 so that nothing stays open on this point.
- `tools/operations/consensus-facilitation.yaml`, operation `record-facilitation-given`: remove `pt.undecided.persistent-deadlock-criteria` from `errors`. Remove the clause "the criteria for persistent deadlock are not defined" from `open_note`.
- `tools/operations/escalation-readiness-guidance.yaml`, operation `issue-remaining-steps`: remove the code from `errors`. Remove the clause "the persistent-deadlock criteria are still to define" from `open_note`.
- `knowledge-catalog/capabilities/consensus-facilitation.md` (open question 5) and `capabilities/escalation-readiness-guidance.md` (open question 1 and Limits): reword them the same way.

Whether the `pt.` and `mgmt.` codes themselves are retired is for `pt-management`, `tech-team-management` (Technical `escalation-to-management`) and the owner of the slot contract `common-consensus-decision-making` to decide. I no longer object to retiring them. If any team later wants criteria for a "persistent deadlock", they are policy content (P, parked under pt2-067), not a code for this domain.

**What would change my mind:** a recorded decision that a failed facilitation must also be qualified as persistent before any member may escalate.

### Q-051: Business Support `consumes` rows (my part only)

- **`mgmt:event/tmlu-procedure-stewardship/tmlu-procedures-in-force`.** **Answer:** add `direction: consumes` for this id in `tools/operations/tmlu-procedure-guidance.yaml`, on the operation `bss:operation/tmlu-procedure-guidance/check-procedures-received`. The cross-domain contract is `mgmt:catalog/contract/governance-to-tmlu-facilitation-tmlu-procedures`, and the counterpart is `bss:subdomain/tmlu-facilitation`. That operation already takes the input "TMLU procedures" from `mgmt:subdomain/governance` and raises `bss.not-ready.tmlu-procedures-not-received`. TMLU procedure guidance is `part_of` TMLU facilitation and `requires` `mgmt:capability/tmlu-procedure-stewardship` in the graph. The file's `events` list is empty today. The event is not consumed by TMLU facilitation's negotiation or review designs, because those explain nothing about the procedures. The choice of operation is a draft name (CONFIRMATIONS point 17).
- **`code-in-force-for-business-support` and `rule-in-force-for-business-support`.** **Stand aside.** Both events name `bss:subdomain/consensus-decisions-escalation` (Team Management) as counterpart, not Consensus facilitation & escalation support. `bss-team-management` chooses the operation.
- **Other rows in Q-051** (`limits-set`, `service-agreement-changed`, `frameworks-published-for-training`, People Enablement's `pt:` rows). **Stand aside.** None is in my domain.

### Q-052: Product Team rows with no receiving operation (my part only)

**The choice is not mine; what I need from `pt-management`:** `tmlu-negotiation` consuming `bss:event/tmlu-commitment-negotiation-support/facilitation-ended` is `pt-management`'s choice of operation in `ontologies/product-team/tools/operations/tmlu-negotiation.yaml`.

The event means "Business Support reports when help ends so the team's record closes" (Coaching & Advice 4). I need it to be consumed where the team closes its own request record: on `pt:operation/tmlu-negotiation/request-facilitation`, or on a closing operation the Product Team designs. It should not be a required input of `record-negotiated-commitments`. Facilitation is a service the team chooses, not a step the negotiation must pass (the file's own wording at `request-facilitation`). Making the event a precondition of recording commitments would turn the service into a gate, which `CLAUDE.md` rules out for interfaces to Product Teams. I would object to that placement and to nothing else.

**Other rows in Q-052:** stand aside.

### Q-102: `bss.undecided.privacy-check-required`

**Answer: split the code now. Whether the check is required is not a team question (P).**

- The vendor and recruiting-partner meaning is settled by Data Management & Security 12 and People Enablement 10, so that half can be retired. `bss-data-management-security` confirms it for `data-protection-impact-checks`.
- **Proposal:** the remaining meaning becomes a narrowed code, for example `bss.undecided.privacy-check-before-pattern-sharing`, with the meaning "whether a privacy check is required before an anonymised pattern is shared inside Business Support". Its raised-by is `bss:catalog/contract/anonymised-pattern-sharing`, and it is cited by that contract (error row, open question 3) and by `tools/operations/anonymised-pattern-sharing.yaml`. It builds on my step 2 note (`../bss-coaching-advice.md`, point 16 row for this code). Adopting it needs agreement from `bss-data-management-security`. The name is a draft.
- Whether a check is required is the content of Business Support's security and privacy policies. Coaching & Advice 11 puts what a pattern may hold under "one rule in Business Support's security and privacy policies", and the Management Team's aggregate-only policy also applies. That makes it policy content for Privacy & data protection (`bss-data-management-security`), not a choice for Coaching & Advice. Once that policy says yes, the narrowed code is replaced by a `not-ready` code for a pattern whose check is not done. Once it says no, the code is retired.

### Q-103: retiring `bss.undecided.consensus-facilitation-for-team-without-link` (with `pt.undecided.facilitation-request-route-not-agreed`)

**Answer: yes, retire my code, with no replacement.** Coaching & Advice 4 decides the route "with a context-map row in both teams' maps". The rows are now drawn in the Business Support context map (Product Teams table, "Consensus facilitation on every matter …"; Technical Team table, "Consensus facilitation when the Technical Team's own consensus fails on any matter …"). The Business Support Team's own case is the decision of 7 December 2026 (a Coaching & Advice member not party to the matter) with Coaching & Advice 6. The condition the code names can no longer arise.

This is the mechanism of CONFIRMATIONS point 16 (a steward matches the code to the decision, the owner confirms). CONFIRMATIONS point 14 confirmed readings that kept the code while the rows were not drawn. If the main session reads point 14 as The Board ruling that the code stays regardless, this item becomes B.

Rewording that goes with the retirement:

- `knowledge-catalog/contracts/consensus-facilitation.md`: remove the error row (line 68). In the input row and Links, replace "not yet recorded" with the drawn rows. Close open question 1.
- `knowledge-catalog/capabilities/consensus-facilitation.md`: change the sentence "No cross-domain contract was written: the context-map rows … are decided but not yet recorded" to say the rows are drawn. Whether a cross-domain contract is now written is for the steward.
- `tools/operations/consensus-facilitation.yaml`: remove the code from the request operation's `errors` (line 54). Reword `open_note` (line 64) and the first `open_questions` entry (line 252).
- `knowledge-catalog/contracts/errors.md`: mark the row `retired`, citing Coaching & Advice 4 and the drawn rows.

`pt.undecided.facilitation-request-route-not-agreed` belongs to `pt-management`. I support retiring it on the same evidence but do not decide it.

`bss.undecided.escalation-readiness-guidance-for-team-without-link` is not part of this item. Its meaning was narrowed (Q-114, B), so the "not yet recorded" text in `escalation-readiness-guidance` stays until that is confirmed.

### Q-115: graph items (my part only)

- **`bss:journey/escalation-support` outcome wording.** **Answer (Proposal):** replace the outcome "The Management Team knows which earlier steps (direct discussion, renegotiation, conflict coaching) were taken and can decide its next step" with: "Governance (Management Team) knows that consensus facilitation took place, and which other earlier steps (direct discussion, renegotiation, conflict coaching) were taken as information only, never their content or whether the people settled, and can take up the escalation."
  - It builds on Coaching & Advice 1, Coaching & Advice 2, Conflict 4 and Strategy & Governance 7.
  - It drops "decide its next step" because an escalation gives direction and returns the matter to the team.
  - Adopting it needs only the Business Support steward's graph edit. `validate_graphs.py` is unaffected (text only).
- **`bss:capability/legal-hold-handling` `relates_to` `mgmt:subdomain/compliance`.** **Stand aside.** This belongs to `bss-legal` and `context-map-cartographer`.

### Q-014, Q-047, Q-126, Q-130

**Stand aside.** None covers a code of Coaching & Advice. The deadlock-decider codes in Q-047 are raised by `own-deadlock-handling`, the Management Team's own design. Coaching & Advice coaches the Management Team through its deadlocks before they reach the CEO or the CTO, but holds no code there.

## Cross-team conflicts

- **Q-045.** My earlier position (keep the criteria open) conflicted with `pt-management` (retire). My answer above removes that conflict on the Business Support side. What remains is Technical `escalation-to-management` (`tech-team-management`) and the Management slot contract `common-consensus-decision-making`, which still cite the code. This changes a specification's outcome: whether an escalation can be refused for lack of "persistent" deadlock. It is for those owners, and I have no objection either way to them retiring it.

## Open questions and knock-on effects

- If Q-103 is retired, the competency questions in `domain-models/competency-questions.md` that cite the code need a retest. The same applies to Q-045 (lines near 206, 1149 and 1292 for the persistent-deadlock criteria).
- Q-116 (W) is still pending: the `tmlu-commitment-coaching-for-team-without-link` row's source still names the deleted `tmlu-commitment-mediation`. It should be re-pointed to `bss:capability/tmlu-commitment-negotiation-support` or to conflict coaching, which is for the steward under bss2-006. I did not edit it.
