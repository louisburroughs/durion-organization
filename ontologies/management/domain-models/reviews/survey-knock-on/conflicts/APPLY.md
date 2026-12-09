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
