---
id: mgmt:domain-model/review/survey-knock-on-brief
status: draft
owner: Management Team (Governance)
---

# Carrying the steward survey decisions into the ontology (brief)

The Board confirmed the answers to the 544 steward-survey questions on 7 December 2026. They are decisions, recorded in each team's `domain-models/decisions-steward-survey.md`. This pass carries them into the layers below. **You carry decisions through; you do not invent.** Where a decision does not say enough to change a file, leave the file and list it as an open point.

## Pass 1: each domain agent, for its own section

1. Read your rows in your team's `domain-models/decisions-steward-survey.md` (the rows whose Question starts with your domain's name). For each, read the question in `ontologies/management/domain-models/reviews/steward-survey.md` (its options, "Journeys", "Would change" and source numbers; `steward-survey-sources.md` maps a source number to its journey and review notes).
2. Find what the decision changes. Skip rows that say **Same as** (the other question carries it) and rows whose decision only confirms what the files already say.
3. **Edit, in files your own domain owns** (capabilities, specifications, contracts, policies and `tools/operations/*.yaml` of capabilities that are `part_of` one of your subdomains in the team graph):
   - capability entries: the text that states the old or open position;
   - specifications: add, change or remove scenarios the decision settles (Gherkin, as written there);
   - contracts: preconditions, guarantees, open items marked as undecided that the decision settles;
   - tool designs: operations marked `open` that the decision settles (set them closed and adjust; keep mode and provider as the graph has them);
   - add `- ontologies/<team>/domain-models/decisions-steward-survey.md (<Domain> <n>)` to the `sources` of every entry you change.
   Keep `status: draft` on catalog files (the catalog's own agreement is a separate step). Keep wording plain; follow the files' existing style.
4. **Do not edit** shared files: any `knowledge-graph/graph.yaml`, `contracts/errors.md`, `glossary.md`, `log.md`, `index.md`, `domain-map.md`, `context-map.md`, diagrams, generated maps, `permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`, or any file of another domain. List what they need instead (below).
5. Write `ontologies/management/domain-models/reviews/survey-knock-on/<your-agent-name>.md` (front matter: `id: mgmt:domain-model/review/survey-knock-on/<your-agent-name>`, `status: draft`, `owner: Management Team (Governance)`) with these sections, each a table or "None.":
   - **Changed** `| Decision | File | What changed |`
   - **Graph changes needed** `| Decision | Team graph | Change (add/remove edge or node, exact ids) |` — typed edges (`requires`, `precedes`, `triggers`, `parallel_with`), journey stages, `owned_by`. Only ids that exist, or a new id with its label and `part_of`.
   - **Error codes needed** `| Decision | Team | Code | Meaning |`
   - **Context-map links implied** `| Decision | From (team, subdomain) | To (team, subdomain or external party) | Message or service | Pattern |` — only links between domains or teams that the decision implies and that are not already in the context maps (check them).
   - **Domain map** `| Decision | Team | Open question closed, or text that now states an old position |`
   - **Other domains' files** `| Decision | Agent | File | What it needs |`
   - **Open points** `| Decision | Why it could not be carried through |`
6. Run `python3 scripts/validate_catalog.py` and `python3 scripts/validate_tools.py` and fix what you broke in your own files. Reply with only the counts per section.

## Pass 2 (after all of pass 1)

The main session applies the graph changes, error codes, domain-map changes and other domains' items; the context-map cartographer adds the implied links to both teams' tables and diagrams; the generators and the seven checks run; open points are gathered in this folder's README.
