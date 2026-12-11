---
name: team-consensus
description: 'Put a question to an agent team and reach its answer the way Durion''s teams must: by consensus, never by vote, with facilitation and escalation when the members cannot agree, and The Board (the user) when they still cannot. Use whenever a question needs more than one agent of a team, or a team''s answer.'
---

# Reach a team's answer by consensus

Skills grant no invention. The agents answer; this skill only runs the process. The agent teams, their members, their facilitation and their escalation routes are in `.claude/teams.yaml` (decided 7 December 2026, Management domain map). The rules come from principle 10 and the Management decisions of 5 and 6 December 2026.

- **Consensus** means no member objects. Nobody votes, nobody counts, and no member breaks a tie.
- **For every team but the Management agents, the Management agents decide** (The Board, 10 December 2026; `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`). Business Support facilitates first (a Coaching & Advice member outside the debate helps the team reach consensus); only if that also fails do the Management agents decide, and their decision binds the team on a matter that belongs to it, except on a hiring decision, where it is input and the team must still agree itself (CONFIRMATIONS-3, K-01 to K-04). **For the Management agents, an escalation never decides for the team:** the founder agents give direction, and the team must then agree itself.
- **The Board** is the user. A team never sends a matter to The Board itself: The Board weighs in only when the Management agents cannot agree (on their own matter, or on a decision another team escalated to them). Between the two founder agents, The Board is the tie-breaker.
- **Every answer is a proposal** until The Board's answer is recorded in a "Decisions from review" table (`record-decision`).

## Steps

1. **Choose the team and the members.** Use `route-to-domain-agent` to find the agent that owns the question; its team is the team. Ask every member the question touches, not the whole team by habit. A question that is a team's own decision, such as one that answers a steward survey question, goes to every member. A question that spans teams goes to each team, and their conflicts are reported as **Cross-team conflicts**, not settled here.
2. **Round 1: each member answers on its own.** Send the same question to each member in parallel, without the others' answers. Ask for an answer, its reasons and its sources, following the agent's own answer format.
3. **Round 2: consent.** If the answers agree, the team has consensus: go to step 7. Otherwise, send each member the others' answers and ask two things: can it live with them, and if not, what is its objection and what would change its mind. If no objection remains, the team has consensus. A member may not block on a point outside its own domain; it says so and stands aside.
4. **Facilitation.** If an objection remains, send the positions to the team's facilitator (`bss-coaching-advice`). It helps the members find a way through and suggests ways to reconcile them; in its own team it mediates from outside the debate. It does not decide. Then run round 2 again with its suggestions. (The Founder agents have no facilitator: go to step 6.)
5. **Escalation.** If an objection still remains:
   - **Business Support, Technical and Durion Product Teams:** send the positions to the Management agents, who answer as a team by this same process. Their decision binds the team; record it as the team's answer. On a hiring decision it is direction only: return it to the team and run round 2 once more, and the team must agree itself.
   - **Management agents:** send the positions to the Founder agents (`durion-ceo` and `durion-cto`). Their answer is direction, a new perspective. Return it to the team and run round 2 once more; the team must agree itself.
6. **The Board.** Only when the Management agents cannot agree (on their own matter, or on a decision another team escalated to them), stop. (What happens when a hiring decision returned to a team still finds no consensus there is not yet decided: put it to The Board as an open question.) Put the matter to The Board in plain chat and plain language (`write-plainly`): the question, each member's position and reasons, what facilitation and escalation said, and lettered options with the team's leanings. Ask one question at a time. Don't run more rounds; agents don't loop.
7. **Report and record.** Report the team's answer, which members agreed, and any objection a member stood aside from. It is a proposal. When The Board confirms it, or answers in step 6, record it with `record-decision`. When a founder agent's question led to The Board's answer, relay The Board's words to the founder agent named in step 1 to keep as an intention.

## Limits

- At most three consent rounds in all (after round 1, after facilitation, after escalation).
- The founder agents' consensus is only between the two of them. If they disagree, The Board decides at once.
- In the Business Support agents team, `bss-coaching-advice` is a member, but when the team disagrees it steps outside the debate and facilitates: it takes no side, and its domain knowledge is information for the others, not a position (Business Support domain map, 7 December 2026). Leave it out of the consent rounds for that question.
- Never put personal data in a question or a position: no individual TMLUs, personnel records or coaching content.
