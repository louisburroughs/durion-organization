---
id: mgmt:review/open-register-5-round-2/mgmt-strategy-governance
status: draft
owner: Management Team
---

# Round 2: mgmt-strategy-governance

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| mgmt5-001 | Can live with | The candidate (a), with either the new event `venture-envelope-set` or my wider wording of the existing row | Both put the envelope on the books from Product portfolio management at the investment decision (C-08, P-56). The event id is `mgmt-finance-investor-relations`' to name. |
| mgmt5-002 | Can live with | Either wording. Prefer `mgmt-finance-investor-relations`' wording, with one line added: "A widening outside the board-approved budget, or above P-39's line, goes to the board first (P-39)." | Both have Capital planning widen the envelope or send it back, and neither has it resize a venture envelope. The added line only restates P-39, which governs capital spending. |
| mgmt5-003 | Can live with | (b), as written | No other agent has objected. It fits either wording of mgmt5-002. |
| mgmt5-004 | Can live with | (b) | The two answers say the same thing. Only Product Team ventures have an envelope (P-36, C-08), and the other teams work from their operating budgets. |
| mgmt5-005 | Can live with | A. I withdraw B | mgmt4-037 (consent, ROUND-2-OUTCOME) separates two kinds of purchase: the Management Team buying as a team falls under P-31, as every team does (P-05), and Procurement buys for the corporation (P-39). A follows that line, and B wrongly sends a team purchase through corporate purchasing. Above the P-31 limit the purchase still goes to `above-limit-purchase-decision` (P-05), and A does not change that. |
| mgmt5-006 | Can live with | A (`send-stall-notice`, `escalation-stalled`). Can also live with B | The only difference is the ids. A matches what `pt-management` and `bss-team-management` named on pt5-042 (X23), so it needs fewer changes. |
| mgmt5-017 | Can live with | The candidate: engage at stage 2, on a new row from Employment & separation to Procurement | Governance receives complaints about Management Team members, and this keeps that route. The outside firm is a corporate purchase (P-39), so Procurement engages it. |
| mgmt5-020 | Can live with | The candidate wording for guarantee 9 | A decider who made the decision complained about cannot judge the complaint, whether or not the complaint names that decider (conflict-of-interest rule). The CEO and CTO, or else the board, decide on the existing route. |
| mgmt5-021 | Can live with | B. I can also live with A | B applies K-04 (CONFIRMATIONS-3) to the Management Team's own hiring. That keeps one rule for every team, and it gives the same result as A: nobody is hired without consensus, and the answer is input only (K-03). |
| mgmt5-029 | Objection to A; can live with B | B (`mgmt.declined.service-agreement-change-not-agreed`) | `conflict` is not one of the seven error classes in `ontologies/_templates/errors.md`, and every team uses the same seven. I would accept any id whose class is one of those seven. |
| mgmt5-030 | Can live with | (a), as written | No other agent has objected. The rule for what a binding decision may cover during an emergency is a P matter for a later register. |
| bss5-044 | Can live with | B | P-31's "on standard terms" already covers purchase contracts, and P-62 stays a rule for customer contracts. |
| bss5-045 | Can live with | A (narrowed). I can live with B only with this line added: "A termination or assignment of a contract signed above the delegated limit is signed by the Management Team." | Governance signs contracts above the delegated limits and keeps the list of who may bind the company. As written, B would let a team end or transfer a contract it had no authority to sign. |
| bss5-049 | Can live with | `bss-procurement-advisory`'s wording | That wording keeps `above-limit-purchase-decision` as the decision edge and keeps the signature edge as a separate step, which is my round-1 position. Removing the `team-spending-decisions` edge is consistent with mgmt4-037. |
| bss5-057 | Can live with | A. I can also live with B, with this line added: "Any member may still ask for facilitation at any time (P-17)." | The TMLU procedures are Governance's, and they need no separate escalation route. B's TMLU review comes first and the ordinary path follows it (REVISIT-3), but it must not delay a member who asks for facilitation. |
| bss5-060 | Can live with | B for the Management glossary, with Business Support carrying a pointer to it as A proposes | The term belongs to `mgmt-team-management`. B sends a matter on Governance's executive decision list, or a reserved matter, the way the list says. |
| tech5-037 | Can live with | A, with the event id `outcome-handed-over` (as on pt5-042, option B) | One return event on the existing escalation row, for all three teams, says whether the decision binds or is input (K-03). |
| tech5-038 | Can live with | A | Escalated deadlock resolution stops when a matter is withdrawn, as it does under pt4-038, and a decision already handed back still stands. |
| tech5-054 | Can live with | A | The wording matches the settled path: the decision binds, except on hiring, where it is input (REVISIT-3, K-03). It also names the TMLU procedures that Governance owns. |
| pt5-040 | Can live with | A separate funding record, held in Product portfolio management, that reaches Accounting on the mgmt5-001 row and that the first budget cites by venture | I withdraw my reading that Accounting holds the record. The other three answers agree, and mine differs only on where the record is held. |
| pt5-042 | Can live with | B (`outcome-handed-over`, `board-answer-handed-over`, `escalation-stalled` from `send-stall-notice`). I can also live with A | B's id matches its operation `hand-over-outcome`, and tech5-037 uses it. The event text must say "the board's answer" (Durion's board of directors), never "The Board" (two-boards rule). |
| pt5-046 | Can live with | B. I can also live with A or C | All three treat it as an input fact with no row. B adds the Product Team's own consensus capabilities, which are `pt-management`'s to name. |
| pt5-051 | Stand aside | None | None of the pairs touches my subdomains. The answer belongs to `context-map-cartographer` and the Product Team agents named in the pairs. |
| pt5-053 | Can live with | A, with `above-limit-price-decision` listing the event under `consumes` | Service credits and refunds fall under the team pricing limit, which Governance sets. |
| X10 | Can live with | The steward corrects the wording: the domain map row says "input" in place of "direction" (K-03), and the ontology files say "the board's answer" in place of "The Board's answer" | This applies two settled rules (K-03 and the two-boards rule of 11 December 2026) and decides nothing new. `board-answer-*` ids are acceptable because they mean the board of directors. |
| X13 | Can live with | A (see mgmt5-005) | `mgmt-team-management` should correct the wording of `team-spending-decisions` so that it no longer relates team purchases to Procurement (mgmt4-037). |
| X18 | Can live with | A (see bss5-045) | Same reason as bss5-045. |
| X23 | Can live with | Decision event B (`outcome-handed-over`), board answer B (`board-answer-handed-over`), stall operation A (`send-stall-notice`) with `escalation-stalled` | This set has the most holders across pt5-042, tech5-037 and mgmt5-006, and it gives one id for each message. |

## Cross-team conflicts

None beyond those above. The contradiction between the wording of `team-spending-decisions` and mgmt4-037 (X13) is for `mgmt-team-management` to correct.
