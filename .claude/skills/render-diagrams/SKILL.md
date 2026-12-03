---
name: render-diagrams
description: 'Regenerate SVGs from the Graphviz .dot sources in a team''s domain-models/diagrams folder and visually check them as PNGs before committing. Use after any .dot edit.'
---

# Render and check diagrams

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`). Layout fixes are allowed. Content changes are not.

```sh
cd ontologies/<team>/domain-models/diagrams
for f in *.dot; do dot -Tsvg "$f" -o "${f%.dot}.svg"; done
dot -Tpng -Gdpi=60 <changed>.dot -o /tmp/<changed>.png   # then open the PNG and look at it
```

- Never edit an `.svg` by hand.
- Look for overlapping labels, crossing tangles, clipped clusters and unreadable text. Fix them with `rank=same`, `constraint=false`, `nodesep`/`ranksep`, `dir=back` (to keep a team node from driving the ranks) or by splitting a diagram. Never drop a link to make a diagram tidy.
- After rendering, check that the number of edges in the `.dot` file matches the rows in the mirrored `context-map.md` table.
