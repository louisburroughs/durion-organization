---
id: mgmt:review/open-register-5/apply/tech-experimentation-innovation
status: draft
owner: tech-experimentation-innovation
---

# Fifth open register, apply step 1: Experimentation & Innovation (`tech-experimentation-innovation`)

Paths below are under `ontologies/technical/` unless they say otherwise.

## Changed

- **P-19 (tech5-065), the sandbox line.** The team sets the line's amount by consensus at its first operating budget, and P-23's 10% applies to that amount; no figure is set. Changed: `knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md` (point 5, Not settled), `capabilities/sandbox-upkeep.md`, `contracts/sandbox-upkeep.md` (input "The sandbox line", open question 2), `specifications/sandbox-upkeep.feature` (header), `tools/operations/sandbox-upkeep.yaml` (input note).
- **P-20 (tech5-066), records of a retired sandbox.** Nothing in P-24's added record kinds is disposed of until the research on spending records (tech5-077, E-01) returns; The Board then sets one period for each kind; a legal hold overrides every period. Same five files as P-19 (policy point 6; upkeep entry, contract input and open question 5, specification header, tool design open question).
- **P-21 (tech5-067), public data about a person.** Public data that relates to an identifiable person counts as personal data in a tools-development sandbox and stays out; only public data that relates to no person may enter. The flag "needs evidence" is kept. The allowed-data list now reads "public data that relates to no person" in the sandbox policy (point 4, new sub-point) and in the entries, contracts, specifications and tool designs of Practical experimentation, Cross-context validation, Technology transfer experiments, Sandbox provisioning, Sandbox upkeep and Non-production isolation (19 files, each citing `open-register-5/BOARD-ANSWERS.md`). New scenario "Public data about an identifiable person is declined" in `specifications/sandbox-provisioning.feature`; its open questions are marked settled.
- **P-22 (tech5-068), the mandatory change does not wait for the vendor.** `capabilities/cross-team-migration-method.md` (open question 5 settled), `contracts/cross-team-migration-method.md` (new guarantee 11; the input row and open question 3 updated; "not promised" trimmed; the `precedes` note), `specifications/cross-team-migration-method.feature` (new scenario "The method does not wait for the replacement vendor"; header), `tools/operations/cross-team-migration-method.yaml` (input and open note).
- **tech5-032 (A).** New cross-domain contract `knowledge-catalog/contracts/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request.md`. It sets no timing, as `tech-architecture-standards` asked; it points to P-22 in the Cross-team migration method contract. No event id (no source names one). Linked from the Cross-team migration method and Technology transfer experiments contracts and tool designs.
- **tech5-023 (my row).** New cross-domain contract `knowledge-catalog/contracts/technology-research-experiments-to-contract-support-unclear-licence-terms.md` for the tech4-046 row from Technology research & experiments. The receiving operation is `bss:operation/contract-obligation-advice/hand-over-contract-question` (bss5-042). A needed change of terms is a separate request. The event id `tech:event/practical-experimentation/unclear-licence-terms-referred` is a *Proposed* id. It is emitted from `propose-experiment` in `tools/operations/practical-experimentation.yaml`. Business Support's `contract-obligation-advice.yaml` already consumes it. `contracts/practical-experimentation.md`: the output row and open question 5 are updated. The Automation & agent tooling row is `tech-ai-agent-engineering`'s.
- **tech5-040 (A).** New policy `knowledge-catalog/policies/scouted-work-share-of-planned-research.md`. Its `graph_nodes` are `tech:subdomain/technology-research-experiments`, `tech:capability/research-agenda-setting` and `tech:capability/team-work-planning`. It states Experimentation & Innovation 12, P-75 and P-25. Team work planning keeps the counts; Research agenda setting raises the used-up state. Cited from `capabilities/research-agenda-setting.md`, `contracts/research-agenda-setting.md` and `specifications/research-agenda-setting.feature` (rules).
- **tech5-014.** I removed the mentions of `tech.undecided.migration-method-route-not-agreed` from my files and reworded them to "the former undecided code ... is retired (fifth open register, tech5-014)". The files are the entries and contracts of Cross-team migration method and Technology transfer experiments, and their tool designs. A grep over the contract tables and tool designs' `errors` lists finds no use left in my files.
- **Two-boards sweep (tech5-084) in my files.** All "The Board" mentions are decision citations and stay. Two references to the board of directors were made explicit: `capabilities/research-partnership-coordination.md` ("the reserved set of the board of directors") and `capabilities/sandbox-upkeep.md` ("the risk appetite approved by the board of directors").
- **tech5-012 (E&I part).** Retest results are recorded under 11 flagged questions in `domain-models/competency-questions.md`: `tech-mandatory-change-01`, `-02`, `tech-method-supply-01`, `-04`, `tech-research-agenda-04`, `tech-migration-method-01`, `-04`, `tech-innovation-adoption-03`, `tech-local-innovation-04`, `tech-adopter-fault-03`, `tech-offboarding-release-03`. All 11 are still partly answered. `tech-local-innovation-04` moved up from "no" to "partly". The "Answered today" lines were not changed.

