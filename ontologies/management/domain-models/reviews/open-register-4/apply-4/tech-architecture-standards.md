---
id: mgmt:review/open-register-4-apply-4/tech-architecture-standards
status: draft
owner: Technical Team
---

# Apply 4: tech-architecture-standards (Architecture & Standards)

Sources: `FINAL-SET.md` (tech4-048, tech4-050, tech4-058, tech4-073, tech4-074 four points, mgmt4-055, pt4-061, pt4-070), `BOARD-ANSWERS.md` (P-19; P-21 and P-33 noted only), `ROUND-2-OUTCOME.md` section 6 (C37 and tech4-048, tech4-065, mgmt4-058 and tech4-074, pt4-070), and the README W rows that name this agent (tech4-017, tech4-025, tech4-026, tech4-027, tech4-028). All edits are `status: draft` and cite the fourth open register. No figure was added. No shell was available, so no check or generator was run.

## Changed

All paths are under `/home/user/durion-organization/ontologies/technical/` unless marked otherwise.

**tech4-048, mgmt4-055, pt4-061, C37, C46 (Recommendation and adoption register).** R-28 and Architecture & Standards 9 are now read together: the adopting team's Product engineer records an adoption from the team's own shipped-component record, and nothing else is asked of the team. A corporate adoption has no such record, so the Workplace technology administrator enters it directly, on the new row from Workplace technology & support.
- `knowledge-catalog/contracts/recommendation-and-adoption-register.md`:
  - The summary now reads "asks nothing of any team beyond the shipped-component record it already keeps".
  - The shipped-component input names the widened row (pt4-061: one row carries both records).
  - The corporate-adoption input names the mgmt4-055 row and says the administrator enters it directly.
  - Guarantee 9 is reworded.
  - Links: there are two adoption rows, and neither has a cross-domain contract.
  - Open questions 2 and 5 are updated.
  - Source added.
- `knowledge-catalog/capabilities/recommendation-and-adoption-register.md`:
  - "Where it sits" names the widened Product engineering row and adds the Workplace technology & support row.
  - The Roles bullet is settled.
  - The Exceptions bullet is reworded.
  - The Contract line is updated.
  - Open questions 5 and 9 are updated (9 is settled, closing C37 and C46).
  - Source added.
- `tools/operations/recommendation-and-adoption-register.yaml`:
  - In `record-adoption`, both input notes name their rows and the open note is settled.
  - The first open question now names the two rows; no event is written and no cross-domain contract exists.
- `domain-models/decisions-steward-survey.md`, R-28 row: a pointer to tech4-048 after "read, not reported" (ROUND-2-OUTCOME section 6, C37). This is the only edit outside the catalog and tools. It records a status change and no new decision.

**tech4-050 (Business decision traceability).** In `knowledge-catalog/capabilities/business-decision-traceability.md`, "How it is done" records the agreed secondary modes (deterministic and human-only) and the R-49 clause for `mode_reason`. It says the graph does not have them yet. Source added. In `tools/operations/business-decision-traceability.yaml`, the header comment is updated; the operations are unchanged, as agreed.

**tech4-058, option B (Standards check definition).** The check definitions of the approved backup and recovery requirements go back to Reliability & observability practices on the existing row, widened to two-way. This capability is named as the sender on the "back" direction, which was this agent's condition.
- `knowledge-catalog/contracts/standards-check-definition.md`: a new output row "Check definitions of the approved backup and recovery requirements"; a Links note that no cross-domain contract exists for it; source added.
- `knowledge-catalog/capabilities/standards-check-definition.md`: a paragraph in "Where it sits"; source added.
- `tools/operations/standards-check-definition.yaml`: in `approve-standards-check-definition`, a new output to `tech:subdomain/reliability-observability-practices` and an updated open note. No event is added.

**tech4-073, link 2 (Build-or-buy evaluation).** A request for a replacement vendor or component that a mandatory change needs comes in from Technology portability & migration methods, and the build-or-buy result goes back. Vendor checks and the contract stay with Procurement.
- `knowledge-catalog/contracts/build-or-buy-evaluation.md`: a new input row and a new output row "The build-or-buy result for a mandatory change"; source added.
- `knowledge-catalog/capabilities/build-or-buy-evaluation.md`: a paragraph in "Where it sits"; source added.
- `tools/operations/build-or-buy-evaluation.yaml`:
  - A conditional input on `check-build-or-buy-options` from `tech:subdomain/technology-portability-migration-methods`.
  - An output on `record-build-or-buy-outcome` back to the same subdomain.
  - The "No events" open question is reworded.

