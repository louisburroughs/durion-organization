# Round 7 apply notes: tech-knowledge-engineering-b

Files changed: 10 of 13 (`ontologies/technical/tools/operations/`): ontology-rule-correction-method, practitioner-observation-method, practitioner-research-safeguards, product-ontology-guideline-drafting, registry-and-data-catalog-alignment, reverse-engineer-existing-product, semantic-model-registration, shared-model-adoption-support, shared-model-fault-notification, story-to-capability-decomposition-method. Not changed: pipeline-ontology-checks, research-method-piloting, rule-correctness-review-method. Every kind 2 and 3 row of my findings that gives a text was applied with the row's exact text. No operation or event was added or removed, and no value of `open`, a flag, a caller or an approval block was changed. I could not run a check; each edited passage was read again.

Result: 58 operations, 50 proposed and 8 decided; 15 event entries, 4 proposed and 11 decided.

Decided operations (8): practitioner-observation-method/read-observation-method; research-method-piloting/check-pilot-readiness, request-pilot-host and propose-pilot-assessment; reverse-engineer-existing-product/propose-method-revision and read-method; rule-correctness-review-method/read-method; semantic-model-registration/record-prefix-entry.

## Read again under A6 (strict) and A7

My review took nine operations and 14 events as decided, some on the narrow reading. Read again:

