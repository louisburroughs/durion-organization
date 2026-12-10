---
name: add-context-link
description: 'Add or change a link between subdomains, domains, teams or external parties in a context map, with its coupling pattern, in the table and the diagram and in both teams'' maps. Use for links the user has decided.'
---

# Add a context-map link

Skills grant no invention. If a step needs a design choice that the repository, a cited source or the user has not already settled, stop and ask the user, or put it to the domain agent that owns the subdomain (see `.claude/README.md`). In particular, the direction, what flows and the coupling pattern must come from the user, a domain map or a domain agent's adopted proposal.

## Rules (from CLAUDE.md)

- Subdomains inside one domain may share a model. Between domains, only agreed messages cross.
- External parties always connect through an anti-corruption layer (ACL).
- Product Teams are customers. Interfaces to them are services or published constraints with help to meet them, never routine approval gates.
- The only constraints a team must accept as they are: Management-approved standards, Business Support's security and privacy policies, and legal and financial obligations.
- Patterns: shared kernel, partnership, customer–supplier, conformist, open host service, published language, ACL.

## Steps

1. Pick the right table in `context-map.md`: subdomain connections, domain coupling, external parties or other teams. Add the row in the table's own columns. For subdomain connections those are From, To, What flows, Why.
2. Name subdomains exactly as their `label` in the team's `graph.yaml`, so the diagram generator can place them. Don't edit a generated `.dot` file: the subdomain-link, external-party, other-team and role diagrams are generated from the tables and the graph. A domain-coupling row changes the hand-kept `domain-coupling.dot` too: add the matching edge there, in the style the file already uses for that pattern.
3. **Team links:** add the mirror row to the other team's `context-map.md`, with the same pattern and the direction seen from that side.
4. Run `python3 scripts/generate_diagrams.py`: it regenerates the diagrams and the image blocks (with their `alt` counts) in both teams' maps. Update any count in the prose by hand.
5. Follow `render-diagrams`, then commit both teams' changes together.
