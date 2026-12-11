---
id: mgmt:review/open-register-3-apply
status: draft
owner: mgmt:subdomain/governance
---

# Carrying through the third open register (10 December 2026)

The third open register is settled ([`FINAL-SET.md`](FINAL-SET.md)). This apply carries it through, once, for every team. Sources, in order of precedence:

1. [`FINAL-SET.md`](FINAL-SET.md) section 2 and [`REVISIT.md`](REVISIT.md): **the escalation path** (E-0 to E-3). It supersedes every earlier recorded escalation decision.
2. [`BOARD-ANSWERS.md`](BOARD-ANSWERS.md): The Board's role answers (R-01 to R-55) and the evidence answers (E-01 parked; E-03 and E-04 hosts already added to `.claude/research-sources.yaml`).
3. [`FINAL-SET.md`](FINAL-SET.md) sections 3 to 8: team items settled by consent (with their round-2 and round-3 sources), policy content (P, recommended options accepted), evidence (E), roles (R), kind changes, and section 8, the work items.

Section 9 of FINAL-SET lists points still to confirm with The Board (R-16 against mgmt-081, R-17 and personal data, R-13, R-27, R-03, E-2 against reserved matters, and others). **Apply The Board's answers as given anyway**, and note in your notes file any place where an answer collides with what your files say, so the confirmation can settle it.

Nobody invents. Where a source names no exact capability, stage, role, code or file, do not guess: list it under Open points. A policy decision (P) is written into the catalog's policy entries or the capability entries it governs as `status: draft`; give no figure the decision does not give.

**The escalation path, in one paragraph (for every agent):** a team other than the Management Team that cannot reach consensus goes to Business Support for mediation (Coaching & Advice), then to the **Management Team for a decision**. That decision binds the team, except on a hiring decision, where it is direction and the team must still reach consensus. The Board weighs in only when the **Management Team** cannot reach consensus; a team never sends a dispute to The Board itself. In each team the **Consensus facilitator** sends the matter to the Management Team and records its decision; referrals to The Board are recorded on the Management side. The Management Team's own disagreements keep their path: Business Support coaching, then the CEO or the CTO, then The Board. Change every catalog entry, specification, contract, tool design (`tools/operations/*.yaml`) and review-free wording in your domain that says otherwise (for example: a team sending a matter "to Governance", "to The Board", "with each member's position"; Management outcome as "direction" on non-hiring matters; operations such as `record-board-referral`, `record-board-answer`).

Notes go to `apply-3/` in this folder.

## Step 1: domain agents (one pass each, all 29 at once)

You are carrying the third open register through, in /home/user/durion-organization (do not commit, push or switch branches). Read this brief, then the sources above, looking for everything that touches YOUR domain (search them for your agent name, your item ids such as `mgmt3-`, `bss3-`, `tech3-`, `pt3-`, and your capabilities' slugs).

Change only YOUR OWN domain's files: catalog entries, specifications, contracts, policies and tool designs of the capabilities your domain owns. Where a role answer names a role that does not exist in the graph yet, do not add it to the graph: name it under Graph changes needed.

Write `apply-3/<your-agent-name>.md` with sections: Changed; Graph changes needed (nodes, edges, roles, journey stages, with exact ids); Error codes needed (retire / add with meaning / widen); Context-map links implied (both subdomains, both teams, label); Other domains' files (exact file and change); Collisions with points to confirm; Open points. If nothing touches your domain, write one line saying so. Report back in a few lines.

## Step 2: stewards (one `knowledge-steward` per team) and the cartographer

**Steward for `<team>`.** Read this brief, the sources and every notes file in `apply-3/`. For your team only:

1. **errors.md:** retire, add, widen and narrow codes as the notes and sources say. Retire only where no contract table or tool-design `errors` list in any team still cites the code (check with grep; list the rest). Mark a retired code retired, keep the row, give the replacement and "third open register, 10 December 2026".
2. **Other domains' files:** apply the rows addressed to your team's files that name the exact file and change; list the rest.
3. **Graph:** apply the graph changes the notes and sources give for your team: new role nodes the role answers need, `owned_by` and `relates_to` edges for role answers, journey stage changes, typed edges, removals. Run `python3 scripts/validate_graphs.py`.
4. **Domain map:** change the escalation wording (the "Consensus decisions & escalation" row and any open question) to the path above, citing `open-register-3/REVISIT.md`. Management steward: also replace open question 13 with what this register leaves open (see `LEFT-OPEN-3.md` once written; until then, point to FINAL-SET section 9).
5. **Decisions:** add a section "The third open register (10 December 2026)" to your team's `domain-models/decisions-steward-survey.md`, in the format of the sections above it: the escalation answers E-0 to E-3 (every team), one row per role answer (R-xx), policy (P-xx) and evidence (E-xx) answer that concerns your team, and one row per team item of your team settled by consent, with its source. Say which earlier decisions E-0 to E-3 supersede.
6. Do not edit context-map tables or generated files.

Write `apply-3/steward-<team>.md`: applied, not applied (with reason), and anything still open.

**Cartographer.** Edit context-map tables only. Draw every row the work items in FINAL-SET section 8 and the "Context-map links implied" rows in `apply-3/` give that rest on a source above and name both subdomains, mirrored in both teams' maps. For the escalation path, replace each team's rows to Governance or The Board for unresolved disputes with rows from the team's Consensus decisions & escalation to Business Support's Consensus facilitation & escalation support (mediation) and to the Management Team (decision), and keep The Board's row only from the Management side. Keep counts in the text correct. Then run `python3 scripts/generate_diagrams.py`, render changed diagrams to PNG, look at them, and update the hand-kept `domain-coupling.dot` only if a coupling between domains changes. Write `apply-3/context-maps.md`.

## Step 3: main session

Update `.claude/teams.yaml` and CLAUDE.md escalation wording; run the generators and the eight checks; write `LEFT-OPEN-3.md`; ask The Board the points to confirm; update the pull request and CLAUDE.md "Known gaps".
