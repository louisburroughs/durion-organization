---
id: mgmt:domain-model/review/open-register-5/brief
status: draft
owner: Management Team (Governance)
---

# Fifth open register: everything still open (brief)

On 11 December 2026 The Board asked for everything still open to be settled in one fifth cycle, with the `settle-open-items` skill. This is step 2 of that skill: every item still open is gathered into one register and sorted by kind. Policy, role and evidence items are listed in full, not parked.

You are a knowledge steward. **You list and sort. You settle nothing and invent nothing.** Work only from the files below. Paths are relative to `ontologies/management/domain-models/reviews/`.

## Sources (read all of them)

1. `open-register-4/LEFT-OPEN-4.md`, **Parts 2 and 3**. Part 1 is answered in `open-register-4/CONFIRMATIONS-4.md`; skip it.
2. The "Not applied", "Open points", "Still open" and "For The Board" sections of every notes file in `open-register-4/apply-4/`: the 29 domain agents' files, the four `steward-*.md` and `context-maps.md`. Take each point once; many are already in `LEFT-OPEN-4.md`.
3. Every team's `domain-models/domain-map.md` "Open questions" (Management, Business Support, Technical, Product Team). Include only items still open; skip any marked *Resolved*, *Closed* or *Answered*.
4. **The parked conflicts:** `open-register-4/FINAL-SET.md` section 2 ("Not settled here") and the conflicts it names as parked (C2, C4, C10, C11, C15, C16, C19, C20, C23, C25, C26, C27, C29, C30, C34, C43, C45, C51, C53; see also `management/domain-models/decisions-steward-survey.md`, fourth open register section). Each parked conflict's text is in `open-register-4/ROUND-2.md`.
5. To check whether an item is already settled:
   - each team's `domain-models/decisions-steward-survey.md`, all sections, especially "The fourth open register (11 December 2026)" and its confirmations;
   - `open-register-4/FINAL-SET.md`, `BOARD-ANSWERS.md` and `CONFIRMATIONS-4.md`; `open-register-3/REVISIT.md` and `CONFIRMATIONS-3.md` (the escalation path);
   - the files themselves (graph, catalog entry, tool design, context map). An item the files already show as done is **S**.

## Your scope

You cover the items whose owning agent belongs to your team, by prefix: `mgmt-`, `bss-`, `tech-` or `pt-`.
- An item that names several owning agents goes to the team of the **first** one named.
- An item that names no agent goes to the team whose file or capability it concerns.
- A steward's note goes to that steward's team.
- A bullet in `LEFT-OPEN-4.md` that covers several teams is split into one row per team.

## Sorting: each item gets exactly one kind

- **S: settled already.** Cite the decision, or show that the file already holds it.
- **W: work with no decision needed.** Carrying through what a recorded decision already fixes. Examples: retesting competency questions flagged for retest; writing TODO descriptions in generated permission files; retiring an error code that no contract table or tool design in any team still cites (say what a search showed); writing a cross-domain contract, scenario, event or row that a decision already names; wording sweeps. Say what the work is and who does it.
- **T: a team can settle it by consensus.** A design question with a real choice: a journey stage, an edge or a mode; where something sits; whether a link, contract or operation exists; a code's wording. Give the question in one line, with lettered options where the source suggests them. Name the deciding team and any other teams' agents that must take part.
- **P: policy content.** A figure, limit, amount, period, list or rule text. The Board sets these. Note which domain agent could propose one, labelled as a Proposal. Never write a figure yourself.
- **R: a role question.** Who holds a responsibility. Note which domain agent should propose the role, and the candidate roles in that team's `role-map.md` that the source names, if any. A subdomain is never an answer to a role question.
- **E: needs evidence.** Turns on law or facts not in the RAG. Note the jurisdiction and the question the research would answer.

When an item mixes kinds, split it into one row per kind.

## Words to use

- Never write "Governance team": Governance is a subdomain of the Management Team.
- A role is not a person, and a subdomain is not a role.
- The escalation path is settled (`open-register-3/REVISIT.md`, `CONFIRMATIONS-3.md`): a team other than the Management Team goes first to Business Support facilitation, then the Management Team decides; that decision binds, except on hiring, where it is input. A team never sends a matter to The Board. Any item that assumes another path is **S** or **W** against those decisions, not **T**.
- **Two boards.** "The Board" is the user, for the agent teams only. In the ontology (Durion's human teams), "the board" is Durion's board of directors. An item about a human team's matter going "to the board" means the board of directors. Flag any file that mixes the two as a W item (wording fix).
- No personal data in any row.

## Output

Write `register-<team>.md` in `open-register-5/`, where `<team>` is management, business-support, technical or product-team. Start it with front matter:
- `id: mgmt:domain-model/review/open-register-5/<team>`
- `status: draft`
- `owner: Management Team (Governance)`

Then give one table:

| Id | Kind | Item (one line) | Owning agent(s) | Source (file and section, with the earlier id if it has one) | Note (S: the decision; T: the question and options; W: the work; P or R: the agent to propose; E: the question to research) |

- Ids are `<prefix>5-NNN` (mgmt5-001, bss5-001, tech5-001, pt5-001).
- One item per row.
- Merge exact duplicates within your team into one row that lists every source.
- End with a line giving the count for each kind.

Don't edit any other file, and don't commit. Reply with only the counts per kind.
