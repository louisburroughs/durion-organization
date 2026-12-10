---
id: mgmt:review/open-register-2-confirm-apply-2-tech-architecture-standards
status: draft
owner: tech-architecture-standards
---

# Apply 2, step 1: `tech-architecture-standards` (Architecture & Standards)

Brief: [`../APPLY-2.md`](../APPLY-2.md). Sources read: [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../CHOICES.md`](../CHOICES.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md) (the items and section 3), and my own round-1 and round-2 files. Items that touch this domain: Q-004 (W-34), Q-119 (C-30 item 3, J4), Q-122 (W-70), Q-123 (W-71), C-26 item 1 (Q-058), C-10 (Q-118), Q-126 (W-59). Nothing here is invented beyond what those sources name; where they name no exact change it is listed under Open points. Checks were not run from this pass (no shell in this agent run): the steward or main session runs them.

## Changed

All in `ontologies/technical/`. All files stay `status: draft`.

**Q-004 (remove `tech.undecided.standards-consultation-before-submission`, no replacement; the hearing of binding teams sits in `standards-proposal-drafting`, tech2-034):**

- `tools/operations/ai-agent-standards-proposal.yaml`: code removed from `approve-agent-requirements-proposal` errors; `when_not_to_use` and `open_note` reworded.
- `knowledge-catalog/contracts/ai-agent-standards-proposal.md`: error row removed; "Not promised" sentence and open question 4 restated as settled.
- `knowledge-catalog/capabilities/ai-agent-standards-proposal.md`: open question 4 and the "Not settled" bullet restated as settled.
- `knowledge-catalog/specifications/ai-agent-standards-proposal.feature`: header "Not covered" reworded.
- `tools/operations/backup-and-recovery-requirements-proposal.yaml`: code removed from `approve-backup-requirements-proposal`; `when_not_to_use` and `open_note` reworded.
- `knowledge-catalog/contracts/backup-and-recovery-requirements-proposal.md`: error row removed; "Not promised" sentence and open question 5 restated as settled.
- `knowledge-catalog/capabilities/backup-and-recovery-requirements-proposal.md`: open question 5 and the "Not settled" bullet restated.
- `knowledge-catalog/specifications/backup-and-recovery-requirements-proposal.feature`: header reworded.
- `tools/operations/standards-publication-and-guidance.yaml`: code removed from `publish-proposal-as-advice`; `when_not_to_use` reworded; operation stays `open: true` with a narrowed note (no recorded rule sets the moment a proposal is shown).
- `knowledge-catalog/contracts/standards-publication-and-guidance.md`: error row removed; open question 3 narrowed.
- `knowledge-catalog/capabilities/standards-publication-and-guidance.md`: open question 3 narrowed.

**Q-119, C-30 item 3 (option B; `security-policy-incorporation` leaves stage 3 of `tech:journey/mcp-generator-release`; the `precedes` edge from `mcp-tool-catalog-generation` is removed, not redrawn, not `requires`):**

- `knowledge-catalog/contracts/security-policy-incorporation.md`: intro reworded; the `precedes` row removed from Related capabilities with a note why; open question 1 restated.
- `knowledge-catalog/capabilities/security-policy-incorporation.md`: MCP generator maintainer removed from "Named in journeys"; "Starts when" and "Used by" restated; open question 1 records the decision.
- `knowledge-catalog/specifications/security-policy-incorporation.feature`: header reworded.
- `tools/operations/security-policy-incorporation.yaml`: open question on the generator check reworded.

**Q-122 (billing-integration fold; the one-event form chosen is the specific event, see Open points 1):**

- `tools/operations/standard-billing-integration.yaml`: operation `tech:operation/standard-billing-integration/publish-integration-release` and event `tech:event/standard-billing-integration/billing-integration-released` removed (`events: []`); comment explains the fold; `propose-integration-change` `what_is_approved` now names `approve-component-release`; open question 1 reworded.
- `tools/operations/component-maintenance-and-release.yaml`: `publish-component-release` gains the output "A release of the standard billing integration" to `pt:subdomain/product-engineering`, guarantee 14, and the errors `tech.not-found.no-shared-vendor-selected`, `tech.declined.integration-is-provided-not-run`, `tech.undecided.billing-integration-checks-before-release`, `tech.undecided.billing-integration-release-uptake` (moved from the removed operation); `when_to_use`/`when_not_to_use`/`open_note` reworded; new event `tech:event/component-maintenance-and-release/billing-integration-released` (emits, contract `reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration`, counterpart `pt:subdomain/product-engineering`); open question 2 reworded.
- `knowledge-catalog/contracts/component-maintenance-and-release.md`: output row, guarantee 14, four error rows (the moved codes), open question 9; a run-on line between open questions 5 and 6 fixed.
- `knowledge-catalog/specifications/component-maintenance-and-release.feature`: scenario "A release of the standard billing integration gives Product Teams one event".
- `knowledge-catalog/contracts/standard-billing-integration.md`: output row, guarantee 8 and open question 9 state the fold; error row for `tech.not-ready.billing-integration-release-not-approved` removed; the error section's lead-in says which rows are now raised in Component maintenance and release.
- `knowledge-catalog/capabilities/standard-billing-integration.md`: open question 9 records the fold.
- `knowledge-catalog/contracts/reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration.md` (this domain's exposed side): Owner section names the publishing capability and the event.

**Q-123 (`standards-proposal-drafting` holds the one intake; no capability added):**

- `tools/operations/standards-proposal-drafting.yaml`: new command `tech:operation/standards-proposal-drafting/record-standard-request` (callers Standards proposer and Reference architect, `ai_agent: with_person`, approval by the Standards proposer before effect because the capability's mode is AI-led and human-approved; preconditions 3, 4; guarantees 4, 5, 9, 11; errors `tech.declined.innovation-not-a-proven-pattern`, `mgmt.not-found.standard-not-published`; input "A team's request ..." `from: open`); `propose-standard-draft` input note and `open_note`, and open question 2, reworded.
- `knowledge-catalog/contracts/standards-proposal-drafting.md`: input row, new output row, guarantee 11, the `innovation-not-a-proven-pattern` row widened to a request, open question 2.
- `knowledge-catalog/specifications/standards-proposal-drafting.feature`: scenario "A team's request for a standard is recorded at the one intake"; header reworded.
- `knowledge-catalog/capabilities/standards-proposal-drafting.md`: "Starts when", "Not settled" and open question 2.

**No change needed:** C-26 item 1 (Q-058: `shared-vendor-selection` `precedes` `vendor-sourcing-and-selection` stays undrawn; no file of this domain cites it). C-10 (Q-118): nothing changes for Component sourcing (who gives licence clearance and how a build-or-buy recommendation is made are unchanged). Q-126: the codes it retires that touch this domain sit in other domains' files (`approved-backup-requirements-route-to-practice` in `backup-and-recovery-practice`; `guideline-retirement-drafting-not-defined` in `product-ontology-guideline-drafting`).

## Graph changes needed

Technical graph (`ontologies/technical/knowledge-graph/graph.yaml`), from C-30 item 3 / Q-119 option B (J4):

- Remove the edge `tech:capability/mcp-tool-catalog-generation` `precedes` `tech:capability/security-policy-incorporation`. Do not redraw it and do not make it `requires`.
- `tech:journey/mcp-generator-release` stage 3: remove `uses` `tech:capability/security-policy-incorporation`; add `uses` `tech:capability/mcp-tool-catalog-generation`; `bss:capability/security-policy-and-standards` stays, with `bss:role/security-risk-architect` as a contributor (not an approver). The stage is `tech-ai-agent-engineering`'s journey; it may hold its own notes on the stage name and roles. Whether `tech:role/mcp-generator-maintainer` stays on the stage is that agent's.

No new capability node, mode or owner change in this domain. Q-122 and Q-123 change no graph node or edge (Q-123 adds no capability). Not for this apply (no source names the change): the stage-1 gaps of `tech:journey/technical-standard-proposal` and `mgmt:journey/standard-retirement` could now name `tech:capability/standards-proposal-drafting` as the intake (Open points 3).

## Error codes needed

Technical `knowledge-catalog/contracts/errors.md`:

- **Retire** `tech.undecided.standards-consultation-before-submission`, no replacement (Q-004). After this pass no contract table or tool-design `errors` list cites it (the `product-ontology-guideline-drafting.yaml` mention is an `open_note` saying it was removed; `competency-questions.md` lines 628, 629, 2623 and 2662 still mention it).
- **Retire** `tech.not-ready.billing-integration-release-not-approved`, replaced by `tech.not-ready.component-release-not-approved` (Q-122 fold; my round-1 step 3). No contract or tool design cites it after this pass (competency questions still do).
- **Widen "Raised by"** to add `tech:catalog/contract/component-maintenance-and-release` for: `tech.not-found.no-shared-vendor-selected`, `tech.declined.integration-is-provided-not-run`, `tech.undecided.billing-integration-checks-before-release`, `tech.undecided.billing-integration-release-uptake`. Meanings unchanged. `tech.declined.integration-is-provided-not-run` is **kept**, not replaced as my round-1 step 3 suggested, because the cross-domain contract on the row still cites it and its meaning (billing service configuration, provider console, revenue) is wider than `tech.declined.components-are-provided-not-run`.
- No code added.

## Context-map links implied

- None new from this domain's items. Q-123 needs a row that carries a request from another team (Product Team, Business Support) into Technical standards, but no source names its subdomains or label, so it is not proposed here (Open points 3). The Q-122 event rides the existing row "Reusable frameworks & components | frameworks, standard billing integration | Out to the team" (Product Team mirror "Product engineering | ... | Into the Product Team"); no change.

## Other domains' files

- `ontologies/product-team/tools/operations/billing-integration-operation.yaml` (`pt-product-development`), line 231: change the `events` entry id from `tech:event/standard-billing-integration/billing-integration-released` to `tech:event/component-maintenance-and-release/billing-integration-released` (Q-122; the emitter's fact is unchanged: "A release of the standard billing integration"). Open question 1 of that tool design is unchanged.
- `ontologies/technical/knowledge-catalog/contracts/innovation-packaging.md` (`tech-experimentation-innovation`), error row at line 85: name `tech:capability/standards-proposal-drafting` as the one intake (Q-123, W-71).
- `ontologies/technical/tools/access-capabilities.yaml` and `permissions.yaml`: the permission `tech:permission/standard-billing-integration/publish-integration-release` goes and `tech:permission/standards-proposal-drafting/record-standard-request` is added; reassemble with `python3 scripts/generate_tools.py` (main session).
- `ontologies/technical/domain-models/competency-questions.md` (hand-kept; Technical steward): lines 600, 601, 619, 628, 629, 637, 796, 2623, 2662 cite `publish-integration-release`, the retired billing code or the consultation code; listed only, retest later.

## Open points

1. **Q-122 event form.** ROUND-2-OUTCOME records two forms both agents can live with. I applied the specific event `tech:event/component-maintenance-and-release/billing-integration-released`, emitted instead of `component-release-published` for this component, because it is my own round-1 step 2 and `pt-product-development`'s stated preference (round-2 file); the other form needed no new id. If the steward reads the source as leaving the form unchosen, revert to consuming `component-release-published` filtered to the component (its fact would then have to name the component).
2. **Q-119 optional `requires` edge** to a Standards capability: still without an answer (`technical-standards-approval` per `mgmt-shared-operations`, `standards-publication-and-versioning` per this domain). Not needed under option B; nothing drawn.
3. **Q-123 row and journey gaps:** which context-map row a request from another team travels on is not answered (for `context-map-cartographer` with the requesting teams). The stage-1 gaps of `tech:journey/technical-standard-proposal` and `mgmt:journey/standard-retirement` could name `standards-proposal-drafting`; no source names that change, so it is listed, not applied.
4. **Q-004:** `standards-publication-and-guidance` precondition 2 still says the moment a proposal may be shown is open; Q-004 settled only the consultation half.
5. The operation `record-standard-request` needs a person's approval before effect only because the tool check requires it of an AI-led, human-approved command; whether the intake should carry a different mode was not raised by anyone (Q-123: `tech-experimentation-innovation`'s change-of-mind case did not arise).
6. Validators were not run in this pass.
