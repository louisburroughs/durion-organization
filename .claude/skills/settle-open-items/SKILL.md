---
name: settle-open-items
description: 'Settle everything still open in one cycle: gather it into one register sorted by kind, put the team questions through one consensus round, take The Board''s choices and confirmation, carry the decisions through in one apply, then ask The Board the points to confirm. Use after a batch of decisions has been recorded and their knock-on effects or open points need settling, or when The Board asks for what is still open.'
---

# Settle the open items in one cycle

Skills grant no invention. Stewards list, sort, collate and apply; only domain agents propose answers, inside their own domain, labelled **Proposal**; only The Board decides. This is the cycle that was run after the steward survey (`ontologies/management/domain-models/reviews/survey-knock-on/` and `open-register/`, 7 to 9 December 2026). Use those folders as worked examples: each step below names the file that did it there.

**Never feed open items through a few at a time** (The Board, 9 December 2026). Gather everything first, then run one round.

## How to work with The Board

- Ask every question that is ready at once, not one at a time, in a selectable form (the `AskUserQuestion` tool, at most four questions per form; send the forms one after another until all are asked). The Board picks an answer and can always type its own.
- Each question must stand on its own, because the form may hide what was said before it: in plain language (`write-plainly`), say what the question is about and what each option would mean in practice. No ids or jargon without a one-line explanation.
- Where a form cannot be shown, ask in plain chat, still all at once, numbered.
- Give lettered options with the recommended one first, marked "(Recommended)", and say who recommends it. Use a multiple-choice question where the options are not exclusive (for example, which of several Proposals to adopt).
- Don't treat silence as agreement. An answer is recorded only once The Board gives it.
- Never put policy content (figures, limits, periods, lists, rule text) to the agent teams. It goes to The Board as an open item.
- Use a smaller model for sub-agents doing mechanical work: stewards, collation, applying listed rows, running checks. Domain agents answer at their usual model. Which model for which run: the `save-tokens` skill.

## Steps

1. **Folder.** Make one folder under `ontologies/management/domain-models/reviews/<name>/`. Every file of the cycle goes there, each with front matter (`id`, `status: draft`, `owner`).

2. **Gather and sort** (`open-register/BRIEF.md`). Send one `knowledge-steward` per team the same brief, and have each write `register-<team>.md`. The brief names:
   - where to look: the open points of the last apply, the domain maps' open questions, and the decision files to check against;
   - what each steward covers: items whose first-named owning agent is in its team.

   Each item gets exactly one kind:
   - **S:** already settled. Cite the decision.
   - **W:** work that a recorded decision already fixes.
   - **T:** a design choice a team can settle.
   - **P:** policy content.
   - **R:** a role question.
   - **E:** needs evidence.

   Split mixed items. Then merge the four registers into one `README.md`: mark repeats **D** with "duplicate of <id>", keep ids stable, and give counts per kind and team.

3. **One consensus round on the T items** (`team-consensus`).
   - **Round 1** (`ROUND-1.md`, answers in `round-1/`): every agent named on a T item answers it alone. Each answer is one of:
     - an exact answer, naming the capability, stage, edge, mode or wording;
     - already settled;
     - not a team question (P, R or E);
     - stand aside.
   - **Collate** (`ROUND-2.md`): give each item a status (agreed, or which positions differ), a candidate wording or lettered options, and the agents who must respond.
   - **Round 2, consent** (`ROUND-2-BRIEF.md`, `ROUND-2-OUTCOME.md`): each named agent answers "can live with", "objection, and what would change my mind", or "stand aside". Facilitation and escalation follow `team-consensus`.
   - **Round 3** (`ROUND-3.md`): only for the items still open, with the wording that might close them.

   After round 3, what is still open goes to The Board. Run at most three rounds.

4. **The Board decides** (`CHOICES.md`, `BOARD-ANSWERS.md`, `FINAL-SET.md`).
   - Put every item that ended with options to The Board at once, in forms (see "How to work with The Board").
   - Then show the whole final set and ask The Board to confirm it.
   - Record the confirmed set in each team's `domain-models/decisions-steward-survey.md`, one section per cycle (`record-decision`).
   - The P, R and E items are not answered. List them, grouped and unanswered, as one open question in the Management domain map.

5. **One apply** (`APPLY.md`; notes in `apply/`). This follows the two passes in `survey-knock-on/BRIEF.md`.
   - **Domain agents:** each changes only its own domain's entries, specifications, contracts and tool designs. Each writes `apply/<agent>.md` with these sections: changed, graph changes needed, error codes needed, context-map links implied, domain map, other domains' files, open points.
   - **Stage 2:**
     - The domain agents apply the rows other domains addressed to them.
     - One `knowledge-steward` per team applies the graph, error-code and domain-map rows, and that team's W rows that name no owner.
     - The `context-map-cartographer` applies the context-map rows, in both teams' maps.
     - Every row applied is marked `(applied)`. A row that cannot be applied is marked `(not applied: <reason>)`.
   - **Finish:** run the generators and the eight checks in `CLAUDE.md` until they pass.

6. **What the apply leaves open** (`LEFT-OPEN.md`). A steward lists everything the apply left open, could not carry through, or did by interpretation, in three groups:
   - **To confirm:** changes made by interpretation, and changes to checkers or generators.
   - **To decide.**
   - **Not done.**

   Nothing in this file is answered.

7. **Ask the points to confirm** (`CONFIRMATIONS.md`).
   - Put every "to confirm" point to The Board at once, in forms, as in "How to work with The Board".
   - Where an answer needs a proposal first, such as a role for a capability with no owner or a change of method, ask the owning domain agent for a Proposal. Then put that proposal to The Board as options.
   - Record the answers in `CONFIRMATIONS.md` and in each team's decisions file.
   - Carry the answers through: the graph, entries, tool designs and domain map, then the generators and checks.
   - Mark the "to confirm" section of `LEFT-OPEN.md` as answered.

8. **Pull request.** Open the pull request on the session's branch, one per step 5 apply and one per step 7 confirmation, with a description of what was recorded, applied and left open. Then watch the pull request until it is merged. Update the open-register bullet of `CLAUDE.md` "Known gaps" with the new totals and what is still open.

## Limits

- No personal data in any item, position or file.
- A decision that names no exact capability, stage, role or subdomain is not applied. It is listed for The Board.
- A role question is never answered with a subdomain. It stays an R item until a role is chosen.
