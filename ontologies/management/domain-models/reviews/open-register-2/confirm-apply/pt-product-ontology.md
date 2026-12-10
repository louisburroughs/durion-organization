---
id: mgmt:domain-model/review/open-register-2/confirm-apply/pt-product-ontology
status: draft
owner: pt-product-ontology (Product Team, Product Ontology)
---

# Step 2 notes: `pt-product-ontology` (Product Ontology)

Carrying The Board's confirmations of 10 December 2026 ([`../CONFIRMATIONS.md`](../CONFIRMATIONS.md)) through the Product Ontology domain's own files, following [`BRIEF.md`](BRIEF.md) Step 2. Inputs: the four `lists-*.md` files and [`../LEFT-OPEN.md`](../LEFT-OPEN.md). Only this domain's catalog entries, specifications, contracts and tool designs were changed. Nothing was committed.

**Points 1, 2, 3, 5, 9, 10, 13, 14, 19 and 20** touch no file of this domain (searched: no Product Ontology file cites the budget invariant, TMLU custody, the hold notice, the funding decision, release deployment's risk link, Business Support People enablement codes, Technical Team Management 8 or the fraud findings). **Point 11** is noted in one contract (below). **Point 15**: no file of this domain cites a code point 15 names (see Open points for the one this domain originally kept).

## Changed

### Point 16: settled codes (owning agent `pt-product-ontology`)

Confirmed (4), and the condition is no longer "undecided" in this domain's files:

| Code | Decision | Files changed |
| --- | --- | --- |
| `pt.undecided.catalog-history-in-product-transfer` | Product Evolution 15: the whole history passes with its holds to the receiving team, which then holds it; like any team it sets no hold or retention period of its own (guarantee 5, Business Support's policy). | `knowledge-catalog/contracts/catalog-version-history.md` (error row removed; guarantee 8 and open question 1 reworded; source added); `tools/operations/catalog-version-history.yaml` (`check-history-completeness`: code removed, `errors: []`, open note); `knowledge-catalog/capabilities/catalog-version-history.md` (decided list and open question 1) |
| `pt.undecided.contract-template-binding` | Product Development 3: a Technical Team practice is an optional input; only standards approved in Standards bind. | `knowledge-catalog/contracts/contract-definition.md` (error row removed; template input reworded, "Needed?" now "when the team adopts it"; open question 1 decided; sources); `tools/operations/contract-definition.yaml` (`propose-contract`: code removed, input `required: conditional`, open note); `knowledge-catalog/capabilities/contract-definition.md` (settled list, open question 1); `knowledge-catalog/specifications/contract-definition.feature` (header comment only; no scenario added) |
| `pt.undecided.graph-validation-fault-handling` | Product Development other 17 and Product Ontology 10 as amended: a fault blocks only where an approved standard says so or the team adopted the check into its own pipeline as blocking; otherwise it is a finding the approver weighs. | `knowledge-catalog/contracts/knowledge-graph-authoring.md` (new guarantee 6; error row replaced by the existing `pt.declined.blocking-check-failed`; open question 3 decided; decisions and sources); `tools/operations/knowledge-graph-authoring.yaml` (`check-graph-change`: code removed, guarantees [4, 6], `open: false`; `approve-graph-change`: code replaced by `pt.declined.blocking-check-failed`, guarantees add 6, `open: false`); `knowledge-catalog/capabilities/knowledge-graph-authoring.md` (settled list, open question 3); `knowledge-catalog/specifications/knowledge-graph-authoring.feature` (one scenario, "A fault found by the checks is a finding the Domain modeler weighs", worded as Catalog change control's scenario for the same decision) |
| `pt.undecided.version-in-force-not-defined` | Product Evolution 16: a version is in force from release. | None in this domain (only Technical files cite it; see Other domains' files). This domain's `catalog-version-history` contract already states it (guarantee 7). |

Rejected as settled (4), kept open in this domain's files (moved to the doubtful list):

| Code | Why the decision does not settle it |
| --- | --- |
| `pt.undecided.practitioner-consent-recording` | Product Ontology 5 settles *where* consent is recorded (Research privacy safeguards, before the method choice). The code, as narrowed in the earlier applies, now asks *in what form* consent is obtained; that is policy content and turns on law the RAG holds no source for (US state recording-consent laws differ; Canada federal and provincial privacy law not researched). |
| `pt.undecided.practitioner-recruitment` | Product Ontology 5 settles *where* recruitment and any incentive sit. The code's live use is the incentive rule (contract row "An incentive is to be offered and no rule for incentives is recorded"), which is policy content (open register pt-103; LEFT-OPEN, `pt-product-ontology` open points). |
| `pt.undecided.bundle-licence-advice` | Product Ontology 15 and pt-080 settle when the IP notice is recorded (after the inventory, stage 6). Whether licence advice is sought at setup, and the context-map row to Business Support's Intellectual property support, are not decided; the Product Team context map has no such row. |
| `pt.undecided.rule-review-selection-not-defined` | Product Ontology 12 says the team picks rules by the method's criteria; the criteria are not written. The Technical side's own files say the code retires once they are written. Only Technical files cite it. |

Doubtful list (1b) rows owned by this domain: all 16 kept open (`proposal-model-agreement`, `approver-of-meaning-not-defined`, `published-language-in-product-transfer`, `api-documentation-differs-from-contract`, `change-of-meaning-or-fix`, `conflicting-rule-sources`, `permissions-record-route-to-product-engineering`, `pipeline-regeneration-handover-not-agreed`, `reusers-consultation-before-change`, `shared-asset-status-not-defined`, `shared-model-versioning-convention`, `stories-and-specifications-link`, `technical-choice-destination`, `tool-confirmation-not-decided`, `personal-data-in-rule-review-evidence`, `rule-review-outcome-record-not-defined`). I agree with the steward's reading of each. `technical-choice-destination` comes closest (Product Ontology 3 names Product engineering's ADR set as the destination); what is left is the row, see Proposals.

List 1c (`catalog-entries-on-withdrawn-source`, kept by pt2-057): unchanged.

### Point 23: events

Missing consumers that sit in this domain, added as `consumes` (22 event references in 14 tool designs):

| Event | Consumed by (operation) | Cross-domain contract |
| --- | --- | --- |
| `pt:event/scope-change-initiation/scope-change-handed-over` | `scope-change-modeling` (`propose-reworked-model`) | `pt:catalog/contract/product-roadmap-improvement-to-domain-modeling-context-mapping-scope-changes` |
| `pt:event/proposed-ontology-drafting/proposed-ontology-approved` | `strategic-domain-modeling` (`propose-domain-model-draft`) | `pt:catalog/contract/new-product-ontology-proposals-to-domain-modeling-context-mapping-proposed-ontology` |
| `tech:event/domain-modeling-and-context-mapping-method/ontology-method-set` | `strategic-domain-modeling` (`propose-domain-model-draft`) | `tech:…/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching` |
| `tech:event/knowledge-graph-and-catalog-method/method-version-approved` | `knowledge-graph-authoring` (`propose-graph-change`) | same |
| `tech:event/reverse-engineer-existing-product/method-version-approved` | `existing-knowledge-inventory` (`propose-inventory`) | same |
| `tech:event/ai-assisted-interview-method/interview-method-set` | `practitioner-interviews-and-observation` (`record-session`) | `tech:…/practitioner-research-methods-to-knowledge-acquisition-practitioner-research-practitioner-research-methods` |
| `tech:event/practitioner-observation-method/observation-method-approved` | `practitioner-interviews-and-observation` (`record-session`) | same |
| `tech:event/agent-conducted-practitioner-interviews/agent-interview-method-published` | `practitioner-interviews-and-observation` (`record-session`) | `tech:…/domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods` |
| `tech:event/practitioner-research-safeguards/research-safeguards-set` | `research-privacy-safeguards` (`check-research-against-requirements`) | `tech:…/practitioner-research-methods-to-knowledge-acquisition-…` |
| `bss:event/privacy-requirements-publication/privacy-requirements-published` | `research-privacy-safeguards` (`check-research-against-requirements`) | `bss:catalog/contract/privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements` |
| `tech:event/ontology-consistency-checking/consistency-checks-available` | `catalog-change-control` (`check-ontology`) | `tech:…/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-ontology-validation-tooling` |
| `tech:event/ontology-coverage-measurement/coverage-tooling-offered` | `bundle-indexing-and-competency-testing` (`check-bundle`) | same |
| `tech:event/ontology-freshness-measurement/freshness-tooling-offered` | `bundle-indexing-and-competency-testing` (`check-bundle`) | same |
| `tech:event/rule-correctness-review-method/method-set` | `rule-correctness-review` (`check-rule-against-evidence`) | `tech:…/ontology-quality-validation-tooling-to-catalog-stewardship-change-control-method-for-checking-that-a-rule-is-right` |
| `tech:event/adr-and-ddr-practice/decision-record-practice-approved` | `model-decision-record` (`propose-record`) | `tech:…/specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates` |
| `tech:event/capability-and-cross-domain-contract-method/contract-method-approved` | `contract-definition` (`propose-contract`) | same |
| `tech:event/gherkin-acceptance-criteria-method/gherkin-practice-approved` | `capability-and-specification-writing` (`propose-specification`) | same |
| `tech:event/story-to-capability-decomposition-method/method-revision-offered` | `capability-and-specification-writing` (`propose-capability-record`) | same |
| `tech:event/semantic-model-registration/model-registered` | `shared-model-registration` (`list-reusable-models`) | `tech:…/shared-semantic-model-registry-to-domain-modeling-context-mapping-shared-model-registry` |
| `tech:event/shared-model-adoption-support/candidate-models-found` | `shared-model-registration` (`list-reusable-models`) | same |
| `tech:event/shared-model-adoption-support/adoption-help-given` | `shared-model-registration` (`propose-model-adoption`) | same |
| `tech:event/shared-model-fault-notification/shared-model-fault-warning` | `shared-asset-dependency-tracking` (`check-asset-notice`) | same |

Each file's "No event" open question was reworded to say what is consumed and that a Technical Team method or tooling stays an optional input (Product Development 3). Ids, facts and contracts are copied from the emitting design; the consuming operation is this agent's choice (kept as a draft name, confirmation 17). `scope-change-modeling` (contract and tool design) also lost its stale statement that no contract carries the "scope changes" row.

This domain's own five emitted events (list 3): consumers now exist in other domains' tool designs (added by their agents in this run, found by search): `published-language-for-grounded-answers` by `ontology-grounded-answering`; `published-language-for-accurate-positioning` by `product-positioning`; `published-language-as-approved-knowledge` by `user-guide-and-help-content-authoring`; `contract-approved` and `mcp-tool-catalog-generated` by `feature-implementation`. No change to this domain's emitting designs was needed. The four exposing-side cross-domain contracts this domain owns had stale "no capability contract on the receiving side" lines; they now name the receiving contracts and consumers: `catalog-stewardship-change-control-to-customer-support-grounded-answers.md`, `…-to-marketing-accurate-positioning.md`, `…-to-customer-onboarding-education-approved-knowledge.md`, `contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog.md`.

### Point 11

`knowledge-catalog/contracts/catalog-error-correction.md`: the `parallel_with` sentence with `tech:capability/ontology-rule-correction-method` now says the edge is held in the Technical graph only.

All changed files are under `/home/user/durion-organization/ontologies/product-team/`: `knowledge-catalog/capabilities/{catalog-version-history,contract-definition,knowledge-graph-authoring}.md`; `knowledge-catalog/specifications/{contract-definition,knowledge-graph-authoring}.feature`; `knowledge-catalog/contracts/{catalog-version-history,contract-definition,knowledge-graph-authoring,scope-change-modeling,catalog-error-correction,catalog-stewardship-change-control-to-customer-support-grounded-answers,catalog-stewardship-change-control-to-marketing-accurate-positioning,catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge,contracts-mcp-tool-catalog-to-product-engineering-contracts-mcp-catalog}.md`; `tools/operations/{catalog-version-history,contract-definition,knowledge-graph-authoring,scope-change-modeling,strategic-domain-modeling,practitioner-interviews-and-observation,research-privacy-safeguards,catalog-change-control,bundle-indexing-and-competency-testing,rule-correctness-review,shared-model-registration,shared-asset-dependency-tracking,existing-knowledge-inventory,model-decision-record,capability-and-specification-writing}.yaml`.

The checks were not run (no shell in this agent); the main session should run `validate_tools.py`, `validate_catalog.py` and `generate_tools.py --check`. Points to watch: `errors: []` on `check-history-completeness`; `required: conditional` on the template input of `propose-contract`.

## Graph changes needed

None. (Point 11's edge stays in the Technical graph, which the Technical steward holds.)

## Error codes needed

For the Product Team steward, `ontologies/product-team/knowledge-catalog/contracts/errors.md`:

- retire `pt.undecided.catalog-history-in-product-transfer` (Product Evolution 15).
- retire `pt.undecided.graph-validation-fault-handling` (Product Development other 17; Product Ontology 10).
- retire `pt.undecided.contract-template-binding` (Product Development 3), once the Technical files listed below stop citing it.
- retire `pt.undecided.version-in-force-not-defined` (Product Evolution 16), once the Technical files listed below stop citing it.
- `pt.declined.blocking-check-failed`: add `pt:catalog/contract/knowledge-graph-authoring` to "Raised by" (now used there).
- Keep open: `practitioner-consent-recording`, `practitioner-recruitment`, `bundle-licence-advice`, `rule-review-selection-not-defined` (rejected above), and the 16 doubtful codes.

No new code.

## Context-map links implied

None new. Every event added rides an existing row whose cross-domain contract exists. Two land in Catalog stewardship & change control and are consumed by another subdomain of this domain (the decision record practice by Model decision record in Domain modeling & context mapping; the contract method by Contract definition in Contracts & MCP tool catalog); inside one domain subdomains may share a model, so no row is needed. Point 7 (the pilot decision rides the existing row from Knowledge acquisition & practitioner research) needs nothing in this domain's files.

## Domain map

No change.

## Other domains' files

- `tech-knowledge-engineering`: stop citing `pt.undecided.version-in-force-not-defined` in `ontologies/technical/knowledge-catalog/contracts/ontology-rule-correction-method.md` (error row), `ontologies/technical/tools/operations/ontology-rule-correction-method.yaml` (`errors`) and `ontologies/technical/knowledge-catalog/capabilities/ontology-rule-correction-method.md` open question 2 (a version is in force from release, Product Evolution 16). Stop citing `pt.undecided.contract-template-binding` in `ontologies/technical/knowledge-catalog/contracts/capability-and-cross-domain-contract-method.md` (lines 66 and 75), `ontologies/technical/tools/operations/capability-and-cross-domain-contract-method.yaml` (`errors`), `ontologies/technical/knowledge-catalog/capabilities/capability-and-cross-domain-contract-method.md` open question 1, and the cross-domain contract `specification-contract-methods-to-catalog-stewardship-change-control-specification-contract-templates.md` (Permitted interactions row): the template binds only once approved in Standards (Product Development 3). `pt.undecided.rule-review-selection-not-defined` stays cited until the criteria are written.
- `tech-delivery-practices-tooling`: `ontologies/technical/knowledge-catalog/capabilities/documentation-and-permissions-checks.md` open question 2 cites `pt.undecided.ci-rejection-of-stale-documentation` (point 15(e)); see Open points and Proposals.
- `tech-ai-agent-engineering`: three of its events still have no consumer here: `agent-led-domain-research/domain-research-method-approved`, `ambiguity-detection/ambiguity-detection-method-approved` and `rule-proposal-for-stewards/rule-proposal-method-approved`. The receiver of the rule-proposal method is that domain's own open code (`tech.undecided.rule-proposal-method-receiver-not-agreed`), and the other two capabilities have no contract on the Technical side, so no consumer was chosen; see Proposals.
- `tech-knowledge-engineering`, `tech-ai-agent-engineering`, `bss-data-management-security`: the 20 Technical and 1 Business Support events in the table above now have a consumer here; no change needed on their side.
- `pt-product-evolution`: its two events to Domain modeling & context mapping now have consumers here. `pt.not-ready.proposed-ontology-not-approved` (point 15(d)) is cited in its files, including the cross-domain contract this domain receives; no decision names a replacement.
- `pt-customer-experience`, `pt-go-to-market`, `pt-product-development`: nothing more needed for this domain's five emitted events (their consumers exist).

## Open points

- **Point 15(e), `pt.undecided.ci-rejection-of-stale-documentation`**: this domain earlier did not agree to retire it (pt2-008). Confirmation 15 (B) settles that it is retired now; this domain accepts that. The only live citation is the Technical entry `documentation-and-permissions-checks.md` (`tech-delivery-practices-tooling`). No decision names a replacement, so nothing was chosen (see Proposals for The Board to be asked).
- **Point 15(d), `pt.not-ready.proposed-ontology-not-approved`**: cited in `pt-product-evolution`'s files and on the receiving side of the "proposed ontology" cross-domain contract; no replacement named. This domain does not cite it.
- The four codes rejected as settled stay open, two of them on law with no source in the RAG (consent form: US federal and state recording-consent law, states not listed; Canadian federal and provincial privacy law).
- Three Technical Team method events with no consumer here (above).
- `pt2-060` (personal-data flag review by Data Management & Security) is unchanged: the new `consumes` entries carry no personal data.
- Not done here, outside the points given to this step: `catalog-change-control.yaml` still says whether the team must use the validation tooling is open (contract open question 5), and `knowledge-graph-authoring.yaml` still marks the method input `required: always`. Product Development 3 may answer both; it was not applied because no confirmation named them.

## Proposals for The Board

(Points 8 and 21 are not this agent's. The proposals below answer only what this step left open in this domain; each is a proposal, not a decision.)

- **Proposal (point 15(e)):** retire `pt.undecided.ci-rejection-of-stale-documentation` with no replacement code. Under Product Ontology 8 and 10, stale documentation is a finding in the pre-release report, not a rejection; where an approved standard or a check the team adopted makes it blocking, the existing `pt.declined.blocking-check-failed` applies. Builds on: steward survey Product Ontology 8 and 10; `errors.md` row of `pt.declined.blocking-check-failed`. To adopt: The Board confirms, and `tech-delivery-practices-tooling` rewords open question 2 of `documentation-and-permissions-checks.md`.
- **Proposal (point 23, three Technical events):** `agent-led-domain-research/domain-research-method-approved` consumed by `rag-source-curation` (`propose-source`); `ambiguity-detection/ambiguity-detection-method-approved` by `evidence-handoff`; `rule-proposal-for-stewards/rule-proposal-method-approved` by `rule-classification-and-state-modeling`, where candidate rules are drafted. Builds on: the Technical contract `domain-agent-methods-to-knowledge-acquisition-practitioner-research-domain-agent-methods` (Links names Rule classification and Meaning approval). To adopt: `tech-ai-agent-engineering` settles `tech.undecided.rule-proposal-method-receiver-not-agreed` and writes the two missing capability contracts. Needs agreement from `tech-ai-agent-engineering`.
- **Proposal (`pt.undecided.technical-choice-destination`):** a technical choice set apart in Rule classification and state modeling reaches Product engineering on the existing row "Domain modeling & context mapping → Product engineering: links between Domain Decision Records and ADRs, both ways" (Product Ontology 3), since Catalog stewardship and Domain modeling share a model inside the domain. The code could then retire. Builds on: Product Team `context-map.md` line 137; Product Ontology 3. To adopt: the cartographer confirms the row carries it, and `pt-product-development` agrees. Needs agreement from `pt-product-development`.
