---
id: mgmt:review/open-register-5-round-2/knowledge-steward
status: draft
owner: Durion Product Team
---

# Round 2: knowledge-steward

Answers cover the rows that name `knowledge-steward`, `steward-business-support` or `steward-management`, answered once for all three roles of the steward. I apply recorded decisions only and invent no wording.

| Id | Response | Option or wording | Reason, and what would change my mind |
| --- | --- | --- | --- |
| bss5-039 | Can live with | As worded | `not-ready` is a listed class ("a precondition is unmet"), and the wording names the 90-day notice, which bss4-035 and bss4-053 record. I apply it to the five withdraw operations, and to `withdraw-retired-standard` only if bss5-037 is taken. |
| bss5-052 | Can live with | Part 1: the internal row and the fourth `emits` entry | It mirrors the Management Team's row (bss4-047). The event id stays as it is (ids are stable). I run `validate_graphs.py` after the change. Part 2 is a policy or contract wording question, so I follow what the two agents agree. |
| bss5-060 | Can live with | A (pointer entry in the Business Support glossary, same wording as the Management entry) | The Management glossary already says "When a failed consensus counts as a deadlock is not defined." B adds a definition of when it counts ("not reached consensus after direct discussion") with no recorded decision behind it. Objection to B as written. What would change my mind: a recorded decision stating when consensus has failed. The route sentence in B repeats the "Consensus (Management Team)" entry and could stay. |
| bss5-061 | Can live with | A | A leaves "whether a vendor can be one individual" as not recorded. B's last sentence ("A sole trader is recorded by trading name only") is a data-recording rule, and I find no recorded decision for it. I can live with B if that rule is cited to a decision, or if The Board confirms it as policy content. |
| bss5-062 | Can live with | First edge: yes | `relates_to` is a listed edge type, and bss4-047 already settles the flow, so the edge only records it. The second edge is not mine to judge: I follow `mgmt-risk-compliance`. I run `validate_graphs.py` after. |
| mgmt5-003 | Can live with | (b), as worded | The code is a `not-ready` precondition. Only the "how to resolve" text changes, so the id stays stable. |
| mgmt5-029 | Can live with | B (`mgmt.declined.service-agreement-change-not-agreed`) | `conflict` is not one of the seven error classes in the errors template, and the class list is a standards decision (mgmt5-024). Objection to A as worded. What would change my mind: A approved with `conflict` added to the classes by the standards decision. Under B, the old id stays in `errors.md` as a retired row, and the four citing files are changed. |
| pt5-064 | Can live with | A, or B if one id is chosen | I care that the periods are stated in one policy entry that the other contracts cite. Two ids for the same periods (B and C together) would duplicate them. The choice of team is for the owning agents. What would change my mind: none, if only one entry exists. |
| pt5-067 | Can live with | B | Older review notes and the retired board contract are dated records, so they stay unchanged. I reword "mediation" and "direction" only in live files. |
| X3 (bss5-061) | Can live with | A | As bss5-061 above. |
| X4 (pt5-064) | Can live with | A, or B with one id | As pt5-064 above. |
| X10 | Can live with | Reword the live files; leave ids unchanged | I can reword where the wording is already recorded: the Management domain map row to the K-03 and glossary "input" wording, and "The Board's answer" to "the board of directors' answer" in `escalated-deadlock-resolution.yaml` (`hand-over-outcome`) and the pt5-042 row. The event id `board-answer-issued` stays. What would change my mind: none. |
| X24 | Can live with | A (`record-risk-insight`) | The tool design and two other answers (pt5-066, mgmt5-035) use it. I change the contract text (open question 7) to match. |

## Cross-team conflicts

None.
