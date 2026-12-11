---
id: mgmt:review/open-register-4-round-3/bss-coaching-advice
status: draft
owner: Business Support Team
---

# Round 3: bss-coaching-advice

Items answered: bss4-057, bss4-062 and bss4-064, the three in `ROUND-3.md` that name this agent. No figure, limit, period, rule text or role holder is answered here. No personal data or coaching content is recorded.

| Id | Response | Wording | Reason |
| --- | --- | --- | --- |
| bss4-057 | Can live with | `bss-data-management-security`'s sentence as written: "The line is published only when it covers two or more teams with fewer than 5 members. Otherwise it is merged into the next period's line." No change needed. | It has the same effect as my round-2 wording: the total never shows one small team's use of a confidential service (coaching, conflict coaching), which is what the confidentiality wall and P-15 protect. My other point, that the counts come from service request counts only and never from coaching records, is already covered by `bss:catalog/policy/coaching-content-stays-behind-confidentiality-wall`, so it needs no added words. I take no position on the figure 5 (it is the candidate's, not mine). Whether the one-team case is rule text (P) is for `bss-service-management`; I do not object if it goes to The Board as a P row with this sentence. |
| bss4-062 | Can live with: the role **stays** on stage 7 as a non-sender | The closing wording in `ROUND-2-OUTCOME.md` 4.2, plus: "`bss:role/consensus-facilitator` stays at stage 7 only because it owns escalation readiness guidance and the process history, given at the team's request; it does not send, and nothing it gives is a condition of sending." | In the graph, stage 7 `uses` `bss:capability/escalation-readiness-guidance` and `bss:capability/escalation-process-history`, and both are `owned_by` `bss:role/consensus-facilitator`. Taking the role off while those two `uses` edges stay would leave two capabilities at the stage with their owning role absent. Keeping it as a non-sender does not contradict E-3 or K-02: the escalating team's own Consensus facilitator still sends, and Coaching & Advice never does (it is never a go-between within a team). I do **not** object to the other side ("comes off") if the stage keeps a gap note saying those two capabilities are given by their owning role on request and are never a step of sending. It is a stage-role change, so The Board confirms either way. |
| bss4-064 | Can live with (terms named for my four contracts; existing glossary entries only) | See the list below the table. | Each pick is an existing `bss:term/*` node whose glossary meaning the contract already uses (its permitted interactions or error behaviour). "Help has ended" and "Deadlock (of the Management Team)" have no glossary entry, so none fits for them: they stay reported for the glossary (`knowledge-steward`), not guessed. |

## bss4-064: terms for the four Coaching & Advice contracts

All four contracts are sent from Consensus facilitation & escalation support (`open-register-3/apply-3/steward-bss.md`, section 3). Each line is a `relates_to` edge from the contract node to an existing term.

1. `bss:contract/consensus-facilitation-escalation-support-to-consensus-decisions-escalation-consensus-facilitation` (to a Product Team): `bss:term/consensus-facilitation`, `bss:term/facilitated-discussion`, `bss:term/confidentiality-wall`.
2. `bss:contract/consensus-facilitation-escalation-support-to-tech-consensus-decisions-escalation-consensus-facilitation` (to the Technical Team): `bss:term/consensus-facilitation`, `bss:term/facilitated-discussion`, `bss:term/confidentiality-wall`.
3. `bss:contract/consensus-facilitation-escalation-support-to-bss-consensus-decisions-escalation-consensus-facilitation` (the Business Support Team's own): `bss:term/consensus-facilitation`, `bss:term/facilitated-discussion`, `bss:term/confidentiality-wall`, `bss:term/neutral-go-between` (the contract says the facilitating member carries no messages between sides, K-01), `bss:term/steps-already-taken` (its error behaviour points the Management Team to them).
4. `bss:contract/consensus-facilitation-escalation-support-to-mgmt-consensus-decisions-escalation-deadlock-coaching` (the Management Team's own deadlocks): `bss:term/confidentiality-wall`, `bss:term/steps-already-taken`, `bss:term/process-history`. Not `consensus-facilitation` or `facilitated-discussion`: this contract is coaching, not facilitation of a team discussion.

Notes for the apply (work, not new decisions):

- The glossary entry "Consensus facilitation" still reads as hiring only ("given first when a team cannot reach consensus on a hiring decision"; "for Business Support's own agent to confirm"). Coaching & Advice 1 widened it to every matter a team cannot settle by consensus. The edge stands either way; the entry's wording should follow the decision.
- In contracts 1 and 2 the "Shared meaning" row "Consensus facilitation | none yet" should then point to the glossary entry.