## Graph changes needed (exact ids)

- New Rule node `tech:policy/scouted-work-share-of-planned-research` (kind policy, application-policy, status draft, source `tech:catalog/policy/scouted-work-share-of-planned-research`). Add `governed_by` edges from `tech:capability/research-agenda-setting` and `tech:capability/team-work-planning`.
- New Document node `tech:contract/technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request` (contract, cross-domain). Add `documented_by` edges from `tech:subdomain/technology-portability-migration-methods` and `tech:subdomain/component-sourcing-build-or-buy`.
- New Document node `tech:contract/technology-research-experiments-to-contract-support-unclear-licence-terms` (contract, cross-domain). Add `documented_by` from `tech:subdomain/technology-research-experiments`. A mirror edge from `bss:subdomain/contract-support` is the Business Support steward's call.
- No role is added.

## Error codes needed (retire, add with meaning, widen)

- **Retire** `tech.undecided.migration-method-route-not-agreed` (tech5-014). Replacement: none, because the three routes are drawn (context-map rows tech4-073 links 1 to 3). My files no longer cite it. `domain-models/competency-questions.md` still cites it in `tech-vendor-reselection-04` (Gap) and `tech-mandatory-change-01` (Gap; my retest line there records the change). `tech-vendor-reselection-04` needs a retest flag (tech5-013).
- **Widen** `tech.declined.data-not-allowed-in-sandbox`. Add "public data that relates to an identifiable person (The Board, P-21, fifth open register)" to its meaning, and "public data that relates to no person" where it lists what may enter.
- **Widen** `tech.not-ready.mandatory-change-not-declared`. Add the request for a replacement vendor to Component sourcing to its meaning, and add the new contract `technology-portability-migration-methods-to-component-sourcing-build-or-buy-replacement-vendor-request` to its contracts.
- **Contracts column only:** add the new contract `technology-research-experiments-to-contract-support-unclear-licence-terms` to `tech.not-ready.trial-awaits-licence-clearance` and `tech.declined.customer-data-in-early-trial`. Add the new Component sourcing contract to `tech.declined.outside-cross-team-migration-method`. Add the new policy to `tech.not-ready.scouted-work-share-used-up` (its meaning is unchanged).
- No new code.

## Context-map links implied (both subdomains, both teams, label)

- tech5-048 row (2), Technical Team only: Project management to Technology research & experiments. Label: "The planned research person-days and the scouted person-days used, from the work plan (P-25)". Customer-supplier, Team Management upstream. Not drawn yet; the label is `tech-experimentation-innovation`'s change, agreed in round 2.
- tech5-048 row (1), Technical Team only: Team budget & profit-share allocation to Tools-development sandboxes. Label: "The sandbox line in the monthly operating budget, and the cap on unattended AI upkeep (P-23: 10% of that line)". P-19 adds nothing to the label.
- tech5-047, Technical Team only: Project management to Technology portability & migration methods, "cannot be ready in time" (tech4-031). Its label is `tech-team-management`'s.
- tech5-050: the partnership row between Experimentation & Innovation and AI & Agent Engineering. tech5-051: Knowledge Engineering to Packaging & dissemination, "Registered shared models are packaged for reuse". Both are for the cartographer, as settled.
- No new row for the two new contracts: both rest on rows already drawn (Technical context map lines 91 and 265; Business Support line 331).

## Other domains' files (exact file and change)

- `ontologies/technical/knowledge-catalog/contracts/team-work-planning.md` (`tech-team-management`): guarantee 11 should cite `tech:catalog/policy/scouted-work-share-of-planned-research` and drop "The policy entry is not yet written (open question 9)". Close open question 9 and add the policy to the sources (tech5-040).
- `ontologies/technical/knowledge-catalog/capabilities/team-work-planning.md` (`tech-team-management`): cite the same policy; it already appears in the policy's Governs list.
- `ontologies/management/tools/operations/strategic-partnership-planning.yaml` (`mgmt-strategy-governance`; mgmt5-073 and tech5-019): add `events` entries. One consumes `tech:event/research-partnership-coordination/partnership-agreement-requested`. The other emits `mgmt:event/strategic-partnership-planning/research-partnership-decided`. Both use contract `tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement`, counterpart `tech:subdomain/technology-research-experiments`. The Technical contract has existed since the fourth register.
- `ontologies/business-support/tools/operations/contract-obligation-advice.yaml` (`bss-legal`): it already consumes my Proposed event. Still to do: name an event for Contract counsel's answer back, and widen the input facts as bss5-042 says, if that is not already done.
- `ontologies/technical/tools/operations/build-or-buy-evaluation.yaml` and `contracts/build-or-buy-evaluation.md` (`tech-architecture-standards`): cite the new contract (tech5-032) on the input "A request for a replacement vendor or component that a mandatory change needs", and drop "no cross-domain contract is written for that row yet" from the open questions.
- `ontologies/technical/tools/operations/mandatory-change-tooling.yaml` and its contract (`tech-delivery-practices-tooling`): P-22 says the tooling starts the vendor-independent parts at once and the vendor-dependent parts follow the build-or-buy result. That is their wording.
- AI & Agent Engineering, Knowledge Engineering, Delivery and Architecture contracts that restate the sandbox data list (their agents): change "public data" to "public data that relates to no person" (P-21, fifth open register).

