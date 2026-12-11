---
name: team-consensus
description: 'Put a question to an agent team and reach its answer the way Durion''s teams must: by consensus, never by vote, with facilitation and escalation when the members cannot agree, and The Board (the user) when they still cannot. Members hold their positions unless new evidence moves them: no swapping sides, no splitting the difference. Use whenever a question needs more than one agent of a team, or a team''s answer.'
---

# Reach a team's answer by consensus

Skills grant no invention. The agents answer; this skill only runs the process. The agent teams, their members, their facilitation and their escalation routes are in `.claude/teams.yaml` (decided 7 December 2026, Management domain map). The rules come from principle 10 and the Management decisions of 5 and 6 December 2026.

- **Consensus** means no member objects. Nobody votes, nobody counts, and no member breaks a tie.
- **For every team but the Management agents, the Management agents decide** (The Board, 10 December 2026; `ontologies/management/domain-models/reviews/open-register-3/REVISIT.md`). Business Support facilitates first (a Coaching & Advice member outside the debate helps the team reach consensus); only if that also fails do the Management agents decide, and their decision binds the team on a matter that belongs to it, except on a hiring decision, where it is input and the team must still agree itself (CONFIRMATIONS-3, K-01 to K-04). **For the Management agents, an escalation never decides for the team:** the founder agents give direction, and the team must then agree itself.
- **The Board** is the user. A team never sends a matter to The Board itself: The Board weighs in only when the Management agents cannot agree (on their own matter, or on a decision another team escalated to them). Between the two founder agents, The Board is the tie-breaker.
- **Consensus is not giving way.** A member that drops its answer because another member pushed back, repeated itself or spoke last has not consented: it has swapped. A member changes its position only for new evidence, and never gives up a hard constraint (see "Positions, interests and hard constraints").
- **Every answer is a proposal** until The Board's answer is recorded in a "Decisions from review" table (`record-decision`).

## Positions, interests and hard constraints

Each member's answer has four parts, and the process treats them differently:

- A **position** is the way of doing it that the member proposes (the mechanism). It may change.
- An **interest** is what the position is there to protect.
- A **hard constraint** is something that must stay true whatever is chosen: a law, a recorded decision, an approved standard, a security or privacy policy, a budget, a contract. It is never dropped, averaged or traded.
- **Evidence** is the sources the answer rests on, and what would show it to be wrong.

Keep a **position ledger** from round 1 to the report, one row per member, and update it after every round:

| Member | Round-1 position | Interest | Hard constraint | Evidence, and what would change its mind |
| --- | --- | --- | --- | --- |

- Fill each row from that member's own words. Never copy one member's wording into another's row to make them look agreed.
- The round-1 position stays in the ledger. Later changes are added as position changes (below), never written over it.
- The ledger is a record. It adds nothing the members did not say.

**A position change must be shown.** When a member's position in a later round differs from the ledger, it gives:

- `previous` and `updated`: the old position and the new one;
- `new_evidence`: a fact, source, recorded decision, constraint or option that was not in front of it when it gave the old position;
- `constraint_check`: each of its hard constraints, and how the new position still meets it.

If `new_evidence` is empty, or a hard constraint has gone missing, the change does not count: the member's earlier position stands in the ledger and its objection is still open. Another member saying the same thing again, a member's seniority or team, the facilitator's standing and the wish to finish are not new evidence. If two members each take up the other's position, treat both as changes that do not count unless each shows new evidence.

**Standing aside is not a change of position.** A member that consents to another's answer keeps its own position in the ledger and says why it can live with the other one: the point is outside its domain, or each of its hard constraints is met, and how.

## Steps

