---
id: mgmt:review/open-register-5-apply/pt-product-ontology
status: draft
owner: Product Team
---

# Fifth open register, apply step 1: pt-product-ontology

## Changed

| File | Item | Change |
| --- | --- | --- |
| `ontologies/product-team/tools/operations/research-privacy-safeguards.yaml` | pt5-058 | New operation `pt:operation/research-privacy-safeguards/record-new-use-consent` (Proposal, command, `with_person`, guarantee 15, error `pt.not-permitted.research-use-beyond-safeguards`). It records the practitioner's fresh, separate consent and references the Consensus facilitator's record of the team's consensus (P-42). Open question on beyond-safeguards use rewritten. |
| same file | pt5-064, pt5-065 | Notes of `list-research-records` and `dispose-research-records` and the open question on the retention schedule: the row with Records management & retention is settled, and the periods are cited by the id of Business Support's retention schedule entry. No output or `from` changed, because no contract or event is named. |
| `ontologies/product-team/tools/permissions.yaml` | pt5-058 | Added `pt:permission/research-privacy-safeguards/record-new-use-consent`, `described: true`. |
| `ontologies/product-team/tools/access-capabilities.yaml` | pt5-058 | Added that permission to `pt:access/research-privacy-safeguards` and widened its description. |
| `ontologies/product-team/knowledge-catalog/contracts/research-privacy-safeguards.md` | pt5-058, pt5-064, pt5-065 | New output "The new-use consent record". Guarantee 15 now says where the fresh consent is recorded. The output "Research records kept or disposed of" now names the report back to Records management & retention. Rules enforced: P-12, P-52 and C-03 will be cited by the id of Business Support's retention schedule entry, and no Product Team policy entry states them. Open question 5 is marked settled and keeps what is still open. |
| `ontologies/product-team/knowledge-catalog/capabilities/research-privacy-safeguards.md` | pt5-058, pt5-064, pt5-065 | P-42 line names `record-new-use-consent`. Open question 5 is marked settled, as in the contract. |
| `ontologies/product-team/knowledge-catalog/specifications/research-privacy-safeguards.feature` | pt5-058 | New scenario "Fresh consent for a new use is recorded where the first consent was recorded". |
| `ontologies/product-team/knowledge-catalog/contracts/existing-knowledge-inventory.md` | pt5-060 | Input "Technical Team drafts" now names row 403 and the masking statement. New guarantee 10, with the agreed wording from `tech-knowledge-engineering`. New error row for `pt.not-ready.draft-proposal-masking-not-stated` (*new*, Proposal). Rules enforced: C-05 and pt5-060. |
| `ontologies/product-team/knowledge-catalog/specifications/existing-knowledge-inventory.feature` | pt5-060 | New scenario "A Technical Team draft that does not state masking is not taken in". |
| `ontologies/product-team/knowledge-catalog/capabilities/existing-knowledge-inventory.md` | pt5-060 | Exceptions line on Technical Team drafts now states the masking statement. |
| `ontologies/product-team/tools/operations/existing-knowledge-inventory.yaml` | pt5-060 | `propose-inventory`: input note names row 403 and the statement; guarantee 10 added; error `pt.not-ready.draft-proposal-masking-not-stated` added. |
| `ontologies/product-team/tools/operations/rule-correctness-review.yaml`; `knowledge-catalog/contracts/rule-correctness-review.md`; `knowledge-catalog/capabilities/rule-correctness-review.md` | pt5-055 | A suspected catalog error from Customer support is sent by `pt:operation/support-issue-pattern-capture/report-suspected-catalog-error` (Proposal), is de-identified per P-67, and is received by `request-rule-review` as a signal (guarantee 9, P-61). Notes and text only. No event is declared, because no event id is named. |
| `ontologies/product-team/knowledge-catalog/contracts/ontology-bundle-setup.md`; `knowledge-catalog/capabilities/ontology-bundle-setup.md` | tech5-059 | The new prefix entry is received by `tech:operation/semantic-model-registration/record-prefix-entry` (Proposal), and the Shared semantic model registry owns the row's cross-domain contract. Open question 6 is marked settled, except that the contract is not yet written. |
| `ontologies/product-team/knowledge-graph/graph.yaml` | pt5-033 | Removed the gap on stage 3 ("Setup of the bundle, its prefix and its stewards") of `pt:journey/initial-ontology-establishment`. It was the same text R-15 removed from `existing-product-ontology-build` stage 4. `validate_graphs.py`: 0 errors. |

## Graph changes needed

- None beyond the gap removal above (done). Possible change for the steward to decide: the gap on stage 13 "Team agreement of the model" of `pt:journey/initial-ontology-establishment` (see Open points).

## Error codes needed

- **Add:** `pt.not-ready.draft-proposal-masking-not-stated`: a Technical Team labelled draft proposal does not state that personal data was masked, with its masking record id. The draft is not taken in. Next step: ask the Technical Team for the masking statement. Cited by `pt:catalog/contract/existing-knowledge-inventory` (guarantee 10) and `existing-knowledge-inventory.yaml` `propose-inventory`. Proposal, pt5-060. `validate_tools.py` reports it undefined until the steward adds it.
- **Retire:** none from this domain. `pt.undecided.research-with-non-customers` (pt5-057) is `pt-customer-experience`'s to carry out. This domain withdrew its own replacement code.
- **Widen:** none.

## Context-map links implied

