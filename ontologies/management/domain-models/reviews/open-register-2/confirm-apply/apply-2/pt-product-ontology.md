---
id: mgmt:review/open-register-2-apply-2/pt-product-ontology
status: draft
owner: Product Team (Product Ontology)
---

# Apply 2, Step 1: `pt-product-ontology` (10 December 2026)

Items that touch the Product Ontology domain: Q-055 (round 2, consent), Q-057 (round 2, consent), Q-129 (round 2, consent), Q-007 / C-08 B (The Board; the files are `pt-product-evolution`'s), Q-006 (round 2, consent; nothing left on this side), Q-126 round 3 (`tech-knowledge-engineering`'s two codes; no Product Team file changes), Q-127, Q-128, Q-130 (codes kept open; no change). Nothing else in BOARD-ANSWERS, ROUND-3-OUTCOME or ROUND-2-OUTCOME names this domain or its capabilities. No new capability and no C-06 command is in this domain.

## Changed

**Q-055: three Technical method events get their Product Team consumers** (on the existing row "Knowledge acquisition & practitioner research | domain agent methods", cross-domain contract `tech:catalog/contract/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods`, counterpart `tech:subdomain/domain-agent-methods`):

- `ontologies/product-team/tools/operations/rag-source-curation.yaml`: new `events` entry, `consumes` `tech:event/agent-led-domain-research/domain-research-method-approved` on `pt:operation/rag-source-curation/propose-source`; first open question reworded (the method is never a precondition).
- `ontologies/product-team/tools/operations/evidence-handoff.yaml`: `events` entry, `consumes` `tech:event/ambiguity-detection/ambiguity-detection-method-approved` on `pt:operation/evidence-handoff/record-evidence-package`; first open question reworded.
- `ontologies/product-team/tools/operations/rule-classification-and-state-modeling.yaml`: `events` entry, `consumes` `tech:event/rule-proposal-for-stewards/rule-proposal-method-approved` on `pt:operation/rule-classification-and-state-modeling/propose-rule-classification`; open question added (receiving subdomain stays Knowledge acquisition & practitioner research, no row to Catalog stewardship).
- `ontologies/product-team/knowledge-catalog/contracts/rule-classification-and-state-modeling.md` (Links; open question 6, the method half marked decided) and `capabilities/rule-classification-and-state-modeling.md` (Where it sits; open question 5).

**Q-057: `pt.undecided.technical-choice-destination` retired, no replacement.**

- `tools/operations/rule-classification-and-state-modeling.yaml`, `record-technical-choice`: code removed from `errors`; output `to` changed from `open` to `pt:subdomain/domain-modeling-context-mapping` with a note (to Model decision record, then Product engineering on the row "Domain modeling & context mapping | Product engineering | Links between Domain Decision Records and ADRs, both ways"); guarantee 7 added to its guarantees; `open: false` with the decision in `open_note`; first open question reworded.
- `knowledge-catalog/contracts/rule-classification-and-state-modeling.md`: output row "A technical choice set apart" repointed; error row removed; open question 4 marked decided; ROUND-2-OUTCOME added to `sources`.
- `knowledge-catalog/capabilities/rule-classification-and-state-modeling.md`: Where it sits (Product engineering), Exceptions (decided; the "by which row" open point removed), open question 4 marked decided.
- `knowledge-catalog/specifications/rule-classification-and-state-modeling.feature`: header comment only (no scenario changes).
- `knowledge-catalog/contracts/model-decision-record.md`: input "A linked ADR" and open question 2 no longer say "no context-map row names the link"; they name the row at Product Team `context-map.md` line 137 (as Q-057 does).

**Q-129: `pt.undecided.bundle-licence-advice` retired, no replacement.**

