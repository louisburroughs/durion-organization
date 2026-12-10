---
id: mgmt:domain-model/review/open-register-2/brief
status: draft
owner: Management Team (Governance)
---

# Second open register: everything still unsettled (brief)

The Board asked on 9 December 2026 for the remaining open items to be settled with the `settle-open-items` skill. This is step 2 of that skill. Every item still open after the first open register (`../open-register/`) and The Board's confirmations is gathered into one register and sorted by kind. Then the teams' design choices go through **one** consensus round together.

You are a knowledge steward. **You list and sort. You settle nothing and invent nothing.** Work only from the files below.

## Sources (read all of them)

1. `../open-register/LEFT-OPEN.md`, every section except "To confirm" (The Board answered that one; see `../open-register/CONFIRMATIONS.md`):
   - "Not applied: no exact change named"
   - "Open points from the domain agents"
   - "Housekeeping"
2. `../open-register/CONFIRMATIONS.md` and the four teams' `domain-models/decisions-steward-survey.md`, section "The open register: points confirmed (9 December 2026)". Use them to check whether an item is now settled. For example, the four capabilities that had no accountable role now have one, and role questions bss-028, pt-044, pt-047 and pt-049 are answered.
3. `ontologies/technical/domain-models/reviews/journey-branches.md`, section 7 "Open questions", together with the "Outcome" note at its top.
4. `ontologies/management/domain-models/domain-map.md`, open question 13: the 84 P, R and E items of the first register.
   - Carry each one over with its kind unchanged.
   - Mark one **S** only if a recorded decision has since answered it, and cite the decision.
   - Don't re-sort them into T.
5. To check whether an item is already settled:
   - each team's `domain-models/decisions-steward-survey.md`, all sections;
   - `../open-register/FINAL-SET.md`;
   - the files themselves (graph, catalog entry, tool design). An item the files already show as done is **S**.

## Your scope

You cover the items whose owning agent belongs to your team, by prefix: `mgmt-`, `bss-`, `tech-` or `pt-`. The owning agent is the one the source names, in backticks or as the heading it sits under.
- An item with owning agents from several teams goes to the team of the **first** agent named.
- An item that names no agent goes to the team whose file or capability it concerns.
- Items in "Not applied" go to the team of the steward file they came from (`stage2-<team>.md`).
- A "Housekeeping" bullet that covers several teams is split into one row per team.

## Sorting: each item gets exactly one kind

- **S: settled already.** Cite the decision or show that the file already holds it.
- **W: work with no decision needed.** Carrying through what a recorded decision already fixes. Examples: writing the TODO permission descriptions, retesting or flagging competency questions, retiring an error code nothing uses (the mgmt-099 rule), rewriting stale notes, a Component sourcing proposal for a tool design. Say what the work is and who does it.
- **T: a team can settle it by consensus.** A design question with a real choice: where something sits, which capability, a stage, an edge, a mode, a deviation kind, whether a link exists, which existing capability a decision means when it names only a subdomain. State the question in one line, give lettered options where the source suggests them, and name the deciding team and any other teams' agents that must take part.
- **P: policy content.** A figure, limit, amount, period, list or rule text. Never put to teams.
- **R: a role question.** Who holds a responsibility. Parked until roles are agreed.
- **E: needs evidence.** Turns on law or facts not in the RAG.

When an item mixes kinds, split it into one row per kind.

## Output

Write `register-<team>.md` in this folder, where `<team>` is management, business-support, technical or product-team. Start it with front matter:
- `id: mgmt:domain-model/review/open-register-2/<team>`
- `status: draft`
- `owner: Management Team (Governance)`

Then give one table:

| Id | Kind | Item (one line) | Owning agent(s) | Source (file and section, with the first register's id if it has one) | Note (for S: the decision; for T: the question and options; for W: the work) |

- Ids are `<prefix>2-NNN` (mgmt2-001, bss2-001, tech2-001, pt2-001).
- One item per row.
- Merge exact duplicates within your team into one row that lists every source.
- End with a line giving the count for each kind.

Don't edit any other file, and don't commit. Reply with only the counts per kind.