**pt4-070 (receiving side of a request for a standard).** The sender is named as `pt:operation/architecture-and-framework-selection/request-standard-change`. It is a command, not `request-standards-exception`. Nothing is approved before it is sent, and no event is sent or consumed.
- `tools/operations/standards-proposal-drafting.yaml`: the note on the input of `record-standard-request`. `from` stays `open`, because requests also come from Business Support and the Management Team.
- `knowledge-catalog/contracts/standards-proposal-drafting.md`: the input row.
- `knowledge-catalog/contracts/technical-standards-to-product-engineering-technical-standards.md`: the Required row; source added.

**tech4-028 (W): Pattern catalog curation, withdrawal on notice.** A new operation `tech:operation/pattern-catalog-curation/withdraw-catalog-pattern`:
- Kind: command.
- Input: "That a reference architecture is withdrawn", from the same subdomain, plus the Reference architect's decision, with R-50's contributors.
- Outputs: "That a catalogued pattern is withdrawn", to Reference architectures & patterns and to Technical standards.
- Precondition 6; guarantees 9 and 10.
- Errors: `tech.not-found.reference-architecture-not-found` and `tech.not-found.catalog-pattern-not-found`.
- Caller: the Reference architect; `ai_agent: none`; approval before the effect.

A revision goes through `propose-catalog-pattern` and `approve-catalog-pattern`; the when-to-use of `propose-catalog-pattern` now says so.

Files changed:
- `tools/operations/pattern-catalog-curation.yaml`: the new operation, the `propose-catalog-pattern` when-to-use, and an open question reworded.
- `knowledge-catalog/contracts/pattern-catalog-curation.md`:
  - New input "That a reference architecture is withdrawn".
  - The Reference architect's decision row is widened.
  - New output "That a catalogued pattern is withdrawn".
  - New precondition 6.
  - Guarantee 9 extended, and a new guarantee 10.
  - Two error rows, both with existing codes.
  - Sources added.
- `knowledge-catalog/capabilities/pattern-catalog-curation.md`: open question 5.

The specification is not changed: its scenario "A retired reference architecture's pattern is revised or withdrawn on notice" already covers it. Guarantee 10's "no team is required to stop" has no scenario.

