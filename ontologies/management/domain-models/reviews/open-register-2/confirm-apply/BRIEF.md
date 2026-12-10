---
id: mgmt:domain-model/review/open-register-2/confirm-apply/brief
status: draft
owner: Management Team (Governance)
---

# Carrying through The Board's confirmations of 10 December 2026

The source is [`../CONFIRMATIONS.md`](../CONFIRMATIONS.md) (25 points), read with [`../LEFT-OPEN.md`](../LEFT-OPEN.md) (the points' full descriptions and sources) and the apply notes in [`../apply/`](../apply/). Nobody invents: where a confirmation names no exact change, list it in your notes instead of choosing. Governance is a subdomain of the Management Team, never a team. Ids never change; rename labels only.

## Step 1: stewards prepare (one `knowledge-steward` per team)

Write `confirm-apply/lists-<team>.md` with three lists for your team, and change no other file:

1. **Point 16, settled codes:** every `<prefix>.undecided.*` code in your team's `knowledge-catalog/contracts/errors.md` (not marked retired) whose question a recorded decision answers. Recorded decisions are the "Decisions from review" tables in the domain map and every row of `decisions-steward-survey.md`. For each: code, the decision (file, section, id or row), one line on why it answers the code, the files that cite it (contract tables and tool-design `errors` lists), and the owning domain agent (from `.claude/README.md`, by the capability's domain). Leave a code out where the match is doubtful, and list it separately as doubtful.
2. **Point 15, codes to retire now:** the codes named in point 15 of `LEFT-OPEN.md` that belong to your team; for each, every file that cites it, the replacement code if a recorded decision or notes row names one, otherwise "no replacement named", and the owning agent of each citing file.
3. **Point 23, events with no other side:** run `python3 scripts/validate_tools.py` and list every warning for your team's files (event emitted but not consumed, or consumed but not emitted), grouped by the owning domain agent of the tool design, with the event id and the team whose agent would be the other side where the event id names it.

## Step 2: domain agents apply (one pass per domain agent)

Each domain agent reads this brief, `CONFIRMATIONS.md`, the four `lists-*.md` files and `LEFT-OPEN.md`, and changes only its own domain's catalog entries, specifications, contracts and tool designs. It writes `confirm-apply/<agent>.md` with the same sections as the earlier apply notes (Changed; Graph changes needed; Error codes needed; Context-map links implied; Domain map; Other domains' files; Open points) plus a section **Proposals for The Board** for points 8 and 21.

### Step 2 instructions given to each domain agent

You are doing Step 2 of carrying The Board's confirmations through, in /home/user/durion-organization (branch durion-claude/peaceful-goldberg-r3g9ug; do not commit, push or switch branches; the main session commits).

Read first: ontologies/management/domain-models/reviews/open-register-2/confirm-apply/BRIEF.md, ../CONFIRMATIONS.md, ../LEFT-OPEN.md, and the four lists in confirm-apply/ (lists-management.md, lists-business-support.md, lists-technical.md, lists-product-team.md). Other agents run at the same time, each on its own domain.

Change only YOUR OWN domain's files: catalog entries, specifications, contracts and tool designs (tools/operations/*.yaml) for the capabilities your domain owns. Do not edit graph.yaml, errors.md, glossaries, domain maps, context maps, generated files, or other domains' files: write what those need into your notes for the stewards.

