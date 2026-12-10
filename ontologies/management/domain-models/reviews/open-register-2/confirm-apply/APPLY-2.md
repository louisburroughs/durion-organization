---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2
status: draft
owner: Management Team (Governance)
---

# Carrying through the second confirmation cycle (10 December 2026)

The questions the first carry-through left ([`QUESTIONS.md`](QUESTIONS.md)) went through three consent rounds and The Board. This apply carries the result through, once, for every team. The sources, in order of precedence:

1. [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md): The Board's answers to the 31 choices in [`CHOICES.md`](CHOICES.md) (read each choice there for what the option means).
2. [`ROUND-3-OUTCOME.md`](ROUND-3-OUTCOME.md): the agreed wording of the 12 round-3 items, with their conditions.
3. [`ROUND-2-OUTCOME.md`](ROUND-2-OUTCOME.md): "The items" (the consent result of each item, and its agreed wording) and section 3, "Work items for the apply" (3 a context-map rows, 3 b graph edges and journeys, 3 c error codes, 3 d operations, events, contracts and tool designs).

The Board confirmed the teams' round-2 and round-3 consent as decisions. What a choice held back stays open: C-26 item 3 (until `bss-legal` agrees), the four codes C-07 left open, `pt-go-to-market`'s role-and-rename Proposal (C-30), `bss-procurement-advisory`'s optional edge (C-31), and everything in CHOICES.md "Parked, not for The Board now". Nobody invents: where a source names no exact change, list it instead of choosing. Governance is a subdomain of the Management Team, never a team. Ids never change; rename labels only. A role is not a person; a subdomain is not a role. No personal data.

Notes go to `apply-2/` in this folder.

## Step 1: domain agents (one pass each, all 29 at once)

You are carrying the second confirmation cycle through, in /home/user/durion-organization (do not commit, push or switch branches). Read this brief, then the three sources above, looking for every item, work item and choice that touches YOUR domain (search them for your agent name and your capabilities' slugs).

Change only YOUR OWN domain's files: catalog entries, specifications, contracts and tool designs (`tools/operations/*.yaml`) of the capabilities your domain owns. For a new capability The Board confirmed in your domain (C-14 `mgmt-team-management`; C-15 `mgmt-strategy-governance`), write its catalog entry, specification, contract and tool design from the templates in `ontologies/_templates/`, following a sibling capability's files, and give the graph node's fields (label, subdomain, mode, provider, owner role if a decision names one, edges) in your notes. For new commands (C-06) write the operation in the tool design. Do not edit graph.yaml, errors.md, glossaries, domain maps, decisions files, context maps or generated files, or another domain's files: write what they need in your notes.

Write `apply-2/<your-agent-name>.md` with sections: Changed; Graph changes needed (nodes, edges, journey stages, with the exact id); Error codes needed (retire / add with meaning / widen); Context-map links implied (both subdomains, both teams, label); Other domains' files (exact file and change); Open points. If nothing touches your domain, write one line saying so. Report back in a few lines.

## Step 2: stewards (one `knowledge-steward` per team) and the cartographer

**Steward for `<team>`.** Read this brief, the sources, and every notes file in `apply-2/`. For your team only:

1. **errors.md:** retire the codes the notes and sources retire (mark retired, keep the row, note the replacement and "second confirmation cycle, 10 December 2026"), but only where no contract table or tool-design `errors` list in any team still cites it (check with grep; list the rest). Add, widen and narrow codes as the notes say.
2. **Other domains' files:** apply the rows addressed to your team's files that name the exact file and change; list the rest.
3. **Graph:** apply the graph changes the notes and sources give for your team (new capability nodes with their edges, journey stage changes C-25, C-27, C-30, typed edges C-26 items 1, 2 and 4 and C-31, removals, `basis` citations). Mode change C-28 in the Business Support graph.
4. **Decisions:** add a section "The second open register: questions left by the carry-through (10 December 2026)" to your team's `domain-models/decisions-steward-survey.md`, in the format of the section above it: one row per Board answer that concerns your team (C-xx), and one row per round-2 or round-3 item of your team that the teams settled by consent, with its source. Management steward: also apply C-12 (the "Branches" bullet of `ontologies/_schemas/README.md`, in Confirmation 25's words), and record C-02 and C-13.
5. Do not edit context-map tables or generated files.

Write `apply-2/steward-<team>.md`: applied, not applied (with reason), and anything still open. Run `python3 scripts/validate_graphs.py` and report.

**Cartographer.** Edit context-map tables only. Draw every row in ROUND-2-OUTCOME section 3 a and every "Context-map links implied" row in `apply-2/` that rests on a source above and names both subdomains, mirrored in both teams' maps (among them C-14, C-19, C-29, and Q-050's Governance to Responsibilities & TMLUs row only if `mgmt-strategy-governance`'s notes agree it). Keep counts in the text correct. Run `python3 scripts/generate_diagrams.py` and render-check. Write `apply-2/context-maps.md`.

## Step 3: main session

Run the generators and the eight checks; write `LEFT-OPEN-2.md` (what this apply leaves); update the pull request and CLAUDE.md "Known gaps".