- pt5-065: Records management & retention (Business Support Team) ⇄ Knowledge acquisition & practitioner research (Product Team). Label: "Retention schedule and legal holds for research records, report that research records were kept or disposed of". Two-way, in both maps. Business Support is upstream, and its owners name the pattern. For `context-map-cartographer`.
- pt5-060: none. Row 403 already exists.
- tech5-059: none. The row exists (fourth open register, pt4-064).

## Other domains' files

| File | Change | For |
| --- | --- | --- |
| Business Support `retention-schedule-management` entry (Records management & retention) | Write the entry that states P-12, P-52 and C-03 for research raw material and consent records, for both the restricted research store and the product research repository (pt5-064). Then give this domain the id, so that guarantee 4 of `research-privacy-safeguards.md` can cite it. | `bss-data-management-security` |
| `ontologies/product-team/tools/operations/support-issue-pattern-capture.yaml` | Add `report-suspected-catalog-error` (pt5-055). It is received by `pt:operation/rule-correctness-review/request-rule-review`. If it emits an event, name its id so this domain can consume it. | `pt-customer-experience` |
| Technical Team `semantic-model-registration` tool design and the row's cross-domain contract | Add `record-prefix-entry` and write the contract (tech5-059) | `tech-knowledge-engineering` |
| Technical Team reverse-engineering and sandbox hand-over outputs | The labelled draft proposals carry the masking statement and masking record id (pt5-060) | `tech-knowledge-engineering`; `pt-product-development` (`hand-over-product-material`, pt5-059) |

## W rows done and not done

- **pt5-033: done in part.** The stage 3 gap was removed (same text as R-15). The stage 13 gap was left in place, because it is a different question (see Open points).
- **pt5-091 (two-boards sweep): done, nothing to change.** In this domain's 31 capabilities' entries, contracts, specifications and tool designs, and in its outbound cross-domain contracts, every "The Board" is a decision citation. No file describes a human team's step going "to The Board".
- **pt5-018: done, nothing to change.** No TODO permission or access-capability description belongs to this domain's capabilities. The new permission was written with `described: true`.
- **pt5-015: not done for this domain; none of the flags is in it.** None of the 15 open "Retest" flags in `domain-models/competency-questions.md` is asked by a role of this domain or rests on its files. They cover Management, Finance, Customer Experience, Go-to-Market and Product Development questions; the nearest, `pt-catalogfirst-03`, rests on `help-content-currency` and `feature-implementation`. They belong to those domains' agents or the steward.

## Open points

1. **Stage 13 gap on `pt:journey/initial-ontology-establishment`** ("what agreement a product's model needs before meaning is approved, or who in the team gives it"). This is not R-15's question. It looks answered by steward survey Product Ontology 1: the first model needs the team's consensus. No source names it as settled, so it was left for the steward to remove or keep.
2. **pt5-064:** guarantee 4 cannot cite Business Support's entry by id until `bss-data-management-security` writes it.
3. **pt5-065:** the row has no cross-domain contract or event. So `dispose-research-records` still sends its report to this subdomain only, and the legal-hold input names no contract.
4. **pt5-058:** the personal-data flag on the new operation has not been reviewed by Data Management & Security. P-42 still needs evidence (pt5-083, E-01).
5. **pt5-084** (consent and incentive law for practitioner research, P-60) is for the research librarian under E-01 to E-04. No file was changed for it.
6. No check was run beyond `validate_graphs.py` (0 errors) and `validate_tools.py`. The tool check reports the one undefined code above, as expected. The generators were not run.

## Stage 2

### Rows applied

- `tech-knowledge-engineering`, tech5-059 (applied): `tools/operations/ontology-bundle-setup.yaml`, `record-bundle-setup` `open_note`: the "Still open" sentence replaced by the receiving operation and contract ids, as the row gives them. The file-level note "no contract yet" now names the same contract. `knowledge-catalog/contracts/ontology-bundle-setup.md`: Outputs row "The new prefix entry" and open question 6 name `tech:operation/semantic-model-registration/record-prefix-entry` and `tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry`; open question 6 closed (the contract now exists in the Technical catalog). Capability entry open question 6 aligned.
- `bss-data-management-security`, pt5-064 and pt5-065 (applied): `knowledge-catalog/contracts/research-privacy-safeguards.md`: guarantee 4 cites `bss:catalog/capability/retention-schedule-management` ("Research records") and states no period of its own; the input row on the retention period and the "Rules enforced" line cite the entry; open question 5 closed (the row's missing cross-domain contract and event stay with the entry's open question 5). Capability entry open question 5 and the `research-privacy-safeguards.yaml` open note ("are to be cited" now names the entry id) aligned.
- `steward-product-team`, still open 2, pt5-055 (applied): `rule-correctness-review.yaml`, its contract and its capability entry now name `pt:operation/support-issue-pattern-capture/issue-suspected-catalog-error`, as written in `support-issue-pattern-capture.yaml`. The name still needs confirming (settled name `report-...`; the tool check has no verb "report").

### Rows not applied

- `bss-data-management-security`, `usability-testing.md` guarantee 6 (pt5-064): already done in the file; it is Product design & UX's contract (`pt-product-development`), not this domain's. Nothing changed.

### Still needed from a steward

- Stage 13 gap on `pt:journey/initial-ontology-establishment` (Open point 1) remains the steward's call.
- The row Records management & retention ⇄ Knowledge acquisition & practitioner research still has no cross-domain contract or event (Business Support side).
- `pt.not-ready.draft-proposal-masking-not-stated` must be in the Product Team `errors.md` (steward), if not already.
