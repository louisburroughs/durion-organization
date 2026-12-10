---
name: change-subdomain
description: 'Add, rename, move, split or remove a subdomain or domain in a team''s domain model, including every knock-on file (tables, diagrams, counts, other teams'' maps, agents). Use only for changes the user has decided.'
---

# Change a subdomain

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`). That includes where a subdomain goes, its responsibility wording and its links. If any of them is undecided, ask.

## Steps

1. **Branch:** `git checkout -b <short-name>` from an up-to-date `main`.
2. **Domain map:** edit the team's `domain-models/domain-map.md`: the domain section and its subdomain table, plus the counts in the intro and the image `alt`. Write responsibilities plainly (`write-plainly`). If the change answers a question, add it to "Decisions from review" (`record-decision`).
3. **Context map:** in `context-map.md`, rename or move the subdomain in every table row. For a removed subdomain, ask what happens to each of its links: whether they are re-homed or dropped. Update the link counts.
4. **Other teams:** `grep -rn "<old name>" ontologies/`. A team link appears in both teams' context maps, so update both.
5. **Diagrams:** update the hand-kept `domain-map.dot` and `domain-coupling.dot` where they name the subdomain; after the graph change in step 7, run `python3 scripts/generate_diagrams.py` for the generated diagrams (never edit those by hand); then follow `render-diagrams`.
6. **Agents:** update any `holds` line in `.claude/topics.yaml` that the change affects, then run `python3 scripts/generate_agents.py`. The domain agents and `.claude/README.md` are regenerated from the domain maps.
7. **Graph:** the team's `knowledge-graph/graph.yaml` holds one `Domain` node per domain and one `Subdomain` node per subdomain. For a new one, add the node (`<prefix>:domain/<slug>` or `<prefix>:subdomain/<slug>`) and its edge (`part_of` its domain, or `owned_by` the team). For a rename, change the `label` only. For a move, change the `part_of` edge. For a removal, delete the node and its edges. Make no other change to the graph unless asked.
8. **Check:** `python3 scripts/validate_graphs.py && python3 scripts/generate_agents.py --check`. Then commit and open a PR, listing any knock-on effects you didn't fix.

Ids in the graph never change. If the subdomain already has a graph node, rename its `label` only.