1. **Choose the team and the members.** Use `route-to-domain-agent` to find the agent that owns the question; its team is the team. Ask every member the question touches, not the whole team by habit. A question that is a team's own decision, such as one that answers a steward survey question, goes to every member. A question that spans teams goes to each team, and their conflicts are reported as **Cross-team conflicts**, not settled here.
2. **Round 1: each member answers on its own.** Send the same question to each member in parallel, without the others' answers. Ask for an answer, its reasons and its sources, following the agent's own answer format, and ask it to set out the four parts: its position, the interest it protects, its hard constraints (each with the source that makes it one) and what would change its mind. Open the position ledger with these answers.
3. **Round 2: consent.** If the answers agree, the team has consensus: go to step 7. Otherwise, send each member its own ledger row and the others' rows, and ask it to:
   - restate each other member's answer as "wants *position* to protect *interest* within *hard constraint*", and name the worst outcome that member is trying to prevent (its strongest case, not its weakest);
   - say whether it can live with each other answer, and if not, what its objection is and which of its hard constraints the answer breaks;
   - if it changes its own position, show the change (`previous`, `updated`, `new_evidence`, `constraint_check`).

   Tell each member plainly that agreeing is not the aim: it keeps its position unless something new moves it. Update the ledger, and set aside any change that shows no new evidence. If no objection remains, the team has consensus. A member may not block on a point outside its own domain; it says so and stands aside.
4. **Facilitation.** If an objection remains, send the ledger and the open objections to the facilitator. It helps the members find a way through; in its own team it mediates from outside the debate. It does not decide. Ask it for **one working draft**: a single concrete option that meets every member's hard constraints by changing the position (where a boundary sits, the order or phasing, which subdomain it sits in, or the hand-over between them), never by loosening a constraint. The draft is a Proposal. It must not be a vote, an average of the members' figures, a trade of unrelated points, wording softened until nobody objects, or "do both" where doing both breaks a constraint. If the hard constraints cannot all be met at once, the facilitator writes no draft: it names the two constraints that collide and what each option would break, and the matter goes to step 5. Then run round 2 again on the draft. A draft that meets a member's hard constraints in a new way is new evidence for that member. (The Founder agents have no facilitator: go to step 6.)
5. **Escalation.** If an objection still remains:
   Send the ledger, the open objections and, where the facilitator found one, the pair of hard constraints that collide and what each option breaks.
   - **Business Support, Technical and Durion Product Teams:** send them to the Management agents, who answer as a team by this same process. Their decision binds the team; record it as the team's answer. On a hiring decision it is direction only: return it to the team and run round 2 once more, and the team must agree itself.
   - **Management agents:** send them to the Founder agents (`durion-ceo` and `durion-cto`). Their answer is direction, a new perspective. Return it to the team and run round 2 once more; the team must agree itself. Direction is new evidence for a member only through what it brings: a recorded intention, a constraint or an option the member did not have. That the founders said it is not enough.
6. **The Board.** Only when the Management agents cannot agree (on their own matter, or on a decision another team escalated to them), stop. (What happens when a hiring decision returned to a team still finds no consensus there is not yet decided: put it to The Board as an open question.) Put the matter to The Board in plain chat and plain language (`write-plainly`): the question, each member's position, interest and hard constraints, the constraints that collide and what each option would break, what facilitation and escalation said, and lettered options with the team's leanings. Ask one question at a time. Don't run more rounds; agents don't loop.
7. **Report and record.** Report the team's answer, which members agreed, any objection a member stood aside from, and every position change with the new evidence behind it. Check the answer against the ledger first: if a hard constraint from any row is not met and its member did not stand aside, the team has no consensus yet. It is a proposal. When The Board confirms it, or answers in step 6, record it with `record-decision`. When a founder agent's question led to The Board's answer, relay The Board's words to the founder agent named in step 1 to keep as an intention.

## Limits

- At most three consent rounds in all (after round 1, after facilitation, after escalation).
- The founder agents' consensus is only between the two of them. If they disagree, The Board decides at once.
- In the Business Support agents team, `bss-coaching-advice` is a member, but when the team disagrees it steps outside the debate and facilitates: it takes no side, and its domain knowledge is information for the others, not a position (Business Support domain map, 7 December 2026). Leave it out of the consent rounds for that question.
- Don't take these for consensus: a member that apologises and adopts the last answer it read; an answer that joins two designs that don't fit so each member sees its own; agreement reached because the rounds were running out.
- The skill and the main session write no working draft of their own. Only the members and the facilitator propose.
- Never put personal data in a question or a position: no individual TMLUs, personnel records or coaching content.