**P-19 (card data; this agent's agreement was needed, as it sources the billing service).** The Board's answer is cited, not set, in this domain's billing integration files. It is Business Support's rule text.
- `knowledge-catalog/contracts/standard-billing-integration.md`: a new guarantee 9 (card data stays with the provider; only the token, the last four digits and the card type may pass on, where a report needs it). The error row and open question 4 are narrowed. Source added.
- `knowledge-catalog/capabilities/standard-billing-integration.md`: open question 4; source added.
- `knowledge-catalog/contracts/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md`: the error row is narrowed.

**tech4-017 (W): descriptions marked TODO, this domain's entries.** Each entry below now has a description (and, for access capabilities, a label) and is marked `described: true`.
- `tools/permissions.yaml`, 5 entries: `component-intake/withdraw-pending-intake`, `design-system-maintenance/record-design-quality-check`, `observability-pattern-design/withdraw-observability-pattern`, `reference-architecture-publication/withdraw-reference-architecture` and `standards-proposal-drafting/record-standard-request`.
- `tools/access-capabilities.yaml`, 5 entries: `tech:access/component-intake`, `design-system-maintenance`, `observability-pattern-design`, `reference-architecture-publication` and `standards-proposal-drafting`.

## Graph changes needed

Technical graph (`ontologies/technical/knowledge-graph/graph.yaml`):
1. **tech4-050:** on `tech:capability/business-decision-traceability`:
   - Set `props.mode_secondary: [deterministic, human-only]`.
   - Append to `props.mode_reason`: "; when no business decision exists, the Reference architect always writes the reason from what the team tells it, and an AI agent never writes it (R-49)."
   - Keep `props.mode: ai-autonomous`.
2. **mgmt4-055 (optional, if the steward records cross-team sources this way):** add `tech:capability/recommendation-and-adoption-register` `relates_to` `mgmt:subdomain/workplace-technology-support`, with `role: "source of corporate adoptions, entered by the Workplace technology administrator (R-28, mgmt4-055)"`. The R-28 role edges already exist (graph lines 25904 to 25913). No role node is needed.
3. **tech4-073 link 2 (optional):** add `tech:capability/build-or-buy-evaluation` `relates_to` `tech:subdomain/technology-portability-migration-methods`, with `role: "request for a replacement vendor or component a mandatory change needs; the build-or-buy result back (tech4-073)"`. The reverse edge already exists: `cross-team-migration-method` relates to Component sourcing, "selection of the replacement vendor or component".
4. **tech4-058 (optional):** add `tech:capability/standards-check-definition` `relates_to` `tech:subdomain/reliability-observability-practices`, with `role: "check definitions of the approved backup and recovery requirements, sent back (tech4-058)"`.
5. **tech4-028:** none. The new operation belongs to the tool design only.

No new role node, journey stage or typed edge is needed.

## Error codes needed

Technical `knowledge-catalog/contracts/errors.md`:
- **Widen** `tech.not-found.reference-architecture-not-found`: add `tech:catalog/contract/pattern-catalog-curation` to "Raised by". Add the meaning "or a pattern is to be withdrawn on notice for a reference architecture that is not recorded as withdrawn" (precondition 6).
- **Widen** `tech.not-found.catalog-pattern-not-found`: the meaning becomes "A pattern is asked for from, or is to be withdrawn from, the pattern catalog and it is not in it". Add precondition 6 to its source column.
- **Narrow** `tech.undecided.billing-integration-data-handling`: the meaning becomes "...what billing and payment data the integration handles, other than payment card data (settled by P-19), or which security and privacy policy it must meet."
- No code is added or retired by this domain. `tech.undecided.migration-method-route-not-agreed` is not cited in this domain's files. Its retirement, once the three tech4-073 rows are drawn, is for `tech-experimentation-innovation` and the steward.

## Context-map links implied

Technical map, section 1 (internal links):
1. **tech4-058:** widen the row "Reliability & observability practices → Technical standards: drafted backup and recovery requirements, for submission" (context map line 90) to two-way. Add "the check definitions of the approved requirements back (sent by Standards check definition)".
2. **tech4-073 link 2:** a new two-way row between Technology portability & migration methods and Component sourcing (build or buy): "a request for a replacement vendor or component that a mandatory change needs; the build-or-buy result back". Vendor checks and the contract stay with Procurement.

Between teams (both maps):

3. **mgmt4-055:** Workplace technology & support (Management Team) → Reusable frameworks & components (Technical Team), one way, "Corporate adoption of a recommended item, recorded in the register (R-28)". Note: "The Workplace technology administrator records a corporate adoption (The Board, R-28)". In the Management and Technical maps.
4. **pt4-061:** widen the row Product engineering (Product Team) → Reusable frameworks & components (Technical Team), Technical map line 216, and its Product Team mirror. The new wording is "Shipped-component records, read for adoption; component adoptions recorded in the recommendation and adoption register by the adopting team's Product engineer (R-28)". There is no second row.

Domain coupling (Technical map section 2, and the hand-kept `domain-coupling.dot`):

5. **tech4-074, the four settled points only:**
   - (1) A new row: "Architecture & Standards → Product Teams and the Management Team, for corporate adoption | **Open host service** | Reusable components, patterns, ADR practice and design systems are published once and adopted by choice; adoption records and standard requests coming back (pt4-061, pt4-070) are the teams' use of the service." The first two cells come from points (1) and (4). The "why" wording comes from this agent's round-2 Proposal.
   - (2) and (3): no new row. Line 134 (Experimentation & Innovation → Architecture & Standards) covers tech4-073 link 2. Line 133 (… Architecture & Standards → Delivery Practices & Tooling) covers tech4-058.
   - (4) is folded into row (1). Line 136 (Architecture & Standards → Management Team, customer–supplier) is unchanged.
   - Pairs 1 to 6 of `tech-team-management` are not agreed. Do not draw them.

## Other domains' files

- **`tech-delivery-practices-tooling`, tech4-058:**
  - `ontologies/technical/knowledge-catalog/contracts/backup-and-recovery-practice.md` and `ontologies/technical/tools/operations/backup-and-recovery-practice.yaml`: the input of the check definitions names the widened line 90 row, with the sender `tech:capability/standards-check-definition`.
  - `ontologies/technical/knowledge-catalog/capabilities/backup-and-recovery-practice.md`: open question 4 closes.
- **`tech-experimentation-innovation`, tech4-073 link 2:**
  - `ontologies/technical/tools/operations/cross-team-migration-method.yaml` and `ontologies/technical/knowledge-catalog/contracts/cross-team-migration-method.md`: an output "A request for a replacement vendor or component that a mandatory change needs" to `tech:subdomain/component-sourcing-build-or-buy`, and an input "The build-or-buy result for a mandatory change" from it. These facts are named exactly as in this domain's files.
  - Once all three tech4-073 rows are drawn, retire `tech.undecided.migration-method-route-not-agreed`.
- **`pt-product-development`, pt4-070:**
  - `ontologies/product-team/tools/operations/architecture-and-framework-selection.yaml`: add `pt:operation/architecture-and-framework-selection/request-standard-change`, as worded in FINAL-SET pt4-070.
  - `ontologies/product-team/knowledge-catalog/contracts/architecture-and-framework-selection.md`: the matching output row.
- **`pt-product-development`, pt4-061:** `ontologies/product-team/knowledge-catalog/contracts/shipped-component-inventory.md` (or that capability's tool design): the output to Reusable frameworks & components names the widened row. That file was not checked here.
- **`mgmt-shared-operations`, mgmt4-055:** the Management side that sends a corporate adoption has no capability or operation named in any source. Name it, or leave it as an open point. Also correct the "takes part" agent to `tech-architecture-standards` where the register row was recorded (C23; ROUND-2-OUTCOME section 6).
- **`bss-data-management-security`, P-19:** carry the rule text into the Business Support privacy requirements and security policy entry. This domain only cites it.

## W rows done and not done

- **tech4-017: done for this domain.** 5 permissions and 5 access capabilities. The new operation `withdraw-catalog-pattern` will produce a new permission with a TODO description when `generate_tools.py` runs, and possibly a new access capability. The text to use for both is the operation's purpose: "Withdraw from the pattern catalog the pattern that matches a reference architecture withdrawn as retired, when the Reference architect chooses withdrawal over revision."
- **tech4-028: done** (see Changed).
- **tech4-025: not done.** Drafting the three proposals of mgmt3-063 (the contract template, the error scheme, and the 11 node and 11 edge types) is a run of `standards-proposal-drafting`. It produces proposal documents for Standards, not catalog or tool-design edits, and no folder or file for a Standards proposal is defined in the repository. Each also needs Business Support's security check, Compliance's check and `durion-cto`'s agreement. mgmt4-059 confirms it is Standards' decision.
- **tech4-026: not done**, for the same reason. The content is decided (P-79, six rules). `tech.not-ready.permission-mapping-standard-not-approved` stays.
- **tech4-027: not done**, for the same reason. The content is now complete:
  - guide 8, step 2: name a steward as a role id (tech4-065: verification stays `human:<id>`);
  - registry statuses;
  - the versioning convention, with the minor/patch line from P-33 option A ("a minor adds meaning existing adopters can ignore; a patch changes no meaning").

  Guide 8 is not edited (tech4-065).
- **tech4-010, tech4-011, tech4-013, tech4-014, tech4-015:** kind S, already settled; nothing to do.

## Open points

1. **Where Standards proposals are written (tech4-025, tech4-026, tech4-027).** No source names a file or folder for a proposal drafted through `standards-proposal-drafting`. The main session or the steward should say where they go before this domain drafts them.
2. **Cross-domain contracts not written** for the two adoption rows (mgmt4-055, pt4-061), the tech4-058 back direction and the tech4-073 link 2 row. Only the last two are inside the Technical Team. No source asks for these contracts, so none was written.
3. **The sending capability on the Management side of mgmt4-055** is not named (see Other domains' files).
4. **P-21 (sandbox copy) and C-05 (masking):** this agent's agreement was asked on P-21, and The Board accepted option A. No file of this domain holds sandbox content, so nothing changed here. The masking method stays a Data Management & Security policy item.
5. **Checks not run.** This session had no shell. After the steward's graph and error edits, run:
   - `validate_tools.py`: the new operation, precondition 6 and guarantee 10 must resolve;
   - `generate_tools.py`: for the new permission;
   - `validate_catalog.py` and `generate_catalog_index.py`.
6. **tech4-074 pairs 1 to 6** stay with `tech-team-management` and the domains named. This domain stands aside on them.
