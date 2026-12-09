---
id: mgmt:domain-model/review/open-register/brief
status: draft
owner: Management Team (Governance)
---

# One register of everything still unsettled (brief)

The Board asked (9 December 2026) that unsettled items stop being fed through the consensus process a few at a time. Instead every unsettled item is gathered into one register, sorted by kind, and the items a team can settle go through **one** consensus round together.

You are a knowledge steward. **You list and sort; you settle nothing and invent nothing.** Work only from the files below.

## Sources (read all of them)

1. `ontologies/management/domain-models/reviews/survey-knock-on/README.md`, sections 1 to 7.
2. The stage-2 result files and open-point rows of the three later rounds: `survey-knock-on/conflicts/apply/stage2-*.md`, `survey-knock-on/conflicts/open-points/apply/stage2-*.md`, `survey-knock-on/conflicts/open-points/leftovers/apply/stage2-*.md`, and the "Open points" sections of the domain agents' notes in `conflicts/open-points/leftovers/apply/*.md`.
3. Every team's `domain-models/domain-map.md` "Open questions" section (Management and Product Team have one; for Business Support and Technical, any row in the domain map saying a point is open).
4. To check whether an item is already settled: each team's `domain-models/decisions-steward-survey.md` (all sections, including "Conflicts between decisions", "Open points from the conflicts" and "What the open points left"), and the OUTCOME.md files under `survey-knock-on/conflicts/`.

## Your scope

You cover the items whose owning agent (named in the source, in backticks such as `mgmt-human-resources`) belongs to your team: prefix `mgmt-`, `bss-`, `tech-` or `pt-`. An item with several owning agents from different teams goes to the team of the **first** agent named. An item that names no agent: assign it to the team whose file or capability it concerns; if still unclear, put it under your team only if you are the Management steward.

## Sorting: each item gets exactly one kind

- **S — settled already.** A later decision covers it (cite the decision: file and row, e.g. `leftovers/OUTCOME.md L1`). It needs only carrying through, or nothing.
- **W — work, no decision needed.** Carrying something through that a recorded decision already fixes: regenerating, rewording to match a decision, retiring an error code nothing cites, retesting competency questions, adding an operation a contract already requires, rewriting review notes. Say what the work is.
- **T — a team can settle it by consensus.** A design question with a real choice: where something sits, which capability or subdomain, a stage order, an edge, a mode, whether a link exists. State the question in one line, and the team that would decide (the owning team; name other teams' agents that must take part).
- **P — policy content.** A figure, limit, amount, period, list or rule text that is policy content, not a design choice. Not put to teams (The Board's standing instruction).
- **R — a role question.** Who holds a responsibility. Parked until roles are agreed (CLAUDE.md).
- **E — needs evidence.** Turns on law or facts not in the RAG (state law, a jurisdiction, a market fact).

When an item mixes kinds, split it into one line per kind.

## Output

Write `ontologies/management/domain-models/reviews/open-register/register-<team>.md` (team = management, business-support, technical or product-team) with front matter (`id: mgmt:domain-model/review/open-register/<team>`, `status: draft`, `owner: Management Team (Governance)`), then one table:

| Id | Kind | Item (one line) | Owning agent(s) | Source (file, section or row) | Note (for S: the decision; for T: the question; for W: the work) |

Ids are `<prefix>-NNN` (mgmt-001, bss-001, tech-001, pt-001). One item per row; merge exact duplicates found in several sources into one row listing every source. End with a counts line per kind. Do not edit any other file. Do not commit.
