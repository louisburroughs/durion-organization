---
id: mgmt:domain-model/review/open-register-3/brief
status: draft
owner: Management Team (Governance)
---

# Third open register: everything still unsettled (brief)

On 10 December 2026 The Board asked for the remaining open questions to be addressed with the `settle-open-items` skill. This is step 2 of that skill: every item still open is gathered into one register and sorted by kind. This time the policy, role and evidence items are in scope too, so they are listed in full; they are not parked.

You are a knowledge steward. **You list and sort. You settle nothing and invent nothing.** Work only from the files below. Paths are relative to `ontologies/management/domain-models/reviews/`.

## Sources (read all of them)

1. `open-register-2/confirm-apply/LEFT-OPEN-2.md`, every section.
2. The "Open points", "Not applied" and "For The Board" sections of every notes file in `open-register-2/confirm-apply/apply-2/`. Include the 29 domain agents' files, the four `steward-*.md` files, `context-maps.md` and `board-points.md`. Many points there are already summarised in `LEFT-OPEN-2.md`: take each point once.
3. `ontologies/management/domain-models/domain-map.md`, "Open questions":
   - Open question 13 lists 111 items: 55 P, 40 R and 16 E. Carry each one over with its kind and its second-register id. Mark it **S** only if a recorded decision has since answered it, and cite that decision.
   - Open questions 4, 5, 6, 7, 10, 11 (L2) and 14. Open question 14 is now answered: by C-12 and C-13 in `open-register-2/confirm-apply/BOARD-ANSWERS.md`. Check each of the others the same way.
4. The other three teams' `domain-models/domain-map.md` "Open questions" sections. Include only items that are still open; skip any marked *Resolved* or *Closed*.
5. To check whether an item is already settled:
   - each team's `domain-models/decisions-steward-survey.md`, all sections, especially "The second open register: questions left by the carry-through (10 December 2026)";
   - `open-register-2/confirm-apply/BOARD-ANSWERS.md` (C-01 to C-32, D-01 to D-13);
   - the files themselves (graph, catalog entry, tool design). An item the files already show as done is **S**.

## Your scope

You cover the items whose owning agent belongs to your team, by prefix: `mgmt-`, `bss-`, `tech-` or `pt-`.
- An item that names several owning agents goes to the team of the **first** one named.
- An item that names no agent goes to the team whose file or capability it concerns.
- A steward's note goes to that steward's team.
- A bullet in `LEFT-OPEN-2.md` that covers several teams is split into one row per team.

## Sorting: each item gets exactly one kind

- **S: settled already.** Cite the decision, or show that the file already holds it.
- **W: work with no decision needed.** Carrying through what a recorded decision already fixes. Examples:
  - writing the TODO descriptions in the generated permission files;
  - retesting competency questions flagged for retest;
  - retiring an error code nothing cites any more (Management open question 12);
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

Write `register-<team>.md` in `open-register-3/`, where `<team>` is management, business-support, technical or product-team. Start it with front matter:
- `id: mgmt:domain-model/review/open-register-3/<team>`
- `status: draft`
- `owner: Management Team (Governance)`

Then give one table:

| Id | Kind | Item (one line) | Owning agent(s) | Source (file and section, with the earlier id if it has one) | Note (S: the decision; T: the question and options; W: the work; P or R: the agent to propose; E: the question to research) |

- Ids are `<prefix>3-NNN` (mgmt3-001, bss3-001, tech3-001, pt3-001).
- One item per row.
- Merge exact duplicates within your team into one row that lists every source.
- End with a line giving the count for each kind.

Don't edit any other file, and don't commit. Reply with only the counts per kind.
