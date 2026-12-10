---
name: render-diagrams
description: 'Regenerate the diagrams in a team''s domain-models/diagrams folder (the generated ones with scripts/generate_diagrams.py, the hand-kept domain-map and domain-coupling with dot) and visually check them as PNGs before committing. Use after any context-map table, graph or .dot change.'
---

# Render and check diagrams

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`). Layout fixes are allowed. Content changes are not.

Most diagrams are **generated** by `scripts/generate_diagrams.py` from the `context-map.md` tables and `graph.yaml`: one `subdomain-links-<domain>.dot` per domain, `context-map-external.dot`, one `context-map-team-<team>.dot` per other Durion team and `role-map.dot`. Their first line says so. Never edit a generated `.dot` (or the image blocks between `<!-- generated-diagrams:... -->` markers in `context-map.md`): edit the table or the graph and run the script, which also renders the SVGs where Graphviz is installed. Only `domain-map.dot` and `domain-coupling.dot` are hand-kept.

```sh
python3 scripts/generate_diagrams.py            # writes the generated .dot files, their SVGs and the image blocks
python3 scripts/generate_diagrams.py --check    # fails if a generated diagram is out of date (no Graphviz needed)
cd ontologies/<team>/domain-models/diagrams
dot -Tsvg domain-coupling.dot -o domain-coupling.svg      # a hand-kept diagram you edited
dot -Tpng -Gdpi=60 <changed>.dot -o /tmp/<changed>.png    # then open the PNG and look at it
```

- Never edit an `.svg` by hand.
- Look for overlapping labels, crossing tangles, clipped clusters and unreadable text. In a hand-kept diagram, fix them with `rank=same`, `constraint=false`, `nodesep`/`ranksep`, `dir=back` (to keep a team node from driving the ranks) or by splitting a diagram. In a generated diagram, change the layout in `scripts/generate_diagrams.py`, never in the `.dot`. Never drop a link to make a diagram tidy.
- The script prints every table row it could not draw (a subdomain name that does not match a `Subdomain` label in `graph.yaml`, a direction it does not recognise). Fix the row's wording only if the right subdomain is already decided; otherwise report it.
