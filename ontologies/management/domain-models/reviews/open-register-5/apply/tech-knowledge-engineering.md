---
id: mgmt:review/open-register-5-apply/tech-knowledge-engineering
status: draft
owner: Technical Team
---

# Apply, step 1: tech-knowledge-engineering

## Changed

All in `ontologies/technical/`, all draft.

- **tech5-059 A** (new prefix operation):
  - `knowledge-catalog/contracts/semantic-model-registration.md`: input "A new prefix entry", output "The prefix entry", guarantee 9 (listed by rule, the registry approves, declines or checks nothing about a prefix), the `tech.declined.outside-semantic-model-registration` row widened to cover a prefix, and new sources and links.
  - `tools/operations/semantic-model-registration.yaml`: new operation `tech:operation/semantic-model-registration/record-prefix-entry`. It is a deterministic command with no approval block, input from `pt:subdomain/catalog-stewardship-change-control`, guarantee 9, and callers `pt:role/catalog-steward` and `tech:role/semantic-registry-curator`. `read-registry-entry` now also serves the team's own prefix check, with `pt:role/catalog-steward` added as a caller.
  - `knowledge-catalog/specifications/semantic-model-registration.feature`: scenario "A prefix entry is listed and nothing about it is approved".
  - `knowledge-catalog/capabilities/semantic-model-registration.md`: open question 8 closed.
  - New cross-domain contract `knowledge-catalog/contracts/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry.md`, owned by the registry as the answer requires. The file name follows the existing `<from>-to-<to>-<label>` pattern; no source names it.
- **tech5-060 B** (rename to Shared model notification; the id stays): the new title and the widened description are in `capabilities/shared-model-fault-notification.md` (open question 3 updated), `contracts/shared-model-fault-notification.md` (open question 7 settled), the `.feature` and the `.yaml` header. The prose label is also updated in `contracts/model-adoption-record.md`, `capabilities/model-adoption-record.md` and `capabilities/semantic-model-registration.md`.
- **bss5-041, pt5-059, X16** (Technical side, the receiving contract):
  - `contracts/reverse-engineer-existing-product.md`: new input "The masking statement", which says masked yes, with the method and its version, the date, the confirming role and the masking record id. It comes from SRE, Product Team, through `pt:operation/sandbox-environment-provisioning/hand-over-product-material` (Proposal). Precondition 3 now holds when that statement says yes. The not-masked error row is reworded, and open question 2 is updated (the method, bss5-063, and the role, bss5-073, are still open).
  - The tool design, `tools/operations/reverse-engineer-existing-product.yaml`, gets the same input (from `pt:subdomain/sre`) and a new `open_note`.
  - The capability entry gets a "Masked first" bullet.
- **pt5-060 A**: guarantee 9 of `contracts/reverse-engineer-existing-product.md`. Each labelled draft carries the agreed sentence with the masking record id. The tool design's `propose-ontology-drafts` now lists guarantee 9, and the spec gets the scenario "Each draft states that it was drawn from masked artifacts". The Product Team's code is not cited, because it is not yet defined.
- **Checks**: `validate_catalog.py` and `validate_tools.py` report no Technical errors after these edits. The remaining errors are in other teams' files.

## Graph changes needed (exact ids)

- `tech:capability/shared-model-fault-notification`:
  - `label` becomes "Shared model notification".
  - The description becomes: "Passes a notice from the team that governs a registered model to every team recorded as having adopted it: when the model is found faulty or is withdrawn, and before a new version is published." (tech5-060 B)
- Optional, only if contracts are kept as `Document` nodes: `tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry`, `relates_to` `tech:subdomain/shared-semantic-model-registry` and `pt:subdomain/catalog-stewardship-change-control`.
- No role answer names a new role.

## Error codes needed

- **Widen** `tech.declined.outside-semantic-model-registration` (Technical `errors.md`):
  - Meaning adds "or is asked to approve, decline or check a prefix".
  - Used in adds `tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry`.
- **Label in prose**: the row for `tech.declined.outside-shared-model-fault-notification` (line 907) names "Shared model fault notification". Reword it to "Shared model notification" and keep the code.
- **Add**: none from this domain. `pt.not-ready.draft-proposal-masking-not-stated` and `pt.not-ready.product-material-not-masked` are Product Team codes, already cited by Product Team tool designs but not yet defined (for the Product Team steward).
- **Retire**: none.

## Context-map links implied

- **tech5-051 A**: Knowledge Engineering (Shared semantic model registry) to Experimentation & Innovation (Packaging & dissemination), Technical Team on both ends. Customer-supplier, Knowledge Engineering upstream: "Registered shared models are packaged for reuse". This is a pair in the Technical `domain-coupling.dot` and its table.
- **tech5-056 (2)**: Knowledge Engineering to Architecture & Standards, Technical Team on both ends. Customer-supplier, a new row (Why as in ROUND-2 tech5-056).
- **tech5-059**: no new row. The existing two-way row "Shared semantic model registry | Catalog stewardship & change control" (pt4-064) is now realized by the new contract.