What to apply, where it touches your domain:
- The confirmations of points 1, 2, 3, 5, 9, 10, 13, 14, 15, 19 and 20 (CONFIRMATIONS.md gives The Board's choice for each).
- Point 15: replace the citations of the listed codes in your files with the replacement a decision names. Where no decision names a replacement, do not invent one: remove nothing, and list the code and file under Open points so The Board can be asked.
- Point 16: for every code in the lists whose owning agent is you, confirm or reject the steward's match (settled and doubtful lists). For each confirmed code, change your contracts and tool designs so the condition the decision settles is no longer "undecided" (remove the code from tables and errors lists, or replace it with the code the decision implies), and list it under "Error codes needed" as "retire <code>". Keep doubtful codes open unless you find the decision really settles them.
- Point 23: for each event warning the lists give for your domain, name the missing other side (consumer or emitter) from your contracts and the context maps, and fix your own tool designs where the fix is in your files (for example an event id that does not match the other side's). Where the other side is another domain's, write it under "Other domains' files".
- Point 8 (only if you are pt-finance, pt-product-development or mgmt-shared-operations) and point 21 (only mgmt-shared-operations): write your proposals under "Proposals for The Board", labelled Proposal.

Rules: invention only inside your domain, only to answer this, labelled Proposal. Never invent figures, laws, citations or decisions. A role is not a person; a subdomain is not a role; Governance is a subdomain of the Management Team (never "Governance team"); founders are not hired. No personal data.

Write your notes to ontologies/management/domain-models/reviews/open-register-2/confirm-apply/<your-agent-name>.md with sections: Changed; Graph changes needed; Error codes needed; Context-map links implied; Domain map; Other domains' files; Open points; Proposals for The Board. Report back in a few lines: files changed, codes to retire, codes left open, event fixes, proposals.


## Step 3: stewards and the cartographer

As stage 2 of the earlier apply: one steward per team applies graph, error-code, domain-map and other-domains' rows for its team, and the shared-file changes of points 24 and 25 (the Management steward edits `ontologies/_schemas/README.md` and closes Management open question 14). The cartographer edits context-map tables only (diagrams are generated by `scripts/generate_diagrams.py`): the Governance row to The Board in every team's map (point 6) and the fraud-findings reader rows (point 20). Then the main session runs the generators and the eight checks.

### Step 3 instructions given to each steward

You are the steward for one team (`<team>`). Read this brief, `../CONFIRMATIONS.md`, `lists-<team>.md` and every domain agent's notes file in this folder (all 29: rows for your team can sit in any agent's notes). Apply, for your team only:

1. **errors.md**: retire every code an owning agent confirmed for retirement (mark `retired`, keep the row, note the replacement and "Confirmation 16, 10 December 2026" or the point that retired it). Where an agent says a code retires only after another agent drops its citations, retire it only if no contract table or tool-design `errors` list in any team still cites it (check with grep). Add every new code the agents cite (meaning from the agent's notes), widen "Raised by"/meanings the notes ask for, and narrow meanings the notes ask for.
2. **Other domains' files**: apply the rows other agents addressed to your team's domains (for example a `consumes` entry an agent named for your tool design, or a citation to replace), where the row names the exact file and change. Where it names no exact operation or needs a choice, do not choose: list it.
3. **Graph** (`knowledge-graph/graph.yaml`): the graph changes the notes list for your team (journey stage gaps reworded or removed, edge `basis` citations, nodes removed or added by a confirmation). Point 3 (Management steward): remove the invariant `budget-check-result-binds-the-vacancy` (catalog file and graph node with its edges) and add the policy's `governed_by` edge and the operating-budget-planning slot node link as CONFIRMATIONS point 3 says. Points 8 and 21 are NOT applied (they wait for The Board).
4. **Domain map / decisions files**: point 19 (Technical steward: add "Superseded by Management Team Management 10 (10 December 2026)" to Technical Team Management 8's Decisions row); point 24 (each steward: add "carried through on 10 December 2026" to its team's rows among bss2-003, tech2-013, pt2-010, bss-113, tech-037, pt-129, mgmt-054); Management steward also applies points 24 and 25 to `ontologies/_schemas/README.md` ("Branches" bullet) and closes Management domain map open question 14; glossary rewordings the notes ask for.
5. Do not edit context-map tables (the cartographer does) or generated files. Never invent; no personal data.

Write `stage3-<team>.md` with: applied (counts and list), not applied (with reason), and **Questions for The Board**: every question, open point or Proposal in the agents' notes that concerns your team and needs The Board, each in one line with the options and the recommendation the agent gave. Then run `python3 scripts/validate_graphs.py` and report.

### Step 3 instructions given to the cartographer

Edit context-map tables only (`ontologies/<team>/domain-models/context-map.md`), never the generated diagrams or image blocks. Apply point 6 (a row from Governance to The Board, reached through Governance, in every team's context map, mirrored) and point 20 (Governance told whenever anyone in Accounting & financial reporting is investigated; reader rows for Accounting & financial reporting, Disputes & claims, Enterprise risk, Employment & separation), and every "Context-map links implied" row in the agents' notes that rests on a recorded decision or confirmation and names both subdomains. List the rest as not drawn, with the reason. Keep link counts in the text correct. Then run `python3 scripts/generate_diagrams.py` and render-check per the render-diagrams skill. Write `stage3-context-maps.md`.
