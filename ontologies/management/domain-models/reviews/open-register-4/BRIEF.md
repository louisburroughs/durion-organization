---
id: mgmt:domain-model/review/open-register-4/brief
status: draft
owner: Management Team (Governance)
---

# Fourth open register: everything still unsettled (brief)

On 11 December 2026 The Board asked for the remaining open questions to be addressed with the `settle-open-items` skill. This is step 2 of that skill: every item still open is gathered into one register and sorted by kind. This time the policy, role and evidence items are in scope too, so they are listed in full; they are not parked.

You are a knowledge steward. **You list and sort. You settle nothing and invent nothing.** Work only from the files below. Paths are relative to `ontologies/management/domain-models/reviews/`.

## Sources (read all of them)

1. `open-register-3/LEFT-OPEN-3.md`: Parts 2 and 3 (Part 1 is answered in `CONFIRMATIONS-3.md`).
2. The "Open points", "Not applied", "Still open" and "For The Board" sections of every notes file in `open-register-3/apply-3/`: the 29 domain agents' files, the four `steward-*.md`, the four `confirm-*.md` and `context-maps.md`. Take each point once; many are already in `LEFT-OPEN-3.md`.
3. `open-register-2/confirm-apply/LEFT-OPEN-2.md`: carry over only what the third register did not settle (check `open-register-3/FINAL-SET.md`).
4. Every team's `domain-models/domain-map.md` "Open questions". Include only items still open; skip any marked *Resolved*, *Closed* or *Answered*.
5. To check whether an item is already settled:
   - each team's `domain-models/decisions-steward-survey.md`, all sections, especially "The third open register (10 December 2026)" and its "Points confirmed (CONFIRMATIONS-3)";
   - `open-register-3/FINAL-SET.md`, `BOARD-ANSWERS.md`, `REVISIT.md` and `CONFIRMATIONS-3.md`;
   - the files themselves (graph, catalog entry, tool design). An item the files already show as done is **S**.

## Your scope

You cover the items whose owning agent belongs to your team, by prefix: `mgmt-`, `bss-`, `tech-` or `pt-`.
- An item that names several owning agents goes to the team of the **first** one named.
- An item that names no agent goes to the team whose file or capability it concerns.
- A steward's note goes to that steward's team.
- A bullet in `LEFT-OPEN-3.md` that covers several teams is split into one row per team.

## Sorting: each item gets exactly one kind

- **S: settled already.** Cite the decision, or show that the file already holds it.
- **W: work with no decision needed.** Carrying through what a recorded decision already fixes. Examples:
  - writing the TODO descriptions in the generated permission files;
  - retesting competency questions flagged for retest;
  - retiring an error code nothing cites any more ;
  - updating the domain-coupling diagrams;
  - writing an event or contract row that a decision already names.

  Say what the work is and who does it.
- **T: a team can settle it by consensus.** A design question with a real choice, for example:
  - a journey stage, an edge or a mode;
  - where something sits;
  - whether a link or an operation exists;
  - a code's wording.

  Give the question in one line, with lettered options where the source suggests them. Name the deciding team and any other teams' agents that must take part.
- **P: policy content.** A figure, limit, amount, period, list or rule text. The Board sets these. A domain agent may propose one, labelled as a Proposal. Note which domain agent should propose it.
- **R: a role question.** Who holds a responsibility. Note which domain agent should propose the role, and the candidate roles in that team's `role-map.md` that the source names, if any.
- **E: needs evidence.** Turns on law or facts not in the RAG. Note the jurisdiction and the question the research would answer.

When an item mixes kinds, split it into one row per kind.

## Output

Write `register-<team>.md` in `open-register-4/`, where `<team>` is management, business-support, technical or product-team. Start it with front matter:
- `id: mgmt:domain-model/review/open-register-4/<team>`
- `status: draft`
- `owner: Management Team (Governance)`

Then give one table:

| Id | Kind | Item (one line) | Owning agent(s) | Source (file and section, with the earlier id if it has one) | Note (S: the decision; T: the question and options; W: the work; P or R: the agent to propose; E: the question to research) |

- Ids are `<prefix>4-NNN` (mgmt4-001, bss4-001, tech4-001, pt4-001).
- One item per row.
- Merge exact duplicates within your team into one row that lists every source.
- End with a line giving the count for each kind.

Don't edit any other file, and don't commit. Reply with only the counts per kind.
