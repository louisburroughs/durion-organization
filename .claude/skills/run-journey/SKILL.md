---
name: run-journey
description: Take one journey through phases 5 to 8 of the how-to (catalog entries, specifications, contracts, tool design) in one standard run of two agent passes, then open the pull request. Use when the user names a journey to take through, or asks for the next one.
---

# Run a journey through phases 5 to 8

One piece of work, no stops for a go-ahead (CLAUDE.md, working agreements). The main session invents nothing: domain agents write, scripts carry their notes into the shared files. Put a question to the steward only where its answer would change a journey's stages, a capability's owner or a specification's outcome, and only at the end, in the pull request; park the rest.

Choosing a journey when the user has not: `python3 scripts/journey.py next` lists journeys by how much of their work is already done.

## Steps

1. **Plan.** `python3 scripts/journey.py plan <journey-id>`. It prints each stage's capabilities, what each lacks, and the agent runs (at most four capabilities per run). Make a notes folder in the scratchpad.
2. **Pass 1, all in parallel, in one message.**
   - One domain agent per run from the plan. Prompt: "Read `.claude/skills/run-journey/brief.md` and follow it exactly", then the run's block from the plan, and the notes path `<notes>/<run>.yaml`.
   - `research-librarian`: the outside rules this journey's stages are likely to meet (US federal first, then Canada; allow-listed hosts only), as research notes for the RAG, following `add-rag-source`.
3. **Apply.** `python3 scripts/journey.py apply <journey-id> <notes>`. It adds the new error codes and glossary terms, the graph nodes and edges (rules, specifications, contracts, terms, typed capability edges), the permission descriptions and access capabilities, regenerates every generated file, runs the seven checks and writes the review notes (`ontologies/<journey's team>/domain-models/reviews/<journey-slug>.md`). Fix what the checks report (send a file back to its agent with the error; do not rewrite its content yourself) and apply again; it is safe to repeat.
4. **Pass 2, all in parallel, in one message.**
   - One domain agent per team in the journey (the one with most capabilities): add the journey's competency questions to the team's `domain-models/competency-questions.md` and test each against the files (answered, partly, not; with the gap), and write any external-constraint rule the research notes now support.
   - `tech-architecture-standards`: a proposed `realization` and application group for each new capability, reusing the groups in earlier review notes where they fit (notes file `<notes>/sourcing.yaml`, same shape as before).
5. **Apply again**, add one line per catalog to its `log.md`, update the counts in `CLAUDE.md` ("Known gaps"), commit, push, open the pull request with the review notes' steward questions at the top, subscribe to it.

## What does not belong in a run

Decisions (they go through `record-decision`), context-map links (`add-context-link`), new graph types, and anything the review notes list as parked.
