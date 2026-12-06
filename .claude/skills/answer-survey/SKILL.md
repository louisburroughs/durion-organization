---
name: answer-survey
description: 'Work through the steward survey with the durion-founder agent: get its proposed answers and its questions for the founder, put them to the founder, keep the founder''s intentions, and record the confirmed answers as decisions. Use when the founder wants to answer survey questions.'
---

# Answer the steward survey

Skills grant no invention. The `durion-founder` agent proposes answers from what is recorded. The founder decides, and only the founder's confirmed answers are recorded.

The survey is `ontologies/management/domain-models/reviews/steward-survey.md`. A survey question is answered when a "Decisions from review" row cites it as "steward survey <Domain> <number>".

## Steps

1. **Scope.** Take what the founder names: one domain, some question numbers, or "next". For "next", take the first domain, in survey order, that has unanswered questions. Work on at most 20 questions at a time.
2. **Run the agent.** Send `durion-founder` the scope. Ask it to give one outcome per question (Already decided, Answer, or Ask the founder) and a list of its questions for the founder, the one that settles most first.
3. **Ask the intent questions first.** Put the agent's questions to the founder one at a time, with the lettered options and the agent's lean. An answer here can change many of the proposed answers.
4. **Keep each intention.** Send each answer back to the same agent (SendMessage), quoting the founder's words exactly. The agent adds an `I-<n>` entry to `principles/founder-intentions.md` and updates its memory. Then ask it to revise its proposed answers in the light of the answers it got.
5. **Confirm the answers.** Show the founder the revised answers in one table: question, proposed letter, a one-line reason. The founder may accept all, accept with changes ("all but 7: C"), or leave some open. Don't treat silence as agreement.
6. **Record.** For each confirmed answer, follow `record-decision` in the owning team's domain map. Write the decision in the founder's terms and the option's wording, and end it with "(steward survey <Domain> <number>)". When a survey question says "same decision as …", record it once, against the question it names, and cite both. Add the context-map links the decision implies, in both teams' maps.
7. **Knock-on effects.** A decision usually changes journeys, specifications or contracts. List each one the survey question's "Would change" names, so a later consolidation can carry it through. Don't rewrite catalog entries in this step unless the founder asks.
8. **Check and open the pull request.** Run the seven checks in `CLAUDE.md`, commit, push and open the pull request. In its description, list the answers recorded, the intentions added, the questions left open and the knock-on effects.
