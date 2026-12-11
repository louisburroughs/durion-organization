# Apply 4, Step 1: tech-experimentation-innovation

Experimentation & Innovation (Technical Team). Only this domain's files were changed. No graph, `errors.md`, context-map table or generated file was touched. No check was run. Nothing was committed.

## Changed

All paths are under `ontologies/technical/`.

**Tools-development sandboxes (P-21, P-23, P-24, C-05, tech4-033, tech4-067)**

- `knowledge-catalog/policies/tools-development-sandboxes-are-non-production.md`, point 4: a copy of a product's own application is allowed on P-21's four conditions. Product material is masked before it is handed over (C-05: Business Support's privacy-policy rule; no method is named). Point 5: the cap on unattended upkeep is 10% of the sandbox line in the Technical Team's monthly operating budget (P-23). The line is agreed by consensus with the budget (tech4-067). No amount is set yet. Point 6: P-24's list of records kept when a sandbox is retired; synthetic test data and build outputs are deleted. Retention periods stay open ("needs evidence", tech4-091). The "Not settled" list was updated.
- `knowledge-catalog/contracts/sandbox-upkeep.md`, `specifications/sandbox-upkeep.feature`, `capabilities/sandbox-upkeep.md`, `tools/operations/sandbox-upkeep.yaml`:
  - a new input, "The sandbox line", from Team budget & profit-share allocation;
  - guarantee 8 extended: unattended upkeep stops when the month's cap is used;
  - a new guarantee 9: synthetic test data and build outputs are deleted at retirement;
  - guarantee 7 extended with P-24's records;
  - four new or rewritten scenarios;
  - error rows narrowed or widened (see below).
- `knowledge-catalog/contracts/sandbox-provisioning.md`, `specifications/sandbox-provisioning.feature`, `capabilities/sandbox-provisioning.md`, `tools/operations/sandbox-provisioning.yaml`: a new guarantee 6 for the data rule, and five new scenarios (tech4-033 after K-21; P-21 accepted and declined; C-05 masking).
- `knowledge-catalog/contracts/non-production-isolation.md`, `specifications/non-production-isolation.feature`, `tools/operations/non-production-isolation.yaml`; `contracts/cross-context-validation.md`, `tools/operations/cross-context-validation.yaml`; `specifications/practical-experimentation.feature`, `tools/operations/practical-experimentation.yaml`: the stale "point to confirm" on public data and non-personal artifacts was removed. K-21 confirmed it. P-21 and C-05 are now cited.

**Technology portability & migration methods (P-83, tech4-060, tech4-073)**

- `contracts/technology-transfer-experiments.md`, `.feature`, `capabilities/technology-transfer-experiments.md`, `tools/operations/technology-transfer-experiments.yaml`:
  - a new guarantee 6 (P-83: a loss is listed as a gap and blocks nothing);
  - a new guarantee 7 (P-21 and C-05);
  - the replacement-vendor input now arrives on the new Component sourcing row;
  - the route code was removed.
- `contracts/migration-method-development.md`, `.feature`, `tools/operations/migration-method-development.yaml`: a new guarantee 7 and a new scenario (P-83).
- `contracts/portability-pattern-capture.md`, `.feature`, `tools/operations/portability-pattern-capture.yaml`: a new guarantee 6 and a new scenario (P-83).
- `contracts/cross-team-migration-method.md`, `.feature`, `capabilities/cross-team-migration-method.md`, `tools/operations/cross-team-migration-method.yaml`. These follow tech4-073 links 1 to 3:
  - the method goes to Product engineering on the widened row;
  - a new output carries the method to CI/CD practices & pipeline tooling, and a new input brings the matched tooling back, or notice that it cannot be ready;
  - a new output carries a replacement vendor or component request to Component sourcing;
  - new guarantees 9 and 10, each with a scenario;
  - the route code was removed.
- `contracts/technology-portability-migration-methods-to-shared-services-management-method-for-a-mandatory-change.md`: open question 2 is settled (link 1, option A).
- `contracts/technology-portability-migration-methods-to-product-engineering-technology-transfer-support.md`: `carries` was widened to "technology transfer support; the method for a mandatory change, as help to meet it". A new Exposed row was added. This will fail `validate_catalog.py` until the cartographer widens the map rows.

**Technology research & experiments (P-14, P-25, R-10, R-11, mgmt4-052, tech4-041, tech4-042, tech4-046)**

- `contracts/research-agenda-setting.md`, `.feature`, `capabilities/research-agenda-setting.md`, `tools/operations/research-agenda-setting.yaml`:
  - P-25: the scouted 20% is counted in planned person-days from the work plan in Project management, with a new scenario;
  - the escalation wording now says Escalated deadlock resolution, and the Management Team's decision binds (tech4-041, tech4-042). This supersedes E&I decision 12 for the escalation route only. The old Governance wording was removed (W tech4-029).
- New file `knowledge-catalog/contracts/technology-research-experiments-to-strategy-research-partnership-agreement.md`. It is the cross-domain contract for the request "Request for the Management Team's agreement to a research partnership", with the events from mgmt4-052. Role: CTO, R-11.
- New file `knowledge-catalog/contracts/technology-research-experiments-to-contract-support-research-agreement.md`. It is the cross-domain contract for the research agreement request, covering P-14's eight points. Roles: Contract counsel accountable, Technology researcher contributing (R-10).
- `contracts/research-partnership-coordination.md`, `.feature`, `capabilities/research-partnership-coordination.md`, `tools/operations/research-partnership-coordination.yaml`:
  - two new outputs and two new operations, `request-partnership-agreement` and `request-research-agreement`, with two new permissions;
  - a new precondition 5 (the partnership is recorded);
  - a new guarantee 7 and two new scenarios;
  - three events: the request emitted, the decision consumed, and the research agreement request emitted.
- `contracts/practical-experimentation.md`, `tools/operations/practical-experimentation.yaml`: unclear licence terms go to Contract counsel on the tech4-046 row. The data input now cites K-21, P-21 and C-05.

## Graph changes needed

- `tech:journey/research-partnership`:
  - stage 2: confirm `mgmt:role/chief-technology-officer` (R-11);
  - stage 3: `bss:role/contract-counsel` accountable, `tech:role/technology-researcher` contributing (R-10);
  - stage 3: clear the gap on research agreement terms (P-14).
- Two `Document` nodes for the new contracts, `tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement` and `tech:catalog/contract/technology-research-experiments-to-contract-support-research-agreement`, each with `documented_by` from `tech:capability/research-partnership-coordination`.
- Journeys that carry a mandatory-change method gap on the route (for example `tech:journey/mandatory-change-method-supply`): clear the stage gap once the tech4-073 rows are drawn. The exact stage is for the steward to check against the graph.
- `tech:capability/cross-team-migration-method`: `relates_to` `tech:capability`s in Component sourcing (build or buy) and CI/CD practices & pipeline tooling as their capabilities in the graph name them. I did not check the ids.
- No graph change for P-83, P-23, P-24 or P-21.

## Error codes needed

- Retire `tech.undecided.migration-method-route-not-agreed`. It is replaced by the tech4-073 rows. Retire it after the cartographer draws them, and check citations in competency questions and review notes.
- Retire `tech.undecided.research-agreement-terms-not-defined`. It is replaced by P-14 and the contract to Contract support. `tech.not-ready.research-partnership-not-agreed` stays.
- Narrow `tech.undecided.sandbox-upkeep-limits-not-set` to "no sandbox line agreed yet".
- Narrow `tech.undecided.sandbox-record-retention-period` to "the periods for P-24's record kinds are not set".
- Widen `tech.declined.upkeep-outside-unattended-limits`: the cap of 10% of the sandbox line is used (P-23).
- Widen `tech.declined.data-not-allowed-in-sandbox`: a copy of a product's application missing a P-21 condition, or product material with unmasked personal data (C-05).
- New event id (Proposed): `tech:event/research-partnership-coordination/research-agreement-requested`.

## Context-map links implied

The cartographer draws each in both maps where two teams are involved.

1. Widen the row Technology portability & migration methods (Technical) to Product engineering (Product Team) to "technology transfer support; the method for a mandatory change, as help to meet it" (tech4-060, tech4-073 link 1, option A).
2. New two-way row inside the Technical Team: Technology portability & migration methods to Component sourcing (build or buy): "a request for a replacement vendor or component a mandatory change needs; the build-or-buy result back". Vendor checks and the contract stay with Procurement (tech4-073 link 2).
3. New two-way row inside the Technical Team: Technology portability & migration methods to CI/CD practices & pipeline tooling: "the method for a mandatory change, to match the tooling to it; the matched tooling back, or notice that it cannot be ready" (tech4-073 link 3).
4. New two-way row: Technology research & experiments (Technical) to Contract support (Business Support): "unclear licence terms for an evaluation trial; Contract counsel's answer back" (tech4-046). The label is my wording; confirm it.
5. Implied, with no source row: Team budget & profit-share allocation to Tools-development sandboxes (the sandbox line, P-23, tech4-067), and Project management to Technology research & experiments (planned person-days, P-25). Both need `tech-team-management`'s agreement. Not drawn.

## Other domains' files

- Technical glossary, "Research partnership": the sentence "Whether it counts as a strategic partnership is not decided" is stale after mgmt4-052 (steward).
- `ontologies/management/tools/operations/strategic-partnership-planning.yaml`: add the consumed `partnership-agreement-requested` event and the emitted `research-partnership-decided` event, citing the new Strategy contract (`mgmt-strategy-governance`).
- Business Support `contract-drafting` contract and tool design: consume `research-agreement-requested` and name the event that goes back (`bss-legal`, bss4-034).
- Business Support privacy policy: state the C-05 masking rule and the method (`bss-data-management-security`). Retention schedule: periods for P-24's record kinds (tech4-091).
- Technical sandbox-data citations in AI & Agent Engineering, Knowledge Engineering, Delivery and Architecture contracts may cite P-21 and C-05 (their agents).
- Team budget: the sandbox line in the Technical Team's operating budget (`tech-team-management`).

## W rows done and not done

- Done: tech4-019, tech4-029 (this domain's files), tech4-033, tech4-034.
- Done for this domain's wording: tech4-042.
- Not done:
  - tech4-017: TODO descriptions in `permissions.yaml` and `access-capabilities.yaml`. These are generated, so `generate_tools.py` must run first, including for the two new permissions.
  - tech4-018: retesting the flagged competency questions.
  - tech4-010: no checks were run.

## Open points

- The amount of the sandbox line.
- The periods for P-24's record kinds (tech4-091, needs evidence; some spending records may be tax books, not checked).
- tech4-093: public data that relates to persons.
- The masking method (Data Management & Security).
- Whether a mandatory-change method waits for a replacement vendor.
- tech4-074 pairs 2 and 3: I can live with both as worded (pair 2, the AI & Agent Engineering partnership row; pair 3, Knowledge Engineering to E&I, "Registered shared models are packaged for reuse"), for the next round.
- E-02: the list of governing-law states stays parked.
- The widened `carries` in the Product engineering contract fails `validate_catalog.py` until the map row matches.
