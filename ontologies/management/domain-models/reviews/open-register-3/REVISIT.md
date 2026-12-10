---
id: mgmt:review/open-register-3-revisit
status: draft
owner: mgmt:subdomain/governance
---

# Third open register: points to revisit after the survey

## 1. Drift in the Product Team's escalation path (The Board, 10 December 2026)

The Board noted a drift, to revisit once the role survey is finished.

**What The Board says the path is:**

1. A Product Team that cannot reach consensus goes to Business Support for mediation.
2. If that fails, the matter goes to the **Management Team for a decision**.
3. The Board weighs in only when the **Management Team** cannot reach consensus.

A Product Team does not send disputes to The Board itself.

**Where the record has drifted from this** (to check in the revisit; not yet changed):

- Product Team domain map, open question 2: says a team that still cannot agree after the Management Team's direction "sends the matter to The Board with each member's position", that the matter "reaches The Board through Governance", and that the Management Team's outcome is direction, binding only on a reserved matter.
- Open register 1 (tech-066, pt-116) and open register 2 (pt2-039; Strategy & Governance 6 and 7, confirmation 6): the decisions behind that wording.
- This register: R-40 (pt3-080, the Consensus facilitator sends an unresolved matter to the board and records the answer), pt3-082 (the Governance liaison calls the hand-over to the board) and tech3-078 (R-55: which Technical Team role records the board referral and the board's answer, in `tech:journey/unresolved-issue-escalation`). pt3-082 and tech3-078 are held until the revisit.
- Decision C-32 (open register 2): the board's answer binds a team except on a hiring decision.
- The other teams' maps and CLAUDE.md, which describe escalation to Governance and then The Board.

## 2. Role questions not yet answered

R-41, R-43 and R-44 were answered when asked again. R-42 (pt3-082) and R-55 (tech3-078) depend on point 1 and wait for the revisit.

## 3. The Board's answers on the revisit (10 December 2026)

The role survey was finished and the drift revisited at once. The Board's answers (E-1 to E-3) replace the recorded escalation path. They are to be carried through in the apply.

| No. | Question | The Board's answer |
|---|---|---|
| E-0 | The path | A team that cannot reach consensus goes to Business Support for mediation, then to the **Management Team for a decision**. The Board weighs in only when the **Management Team** cannot reach consensus. A team does not send disputes to The Board itself. |
| E-1 | Which teams | **All teams but the Management Team**: every Product Team, the Durion Product Team, the Business Support Team and the Technical Team. The Management Team's own disagreements keep their path: Business Support coaching, then the CEO or the CTO, then The Board. (recommended) |
| E-2 | Is the Management Team's decision binding | **Binding, except on a hiring decision**, where it is direction and the team must still reach consensus (keeps C-32's hiring exception). (recommended) |
| E-3 | Who sends the matter to the Management Team | In each team the **Consensus facilitator** sends it and records the Management Team's decision. Referrals to The Board are recorded on the Management side. R-40 is reworded to this, and the held R-42 (pt3-082) and R-55 (tech3-078) settle the same way. (recommended) |

**What the apply must change:** Product Team domain map open question 2 and the "Consensus decisions & escalation" wording in every team's domain map; the context-map rows from each team to Governance and The Board (both teams' maps); the escalation journeys, capabilities, contracts and tool designs that send a matter to The Board from a team (among them `tech:journey/unresolved-issue-escalation` and its `record-board-referral` and `record-board-answer` operations); the recorded decisions this supersedes (open register 1 tech-066 and pt-116; open register 2 pt2-039, Strategy & Governance 6 and 7, confirmation 6; C-32 as far as it concerns the board's answer binding a team); `.claude/teams.yaml` and CLAUDE.md where they describe team escalation.
