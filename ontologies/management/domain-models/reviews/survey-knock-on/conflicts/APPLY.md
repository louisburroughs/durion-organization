---
id: mgmt:domain-model/review/survey-knock-on/conflicts-apply
status: draft
owner: Management Team (Governance)
---

# Carrying the 26 conflict decisions into the ontology (brief)

On 9 December 2026 The Board confirmed the answers in `OUTCOME.md` (and answered conflict 10 itself: the within-limit signer is a Contract support role on Governance's list of delegated signatories). They are decisions. The full wording of each is the "Candidate wording for consent" in `round-1-collated.md`, with the letter or change in `OUTCOME.md`; for 7, 10, 16, 19, 22, 23 and 25 the wording is the one in `facilitation.md` (25: middle stages in order A, preservation then hold check). **You carry decisions through; you do not invent.** The points in OUTCOME.md's "Stays open" column are not decided: leave them open.

## Each domain agent, for the conflicts it is given

1. Read the decision for each of your conflicts, and your own `round-1/<agent>.md` and `round-2/<agent>.md` (they list the changes in your domain).
2. Edit only files your own domain owns, exactly as pass 1 steps 3 and 4 of `../BRIEF.md` say (capability entries, specifications, contracts, policies and `tools/operations/*.yaml` of capabilities that are `part_of` one of your subdomains). Do not edit any graph, `errors.md`, glossary, log, index, domain map, context map, diagram, generated file or another domain's file. Add `- ontologies/management/domain-models/reviews/survey-knock-on/conflicts/OUTCOME.md (conflict <n>)` to the `sources` of each entry you change. Keep `status: draft`.
3. Write `apply/<your-agent-name>.md` (front matter: `status: draft`) with the same sections as step 5 of `../BRIEF.md`, the first column being the conflict number: **Changed**, **Graph changes needed** (exact ids), **Error codes needed**, **Context-map links implied** (or rows to remove or redraw), **Domain map**, **Other domains' files**, **Open points**. Each a table or "None.".
4. You have no shell; do not try to run the checks. Reply with only the counts per section.

## Stage 2 (after every domain agent has written its notes)

Nobody invents: a row that names no exact change, that conflicts with another row or with a recorded decision, or that touches a point in OUTCOME.md's "Stays open" column is not applied. Do not edit the `apply/<agent>.md` notes files. Each stage 2 worker writes its own result file and uses its own scratch subfolder.

- **One `knowledge-steward` per team** (management, business-support, technical, product-team) reads every `apply/*.md` and applies, for its team only:
  - **Graph changes needed** rows whose graph is its team's `knowledge-graph/graph.yaml` (run `python3 scripts/validate_graphs.py` until clean);
  - **Error codes needed** rows for its team's `knowledge-catalog/contracts/errors.md`, in the file's existing format (also any code that `python3 scripts/validate_catalog.py` or `python3 scripts/validate_tools.py` reports as used but not defined in its team's files, when a notes row or the using file states its meaning);
  - **Domain map** rows for its team's `domain-models/domain-map.md` (close an open question by citing the decision; correct text that states an old position); do not change the Decisions from review rows already added;
  - **Other domains' files** rows whose file is in its team's folder: first check whether the file already says what the row asks (the owning agent may have done it in its own pass); if not, and the row names an exact change, make it, following pass 1 step 3 of `../BRIEF.md`; add the OUTCOME.md source line to entries it changes.
  It then runs `python3 scripts/generate_catalog_index.py` is NOT its job: it runs no generator. It writes `apply/stage2-<team>.md`: a table `| Notes file | Conflict | Section | Row (short) | Applied / already done / not applied: reason |`, and a list of any check errors left in its team's files.
- **One `context-map-cartographer`** applies every **Context-map links implied** row (add, remove, reword or redraw) in the tables and `.dot` files of both teams' context maps, keeps counts and `alt` text right, regenerates the SVGs and looks at the renders, following the `add-context-link` and `render-diagrams` skills. A row that duplicates an existing link, or that two notes files describe differently, is applied once or listed as not applied. It writes `apply/stage2-context-maps.md` in the same table form.