- `research-method-piloting/read-pilot-result`: **now proposed.** Its input and output use the contract row "The pilot result", which is *Proposed* in part (how the result reaches Adoption documentation; entry, open question 5). My review left it decided because it uses only the "held in Practitioner research methods" part.
- `tech:event/reverse-engineer-existing-product/method-version-approved`: **now proposed** (worklist row `pt-product-ontology-a:138`; A5, "when available" follows A6). The row "The reverse engineering method and tooling" is *Proposed* in when it is available.
- `tech:event/rule-correctness-review-method/method-set`: **now proposed** (worklist row `pt-product-ontology-b:82`). The row that carries the fact is *Proposed* in its kind of fact.
- `tech:event/semantic-model-registration/model-registered`: **now proposed.** The row "The registry entries" of the contract between domains is *Proposed* in part (the entry's version). The Product Team's findings (`findings/pt-product-ontology-b.md`, Notes, decided events) took the consuming side as decided "(only the entry's version is *Proposed*)"; the two sides must carry the same mark, so that entry needs the same re-read.
- `tech:event/ontology-rule-correction-method/method-version-approved`: **stays decided.** The contract between domains names this event id in the decided row "That the method was revised or withdrawn". See (c) for the fact text.
- The other eight operations stay decided: every precondition, guarantee, input row, output row and error row each cites is not marked *Proposed*. Two readings I applied, for the coordinator to overrule if the one reading is stricter than this: (1) a contract's opening sentence that calls a name or "the grouping of inputs and outputs" *Proposed* is not a mark on a row or a term (it stands in almost every contract); (2) a term that cites a decision recorded as "draft" or "policy content, draft" but carries no *Proposed* mark is a decided term (reverse-engineer-existing-product guarantee 8, semantic-model-registration guarantee 9).
- The other ten events stay decided: each is carried by a row with no *Proposed* part.

A9: every operation with `ai_agent: unattended` in the 13 files already has `on_behalf_of: required`. No change.

A3 and A4: no open point was moved to `open_questions` and no `open` value was changed (see (d)).

## (a) Changes other files need

- **`ontologies/technical/knowledge-catalog/contracts/errors.md`, `tech.undecided.observation-evidence-attribution-not-defined`:** no tool design cites it after this apply (it was removed from `practitioner-observation-method/propose-observation-method-revision`), and round 6 removed its only contract row (`round-6-contracts/apply/FOLLOW-UP.md`). It can be retired. It is still named in the accepted entry `ontologies/technical/knowledge-catalog/capabilities/practitioner-observation-method.md`, open question 2 (see (b)).
- **`ontologies/technical/tools/permissions.yaml`, hand-written descriptions (B38), from list a; they are Knowledge Engineering's, repeated here because my worklist carries them:**
  - `tech:permission/adr-and-ddr-practice/propose-decision-record-practice`: "Draft a new or revised practice for recording ADRs and DDRs, for the Specification practice coach to approve; a draft is offered to no team." -> "Draft a new or revised practice for recording DDRs, linked to ADR practice, for the Specification practice coach to approve; a draft is offered to no team."
  - `tech:permission/adr-and-ddr-practice/read-decision-record-practice`: "Read the approved practice for recording architecture and domain decisions, to record a product's decisions." -> "Read the approved DDR practice and its link to ADR practice, to record a product's domain decisions."
  - `tech:permission/ontology-practice-assessment/list-assessment-inputs`: "takes nothing from a Product Team." -> "takes nothing from a Product Team that has not chosen to share its results."
- **Hand-written descriptions for the 13 files of list b (B38):** not read, so I found no wrong one and give no fix. They stay as they are and are not reviewed (my consent file, B38).
- **Glossary, graph, context map:** no change needed by my edits.

## (b) Stale text met in accepted contracts or entries (later work; not changed)

- `ontologies/technical/knowledge-catalog/contracts/shared-model-fault-notification.md`, open question 5: still says the contract between domains does not list the warning; that contract's Exposed table now lists the warning and both notices (its open question 6, settled). Only the governing team's raising of a fault or withdrawal is not listed (B37).
- `ontologies/technical/knowledge-catalog/capabilities/practitioner-observation-method.md`, open question 2 ("What attribution names"): still open there and still names `tech.undecided.observation-evidence-attribution-not-defined`, while the contract settles it (guarantee 4; policy point 10; Product Ontology 4).
- `ontologies/technical/knowledge-catalog/contracts/practitioner-observation-method.md`: guarantee 7 says a new method is offered only after a pilot, but no precondition says how approval learns that the pilot passed. The tool design now cites guarantee 7 on approve-observation-method-revision and takes in no pilot result; no source gives the precondition, so nothing was added.
- `ontologies/technical/knowledge-catalog/contracts/research-method-piloting.md`: the open invitation to host a pilot (`request-pilot-host`, output "An open invitation to host a pilot") is described only inside the input row "A willing Product Team's research" (tech-055); the Outputs table has no row for it. The operation is left decided on that decided text.
- `ontologies/technical/knowledge-catalog/contracts/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method.md`: the row "The approved correction method" is *Proposed* in its kind of fact while the event that announces a version sits in the next, decided row; the home tool design's event fact uses the first row's words (see (c)).

## (c) Rows not applied, and why

- **Worklist row `pt-product-ontology-a:145`, the fact of `tech:event/ontology-rule-correction-method/method-version-approved`:** the row says open, so the text "The approved correction method" was left. The fix the record points to, for later work: "The approved correction method" -> "That the method was revised or withdrawn" (the words of the contract row that names the event, and of the Product Team's consuming entry in `catalog-error-correction.yaml`).
- **Findings row on `practitioner-observation-method/approve-observation-method-revision`, last sentence:** how the operation learns that the pilot was done is open; no input or precondition was added (the contract has none).
- **Findings row on `reverse-engineer-existing-product`, open_questions item 2 (B35):** applied with the text CHANGES.md gives for B35. The line also said "the artifacts may hold personal data", which is not about the review, so that sentence was kept after the new text.
- **B15, realization notes:** no row gives a text for these 13 files and my findings flagged none, so no `realization_note` was reworded. Several name a kind of component (a documentation publishing platform, a graph store, a pipeline runner, a messaging component); whether that counts as naming a technology is open, for `tech-architecture-standards`.
- **`reverse-engineer-existing-product/propose-method-revision`:** it has `open: false` and an `open_note` that says "evidence still needed" (P-69 A). No row asks for a change and the terms it cites carry no *Proposed* mark, so it was left; whether that evidence is the operation's own point under A3 is open.
- **Worklist rows `pt-product-ontology-b:82` and `:106`, and `pt-product-ontology-a:138`:** no file change; the three events are in the marks file.
- **Worklist rows on the assembled files:** not edited (rule 5); the fixes are in (a).

## (d) `open: true` set to `false`

None. `product-ontology-guideline-drafting/propose-guideline-change` keeps `open: true`: its note named only settled points, but one point is still open (a team's request has no intake or context-map row), and the note now says so first (A4; my consent file).
