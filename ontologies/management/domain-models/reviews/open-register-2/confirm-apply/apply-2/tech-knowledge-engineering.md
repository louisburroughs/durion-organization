---
id: mgmt:review/open-register-2-apply-2/tech-knowledge-engineering
status: draft
owner: Technical Team (Knowledge Engineering)
---

# Apply 2, Step 1: `tech-knowledge-engineering` (10 December 2026)

Items that touch the Knowledge Engineering domain: Q-126 in round 2 (`tech.undecided.guideline-retirement-drafting-not-defined` retires with no replacement, agreed by `tech-architecture-standards`; W-59) and Q-126 in round 3 (`tech.undecided.ontology-method-change-notice-not-defined` and `tech.undecided.reverse-engineering-run-by-technical-team-not-agreed` retire with no replacement, agreed by `pt-product-ontology`). The Board confirmed the round-2 and round-3 consent as decisions (`BOARD-ANSWERS.md`). Q-004 (W-34): this domain's share, `product-ontology-guideline-drafting`, already cites `tech.undecided.standards-consultation-before-submission` nowhere (first carry-through, CONFIRMATIONS point 15); nothing to change. Q-014, Q-047 and Q-130: this agent stood aside; no file of this domain changes. No choice in `CHOICES.md` names this domain or its capabilities, no new capability (C-14, C-15) and no C-06 command is in this domain. Paths below are under `ontologies/technical/`. Every file keeps `status: draft` and gains the outcome file in its sources (specifications in their header comment).

## Changed

| Item | File | What changed |
| --- | --- | --- |
| Q-126 r2 | `knowledge-catalog/capabilities/product-ontology-guideline-drafting.md` | New Exceptions bullet: a guideline's retirement is drafted here, as a change whose content is withdrawal, and follows the route of any change (methodologist's approval, hand-over to `standards-proposal-drafting`, stewards' hearing there, Standards' decision). "Not settled" bullet on retirement removed; open question 4 marked settled; source added |
| Q-126 r2 | `knowledge-catalog/contracts/product-ontology-guideline-drafting.md` | Error row for `tech.undecided.guideline-retirement-drafting-not-defined` removed. Precondition 6 (number kept) restated as settled: retirement is drafted here and preconditions 1 to 4 apply to it. Open question 4 marked settled; source added |
| Q-126 r2 | `knowledge-catalog/specifications/product-ontology-guideline-drafting.feature` | Header only: "Not covered" no longer lists retirement (the existing scenarios cover a change whose content is withdrawal). No scenario added |
| Q-126 r2 | `tools/operations/product-ontology-guideline-drafting.yaml` | `propose-guideline-change`: code removed from `errors`; precondition 6 removed from `preconditions` (now `[2, 3]`); `when_not_to_use` and `open_note` reworded (open question 3 only stays open, so `open: true` kept) |
| Q-126 r3 | `knowledge-catalog/capabilities/domain-modeling-and-context-mapping-method.md` | New Exceptions bullet: Product Teams learn of a revised or withdrawn method from the method event on the existing row "ontology methods, coaching" (`tech:event/domain-modeling-and-context-mapping-method/ontology-method-set`); a withdrawal is a version that withdraws the method; the notice binds no team (Knowledge Engineering 1). "Ends when" and open question 1 reworded; "Not settled" list removed; sources added |
| Q-126 r3 | `knowledge-catalog/contracts/domain-modeling-and-context-mapping-method.md` | New guarantee 9 (the method event is the notice, binding no team, no other notice); "Not promised" reworded; error row for `tech.undecided.ontology-method-change-notice-not-defined` removed; open question 1 marked settled; sources added |
| Q-126 r3 | `knowledge-catalog/specifications/domain-modeling-and-context-mapping-method.feature` | New scenario "Teams learn of a revised or withdrawn method from the method event" (guarantee 9); header: decisions line and source added, "Not covered" line removed |
| Q-126 r3 | `tools/operations/domain-modeling-and-context-mapping-method.yaml` | `publish-method`: code removed from `errors`; guarantee 9 added; `when_not_to_use` reworded; `open: false` with the decision in `open_note`; first open question reworded |
| Q-126 r3 | `knowledge-catalog/capabilities/ontology-rule-correction-method.md` | Open question 4 marked settled (method events on the existing row, binding no team); notes that this capability emits no such event yet because no row carries it (open question 1); source added |
| Q-126 r3 | `knowledge-catalog/contracts/ontology-rule-correction-method.md` | Error row for the code removed; "Not promised" reworded; open question 6 marked settled with the same remainder; source added |
| Q-126 r3 | `knowledge-catalog/specifications/ontology-rule-correction-method.feature` | Header only: notice settled, no scenario because no event is emitted here yet |
| Q-126 r3 | `tools/operations/ontology-rule-correction-method.yaml` | `approve-method-revision`: code removed from `errors`; `open_note` reworded (open questions 1 and 5 stay, so `open: true` kept); second open question reworded |
| Q-126 r3 | `knowledge-catalog/contracts/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md` (cross-domain) | New Exposed row "That a method was revised or withdrawn" naming the three method events (as `ROUND-3-OUTCOME.md` and this agent's round-1 file give them); error row for the code removed; open question 1 marked settled; source added |
| Q-126 r3 | `knowledge-catalog/capabilities/reverse-engineer-existing-product.md` | Exceptions bullet widened: Product Ontology 17's terms cover decision records and business-rule documents too (only at the team's request; labelled proposals; documents become evidence; conflicts with the code listed as gaps for the steward). Open question 1 marked settled; source added |
| Q-126 r3 | `knowledge-catalog/contracts/reverse-engineer-existing-product.md` | New guarantee 7 (the same terms for decision records and business-rule documents); the "without a request" error row now cites guarantees 6 and 7; error row for `tech.undecided.reverse-engineering-run-by-technical-team-not-agreed` removed; open question 1 marked settled; source added |
| Q-126 r3 | `knowledge-catalog/specifications/reverse-engineer-existing-product.feature` | New scenario "At the team's request, the Technical Team drafts from decision records and business-rule documents" (guarantee 7); header: decisions line and source added, the "Not covered" item removed |
| Q-126 r3 | `tools/operations/reverse-engineer-existing-product.yaml` | `propose-ontology-drafts`: code removed from `errors`; guarantee 7 added; `when_not_to_use` and `open_note` reworded (open question 2, personal data, keeps `open: true`); first open question reworded |