- `knowledge-catalog/contracts/ontology-bundle-setup.md`: error row removed; open question 3 marked decided (advice only on the team's request, never a step of setup; licence proprietary by default, guarantee 4); Links reworded; ROUND-2-OUTCOME added to `sources`.
- `knowledge-catalog/capabilities/ontology-bundle-setup.md`: Where it sits (Intellectual property support), Exceptions (decided bullet added, the "advice at setup" open point removed), open question 3.
- `knowledge-catalog/specifications/ontology-bundle-setup.feature`: header comment only.
- `tools/operations/ontology-bundle-setup.yaml`, `record-bundle-setup`: code removed from `errors`; `open_note` and the first open question reworded. `open` stays `true` (contract open question 2, whether stewards are named members).

Checks were not run from this pass (no shell available to this agent). Step 3 needs `validate_catalog.py`, `generate_catalog_index.py`, `validate_tools.py` and `generate_tools.py` (the lexicon and the permissions are unchanged; only `events` and `errors` changed).

## Graph changes needed

None. No source names a node, edge or journey stage of this domain. (Q-055 adds `consumes` entries only; Q-057 uses the existing row and the existing `pt:capability/model-decision-record` `part_of` `pt:subdomain/domain-modeling-context-mapping`.)

## Error codes needed

Product Team `knowledge-catalog/contracts/errors.md`:

- **Retire** `pt.undecided.technical-choice-destination` (Q-057), no replacement. After this pass no Product Team contract table or tool-design `errors` list cites it.
- **Retire** `pt.undecided.bundle-licence-advice` (Q-129), no replacement. After this pass no contract table or tool-design `errors` list cites it; Business Support `domain-models/competency-questions.md` line 3014 still names it in prose (a gap note, not a contract or tool design).
- **Replace** `pt.not-ready.proposed-ontology-not-approved` by `pt.declined.ontology-outline-not-approved` (C-08 B; the declined code already exists, row 62). Not retirable yet from this side: `ontologies/product-team/knowledge-catalog/contracts/proposed-ontology-drafting.md` (line 72) and `ontologies/product-team/tools/operations/proposed-ontology-drafting.yaml` (line 191) still cite it; both are `pt-product-evolution`'s. The Scope-change cross-domain contract into Domain modeling & context mapping already carries only the declined code.
- `pt.undecided.ci-rejection-of-stale-documentation` (Q-006): already retired in `errors.md`; no Product Team file cites it. Its Technical citations are `tech-delivery-practices-tooling`'s and `tech-ai-agent-engineering`'s.

## Context-map links implied

- Q-129 (W-17): widen the two-way row between **Catalog stewardship & change control** (Product Team) and **Intellectual property support** (Business Support Team), "The approved inventory, for recording the bundle as Durion IP by notice", with "licence advice for the bundle, on the team's request"; Product Team `context-map.md` line 338 and Business Support `context-map.md` line 270, plus the mirror row Q-129 says the Product Team map lacks. No second row.
- Q-057: no new row. The optional widening of "Domain modeling & context mapping | Product engineering | Links between Domain Decision Records and ADRs, both ways" (my round-2 Proposal) is not asked for: both agents can live with the label unchanged.
- Q-055: no new row (the cartographer confirmed); the receiving subdomain stays Knowledge acquisition & practitioner research.

## Other domains' files

- `pt-product-evolution` (C-08 B): `ontologies/product-team/knowledge-catalog/contracts/proposed-ontology-drafting.md` line 72, remove the `pt.not-ready.proposed-ontology-not-approved` row (or restate it as the outline-not-yet-reviewed case with no code, as the cross-domain contract already does); `ontologies/product-team/tools/operations/proposed-ontology-drafting.yaml` line 191, remove the code from that operation's `errors`.
- `tech-ai-agent-engineering` (Q-055): `ontologies/technical/tools/operations/rule-proposal-for-stewards.yaml` line 186 to 187, `open: true` with "Contract open question 3: whether the method goes to Knowledge acquisition & practitioner research or Catalog stewardship & change control" is now answered (Knowledge acquisition; no row to Catalog stewardship); the matching contract open question 3 and `tech.undecided.rule-proposal-method-receiver-not-agreed` retire with no replacement; and the stale cross-domain contract `domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods` is brought up to date (its follow-on work in Q-055).
- `tech-delivery-practices-tooling` and `tech-ai-agent-engineering` (Q-006): `ontologies/technical/knowledge-catalog/capabilities/documentation-and-permissions-checks.md` open question 2 (line 111), `ontologies/technical/knowledge-catalog/contracts/tool-catalog-refresh-in-pipelines.md` open question 3 (line 110) and its capability entry (line 112) still cite the retired `pt.undecided.ci-rejection-of-stale-documentation`; reword as Q-006 says.
- Business Support steward: `ontologies/business-support/domain-models/competency-questions.md` line 3014, gap (2) names `pt.undecided.bundle-licence-advice` and a missing route; both are answered by Q-129 (competency questions were not updated in earlier applies either, so list it if not changed).

## Open points

- Still open in this domain, unchanged: the 15 doubtful codes of Q-130 (`approver-of-meaning-not-defined` R; `personal-data-in-rule-review-evidence` waits on `bss-data-management-security`), `practitioner-consent-recording` and `practitioner-recruitment` (E and P), `rule-review-selection-not-defined` (P) (Q-127, Q-128).
- `ontology-bundle-setup` keeps open questions 2 and 4 to 7; `rule-classification-and-state-modeling` keeps 3, 5, 6 (the "specification & contract templates" half) and 7.
- The Technical method events now consumed are inputs a team may take, never preconditions (Product Ontology 6); no input row for them was added to the three operations, as for the earlier method events in `practitioner-interviews-and-observation.yaml`.
