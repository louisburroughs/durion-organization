---
name: answer-survey
description: 'Work through the steward survey with the founder agents (durion-ceo and durion-cto): get their agreed proposed answers and their questions, put the questions to The Board, keep the founder''s intentions, and record the confirmed answers as decisions. Use when the founder wants to answer survey questions.'
---

# Answer the steward survey

Skills grant no invention. The founder agents, `durion-ceo` and `durion-cto`, propose answers from what is recorded, and agree them between them (`team-consensus`). The Board, the user, decides, and only The Board's confirmed answers are recorded.

The survey is `ontologies/management/domain-models/reviews/steward-survey.md`. A survey question is answered when a "Decisions from review" row cites it as "steward survey <Domain> <number>".

## Steps

1. **Scope.** Take what the founder names: one domain, some question numbers, or "next". For "next", take the first domain, in survey order, that has unanswered questions. Work on at most 20 questions at a time.
2. **Run the founder agents.** Send both the same scope, in parallel. Ask each for one outcome per question (Already decided, Answer, or Ask the founder) and its questions for The Board, the one that settles most first. Then follow `team-consensus` between the two: where they disagree on an outcome, show each the other's answer; if they still disagree, the question goes to The Board with both positions.
3. **Ask the intent questions first.** Merge the two agents' questions, then put them to The Board one at a time, in plain language (`write-plainly`), with the lettered options and the agents' leans. An answer here can change many of the proposed answers.
4. **Keep each intention.** Send each answer back to the founder agent that asked the question (SendMessage), quoting The Board's words exactly; it adds the `I-<n>` entry to `principles/founder-intentions.md`. Tell the other founder agent too, so both memories hold it. Then ask both to revise their proposed answers in the light of the answers, and agree them as in step 2.
5. **Confirm the answers.** Show The Board the revised answers in one table: question, proposed letter, a one-line reason. The Board may accept all, accept with changes ("all but 7: C"), or leave some open. Don't treat silence as agreement.
6. **Record.** For each confirmed answer, follow `record-decision` in the owning team's domain map. Write the decision in The Board's terms and the option's wording, and end it with "(steward survey <Domain> <number>)". When a survey question says "same decision as …", record it once, against the question it names, and cite both. Add the context-map links the decision implies, in both teams' maps.
7. **Knock-on effects.** A decision usually changes journeys, specifications or contracts. List each one the survey question's "Would change" names, so a later consolidation can carry it through. Don't rewrite catalog entries in this step unless The Board asks. Once the answers are recorded, carry them through and settle what they leave open with `settle-open-items`.
8. **Check and open the pull request.** Run the seven checks in `CLAUDE.md`, commit, push and open the pull request. In its description, list the answers recorded, the intentions added, the questions left open and the knock-on effects.