After this pass none of the three codes is cited in any contract error table or tool-design `errors` list in any team (checked by search); they are named only in prose that says they retire, in `errors.md`, in the competency questions and in review files. Checks were not run from this pass (no shell available to this agent): Step 3 needs `validate_catalog.py`, `generate_catalog_index.py`, `validate_tools.py` and `generate_tools.py`.

## Graph changes needed

- `tech:journey/ontology-method-development`, stage 8 "Retirement of a superseded method": the `gap` "No capability covers retiring a superseded ontology method or telling teams that still use it." is answered for the notice by Q-126 (round 3). Suggested wording for the Technical steward: "A retirement is a method version that withdraws the method; Product Teams learn of it from the method events on the row 'ontology methods, coaching', which bind no team (Q-126, second confirmation cycle)." No source names a `uses` edge for this stage, so none is asked for; whether the gap is cleared or reworded is the steward's to record.
- No node, edge or other journey stage of this domain changes.

## Error codes needed

Technical `knowledge-catalog/contracts/errors.md`, retire each with no replacement (mark retired, keep the row, "second confirmation cycle, 10 December 2026"):

| Code | Source | Still cited in a contract table or tool-design `errors` list |
| --- | --- | --- |
| `tech.undecided.guideline-retirement-drafting-not-defined` (row near line 927) | ROUND-2-OUTCOME Q-126, W-59 | none |
| `tech.undecided.ontology-method-change-notice-not-defined` (row near line 701) | ROUND-3-OUTCOME Q-126 | none |
| `tech.undecided.reverse-engineering-run-by-technical-team-not-agreed` (row near line 708) | ROUND-3-OUTCOME Q-126 | none |

Competency question to flag for retest: `domain-models/competency-questions.md`, `tech-correction-03` (line 2332) names `tech.undecided.ontology-method-change-notice-not-defined` as a gap.

No code to add or widen.

## Context-map links implied

None. The notice uses the existing row "Ontology engineering methods | ontology methods, coaching | Out to the team" (Technical map) and its Product Team mirror; ROUND-3-OUTCOME says the Product Ontology side already consumes all three events.

## Other domains' files

| Agent | File | Change |
| --- | --- | --- |
| Technical steward | `ontologies/technical/domain-models/competency-questions.md`, `tech-correction-03` (line 2332) | Reword "How a team learns of a new approved version stays undefined (tech.undecided.ontology-method-change-notice-not-defined)" to say it is settled by Q-126 (method events on the existing row), noting that `ontology-rule-correction-method` emits no event yet. Only if competency questions are updated in this apply |

None for another domain agent: Q-126 round 3 says no Product Team file changes, and `pt-product-development` is informed, with no agreement needed.

## Open points

- `ontology-rule-correction-method` emits no method event, because no context-map row or cross-domain contract carries the correction method to a Product Team subdomain (its open question 1, needs `pt-product-ontology`). The Q-126 settlement therefore reaches teams for this method only once such a row exists; until then a team reads the approved version with `read-method`. No source names that row, so none is proposed here.
- `tech.undecided.standards-consultation-before-submission` (Q-004): this domain's share was done in the first carry-through; retiring it waits on `tech-architecture-standards`' three capabilities.
- Unchanged in this domain: `tech.undecided.pilot-participation-shortfall-or-withdrawal` (settled outcome, id kept), `tech.undecided.artifact-personal-data-handling-not-defined` (needs `bss-data-management-security`), `tech.undecided.standard-proposal-resubmission-after-decline`.
