---
id: mgmt:review/open-register-3-apply/tech-knowledge-engineering
status: draft
owner: Technical Team (Knowledge Engineering)
---

# Third open register, apply step 1: `tech-knowledge-engineering`

Items carried through: tech3-024, tech3-036 (with R3-W3, R3-W7), tech3-046, P-69 (tech3-052), P-83 (tech3-066), pt3-043.9, pt3-043.10, pt3-043.11 (with R2-4.9), pt3-045 `ontology-bundle-setup` open question 6, tech3-017 (my rows). Read for my side only: mgmt3-050, mgmt3-058, mgmt3-063, bss3-045, pt3-043.6, pt3-045 (other open questions), A4 with R2-4.3 and R2-4.4, tech3-006 (settled, nothing to do), tech3-018.

**Escalation path (E-0 to E-3):** nothing in this domain's files describes team escalation. I searched every Knowledge Engineering entry, specification, contract and tool design for "The Board", "to Governance", "each member's position", "escalat" and the board-referral operations: the only hits record that The Board confirmed a decision. Nothing to change.

**Role answers (R-01 to R-55):** none names a role or capability of this domain.

## Changed

All in `ontologies/technical/`, all still `status: draft`.

1. **P-69 A (tech3-052), reverse engineering and personal data** (policy content, draft; written as given, evidence still needed):
   - `knowledge-catalog/capabilities/reverse-engineer-existing-product.md`: new Exceptions bullet "Clean first, no values"; Personal data section; open question 2 settled with what stays open; source added.
   - `knowledge-catalog/specifications/reverse-engineer-existing-product.feature`: two scenarios added ("Drafts carry structure and wording, never values from the artifacts"; "The tooling reads no artifact outside the Product Team's environment"); header updated.
   - `knowledge-catalog/contracts/reverse-engineer-existing-product.md`: input row, precondition 3 (read only inside the team's environment), new guarantee 8 (no values; "found, not copied"), error row for the undecided code replaced by a row using the widened `tech.declined.outside-reverse-engineer-existing-product`, open question 2, source.
   - `tools/operations/reverse-engineer-existing-product.yaml`: `tech.undecided.artifact-personal-data-handling-not-defined` removed from both operations; guarantee 8 added; `propose-method-revision` set `open: false`; wording and notes updated.
2. **tech3-046, a returned guideline change may be put forward again:**
   - `knowledge-catalog/capabilities/product-ontology-guideline-drafting.md`: new Exceptions bullet; open question 3 settled; source.
   - `knowledge-catalog/specifications/product-ontology-guideline-drafting.feature`: scenario "A returned guideline change goes forward again only with an answer to each reason"; header.
   - `knowledge-catalog/contracts/product-ontology-guideline-drafting.md`: precondition 7; error row now `tech.declined.resubmission-without-response-to-reasons`; open question 3 settled; source.
   - `tools/operations/product-ontology-guideline-drafting.yaml`: error replaced, precondition 7 added, note updated (operation stays `open: true` for contract open questions 5 and 6).
3. **tech3-036 (R3-W3), the correction method's own row:**
   - New cross-domain contract `knowledge-catalog/contracts/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method.md` (id `tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method`), from `tech:subdomain/ontology-engineering-methods` to `pt:subdomain/catalog-stewardship-change-control`, using existing codes only.
   - `tools/operations/ontology-rule-correction-method.yaml`: new `events` entry, `emits` `tech:event/ontology-rule-correction-method/method-version-approved` (the round-2 spelling) from `approve-method-revision`, counterpart `pt:subdomain/catalog-stewardship-change-control`; open questions and note updated.
   - `knowledge-catalog/contracts/ontology-rule-correction-method.md` and `knowledge-catalog/capabilities/ontology-rule-correction-method.md`: receiving subdomain settled (open question 1), notice now emitted (open questions 4 and 6), links and sources.
4. **P-83 A (tech3-066), what a transfer must preserve** (policy content, draft): Exceptions bullet and open-question note in `knowledge-catalog/capabilities/ontology-coverage-measurement.md` and `knowledge-catalog/capabilities/ontology-consistency-checking.md`, with sources.
5. **Registry (pt3-043.9, pt3-045 open question 6, pt3-043.10 and .11, R2-4.9):** `knowledge-catalog/capabilities/semantic-model-registration.md`: Exceptions bullets for the notice to adopters through the registry (comments are advice, nothing waits) and for product prefixes listed in the registry (the team checks and records; the registry approves nothing); open question 4 carries the statuses and versioning convention marked *Proposed*, not decided; source.
6. **Fix and pointer:** `knowledge-catalog/contracts/ontology-engineering-methods-to-domain-modeling-context-mapping-ontology-methods-coaching.md`: a broken error-table row (two rows run together with `||`) split; open question 1 now points to tech3-024 and tech3-036.
7. **tech3-017 (my rows only):** descriptions written and `described: true` for `tech:access/model-adoption-record` and `tech:access/ontology-check-integration` in `tools/access-capabilities.yaml`, and for `tech:permission/model-adoption-record/record-shared-non-adoption` and `tech:permission/ontology-check-integration/issue-fault-warning` in `tools/permissions.yaml`.

Run afterwards (not run here): `python3 scripts/generate_tools.py` (two operations files changed), `validate_tools.py`, `validate_catalog.py`, `generate_catalog_index.py` (a new contract).

## Graph changes needed

1. **tech3-024** (Option A), `tech:journey/ontology-method-development`, stage 8 "Retirement of a superseded method" (`ontologies/technical/knowledge-graph/graph.yaml`, near line 4042):
   - remove the stage's `gap`;
   - add a stage `note`: "A retirement is a method version that withdraws the method; Product Teams learn of it from the method events on the row 'ontology methods, coaching', which bind no team (Q-126, second confirmation cycle).";
   - add two `uses` edges with `props.stage: 8`: `tech:journey/ontology-method-development` → `tech:capability/domain-modeling-and-context-mapping-method` and → `tech:capability/knowledge-graph-and-catalog-method` (both already used at stage 3).
   - Fallback (as decided): if `validate_graphs.py` rejects a second `uses` edge between the same pair, keep the stage-3 edges and record stage 8 in the stage note.
2. **tech3-036:** no new node or edge is needed for the capability: `tech:capability/ontology-rule-correction-method` already `relates_to` `pt:subdomain/catalog-stewardship-change-control`. If the Technical graph keeps cross-domain contracts as `Document` nodes, add one for the new contract id above.
3. No role, no journey-stage change elsewhere.

## Error codes needed

Technical `knowledge-catalog/contracts/errors.md`:

| Action | Code | Detail |
| --- | --- | --- |
| Retire | `tech.undecided.artifact-personal-data-handling-not-defined` | Set by P-69 A (third open register, 10 December 2026). After this pass no contract table or tool design cites it (the contract and tool design of `reverse-engineer-existing-product` no longer do; grep shows no competency question citing it). No replacement code; the case is covered by widening the next row. |
| Widen | `tech.declined.outside-reverse-engineer-existing-product` | Add to its meaning: "or the tooling is asked to read a product's artifacts outside the Product Team's own environment, or to copy a value from an artifact into a draft; nothing is read or copied". Basis P-69 A. |
| Add | `tech.declined.resubmission-without-response-to-reasons` | "A returned proposal is put forward again without saying how it answers each reason Standards gave; it is not submitted." Raised by `tech:catalog/contract/product-ontology-guideline-drafting` (and by the other citing contracts once their owners change them, below). Retry: after change. Basis tech3-046 (ROUND-2-OUTCOME 2.1). |
| Retire later | `tech.undecided.standard-proposal-resubmission-after-decline` | Replaced by the code above (tech3-046). Not yet retirable: still cited by Technical files of `tech-architecture-standards` and by Management files (see Other domains' files). Retire when those citations are replaced. |
| Raised by | `tech.not-ready.rule-correction-method-not-approved`, `tech.declined.outside-ontology-rule-correction-method` | Add `tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method` to each code's "raised by" column. |

Product Team codes `pt.undecided.shared-asset-status-not-defined` and `pt.undecided.shared-model-versioning-convention` stay (pt3-043.10, .11): my statuses and versioning convention are Proposals for Standards, not decisions.

## Context-map links implied

| From (team, subdomain) | To (team, subdomain) | Label | Source |
| --- | --- | --- | --- |
| Technical, Ontology engineering methods | Product Team, Catalog stewardship & change control | Technical map, section 4, Product Teams: "Ontology engineering methods \| The method for correcting a wrong catalog entry (approved versions, including revised or withdrawn ones), offered after the team's rule correctness review; using it is optional \| Out to the team". Product Team map, Technical Team: "Catalog stewardship & change control \| The method for correcting a wrong catalog entry \| Into the Product Team". | tech3-036 (ROUND-2 wording, ROUND-3-OUTCOME, R3-W7) |

No other row. The existing row "ontology methods, coaching" is not widened.

## Other domains' files

| Agent | File | Change |
| --- | --- | --- |
| `tech-architecture-standards` | `ontologies/technical/knowledge-catalog/contracts/standards-proposal-drafting.md` (line 99), `ai-agent-standards-proposal.md` (line 81), `backup-and-recovery-requirements-proposal.md` (line 84), `technical-standards-to-standards-ai-agent-and-backup-and-recovery-requirements.md` (line 76), `technical-standards-to-standards-proposed-and-approved-standards.md` (line 72); `ontologies/technical/tools/operations/standards-proposal-drafting.yaml` (line 172), `ai-agent-standards-proposal.yaml` (line 104), `backup-and-recovery-requirements-proposal.yaml` (line 66) | tech3-046: replace `tech.undecided.standard-proposal-resubmission-after-decline` with `tech.declined.resubmission-without-response-to-reasons`, and state the route (redraft as a new version through the same route, answering each recorded reason; no limit). |
| `mgmt-shared-operations` | `ontologies/management/knowledge-catalog/capabilities/technical-standards-approval.md` (open question 5, line 123); `ontologies/management/knowledge-catalog/contracts/technical-standards-approval.md` (line 91), `ai-agent-standards-approval.md` (line 67), `backup-and-recovery-requirements-approval.md` (line 68); `ontologies/management/tools/operations/technical-standards-approval.yaml` (line 62) | tech3-046: "replace the citation in the three Management approval contracts" with the new code; settle open question 5 of the entry. |
| `pt-product-ontology` | `ontologies/product-team/tools/operations/catalog-error-correction.yaml` | tech3-036: add a `consumes` entry for `tech:event/ontology-rule-correction-method/method-version-approved`, `cross_domain_contract: tech:catalog/contract/ontology-engineering-methods-to-catalog-stewardship-change-control-rule-correction-method`, counterpart `tech:subdomain/ontology-engineering-methods`, on the operation that takes up the method at stage 5. |
| `pt-product-ontology` | `ontologies/product-team/knowledge-catalog/contracts/shared-model-registration.md` | pt3-043.9: the guarantee (notice to every recorded adopter through the registry before publishing a new version; comments are advice; nothing waits), then retire `pt.undecided.reusers-consultation-before-change`. Theirs to write; my entry now says the same. |
| `context-map-cartographer` | Both context maps | Draw the tech3-036 rows above. |
| Technical steward | `ontologies/technical/domain-models/domain-map.md`, open questions | R2-4.3: park "Guide 8 still names a person as `human:<id>` in steps 20 and 21 and the front-matter table" under Knowledge Engineering, Ontology engineering methods (needs `mgmt-shared-operations`, Standards). |

## Collisions with points to confirm

None of the section 9 points (R-16, R-17, R-13, R-27, R-03, E-2, CLAUDE.md wording) touches this domain's files. Two notes for the confirmation:

- **P-69** was applied as The Board gave it (option A), but FINAL-SET marks it "needs evidence", and `bss-data-management-security` preferred the second option (masking before hand-over). If The Board or Business Support's privacy policy later sets masking instead, precondition 3, guarantee 8 and the two new scenarios of `reverse-engineer-existing-product` change.
- **mgmt3-063** (section 9, item 11) still needs `durion-cto`'s agreement; nothing in my files waits on it.

## Open points

1. **Which Technical capability carries a proposed-version notice to adopters (pt3-043.9).** The decision says "through the registry's notification" (Product Ontology 16). The only Technical notice in the registry is `tech:capability/shared-model-fault-notification`, which warns of faults, not proposed versions. No source names the capability or operation, so I designed none. It would change no stage's owner as far as the files show; park in the Technical domain map open questions (Knowledge Engineering, Shared semantic model registry).
2. **P-69 evidence.** No RAG note covers personal data held in product artifacts. US: federal and state privacy law not checked (states not listed, E-01 parked). Canada: PIPEDA not checked. Whether the rule also becomes text in Business Support's privacy policy is `bss-data-management-security`'s.
3. **P-83 in specifications.** Written into the two capability entries only. A scenario ("a loss is listed as a gap; nothing is blocked") belongs with the transfer journey's capabilities (`tech:journey/product-technology-transfer-support`, stage 5; `technology-transfer-experiments`, `migration-method-development`, `portability-pattern-capture` are `tech-experimentation-innovation`'s). Not added on my own.
4. **Statuses and versioning (pt3-043.10, .11; R2-4.9).** Two Technical Team Proposals to go to Standards through `tech-architecture-standards` (`standards-proposal-drafting`); no decision.
5. **Guide 8 step 2 (A4, R2-4.4).** My proposed wording ("Name a steward for each domain as a role (`<prefix>:role/<slug>`); who holds it stays in the team's own records") is a proposal to Standards; `guidelines/product-ontology/08-how-to-build.md` was not edited. Until Standards approves, the guide and `ontology-bundle-setup` guarantee 1 differ.
6. **Event-id template comment (mgmt3-050).** My round-1 Proposal to reword the comment in `ontologies/_templates/tool-operations.yaml` (line 116) is not in FINAL-SET as decided; FINAL-SET says only that a neutral format is a method proposal to Standards. Not edited.
7. **tech3-018.** Retesting this domain's flagged competency questions in `ontologies/technical/domain-models/competency-questions.md` was not done in this pass (competency questions are outside the file kinds step 1 lists).