## W rows done and not done

- Done: tech5-014 (my files; the steward retires the code), tech5-017 (compared with git history: both access capabilities match the earlier wording, "Hand the outcome back to the origin team" and "Exchange findings and advice with the origin team of an innovation", so nothing was lost and nothing was restored), tech5-023 (my row), tech5-084 (my files), bss5-025 (my side: the contract and its Proposed event exist, and `contract-drafting.yaml` already consumes it).
- Done in part: tech5-012 (11 E&I questions retested; the other domains' flags are not mine), tech5-019 (the research events: the Business Support side is done; the Management side is listed above).
- Not done: mgmt5-073, the Management side's two events (listed above for `mgmt-strategy-governance`). tech5-077 is research (research librarian, E-01).

## Open points

- The sandbox line's amount (set at the first operating budget) and one retention period for each of P-24's added kinds (The Board sets them once tech5-077 returns).
- P-21 needs evidence: whether publicly available personal information is still personal data under US federal and state law and Canadian federal law (E-03 keeps the states parked).
- No event ids for the replacement vendor request and result (tech5-032), or for Contract counsel's answer (tech5-023, `bss-legal`).
- tech5-032 contract open question 2 and tech5-023 contract open question 3: each needs the other side's agreement (`tech-architecture-standards`; `bss-legal`).
- How a scouted topic's person-days are recorded against the share in the work plan is not stated (policy, Not settled).
- Not run: no checks (no generator or validator was run by this agent).

## Stage 2

Rows applied:

- `apply/pt-product-development.md`, "Technical owner of `sandbox-provisioning`" (pt5-059, bss5-041): new input "Masked product material, with its masking statement" from `pt:subdomain/sre`, conditional (when product material is to be placed in the sandbox), sent by `pt:operation/sandbox-environment-provisioning/hand-over-product-material` (Proposal). Added to `ontologies/technical/tools/operations/sandbox-provisioning.yaml` (`issue-sandbox` inputs) and the Inputs table of `ontologies/technical/knowledge-catalog/contracts/sandbox-provisioning.md`. `tech.declined.data-not-allowed-in-sandbox` stays. (applied)
- `apply/mgmt-strategy-governance.md`, open question 3 of `ontologies/technical/knowledge-catalog/contracts/technology-research-experiments-to-strategy-research-partnership-agreement.md`: the "named as proposed" remark is replaced; the Management tools file now lists both events (checked in `strategic-partnership-planning.yaml`; mgmt5-073). (applied)
- `apply/steward-technical.md`, retest flag for `tech-vendor-reselection-04` (tech5-013, tech5-014): a method-side retest line added in `ontologies/technical/domain-models/competency-questions.md`. Still partly; "Answered today" unchanged. (applied)
- `apply/tech-architecture-standards.md`, the tech5-032 contract (sender's file): already written in step 1. (applied in step 1)

Rows not applied:

- `apply/steward-business-support.md`, mirror edge from `bss:subdomain/contract-support`: not mine (Business Support steward, graph). Its remark "the Technical contract has no event named (its open question 1)" is out of date: step 1 named the Proposed event `tech:event/practical-experimentation/unclear-licence-terms-referred`. (not applied: graph and another team's steward)
- tech5-047 second row (Project management to Technology portability & migration methods) and tech5-048 rows: context-map tables, the cartographer's. (not applied: context map)

Still needed from a steward or the main session:

- Context-map row SRE (Product Team) to Tools-development sandboxes for the masked product material, in both teams' maps (cartographer; pt-product-development's note).
- The graph, error-code and context-map items in step 1 above, where `steward-technical.md` and `context-maps.md` have not already done them.
- Validators: see below.
- Checks run after these edits: `validate_tools.py` OK (0 errors) and `validate_catalog.py` 0 errors. Nothing to fix in my files.
