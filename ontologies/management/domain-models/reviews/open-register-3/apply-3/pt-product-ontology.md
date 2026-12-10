---
agent: pt-product-ontology
register: open-register-3
step: APPLY-3 Step 1
status: draft
date: 2026-12-10
---

# Apply 3: Product Ontology (Product Team)

All changes are to this domain's own files, all `status: draft`. Nothing was committed. No check was run (no shell in this run): `validate_catalog.py`, `validate_tools.py`, `generate_tools.py` and `generate_catalog_index.py` must be run by the steward. `generate_tools.py` is needed because personal-data flags, inputs, outputs and an event changed.

Escalation path (E-0 to E-3): nothing in this domain's files says a team sends a matter to Governance or The Board. The only escalation wording ("escalates an unresolved issue … to the Management Team") already matches. No change.

## Changed

Paths are under `ontologies/product-team/`. "Contract", "entry", "spec" and "tool" mean `knowledge-catalog/contracts/<slug>.md`, `knowledge-catalog/capabilities/<slug>.md`, `knowledge-catalog/specifications/<slug>.feature` and `tools/operations/<slug>.yaml`.

| Slug | Source | Change |
| --- | --- | --- |
| `strategic-domain-modeling` | pt3-043.1 | Contract, entry, tool: dropped `pt.undecided.proposal-model-agreement`. The draft division needs no consensus. The outline is checked with `pt.declined.ontology-outline-not-approved`. Open question 2 decided. |
| `catalog-version-history` | R-39, R-44, pt3-043.2 | Contract: new guarantee 10. The approver is recorded as "the team" plus its decision record id, or as a role id, never a person. The Catalog steward records it. Removed the `approver-of-meaning-not-defined` row. Approver set to no personal data. Open question 4 decided. Spec: new Scenario Outline "The approver is recorded as the source of authority, never as a person". Tool: approver not personal data, guarantee 10 added, code removed, `record-approved-version` set to `open: false`. Entry: open question 4 decided. |
| `meaning-approval` | R-44 | Contract output set to no personal data. Entry: R-44 paragraph added. |
| `approved-knowledge-publishing` | pt3-043.3, pt3-045 oq 7 | Contract: removed the transfer output row and its error row. New guarantee 7: nothing of its own goes in the transfer (no scenario). Open question 1 decided. Open question 2 notes that publication is a team consensus decision and licensing stays reserved. `pt.undecided.publication-outside-the-team` kept (see Open points). Tool, entry and spec header updated. |
| `api-documentation` | pt3-043.4 | Contract: the "differs" case merged into `pt.not-ready.generation-input-stale`. Added a `pt.declined.blocking-check-failed` row and guarantee 8. Open question 2 decided. Tool: guarantee 8 added, code removed. Entry and spec header updated. |
| `catalog-change-control` | pt3-043.5 | Contract: guarantee 10 defines a change of meaning. It alters an accepted entry's wording, an accepted scenario's outcome or a contract guarantee. A disputed change is settled by team consensus on row 130 and treated as a change of meaning until then. The error row now uses `pt.not-ready.change-of-meaning-not-approved`. Open question 3 decided. Spec: 2 new scenarios. Tool: `propose-catalog-update` guarantees [1, 6, 10], `open: false`. `check-catalog-readiness` guarantees [4, 5, 10], with the code replaced. Entry updated. |
| `rule-classification-and-state-modeling` | pt3-043.6; pt3-045 oq 3, 5, 6, 7 | Contract: new guarantee 8 (conflicting versions are listed as gaps; the steward is asked only under guide 8, step 16). New guarantee 9 (a variant per jurisdiction: US federal and state, then Canada; no state assumed). Guarantee 6 cites Product Ontology 1. Removed the `conflicting-rule-sources` and `location-dependent-rule-drafting` rows. Open questions 3, 5, 6 and 7 decided. Spec: 2 new scenarios. Tool: guarantees 8 and 9 added, both codes removed, `open: false`. Entry updated. |
| `permissions-catalog-maintenance` | pt3-043.7 | Contract, entry, tool: the record travels on row 74. Code removed. `approve-permissions-change` set to `open: false`. |
| `contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog` (cross-domain contract) | pt3-043.4, .7 | Added the Exposed row "The permissions record". Open question 3 decided. |
| `mcp-catalog-generation` | pt3-043.8 | Contract: input and output on the two-way row between DevOps and Contracts & MCP tool catalog. Error row removed. Open question 4 decided. Tool: input is conditional, new output "The generation result" to `pt:subdomain/devops`, code removed. Entry updated. |
| `shared-model-registration` | pt3-043.9 | Contract: guarantee 9. Adopters are told through the registry before a new version; their comments are advice. Error row removed. Open question 2 decided; open question 5 kept (pt3-043.11). Spec: new scenario. Tool: `record-model-change-decision` guarantee 9 added, code removed. Entry updated. |
| `shared-asset-dependency-tracking` | pt3-043.10, .11 | Contract open questions 1 and 2 note that their codes are kept. |
| `capability-and-specification-writing` | pt3-043.12 | Contract, entry, tool: two-way row between Catalog stewardship & change control and Product engineering. Error row and code removed. Open question 1 decided. |
| `agent-tool-exposure` | pt3-043.13 | Contract: guarantee 9. A person's confirmation is needed for AI-led and human-approved or human-only capabilities, for changes to recorded data or personal data, and for actions outside the product. It is checked against Business Support's policies. Error row removed. Open question 3 decided. Spec: new Scenario Outline. Tool: guarantee 9 added, code removed. Entry updated. |
| `rule-correctness-review` | P-61, pt3-043.15, P-67, R-39 | Contract: guarantee 9 (selection: a signal, high risk, or 12 months). Guarantee 10 (the outcome is a review entry in the rule's Domain Decision Record, in the Model decision record). Guarantee 11 (evidence is de-identified first; otherwise a privacy impact check through `bss:capability/data-protection-impact-checks`, then restricted access). The outcome-record and personal-data rows are replaced by the *new* `pt.not-ready.rule-review-evidence-not-de-identified`. The judgement is not personal data. Open questions 2, 3 and 5 decided. Spec: 3 new scenarios. Tool: guarantees 9 to 11 placed, new output "The review outcome" to `pt:subdomain/domain-modeling-context-mapping`, codes replaced. P-61 and P-67 are `status: draft`, needing evidence. |
| `practitioner-interviews-and-observation` | P-60 | Contract: guarantee 11 (written or electronic consent, with a separate yes for recording and for an AI agent). Guarantee 12 (no incentive by default; a small fixed thank-you, the same for all). Removed the `practitioner-consent-recording` and `practitioner-recruitment` rows. Widened the use of `pt.not-ready.practitioner-consent-not-recorded`. Added the *new* `pt.not-permitted.practitioner-incentive-outside-rule`. Precondition 3 reworded. Open questions 1 and 2 decided. Spec: 2 new scenarios. Tool updated. Draft, needs evidence. |
| `research-privacy-safeguards` | P-60, P-57 | Contract: guarantee 14 (the form of consent). Consent rows updated. Open questions 1 and 8 updated. Spec: new scenario "Consent is written, with a separate yes for recording and for an AI agent". Tool: `record-practitioner-consent` guarantees [8, 10, 14]. Entry: open question 7 decided from P-57. Customer discovery follows these safeguards plus five of its own, which sit in Customer feedback & discovery. The entry no longer cites `pt.undecided.customer-research-privacy-safeguards`. |
| `ontology-bundle-setup` | pt3-045 oq 2, 4, 5, 6, 7; A4 | Contract: inputs on row 130, on the new allocation row and on row 366. New input "The prefix check" from `tech:subdomain/shared-semantic-model-registry`. The publication decision comes from Consensus decisions & escalation. New output "The new prefix entry" to the registry. The stewards record holds no personal data. Guarantee 9: a steward is a role id, never a named member. Guarantee 10: the prefix is checked against the registry and recorded there by the team; the registry approves nothing. Guarantee 11: publication is the team's consensus decision, and licensing stays reserved. Two *new* codes (below). Open questions 2, 4, 5, 6 and 7 decided. Spec: 2 new scenarios ("Each steward is recorded as a role", "The prefix is checked against the shared model registry"). Tool: matching inputs, outputs, guarantees and codes. Entry: open questions 2, 4, 5 and 6 decided. |
| `catalog-error-correction` | tech3-036, R-44 | Contract: the correction-method input now comes from Ontology engineering methods on the new row. The approver is not personal data. Links the Technical cross-domain contract. Tool: new optional (conditional) input "The correction method". `events` now consumes `tech:event/ontology-rule-correction-method/method-version-approved` on `propose-entry-correction`, with that cross-domain contract. Approver not personal data. `approve-entry-correction` set to `open: false`. |

## Graph changes needed

No roles added.

- Remove the stage gaps that the decisions settle:
  - stage 4 of `pt:journey/meaning-approval` (who the approver is)
  - stage 2 of `pt:journey/product-transfer` (published language in the transfer)
  - stage 5 of `pt:journey/shared-model-contribution` (asking reusers)
  - stage 4 of `pt:journey/agent-tool-exposure-request` (the confirmation rule)
  - stage 3 of `pt:journey/practitioner-research-round` (the form of consent)
  - stage 1 of `pt:journey/rule-correctness-review` (selection)
  - the stage of `pt:journey/existing-product-ontology-build` that uses `pt:capability/ontology-bundle-setup`, if it carries a gap on stewards, the prefix or conventions
- Reword the `mode_reason` of `pt:capability/api-documentation` to "generated from the implementation metadata and checked against the contracts" (pt3-043.4; Product Development's and Technical Team's notes say the same).
- The edge role text on `pt:capability/rule-classification-and-state-modeling` ("Source of the ADR and DDR practice") points at Specification & contract methods. Check that it still fits guarantee 8; reword only if the steward agrees.
- Keep `tech:capability/knowledge-graph-and-catalog-method` `precedes` `pt:capability/ontology-bundle-setup` as order only (pt3-045 oq 5). No change.

## Error codes needed

**Retire (Product Team `errors.md`):**

- `pt.undecided.proposal-model-agreement`
- `pt.undecided.approver-of-meaning-not-defined`
- `pt.undecided.published-language-in-product-transfer`
- `pt.undecided.api-documentation-differs-from-contract`
- `pt.undecided.change-of-meaning-or-fix`
- `pt.undecided.conflicting-rule-sources`
- `pt.undecided.location-dependent-rule-drafting`
- `pt.undecided.permissions-record-route-to-product-engineering`
- `pt.undecided.pipeline-regeneration-handover-not-agreed`, once the DevOps row is drawn
- `pt.undecided.reusers-consultation-before-change`
- `pt.undecided.stories-and-specifications-link`, once the row is drawn
- `pt.undecided.tool-confirmation-not-decided`
- `pt.undecided.rule-review-outcome-record-not-defined` and `pt.undecided.rule-review-selection-not-defined`. The Technical Team's `rule-correctness-review-method` contract, entry and tool still cite them, so retire them after that side is updated.
- `pt.undecided.personal-data-in-rule-review-evidence`, once Business Support's policy carries P-67
- `pt.undecided.practitioner-consent-recording`
- `pt.undecided.practitioner-recruitment`
- `pt.undecided.customer-research-privacy-safeguards`, once Customer Experience's `customer-discovery-research` contract stops citing it. No file of this domain cites it now.

Competency questions and older review notes still name some of these. Keep their definitions until those are updated, as in earlier applies.

**Keep:** `pt.undecided.shared-asset-status-not-defined`, `pt.undecided.shared-model-versioning-convention` (pt3-043.10 and .11) and `pt.undecided.publication-outside-the-team`.

**Add:**

| Code | Meaning | Contract |
| --- | --- | --- |
| `pt.not-ready.rule-review-evidence-not-de-identified` | Evidence holding personal data is to be used in a rule review and has not been de-identified, and no privacy impact check with restricted access is recorded. The evidence is not used. | `rule-correctness-review` (P-67) |
| `pt.not-permitted.practitioner-incentive-outside-rule` | An incentive other than none, or other than the same small fixed thank-you for all, is to be recorded for a practitioner. Nothing is recorded. | `practitioner-interviews-and-observation` (P-60) |
| `pt.declined.steward-named-as-person` | A domain's steward is offered as a named member rather than a role id. Nothing is recorded as that domain's steward. | `ontology-bundle-setup` (pt3-045 oq 2, A4) |
| `pt.declined.ontology-prefix-already-listed` | The proposed prefix is already listed in the shared model registry. The prefix is not recorded. | `ontology-bundle-setup` (pt3-045 oq 6) |

**Widen:**

- `pt.not-ready.change-of-meaning-not-approved`: add the case where a change is disputed and is treated as a change of meaning until the team settles it (pt3-043.5).
- `pt.not-ready.practitioner-consent-not-recorded`: add the cases where no written or electronic consent is recorded, or no separate yes for recording or for an AI agent (P-60).
- `pt.not-ready.generation-input-stale`: add the case where the API documentation differs from the contract (pt3-043.4).

## Context-map links implied

All of these appear in the Product Team map, and cross-team rows appear in both maps.

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Product Team, DevOps | Product Team, Contracts & MCP tool catalog (two-way) | Regeneration of the MCP catalog in the pipeline, and its result | pt3-043.8 |
| Product Team, Catalog stewardship & change control | Product Team, Product engineering (two-way) | Links between stories and specifications | pt3-043.12 |
| Product Team, Responsibilities & TMLUs | Product Team, Catalog stewardship & change control | Stewardship of each domain allocated as a responsibility, by role | pt3-045 oq 4 (pt-management lists the same row) |
| Technical Team, Ontology engineering methods | Product Team, Catalog stewardship & change control | The method for correcting a wrong catalog entry (optional) | tech3-036. The Technical cross-domain contract already gives both labels. |

Possible widenings:

- Row 74's label could be widened to name the permissions record (pt3-043.7), if the cartographer judges that the current label does not cover it.
- Row 134 could be widened if Customer Experience chooses that option for code 82 (see Open points).
- The recording of a new prefix in the shared model registry (Product Team Catalog stewardship & change control to Technical Team Shared semantic model registry) has no row. The decision (pt3-045 oq 6) does not say whether one is needed, so it is listed here only as a question.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/technical/knowledge-catalog/contracts/rule-correctness-review-method.md`, its entry and `tools/operations/rule-correctness-review-method.yaml` | Write the P-61 selection criteria (a signal, high risk, or 12 months). Stop citing `pt.undecided.rule-review-selection-not-defined` and `pt.undecided.rule-review-outcome-record-not-defined`. | `tech-knowledge-engineering` |
| `ontologies/product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md` | pt3-033: add an optional input "Links to the Domain Decision Records the choice rests on", from Domain modeling & context mapping, needed only when the choice rests on a business rule. `pt-product-development` did not write it and asked for agreement. **I agree with that wording**; the file is theirs to edit. | `pt-product-development` |
| Business Support privacy policy (Privacy & data protection) | Carry P-67's text: de-identify rule-review evidence first; otherwise a privacy impact check and restricted access. | `bss-data-management-security` |
| `guidelines/product-ontology/08-how-to-build.md`, step 2 | A4 wording: "Name a steward for each domain as a role; who holds it stays in the team's own records". Needs Standards' approval. | `tech-knowledge-engineering`, `mgmt-shared-operations` |
| `ontologies/product-team/knowledge-catalog/contracts/customer-discovery-research.md` | Write P-57's five additions and stop citing `pt.undecided.customer-research-privacy-safeguards`. | `pt-customer-experience` |
| `ontologies/product-team/knowledge-catalog/contracts/errors.md` | The retire, add and widen list above. | steward |

## Collisions with points to confirm

None found against FINAL-SET section 9.

Three things need noting:

- P-57, P-60, P-61 and P-67 are applied as `status: draft` and recorded as needing evidence (parked under E-01).
- Four new codes are introduced. The steward may accept them or fold them into existing codes.
- `catalog-error-correction` previously named the method's source as "Ontology quality & validation tooling". It now follows tech3-036 (Ontology engineering methods).

## Open points

- **Code 82** (`support-patterns-to-catalog-handover-not-agreed`, Customer Experience's code). `rule-correctness-review` still cites it. The source does not say which option was taken: narrow the code, or widen row 134. `pt-customer-experience` says "should match code 82's narrower meaning" but names no wording, so nothing was changed.
- **`pt.undecided.publication-outside-the-team`** is kept. pt3-045 oq 7 settles where the decision is made. It does not say whether `approved-knowledge-publishing` keeps a separate case, so it is left for the steward.
- **Retention.** P-12 and P-52 (retention periods) were not applied to the restricted research store. They name usability and session material in the product research repository (Product design & UX), not this domain's store.
- **The four new rows** have no cross-domain contracts in this domain. The DevOps, Product engineering and Responsibilities & TMLUs rows have none at all. The Technical row has the Technical Team's contract.
- **Recording a new prefix in the registry** has no row. The output in `ontology-bundle-setup` names `tech:subdomain/shared-semantic-model-registry` and says so.
- **Competency questions** touched by these decisions were not retested.
- **Checks not run.** None of the validators or generators were run in this pass.
