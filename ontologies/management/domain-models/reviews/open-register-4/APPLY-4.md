---
id: mgmt:review/open-register-4-apply
status: draft
owner: mgmt:subdomain/governance
---

# Carrying through the fourth open register (11 December 2026)

The fourth open register is settled ([`FINAL-SET.md`](FINAL-SET.md)). This apply carries it through, once, for every team. Sources, in order of precedence:

1. [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md): The Board accepted every recommended option in [`CHOICES.md`](CHOICES.md) (P-01 to P-42, R-01 to R-15, E-01 to E-03, C-01, C-02, C-07, C-08) and answered the five without one:
   - **C-03:** research consent records are kept as long as the material plus 12 months (P-12 governs; P-52 follows it).
   - **C-04:** profit for profit sharing is Business Support Financial Advisory's definition: the product P&L's operating profit less a reserve share, with losses carried forward.
   - **C-05:** personal data is masked before any product material goes to a Technical Team sandbox or is used for reverse engineering. This is a privacy-policy rule. P-69 also stands. No masking method is named.
   - **C-06:** on a finance legal hold placed by the Records manager, the records-to-preserve contract goes to Records management & retention, not Accounting & financial reporting.
   - **E-04:** who owns the Positivity IP is still undecided.
2. [`FINAL-SET.md`](FINAL-SET.md): the team items settled by consent, from [`ROUND-2-OUTCOME.md`](ROUND-2-OUTCOME.md) section 2, with section 6 (apply notes), and [`ROUND-3-OUTCOME.md`](ROUND-3-OUTCOME.md).
3. [`README.md`](README.md), section "W: work with no decision needed": the 90 work items. Each W row names the agents who do it.

The escalation path is unchanged from the third register ([`../open-register-3/REVISIT.md`](../open-register-3/REVISIT.md)).

Nobody invents. If a source names no exact capability, stage, role, code or file, do not guess: list it under Open points. A policy answer (P) goes into the catalog's policy entries, or the capability entries it governs, as `status: draft`. Give no figure the answer does not give, and keep each agent's flag ("figure not checked", "needs evidence"). A figure the answer says is fixed later stays open: write "set at the first operating budget" or similar.

Notes go to `apply-4/` in this folder.

## Step 1: domain agents (one pass each, all 29 at once)

You are carrying the fourth open register through, in /home/user/durion-organization. Do not commit, push or switch branches. Read this brief, then the sources above. Look for everything that touches YOUR domain: search them for your agent name, your item ids (`mgmt4-`, `bss4-`, `tech4-`, `pt4-`) and your capabilities' slugs.

Change only YOUR OWN domain's files: the catalog entries, specifications, contracts, policies and tool designs of the capabilities your domain owns. This includes the W rows that name you, and the apply notes in ROUND-2-OUTCOME section 6 that name you. If a role answer names a role that is not in the graph yet, do not add it to the graph: list it under Graph changes needed.

Write `apply-4/<your-agent-name>.md` with these sections:

- Changed.
- Graph changes needed: nodes, edges, roles and journey stages, with exact ids.
- Error codes needed: retire, add (with meaning) or widen.
- Context-map links implied: both subdomains, both teams, and the label.
- Other domains' files: the exact file and change.
- W rows done and not done.
- Open points.

If nothing touches your domain, write one line saying so. Report back in a few lines.

## Step 2: stewards (one `knowledge-steward` per team) and the cartographer

**Steward for `<team>`.** Read this brief, the sources and every notes file in `apply-4/`. For your team only:

1. **errors.md:** retire, add, widen and narrow codes as the notes and sources say.
   - Retire a code only where no contract table, and no tool design's `errors` list, in any team still cites it. Check with grep, and list the codes still cited.
   - Mark a retired code retired but keep its row. Give the replacement and "fourth open register, 11 December 2026".
2. **Other domains' files:** apply the rows addressed to your team's files that name the exact file and change. List the rest.
3. **Graph:** apply the graph changes that the notes and sources give for your team:
   - new role nodes that the role answers need;
   - `owned_by` and `relates_to` edges for the role answers;
   - journey stage changes, typed edges and removals.

   Then run `python3 scripts/validate_graphs.py`.
4. **Work items (W) with no owning agent, for your team:**
   - Management: the RAG licence on `bss:rag/usc-42-2000e-7` is the Business Support steward's job (it is a US source, not "Government of Canada").
   - Business Support: fix that licence.
   - Every team: make the glossary fixes its W rows name.
5. Do not edit context-map tables or generated files. The decisions are already recorded in `decisions-steward-survey.md`. Add only a line where your apply changes a row's status.

Write `apply-4/steward-<team>.md`: what you applied, what you did not apply (with the reason), and anything still open.

**Cartographer.** Edit the context-map tables only.

- Draw every row that the W items, the round outcomes and the "Context-map links implied" sections in `apply-4/` give, where the row rests on a source above and names both subdomains. Mirror each row in both teams' maps.
- For tech4-074, apply only the four points that `tech-architecture-standards` set. Pairs 1 to 6 are not agreed.
- Keep the counts in the text correct.
- Run `python3 scripts/generate_diagrams.py`, render the changed diagrams to PNG and look at them.
- Edit the hand-kept `domain-coupling.dot` only where a settled item changes a coupling between domains, with its table.

Write `apply-4/context-maps.md`.

## Step 3: main session

Run the generators and the eight checks, write `LEFT-OPEN-4.md`, ask The Board the points to confirm, then open the pull request and update CLAUDE.md "Known gaps".
