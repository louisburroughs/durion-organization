---
id: mgmt:review/open-register-5-apply/tech-architecture-standards
status: draft
owner: Technical Team (Architecture & Standards)
---

# Apply notes: tech-architecture-standards (fifth open register, step 1)

Sources searched: `README.md`, `FINAL-SET.md`, `BOARD-ANSWERS.md`, `ROUND-2-OUTCOME.md` (sections 2.3 and 5), `ROUND-3-OUTCOME.md`, `register-technical.md`, for this agent's name, the items naming it and its 30 capabilities' slugs. No P or R answer names this domain; E-05 does.

## Changed

All paths under `ontologies/technical/`.

1. **tech5-031 (A).** New cross-domain contract `knowledge-catalog/contracts/technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions.md` (back direction only; sender `standards-check-definition`, receiver `backup-and-recovery-practice`; modelled on the CI/CD standards-checks contract; three existing codes; one open question). `knowledge-catalog/contracts/standards-check-definition.md`: Links now name it; source added.
2. **tech5-052.** New folder `domain-models/standards-proposals/`, as settled (one file per proposal, front matter as in the candidate wording). The steward or main session still confirms the folder. `knowledge-catalog/capabilities/standards-proposal-drafting.md`, open question 4: records where proposals are written and the `approved` rule; source added.
3. **tech5-020.** Three proposals drafted, `status: proposed`: `standards-proposals/contract-template.md` (mgmt5-023 (a)), `error-scheme.md` (mgmt5-024 B, Business Support's wording), `graph-node-and-edge-types.md` (mgmt5-025 B, the personal-data line). Each says `approved` is set only once Standards' decision is recorded in the Management domain map.
4. **tech5-021.** `standards-proposals/permission-mapping.md`, `status: draft` (not submitted): the six rules of P-79 (option A) and, for E-05, the stated question for the evidence row tech5-076. `tech.not-ready.permission-mapping-standard-not-approved` stays.
5. **tech5-022.** `standards-proposals/guide-8-and-versioning.md`, `status: proposed`. It has three parts: the steward named as a role id, with verification staying `human:<id>` (R2-4.4, tech4-065); the registry statuses (pt3-043.10); and three-part versions with P-33's minor and patch line. Guide 8 is not edited. `registered-model-versioning-not-defined` stays until approval.
6. **tech5-024.** `knowledge-catalog/specifications/pattern-catalog-curation.feature`: new scenario "A pattern withdrawn on notice leaves teams free to keep using it". `knowledge-catalog/contracts/pattern-catalog-curation.md`: guarantee 10 now cites that scenario, and the sentence "No scenario states the last part" is removed. Source added.
7. **tech5-033, mgmt5-040, X22.** `knowledge-catalog/contracts/recommendation-and-adoption-register.md` (input row, Links, open question 5), `knowledge-catalog/capabilities/recommendation-and-adoption-register.md` (Used by, Contract) and `tools/operations/recommendation-and-adoption-register.yaml` (input note, notes) now say two things. The corporate adoption is sent by `mgmt:capability/workplace-technology-planning` from `approve-system-requirements`. Both adoption rows get a contract, written by the sending side: mgmt5-080 first, then pt5-027. Sources added.
8. **tech5-032 (A).** `knowledge-catalog/capabilities/build-or-buy-evaluation.md`, `knowledge-catalog/contracts/build-or-buy-evaluation.md` (Links) and `tools/operations/build-or-buy-evaluation.yaml` (notes) now name the decided contract. It is owned by the sending side and not yet written. Its condition is that it does not set the method's timing (tech5-068, P-22). Sources added.
9. **Two-boards sweep.** Grep of the 30 capabilities' entries, contracts, specifications and tool designs and the three policies this domain holds: every "The Board" is a decision citation (kept). One ambiguous citation reworded: `knowledge-catalog/contracts/standards-proposal-drafting.md` line 140, "a Board decision of 7 December 2026" became "a decision of The Board of 7 December 2026". No human-team step goes "to The Board" in these files.

`validate_catalog.py` reports no error in any file changed here. The 17 errors it reports are all in other domains' files.

## Graph changes needed

- `tech:capability/recommendation-and-adoption-register` `relates_to` `mgmt:subdomain/workplace-technology-support` (already listed under mgmt5-084, for the stewards).
- None other. The new contract and proposal files need no node: the graph holds `Document` nodes only for the first slice.

## Error codes needed

- Retire: none. `tech.not-ready.permission-mapping-standard-not-approved` and `tech.undecided.registered-model-versioning-not-defined` stay until Standards approves.
- Add: none. Widen: none.
- tech5-014: none of this domain's files cites `tech.undecided.migration-method-route-not-agreed` (checked by grep). Its retirement rests with `tech-experimentation-innovation` and the steward.

## Context-map links implied

1. tech5-056 (1): Technical domain-coupling table (section 2), new row **AI & Agent Engineering ↔ Architecture & Standards, Partnership** (Technical Team both ends). Why: "Released generator and agent-tooling versions go into the one register, and agent requirements drafts and sourcing candidates come to Standards and Component sourcing. Approved permission-mapping rules, checks and licence clearance go back. Neither side's work is complete without the other's." `domain-coupling.dot` pair to match.
2. tech5-056 (2): new row **Knowledge Engineering → Architecture & Standards, Customer-supplier** (Technical Team both ends). Why: "Knowledge Engineering drafts product-ontology guideline proposals (and the template and graph-type proposals) for Technical standards to submit. The DDR–ADR link carries identifiers only and shares no model." `domain-coupling.dot` pair to match.
3. tech5-056 (3): no new row. Add to the Why of "Knowledge Engineering, AI & Agent Engineering, Architecture & Standards → Delivery Practices & Tooling, Customer–supplier": "Requirements drafted for submission, and consultation on an observability pattern, come back as the customer's input in the same relation."
4. mgmt5-028: Procurement (Management Team) → Component sourcing (build or buy) (Technical Team), one way, "shared vendor listed (vendor and kind of service)". Both maps. Per ROUND-2-OUTCOME, it waits for `tech-team-management`'s agreement and a named pattern. This domain can live with it as the receiver.
5. tech5-031, tech5-032, tech5-033: no new row. Each contract realizes a row already drawn.

## Other domains' files

| File | Change | For |
| --- | --- | --- |
| `ontologies/technical/knowledge-catalog/contracts/backup-and-recovery-practice.md` | Input row "Check definitions for the approved requirements" (line 45) and Links: cite `tech:catalog/contract/technical-standards-to-reliability-observability-practices-backup-and-recovery-check-definitions` | `tech-delivery-practices-tooling` |
| `ontologies/technical/knowledge-catalog/contracts/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request.md` (new) | Write the tech5-032 contract (sender's file). Condition: it does not set the method's timing (P-22 settles timing in the method's own files). Vendor checks and the purchase contract stay with Procurement. Receiver: `tech:capability/build-or-buy-evaluation` (input and output rows already in its contract) | `tech-experimentation-innovation` |
| Management cross-domain contract for the corporate-adoption row (mgmt5-080) | Write it, from `mgmt:capability/workplace-technology-planning` to Reusable frameworks & components; receiver `tech:capability/recommendation-and-adoption-register` | `mgmt-shared-operations` |
| Product Team cross-domain contract for the widened Product engineering row (pt5-027) | Write it after mgmt5-080; receiver as above | `pt-product-development` |
| `ontologies/management/domain-models/domain-map.md`, Decisions from review | Record Standards' decisions on mgmt5-023, mgmt5-024, mgmt5-025, each pointing to its `standards-proposals/` file | `mgmt-shared-operations` |
| `ontologies/_templates/contract.md`, `ontologies/_templates/errors.md`, `ontologies/_schemas/README.md` | After that record: remove the `TEMPLATE STATUS: Proposed` comments; add the errors line and the schema personal-data line as worded in the proposal files | main session or steward |
| `standards-proposals/*.md` status | Set `approved` on the three tech5-020 files once the record exists | `knowledge-steward` (Technical) |

## W rows done and not done

| Row | State |
| --- | --- |
| tech5-020 | Done: three proposal files drafted (status `proposed`) |
| tech5-021 | Done as draft: the file is written but not submitted; it waits for tech5-076 |
| tech5-022 | Done: the file is drafted (status `proposed`); guide 8 is not edited |
| tech5-024 | Done for guarantee 10. Not done: a check of this domain's other contracts for guarantees with no scenario |
| tech5-014 | Nothing in this domain's files (see Error codes) |
| tech5-015 | Not done. The rule's wording (tech4-053, tech4-054) is not stated in the sources read here. `tech-delivery-practices-tooling` and `tech-knowledge-engineering` word it, and this domain can live with their wording. The files lie outside `ontologies/technical/` |
| tech5-006 | Already settled by the steward; nothing to do |
| mgmt5-080, pt5-027 | Not this domain's files; this domain is the receiver (see Other domains' files) |
| Two-boards sweep (own files) | Done (Changed 9) |

## Open points

1. E-05 / tech5-076: the stated question in `permission-mapping.md` is a Proposal. It needs agreement from `tech-ai-agent-engineering` before `research-librarian` takes it. The candidate hosts (NIST, the Canadian Centre for Cyber Security) are not confirmed against `.claude/research-sources.yaml`.
2. tech5-052: the folder still has to be confirmed by the steward or the main session. The proposal files are not catalog entries and carry no graph node.
3. tech5-022: guide 8 steps 20 and 21 and its front-matter table were not re-read for this file. The steward should check the proposal's wording against the guide before Standards takes it.
4. tech5-024: the list of other Technical guarantees with no scenario was not drawn up for this domain's 30 contracts.

## Stage 2

Searched every file in `apply/` for `tech-architecture-standards` and this domain's 30 capability slugs. All paths under `ontologies/technical/` unless stated.

### Rows applied

1. **tech5-032** (`tech-experimentation-innovation`, line 53). `tools/operations/build-or-buy-evaluation.yaml`: the input "A request for a replacement vendor or component that a mandatory change needs" cites `tech:catalog/contract/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request`; the third open question no longer says "no cross-domain contract is written for that row yet". `knowledge-catalog/contracts/build-or-buy-evaluation.md`: the same input row and Links cite it. The capability entry `knowledge-catalog/capabilities/build-or-buy-evaluation.md` (Contract) said "not yet written": corrected the same way (applied)
2. **mgmt5-080** (`mgmt-shared-operations`, line 92). `tools/operations/recommendation-and-adoption-register.yaml`: the note on the input "A corporate adoption of a recommended item" cites `mgmt:catalog/contract/workplace-technology-support-to-reusable-frameworks-components-corporate-adoption`; the first open question now names both contracts in place of "no cross-domain contract". Mirrored in the register contract's input row, Links and open question 5 (applied)
3. **pt5-027** (`pt-product-development`, line 63). `knowledge-catalog/contracts/recommendation-and-adoption-register.md`: the Product engineering input row, Links and open question 5 cite `pt:catalog/contract/product-engineering-to-reusable-frameworks-components-shipped-components-and-adoptions` in place of "No cross-domain contract is written". Also the matching input note in the tool design and the Contract line of `knowledge-catalog/capabilities/recommendation-and-adoption-register.md` (applied)
4. **P-21 sandbox wording** (`tech-experimentation-innovation`, line 55, "Architecture contracts"). `knowledge-catalog/contracts/architecture-demonstration.md`, error row on data not allowed: "public data" now reads "public data that relates to no person (The Board, P-21, 11 December 2026)". No other file of this domain restates the list (applied)
5. **tech5-052** (`steward-management.md`, still open 6). The decision is recorded in `ontologies/management/domain-models/domain-map.md` (Decisions from review, mgmt5-023 to mgmt5-025) and the template and schema edits are in place (no `TEMPLATE STATUS` comment left; the errors line and the schema personal-data line present). `domain-models/standards-proposals/contract-template.md`, `error-scheme.md`, `graph-node-and-edge-types.md`: `status: approved`, with an "Approved." line naming the record (applied)

### Rows not applied

1. `standards-proposals/permission-mapping.md` status `draft` versus `proposed` (`steward-technical.md`, still open 6): not applied. It stays `draft` on purpose: it is not submitted until the evidence row tech5-076 (E-05) is done and `tech-ai-agent-engineering` agrees the stated question.
2. `standards-proposals/guide-8-and-versioning.md`: stays `proposed`. No Standards decision on tech5-022 is recorded.
3. `tech-ai-agent-engineering` line 67 (contribute the six rules of P-79): not a change to this domain's files; the six rules are already in `permission-mapping.md`.
4. tech5-015 template comment and check rule: done by the main session, as stated.

### Still needed from a steward or the main session

1. Index and generated files: `generate_tools.py` and `generate_catalog_index.py` after these edits (no generated file was edited).
2. The Technical graph has no node for the three approved Standards proposals (none needed: they are not catalog entries).
3. Validators (run after these edits): `validate_catalog.py` 0 errors; `validate_tools.py` 1 error, in Business Support's `quote-comparison.yaml` (unattended AI command), none in this domain's files.