## Other domains' files

- `ontologies/product-team/tools/operations/ontology-bundle-setup.yaml`, `record-bundle-setup` `open_note`: replace "Still open: no cross-domain contract for the prefix row, and the Technical operation that receives a prefix entry is not designed." with "The prefix entry is received by `tech:operation/semantic-model-registration/record-prefix-entry` under `tech:catalog/contract/shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry` (fifth open register, tech5-059)." (`pt-product-ontology`)
- `ontologies/product-team/knowledge-catalog/contracts/ontology-bundle-setup.md`, Outputs row "The new prefix entry": replace "The Technical operation that receives and lists the entry is follow-up work for `tech-knowledge-engineering`" with the operation id and the contract id above. Do the same in open question 6. (`pt-product-ontology`)
- `ontologies/technical/knowledge-catalog/contracts/errors.md`: the two error rows above (Technical steward).
- `ontologies/technical/domain-models/competency-questions.md` line 2631: the answer names "Shared model fault notification". Reword it to the new label when the questions are retested under tech5-012 (Technical steward).

## W rows done and not done

- **tech5-084 (two-boards sweep), done.** I grepped this domain's 27 capabilities' entries, specs, contracts and tool designs, and the domain's policies. Every "The Board" there is a decision citation, so all are kept. No human-team step goes "to The Board".
- **tech5-029, done; nothing to change.** The Management domain map, open question 14, already records C-13 option A as closed (10 December 2026). So does `_schemas/README.md`.
- **tech5-015, not done.** The two files are outside `ontologies/technical/`. Wording offered for the comment beside `emits` and `consumes` in `ontologies/_templates/tool-operations.yaml`: "Every `emits` event names its cross-domain contract and counterpart, and a tool design on the counterpart's side `consumes` the same event id; an event no tool design consumes is a warning, not an error." The check rule in `validate_tools.py` is for the main session.
- **tech5-022, not done.** It waits on tech5-052 (the folder `ontologies/technical/domain-models/standards-proposals/` still needs confirming by the steward or the main session) and is drafted by `tech-architecture-standards`. The content is decided (tech4-065, P-33). `registered-model-versioning-not-defined` stays until Standards approves.
- **tech5-075 (evidence), not done.** It is research-librarian work under E-02: the licence check comes first, then US and Canada federal law only. Precondition 3, guarantee 8 and the P-69 scenarios stay as they are until it returns.

## Open points

1. **Prefix entries after the first.** No source says whether a prefix entry can later be changed or removed, for example on a product's retirement. This is open question 1 of the new contract.
2. **"Prefix" has no glossary entry** in either team.
3. **Which role masks (bss5-073) and the masking method (bss5-063)** are still R and P. Precondition 3 rests on the Product Team's statement until they are settled.
4. **mgmt5-023, mgmt5-024, mgmt5-025**: Standards decides. None of the files they touch (`_templates/contract.md`, `_templates/errors.md`, `_schemas/README.md`) is in this domain, and there is nothing to apply here.

## Stage 2

- **Rows applied:** none were left to apply. Both rows addressed to this agent were already carried out in step 1 (see Changed above):
  - `pt-product-development` row (pt5-059, bss5-041): the input "The masking statement" from `pt:subdomain/sre`, sent by `pt:operation/sandbox-environment-provisioning/hand-over-product-material`, is in `reverse-engineer-existing-product.yaml` and its contract. `tech.not-ready.product-artifacts-not-masked` stays. (applied in step 1)
  - `pt-product-ontology` rows (tech5-059, pt5-060): `record-prefix-entry` is in `semantic-model-registration.yaml`; the contract `shared-semantic-model-registry-to-catalog-stewardship-change-control-prefix-entry.md` exists; guarantee 9 of the reverse-engineering contract carries the masking statement and record id. (applied in step 1)
- **Rows not applied:** the `sandbox-provisioning` row in `apply/pt-product-development.md`. That capability sits in Tools-development sandboxes (Experimentation & Innovation), not this domain. (not applied: owned by `tech-experimentation-innovation`)
- **Checks:** `validate_tools.py` and `validate_catalog.py` report no errors in this domain's 27 capabilities' files.
- **Still needed from a steward or the main session:**
  - The graph relabel of `tech:capability/shared-model-fault-notification`. `apply/steward-technical.md` lists it as done.
  - The two Technical `errors.md` rows. `apply/steward-technical.md` lists both as done.
  - The competency-question wording (tech5-012).
  - tech5-015: the template comment and the check rule, outside `ontologies/technical/`, for the main session.
  - The catalog index for the new contract (`generate_catalog_index.py`).
