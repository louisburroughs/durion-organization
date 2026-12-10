---
id: mgmt:domain-model/review/open-register-2/confirm-apply/tech-architecture-standards
status: draft
owner: Management Team (Governance)
---

# Carrying through The Board's confirmations of 10 December 2026: `tech-architecture-standards`

Step 2 of [`BRIEF.md`](BRIEF.md), for the Architecture & Standards domain only (Reference architectures & patterns, Architecture decision practice (ADRs), Technical standards, Reusable frameworks & components, Component sourcing (build or buy), Design systems & UX practices). Read: `../CONFIRMATIONS.md`, `../LEFT-OPEN.md`, the four `lists-*.md` (only `lists-technical.md` names this agent), and my earlier notes `../apply/tech-architecture-standards.md`.

Points 1, 2, 3, 5, 9, 10, 13, 14, 19 and 20 touch no file of this domain (checked: none of their items names an Architecture & Standards capability; `tech2-052` in point 14 is Knowledge Engineering's). Point 22 stays open (Standards decides). Points 8 and 21 are not this agent's. So the work is points 15, 16 and 23. All paths are under `ontologies/technical/` unless stated; every changed file stays `status: draft`, and `ontologies/management/domain-models/reviews/open-register-2/CONFIRMATIONS.md (point 16)` was added to the sources of each entry and contract changed for point 16. No shell was used, so no check or generator was run.

## Changed

| Point | File | What changed |
| --- | --- | --- |
| 16 | knowledge-catalog/contracts/component-maintenance-and-release.md | Error row `tech.undecided.component-release-scope` removed; open question 5 now states the decided scope (what is released here is what is in the maintained reusable set, precondition 1; guarantees 9 to 13; an item not in the set is refused with the existing `tech.not-found.component-not-in-reusable-set`) and that the code is retired. Basis: Architecture & Standards 10 (amended), AI & Agent Engineering 8, tech-048 |
| 16 | knowledge-catalog/capabilities/component-maintenance-and-release.md | Open question 5 (Scope): one sentence added saying nothing is left open on scope and the code is retired |
| 16 | tools/operations/component-maintenance-and-release.yaml | `tech.undecided.component-release-scope` removed from `propose-component-release`; its `open_note` reworded (scope decided; only versioning open) |
| 16 | knowledge-catalog/contracts/architecture-demonstration.md | New guarantee 6 (only architectures are demonstrated here; a tool or method is demonstrated by Adoption support; Experimentation & Innovation 6). Precondition 1 and open question 1 state the decision. The `tech.undecided.demonstration-scope-beyond-architectures` row replaced by `tech.declined.tool-or-method-demonstrated-in-adoption-support` (new, **Proposal**: next step "Adoption support demonstrates it"). The sentence "Not promised ... an item that is not an architecture" removed. Source added: Experimentation & Innovation 6 |
| 16 | knowledge-catalog/capabilities/architecture-demonstration.md | Open question 1 recorded as decided; "Architectures only" moved from "Not settled" to the settled exceptions; the Proposed-division sentence now cites open question 2 only. No specification scenario added (the decision gives the rule, not a scenario) |
| 16 | tools/operations/architecture-demonstration.yaml | `record-demonstration-aim`: the undecided code replaced by `tech.declined.tool-or-method-demonstrated-in-adoption-support`, guarantee 6 added, `when_not_to_use` and `open_note` reworded |
| 16 | knowledge-catalog/capabilities/decision-input-to-standards.md | Open question 6 (Requests from teams) records Experimentation & Innovation 7 (one intake in Technical standards) and the retirement of `tech.undecided.standards-request-intake-not-defined`; notes the decision names no capability for the intake. Source added |
| 16 (code owned by `tech-ai-agent-engineering`, citations mine) | knowledge-catalog/contracts/security-policy-incorporation.md | New guarantee 6: no generator permission mapping is checked here; MCP tool generation tests each generator version against an approved permission-mapping standard before release, and an over-wide mapping is referred to Data Management & Security (AI & Agent Engineering 3). The `tech.undecided.generator-security-check-not-defined` row replaced by `tech.declined.generator-check-sits-in-mcp-tool-generation` (new, **Proposal**). Summary line, the "Related capabilities" note on the `precedes` edge, and open question 1 updated. Source added |
| 16 (same) | knowledge-catalog/capabilities/security-policy-incorporation.md | Open question 1 recorded as decided; "Starts when", "Exceptions" (new "No generator check here"), "Not settled" and "Used by" brought in line. Source added |
| 16 (same) | tools/operations/security-policy-incorporation.yaml | `propose-security-policy-incorporation`: the undecided code replaced by `tech.declined.generator-check-sits-in-mcp-tool-generation`, guarantee 6 added, `when_not_to_use` and `open_note` reworded |
| 23 | tools/operations/component-intake.yaml | `events: []` replaced by a `consumes` of `tech:event/innovation-packaging/packaged-innovation-handed-over` (operation `propose-component-intake`, counterpart `tech:subdomain/packaging-dissemination`, contract `packaging-dissemination-to-reusable-frameworks-components-reusable-components`). The stale open question saying no cross-domain contract exists for that row is corrected |
| 23 | tools/operations/pattern-catalog-curation.yaml | New `events:` with a `consumes` of `tech:event/portability-pattern-capture/portability-pattern-approved` (operation `propose-catalog-pattern`, counterpart `tech:subdomain/technology-portability-migration-methods`, contract `technology-portability-migration-methods-to-reference-architectures-patterns-portability-patterns`); open question 1 reworded |
| 15 | none | `tech.undecided.standards-consultation-before-submission`: no citation replaced (see Open points) |

### Point 16: confirmation of the steward's matches (codes owned by this agent)

**Confirmed as settled (13 from the settled list, 1 moved from doubtful):**

| Code (`tech.undecided.` omitted) | Decision | Files I changed |
| --- | --- | --- |
| `adoption-confirmation-source` | Architecture & Standards 9 | none (record files only) |
| `component-release-scope` | Architecture & Standards 10 (amended); AI & Agent Engineering 8; tech-048 | contract, entry, tool design of `component-maintenance-and-release` |
| `intake-licence-basis-not-defined` | Architecture & Standards 8 | none |
| `licence-record-authority-not-decided` | Architecture & Standards 7 | none |
| `vendor-failure-outside-component-watch` | Architecture & Standards 13 | none |
| `adr-practice-overlap-not-settled` (with `tech-knowledge-engineering`) | Knowledge Engineering 10 | none |
| `demonstration-scope-beyond-architectures` | Experimentation & Innovation 6 | contract, entry, tool design of `architecture-demonstration` |
| `standards-request-intake-not-defined` | Experimentation & Innovation 7 | entry of `decision-input-to-standards` |
| `agent-requirements-drafting-handoff` | Architecture & Standards 4 (amended) | none |
| `product-team-decision-records-route` | Architecture & Standards 2; tech-051 | none |
| `reference-architecture-retirement-not-defined` | Architecture & Standards 12; tech-049 | none |
| `adr-without-business-decision` | Architecture & Standards 3 | none |
| `business-decision-record-not-defined` | Architecture & Standards 1 | none |
| `vendor-replacement-decision-not-defined` (moved from doubtful) | Architecture & Standards 13 (the watch's finding goes to Build-or-buy evaluation, which approves a changed recommendation: that starts a reselection) and tech-073 (the decision to exit the vendor is the Management Team's, by consensus). They name two different acts, not two deciders of one act. `shared-vendor-selection` already uses `tech.not-ready.recommendation-change-not-approved` in its place; only record files cite the code | none |

**Kept open (doubtful, the steward's reading confirmed):** `vendor-selection-agreement-not-defined`, `shared-component-buyer-not-defined`, `technical-risk-scope-not-defined`, `what-counts-as-a-recommendation` (reference architectures still not named), `exception-advice-before-request`, `standards-check-mandatory-or-offered`, `licence-record-scope-not-defined`, `intake-criteria-not-defined`, `pattern-evidence-source-not-defined`.

**Code owned by another agent but cited in my files:** `generator-security-check-not-defined` (owner `tech-ai-agent-engineering`). I agree with the steward's match (AI & Agent Engineering 3) and replaced the citations in my three files. If `tech-ai-agent-engineering` rejects the match, the three `security-policy-incorporation` files go back to citing it (Open points).

## Graph changes needed

| Point | Team graph | Change (exact ids) |
| --- | --- | --- |
| 16 | Technical | Edge `tech:capability/mcp-tool-catalog-generation` `precedes` `tech:capability/security-policy-incorporation`: its `basis` cites the retired `tech.undecided.generator-security-check-not-defined` and its `note` says the stage 3 check is undecided. Reword at least the basis and note to cite AI & Agent Engineering 3. Whether the edge is kept, removed, or the stage redrawn is not named by any decision: listed, not chosen (Open points) |
| 16 | Technical | `tech:journey/mcp-generator-release`, stage 3 ("Check of the permission mapping against security policy") uses `tech:capability/security-policy-incorporation`; AI & Agent Engineering 3 puts that check in MCP tool generation. Whether the stage is to use an MCP tool generation capability instead (that capability is `tech-ai-agent-engineering`'s) is not named by a decision: listed, not chosen |
| 23 | none | Events are not graph nodes |

## Error codes needed

| Point | Team | Code | Meaning or action |
| --- | --- | --- | --- |
| 16 | Technical | retire `tech.undecided.component-release-scope` | Decided: Architecture & Standards 10 (amended), AI & Agent Engineering 8, tech-048. No replacement: an item not in the set is refused with `tech.not-found.component-not-in-reusable-set` |
| 16 | Technical | retire `tech.undecided.demonstration-scope-beyond-architectures` | Decided: Experimentation & Innovation 6. Replacement below |
| 16 | Technical | `tech.declined.tool-or-method-demonstrated-in-adoption-support` (new, **Proposal**) | Architecture demonstration is asked to demonstrate an item that is not an architecture (a packaged tool or method); nothing is built here. Next: Adoption support (Packaging & dissemination) demonstrates it. Retry: no. Defining contract `tech:catalog/contract/architecture-demonstration`. Source: Technical Experimentation & Innovation 6. Mirrors the existing `tech.declined.architecture-demonstrated-elsewhere` on the Adoption support side |
| 16 | Technical | retire `tech.undecided.standards-request-intake-not-defined` | Decided: Experimentation & Innovation 7. No replacement code (the entry only mentions it) |
| 16 | Technical | retire `tech.undecided.generator-security-check-not-defined` (owner `tech-ai-agent-engineering` to confirm) | Decided: AI & Agent Engineering 3. Its last contract and tool-design citations (mine) are replaced; the graph basis above still cites it |
| 16 | Technical | `tech.declined.generator-check-sits-in-mcp-tool-generation` (new, **Proposal**) | Security policy incorporation is asked to check an MCP generator's permission mapping; nothing is described as checked here. Next: MCP tool generation tests the generator version against the approved permission-mapping standard before release. Retry: no. Defining contract `tech:catalog/contract/security-policy-incorporation`. Source: Technical AI & Agent Engineering 3 |
| 16 | Technical | retire `tech.undecided.adoption-confirmation-source`, `intake-licence-basis-not-defined`, `licence-record-authority-not-decided`, `vendor-failure-outside-component-watch`, `adr-practice-overlap-not-settled`, `agent-requirements-drafting-handoff`, `product-team-decision-records-route`, `reference-architecture-retirement-not-defined`, `adr-without-business-decision`, `business-decision-record-not-defined`, `vendor-replacement-decision-not-defined` (all with the `tech.undecided.` prefix) | Decisions as in the table above. No contract or tool design cites them; only record files. Competency questions that cite any code retired here are to be flagged for retest (mgmt-099 rule), including the Business Support ones citing `intake-licence-basis-not-defined` and `licence-record-authority-not-decided` |
| 15 | Technical | `tech.undecided.standards-consultation-before-submission`: not retired yet | Still cited by my `ai-agent-standards-proposal`, `backup-and-recovery-requirements-proposal`, `standards-publication-and-guidance` (entries, contracts, tool designs) and by Knowledge Engineering's `product-ontology-guideline-drafting`. See Open points |

## Context-map links implied

| Point | From | To | Message | Pattern |
| --- | --- | --- | --- | --- |
| 23 | Technical, Packaging & dissemination | Technical, Reusable frameworks & components | "reusable components": already drawn; the new `consumes` realizes it | — |
| 23 | Technical, Technology portability & migration methods | Technical, Reference architectures & patterns | "portability patterns": already drawn | — |
| 16 | none | — | Experimentation & Innovation 6 and 7 and AI & Agent Engineering 3 need no new row in my domain | — |

## Domain map

| Point | Team | Open question closed, or text that states an old position |
| --- | --- | --- |
| 15, 16, 23 | Technical | No open question in the Technical domain map text for my changes; nothing to close |

## Other domains' files

Point 23: events my tool designs emit whose consuming side is still missing (checked by search of every `tools/operations/*.yaml`, 10 December 2026). Since the steward's list, the Management agents and `tech-delivery-practices-tooling` have already added consumers for `ai-agent-requirements-proposed`, `backup-and-recovery-requirements-proposed`, `technical-risk-reported`, `shared-vendor-selected`, `exception-advice-given`, `standard-proposed`, `retirement-proposed`, `standards-check-definition-confirmed` and `observability-pattern-made-available`: nothing to do for those. The consumer named below is my reading of the other side's capability list. That agent chooses the operation.

| Event | Agent | Likely consuming capability (that agent's to confirm) | Cross-domain contract |
| --- | --- | --- | --- |
| `tech:event/accessibility-practice-guidance/accessibility-practice-offered` | `pt-product-development` | `pt:capability/accessibility-design` (Product design & UX) | `design-systems-ux-practices-to-product-design-ux-design-methods-systems` |
| `tech:event/design-method-guidance/design-method-offered` | `pt-product-development` | a Product design & UX capability (`pt:capability/product-design-system-upkeep` cites the contract) | same |
| `tech:event/component-maintenance-and-release/design-system-released` | `pt-product-development` | `pt:capability/product-design-system-upkeep` | same |
| `tech:event/component-maintenance-and-release/component-release-published` | `pt-product-development` | `pt:capability/architecture-and-framework-selection` (Product engineering; it cites the contract) | `reusable-frameworks-components-to-product-engineering-frameworks-standard-billing-integration` |
| `tech:event/standard-billing-integration/billing-integration-released` | `pt-product-development` | `pt:capability/billing-integration-operation` (sits in DevOps while the row ends in Product engineering: my tool design's open question 1) | same |
| `tech:event/reference-architecture-publication/reference-architecture-published` | `pt-product-development` | `pt:capability/architecture-and-framework-selection` | `reference-architectures-patterns-to-product-engineering-reference-architectures` |
| `tech:event/standards-publication-and-guidance/standard-guidance-published` | `pt-product-development` | `pt:capability/architecture-and-framework-selection` | `technical-standards-to-product-engineering-technical-standards` |
| `tech:event/standards-publication-and-guidance/proposal-shown-as-advice` | `pt-product-development` | same | same |
| `tech:event/billing-service-sourcing/standard-billing-service-sourced` | `mgmt-finance-investor-relations` | a Revenue collection & billing operations capability, probably `mgmt:capability/billing-provider-management` | `component-sourcing-build-or-buy-to-revenue-collection-billing-operations-standard-billing-service` |

Also for other agents:

| Point | Agent | File | What it needs |
| --- | --- | --- | --- |
| 16 | `tech-ai-agent-engineering` | its point 16 notes | Confirm the match of `generator-security-check-not-defined` to AI & Agent Engineering 3 (I replaced my citations); check whether `mcp-tool-catalog-generation`'s contract (precondition 4) still cites it |
| 15 | `tech-knowledge-engineering` | `product-ontology-guideline-drafting` entry, contract, tool design | Still cite `standards-consultation-before-submission`; whether Product Ontology 18 or Shared Operations 2 names a replacement there is that agent's |
| 23 | `tech-experimentation-innovation` | `innovation-packaging.yaml`, `portability-pattern-capture.yaml` | Nothing to change: both events now have their consumer in my files. `innovation-packaging.yaml` open question 1 ("whether the hand-over is for Component intake, for the register, or both") could now say Component intake consumes it |

## Open points

| Point | Why it could not be carried through |
| --- | --- |
| 15 | `tech.undecided.standards-consultation-before-submission`: the only decision that names a replacement (tech2-034: `tech.not-ready.binding-teams-not-heard`) covers `standards-proposal-drafting`, where it is already used. For my `ai-agent-standards-proposal`, `backup-and-recovery-requirements-proposal` and `standards-publication-and-guidance`, no decision names a replacement code, so per CONFIRMATIONS point 15 nothing was removed and the question is for The Board. The substance is settled: Shared Operations 2 says Product Teams are heard through the Technical Team's proposal, which records their comments, with no separate Standards consultation; Experimentation & Innovation 7 says binding teams comment on a draft without approving it; Architecture & Standards 4 says Technical standards submits the specialist proposals. **Proposal** (for The Board to choose): (a) in `ai-agent-standards-proposal` and `backup-and-recovery-requirements-proposal`, remove the row and the errors-list entry with no replacement, since these capabilities hand their drafts to Technical standards, which hears the teams and raises `tech.not-ready.binding-teams-not-heard` before submitting; (b) in `standards-publication-and-guidance`, remove the row with no replacement, since showing a draft to binding teams is decided (they comment without approving) and guarantee "a proposal shown is marked as advice" already covers it; or (c) replace it with `tech.not-ready.binding-teams-not-heard` in all three. Recommendation: (a) and (b) |
| 16 | `generator-security-check-not-defined` is owned by `tech-ai-agent-engineering`; I replaced its citations in my files on my own reading of AI & Agent Engineering 3. If that agent rejects the match, revert the three `security-policy-incorporation` files |
| 16 | The new codes `tech.declined.tool-or-method-demonstrated-in-adoption-support` and `tech.declined.generator-check-sits-in-mcp-tool-generation` are **Proposals** (point 17 keeps such names as drafts). Until the steward adds them to `errors.md`, `validate_catalog.py` and `validate_tools.py` will report them undefined |
| 16 | Experimentation & Innovation 7 puts teams' requests for a standard into "one intake in Technical standards" but names no capability; no capability of mine takes requests (`decision-input-to-standards` takes recorded decisions). Whether one is added, or an existing one (`standards-proposal-drafting`) takes requests, is not decided |
| 16 | Graph edge and journey stage for the generator check (Graph changes needed): keep, remove or redraw is not named by a decision |
| 23 | `standard-billing-integration` still emits `billing-integration-released` from its own `publish-integration-release`, while Architecture & Standards 10 says the integration is released through Component maintenance and release, whose `publish-component-release` emits `component-release-published` on the same contract. A Product Team consumer may receive two events for one release. Folding the publish operation and its event into Component maintenance and release is a design choice no decision names; not done |
| 23 | Generated files: the new `consumes` events need `generate_tools.py` (lexicon). No permission was added or removed |
| 16 | No specification scenario was added for the two settled scopes (architecture demonstration, generator check): the decisions give the rules, not scenarios (as with point 13) |

## Proposals for The Board

None for points 8 and 21 (they are for `pt-finance`, `pt-product-development` and `mgmt-shared-operations`). The one Proposal this agent makes is under Open points, point 15 (how to retire `tech.undecided.standards-consultation-before-submission` in three capabilities).
