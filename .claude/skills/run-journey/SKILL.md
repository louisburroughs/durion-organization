---
name: run-journey
description: Take one journey through phases 5 to 8 of the how-to (catalog entries, specifications, contracts, tool design) in one standard run of two agent passes, then open the pull request. Use when the user names a journey to take through, or asks for the next one.
---

# Run a journey through phases 5 to 8

One piece of work, no stops for a go-ahead (CLAUDE.md, working agreements). The main session invents nothing: domain agents write, scripts carry their notes into the shared files. Put a question to the steward only where its answer would change a journey's stages, a capability's owner or a specification's outcome, and only at the end, in the pull request; park the rest.

Choosing a journey when the user has not: `python3 scripts/journey.py next` lists unfinished journeys, those with most of their capabilities already written first. Propose the first one that continues a finished journey, and start.

Choose each agent run's model with the `save-tokens` skill: domain agents writing a first specification or contract keep their default; a binding entry for a slot filler can run at `sonnet`; collating notes and running checks can run at `haiku`.

While agents write, the stop hook asks for a commit each time files appear: wait for the notes files with one `until [ $(ls <notes> | wc -l) -ge <n> ]; do sleep 5; done` loop, then commit once.

## Steps

1. **Plan.** `python3 scripts/journey.py plan <journey-id>`. It prints each stage's capabilities, what each lacks, and the agent runs (at most four capabilities per run). Make a notes folder in the scratchpad.
2. **Pass 1, all in parallel, in one message.**
   - One domain agent per run from the plan. Prompt: "Read `.claude/skills/run-journey/brief.md` and follow it exactly", then the run's block from the plan, and the notes path `<notes>/<run>.yaml`.
   - `research-librarian`: the outside rules this journey's stages are likely to meet (US federal first, then Canada; allow-listed hosts only), as research notes for the RAG, following `add-rag-source`.
3. **Apply.** `python3 scripts/journey.py apply <journey-id> <notes>`. It adds the new error codes and glossary terms, the graph nodes and edges (rules, specifications, contracts, terms, typed capability edges), the permission descriptions and access capabilities, regenerates every generated file, runs the seven checks and writes the review notes (`ontologies/<journey's team>/domain-models/reviews/<journey-slug>.md`). Fix what the checks report (send a file back to its agent with the error; do not rewrite its content yourself) and apply again; it is safe to repeat.
4. **Pass 2, all in parallel, in one message.**
   - One domain agent per team in the journey: "Read `.claude/skills/run-journey/pass2.md` and follow it", with the journey, the team, the capabilities to cover and the notes path `<notes>/<agent>-2.yaml`. Give task 2 (external-constraint rules, at most four) only to the agent whose capabilities the research notes bear on, and name the notes.
   - `tech-architecture-standards`: a proposed `realization` and application group for each new capability, reusing the groups in earlier review notes where they fit; notes file `<notes>/sourcing.yaml` (keys `capabilities`, `groups`, `for_steward`, `parked`; each capability with `id`, `realization`, `reason`, `category`, `group`, `must_honour`).
   - Meanwhile, file the librarian's research notes in the RAG (`add-rag-source`).
5. **Apply again**, add one line per catalog to its `log.md`, update the counts in `CLAUDE.md` ("Known gaps"), commit, push, open the pull request with the review notes' steward questions at the top, subscribe to it.

## Journeys with a common shape

Some journeys are a kind of an **abstract journey** (`is_a`; see "Abstract and concrete journeys" in `ontologies/_schemas/README.md`). `journey.py next` offers the abstract journey first and holds its concrete journeys back until it is written.

- **Run the abstract journey once.** Its plan lists the shared capabilities and the slots. A slot has no owner, so its plan names the pattern team's Team Management agent (`pt-management`) to draft it, written for "the team".
- **Then each concrete journey.** Its plan lists only what the shape does not cover: the team's own entry for each slot it fills (bindings and recorded differences only), and the capabilities and stages it adds. Do not write a full specification or contract for a capability that fills a slot.
- A new difference from the shape is a deviation with a reason and no decision; put it to the steward at the end, since it changes a journey's stages. Changing the abstract journey's stages is a decision, not part of a run.

## What does not belong in a run

Decisions (they go through `record-decision`), context-map links (`add-context-link`), new graph types, and anything the review notes list as parked.
