---
id: mgmt:review/open-register-5-apply
status: draft
owner: mgmt:subdomain/governance
---

# Carrying through the fifth open register (11 December 2026)

The fifth open register is settled and confirmed by The Board ([`FINAL-SET.md`](FINAL-SET.md)). This apply carries it through, once, for every team. Sources, in order of precedence:

1. [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md): The Board's 50 answers (P-01 to P-33, R-01 to R-09, E-01 to E-06, C-01, C-02), from the options in [`CHOICES.md`](CHOICES.md).
2. [`FINAL-SET.md`](FINAL-SET.md): the 118 team items and 23 conflicts settled by consent, with the apply notes in [`ROUND-2-OUTCOME.md`](ROUND-2-OUTCOME.md) section 5 and [`ROUND-3-OUTCOME.md`](ROUND-3-OUTCOME.md).
3. [`README.md`](README.md), section "W: work with no decision needed": the work items. Each W row names who does it. This includes the **two-boards wording sweep** (one W row per team).

Settled rules, not to be reopened:
- **Escalation path** (`../open-register-3/REVISIT.md`, `CONFIRMATIONS-3.md`): a team other than the Management Team goes first to Business Support facilitation, then the Management Team decides; that decision binds, except on hiring, where it is input. A team never sends a matter to The Board.
- **Two boards** (The Board, 11 December 2026; `CLAUDE.md`): "The Board" is the user, for the agent teams only. In the ontology, "the board" is Durion's board of directors. Where a file describes a step in a human team's process "to The Board", write "the board of directors" (or "the board" once introduced). Keep decision citations such as "(The Board, P-32, 10 December 2026)": they record who decided.
- A role is not a person, and a subdomain is not a role. Never write "Governance team". Founders are not hired.

**Nobody invents.** If a source names no exact capability, stage, role, code or file, do not guess: list it under Open points. A policy answer goes into the catalog's policy entries, or the capability entries it governs, as `status: draft`. Give no figure the answer does not give; keep each flag ("figure not checked", "needs evidence"). A figure the answer fixes later stays open: write "set at the first operating budget" or similar. No personal data.

Notes go to `apply/` in this folder.

## Step 1: domain agents (all 29 at once) and the research librarian

**Domain agent.** Do not commit, push or switch branches. Read this brief, then the sources. Search them for your agent name, your item ids (`mgmt5-`, `bss5-`, `tech5-`, `pt5-`) and your capabilities' slugs.

Change only YOUR OWN domain's files: the catalog entries, specifications, contracts, policies and tool designs of the capabilities your domain owns. This includes the W rows that name you (the two-boards sweep in your own files among them) and the apply notes that name you. If a role answer names a role not yet in the graph, do not add it: list it under Graph changes needed. You may have no shell: do not try to run scripts; the main session runs them.

Tool designs: the tool check accepts only these command verbs: approve, decline, dispose, hand-over, issue, propose, publish, record, request, withdraw. An AI-led, human-approved operation needs an approval block; an approver may be stated in words when no source names a role.

Write `apply/<your-agent-name>.md` with these sections: Changed; Graph changes needed (exact ids); Error codes needed (retire, add with meaning, widen); Context-map links implied (both subdomains, both teams, label); Other domains' files (exact file and change); W rows done and not done; Open points. If nothing touches your domain, write one line saying so.

**Research librarian.** Carry out E-01 and E-02 as The Board answered them (`BOARD-ANSWERS.md`, `EVIDENCE.md`): research only on the hosts in `.claude/research-sources.yaml`, US and Canada federal only (E-03 keeps the states parked). Write findings to `apply/research-librarian.md`; add a RAG note only where the licence check allows it, with the `add-rag-source` skill. List what it could not do.

## Step 2: domain agents' cross rows, one steward per team, and the cartographer

**Domain agents** apply the "Other domains' files" rows addressed to them, and append "Stage 2" to their notes.

**Steward for `<team>`** (`knowledge-steward`). Read this brief, the sources and every notes file in `apply/`. For your team only:
1. **errors.md:** retire, add, widen as the notes and sources say. Retire a code only when grep shows that no contract table and no tool design's `errors` list, in any team, still cites it; list the codes still cited. Mark a retired code retired but keep its row, with the replacement and "fifth open register, 11 December 2026".
2. **Other domains' files:** apply the rows addressed to your team's files that name the exact file and change. List the rest.
3. **Graph:** new role nodes the role answers need; `owned_by` and `relates_to` edges; journey stage changes, typed edges and removals. Then `python3 scripts/validate_graphs.py` if you have a shell.
4. **W rows with no owning agent** for your team, including glossary fixes; the two-boards sweep in your team's `domain-map.md` and `context-map.md` prose (then `python3 scripts/generate_agents.py` if you have a shell); and a grep check that the two-boards sweep left no "to The Board" for a human-team step.
5. Delete stray files (for example `*.tmp-unused`) in a catalog or tools folder.
6. Don't edit context-map tables or generated files.

Write `apply/steward-<team>.md`: applied, not applied (with reason), still open.

**Cartographer.** Edit the context-map tables only. Draw every row that the W items, the round outcomes and the "Context-map links implied" sections give, where the row rests on a source above and names both subdomains; mirror each in both teams' maps. Keep counts in the text correct. Edit a hand-kept `domain-coupling.dot` only where a settled item changes a coupling between domains (with its table), and render it. Write `apply/context-maps.md`.

Mark every row applied "(applied)" and every row not applied "(not applied: <reason>)".

## Step 3: main session

Run the generators (`generate_tools.py`, `generate_catalog_index.py`, `generate_capability_maps.py`, `generate_diagrams.py`, `generate_agents.py`) and the eight checks in `CLAUDE.md` until they pass; write `LEFT-OPEN-5.md`; ask The Board the points to confirm; open the pull request; update CLAUDE.md "Known gaps".
