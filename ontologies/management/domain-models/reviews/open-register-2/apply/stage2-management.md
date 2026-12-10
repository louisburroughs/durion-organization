---
id: mgmt:domain-model/review/open-register-2/apply/stage2-management
status: draft
owner: Management Team (Governance)
---

# Second open register, stage 2: Management steward

Read: every `apply/*.md`, `FINAL-SET.md`, `BOARD-ANSWERS.md`, `register-management.md`. Scope: `ontologies/management/` only; no generator run; Decisions-from-review rows and open question 13 untouched; Governance is treated as a Management subdomain throughout. Rows for other teams' graphs, maps and files are listed once as not applied (not this steward's). Where two notes name the same change it is applied once and both are named.

| Notes file | Item | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| mgmt-finance-investor-relations | mgmt2-002 | Graph changes needed | `calculated-allocation-confirmation` requires `team-and-consolidated-bookkeeping` | Applied: edge added with basis FINAL-SET mgmt2-002 (mgmt-077, bss-027). |
| mgmt-finance-investor-relations | mgmt2-003 | Graph changes needed | Stage 3 gap of `profit-participation-determination` | Applied: gap reworded as in FINAL-SET. |
| mgmt-finance-investor-relations; bss-financial-advisory | bss2-018 | Graph changes needed | Remove `calculated-allocation-confirmation` relates_to `bss:capability/profit-participation-calculation` | Applied once (both notes name it). Business Support's `requires` edge and stage 4 `uses` are in its own graph (Business Support steward). |
| mgmt-finance-investor-relations | mgmt2-097 | Graph changes needed | Journey `suspected-financial-fraud` uses `controller-fraud-outside-investigation`, stage 5, branch, replaces; remove stage 5 gap | Applied once (risk-compliance notes name it too): edge added, stage 5 gap removed. |
| mgmt-finance-investor-relations; mgmt-risk-compliance | mgmt2-032 | Graph changes needed | Branch `controller-implicated` `when`, decision text, capability label and description, edge role and basis | Applied once: all five texts as in the rows. |
| bss-financial-advisory; mgmt-human-resources | mgmt2-007 | Graph changes needed | `yearly-pay-rate-adjustment` uses `bss:capability/budget-planning-advice`, stage 2 | Applied once; stage 2 gap kept. |
| mgmt-human-resources | mgmt2-014 | Graph changes needed | `termination` stage 6 renamed; hold re-check gap | Applied: name "Offboarding: removal of access, then recovery of devices"; gap as in `voluntary-separation`. |
| mgmt-human-resources | mgmt2-015 | Graph changes needed | `termination` hands_to; `voluntary-separation` hands_to `workplace-leaver-recovery` | Applied (two rows). |
| mgmt-human-resources; pt-finance | pt2-025 | Graph changes needed | Remove `role-and-pay-frameworks` precedes `pt:capability/bonus-structure-design` | Applied once. |
| mgmt-risk-compliance | mgmt2-008 | Graph changes needed | No `relates_to` from `mgmt:domain/risk-compliance` to the outside-investigation capability | Already done: no such edge exists; none drawn. |
| mgmt-risk-compliance; mgmt-strategy-governance | mgmt2-009 | Graph changes needed | `risk-appetite-setting` relates_to `mgmt:subdomain/enterprise-risk` | Applied once. Both notes give the `role` text; the final answer leaves the `note` to the apply, and the edge carries the `role` and `note` (risk-compliance's version), both texts being the agents' own. Strategy-governance's note says the steward may add the note. |
| mgmt-risk-compliance | mgmt2-034 | Graph changes needed | `controller-fraud-outside-investigation` requires `bss:capability/legal-hold-handling` | Applied. |
| mgmt-risk-compliance | mgmt2-033 | Graph changes needed | Stage 4 gap of `suspected-financial-fraud` | Applied. |
| mgmt-risk-compliance | mgmt2-031 | Graph changes needed | Two relates_to edges (Accounting & financial reporting; `board-reporting`) | Applied (two edges). |
| mgmt-risk-compliance | mgmt2-042 | Graph changes needed | `cross-team-emergency` uses `emergency-declaration-and-coordination`, stage 7; remove stage 7 gap | Applied (two rows). |
| mgmt-risk-compliance; mgmt-strategy-governance | mgmt2-038 | Graph changes needed | Remove stage 4 gap of `enterprise-risk-reporting-cycle`; `delegated-limit-setting` stage 2 uses `risk-appetite-setting` | Applied once (three rows across the two notes). |
| mgmt-strategy-governance; mgmt-team-management; bss-coaching-advice | mgmt2-065 | Graph changes needed | `termination-tmlu-custody`: uses `member-tmlu-record-keeping` stage 2; add role `management-responsibilities-steward`; remove stage 2 gap | Applied once (named by three notes). |
| mgmt-strategy-governance; mgmt-team-management | mgmt2-013 | Graph changes needed | `hands_to` of `mgmt-code-of-conduct-in-team` | Applied once with the wording of the final answer (team-management's version, which has no leading label; strategy-governance's adds "Complaint about a Management Team member:" to the old text, the final answer has trigger and outcome unchanged and gives the routes only). |
| mgmt-strategy-governance | mgmt2-011 | Graph changes needed | Stage 1 gap of `c-level-role-change` | Applied: a founder is not hired; the board appoints the successor (Governance); which hiring steps assist and where the hand-over to the board sits are to be confirmed. |
| mgmt-team-management | mgmt2-011 | Graph changes needed | Confirm `mgmt-member-hiring` has no founder-role branch, variant or deviation | Already done: none exists in the graph (checked). Stage 3 gap left as the note says. |
| mgmt-team-management | mgmt2-012 (W) | Graph changes needed | Rename stage 5 of `mgmt-own-deadlock` | Applied (optional W row; the name is the agent's, basis Conflict 8). |
| mgmt-strategy-governance; pt-go-to-market; bss-* | mgmt2-010 | Graph changes needed | `pt:capability/price-setting` precedes `above-limit-price-decision` | Not applied: the edge belongs to the Product Team graph (Product Team steward). |
| mgmt-shared-operations; tech-architecture-standards | mgmt2-052 | Graph changes needed | Do not draw `tech:capability/shared-vendor-selection` precedes `vendor-sourcing-and-selection` | Already done: no such edge in the Management graph (checked); nothing drawn. |
| mgmt-shared-operations; pt-management; pt-finance | pt2-005 | Graph changes needed | Remove `pt:journey/team-vendor-exit` uses `supplier-risk-and-exit-planning` | Not applied: Product Team graph (Product Team steward). |
| tech-experimentation-innovation | tech2-006 | Graph changes needed | Node `mgmt:contract/shared-services-management-to-packaging-dissemination-service-agreements` and four `documented_by` edges | Applied (node and four edges: Shared services management, Packaging & dissemination, `service-agreement-management`, `technical-service-offering`). |
| tech-talent-development | tech2-056 | Graph changes needed | `mgmt:subdomain/talent-acquisition` documented_by `tech:contract/advancement-transfer-pathways-to-talent-acquisition-agreed-advancement-criteria` | Applied (the Technical node exists; the node and its own edges are the Technical steward's). |
| tech-architecture-standards; tech-knowledge-engineering | tech2-047 | Graph changes needed | Remove `product-ontology-guideline-drafting` relates_to `mgmt:subdomain/standards` | Not applied: the edge is in the Technical graph (Technical steward). |
| bss-procurement-advisory | bss2-051 (W) | Graph changes needed | Node for a Business Support cross-domain contract | Not applied: Business Support graph. |
| bss-service-management | bss2-054 | Graph changes needed | None: stage 5 stays before stage 6 | Already done: no graph change; the graph already has the stage 6 use. |
| mgmt-strategy-governance | mgmt2-058 | Graph changes needed | Stage 1 of `delegated-limit-setting` reads the exceptions from `above-limit-price-decision` | Not applied: the notes name no edge (their Open points); the reading stays a Proposal. |
| mgmt-finance-investor-relations | pt2-034 | Error codes needed | Retire `mgmt.undecided.chargeback-evidence-route` | Applied: row retired (mgmt-099 rule). No contract or tool design uses it (the contract names it only to say it is no longer used); the Product Team decisions file cites it as history. Competency question `mgmt-chargebackref-04` already flagged by the owner. |
| mgmt-finance-investor-relations | mgmt2-070, pt2-027 | Error codes needed | Retire `mgmt.undecided.team-budget-registration-in-books` | Applied: retired; questions `mgmt-opbudget-01` and `-02` already retested by the owner. |
| mgmt-finance-investor-relations | mgmt2-005 | Error codes needed | Reword `mgmt.declined.calculated-allocation-not-confirmed`; add the cross-domain contract | Applied. |
| mgmt-finance-investor-relations; mgmt-risk-compliance | mgmt2-032 | Error codes needed | Reword `mgmt.not-permitted.controller-fraud-investigated-in-finance`; add `financial-fraud-investigation` | Applied once (two notes, same meaning). |
| mgmt-risk-compliance | mgmt2-034 | Error codes needed | New `mgmt.not-ready.fraud-legal-hold-not-requested` | Applied. |
| mgmt-risk-compliance | mgmt2-031 | Error codes needed | New `mgmt.not-permitted.fraud-findings-beyond-what-reader-acts-on` | Applied. |
| mgmt-risk-compliance | mgmt2-042 | Error codes needed | New `mgmt.not-ready.emergency-not-closed` | Applied. |
| mgmt-risk-compliance | mgmt2-046 | Error codes needed | Retire `mgmt.undecided.emergency-closure` once other teams stop citing it | Not applied: still cited by the Technical and Product Team `emergency-referral-and-response` contracts and tool designs (their stewards'). Retire after they clear it. Management competency question `mgmt-emergency-01` flagged; the other teams' questions are theirs. |
| mgmt-risk-compliance | mgmt2-022, mgmt2-034 | Error codes needed | `fraud-findings-handover-not-agreed`, `fraud-records-preservation-route` not retired | Already done: the note asks for no change. |
| mgmt-shared-operations | mgmt2-051 | Error codes needed | New `mgmt.not-ready.products-not-switched-to-replacement` | Applied. |
| mgmt-shared-operations | mgmt2-054 | Error codes needed | Narrow `mgmt.undecided.exception-register-and-review` | Applied (not retired). |
| mgmt-strategy-governance | mgmt2-043 | Error codes needed | New `mgmt.not-ready.shared-emergency-part-not-referred` | Applied. |
| mgmt-strategy-governance | mgmt2-043 | Error codes needed | Add `board-reporting` to `mgmt.not-found.declared-emergency-not-found` | Applied. |
| mgmt-strategy-governance | mgmt2-065 | Error codes needed | New `mgmt.not-permitted.original-tmlu-kept-by-person-concerned` | Applied (Retry no). |
| mgmt-strategy-governance | mgmt2-065 | Error codes needed | Narrow `mgmt.undecided.original-tmlu-custody-transfer` | Applied. |
| mgmt-strategy-governance | mgmt2-065 | Error codes needed | Reword "caller does next" of `mgmt.not-found.original-tmlu-not-held` | Applied. |
| mgmt-strategy-governance | mgmt2-065 | Error codes needed | `mgmt.undecided.management-tmlu-not-ratified` not retired | Already done: not retired; Team Management contracts and tool designs, and `tmlu-procedure-stewardship`, still cite it (listed below). |
| mgmt-team-management | mgmt2-016 | Error codes needed | Retire `mgmt.undecided.management-tmlu-record-keeping-not-modelled` | Applied: retired; `mgmt-newmembertmlu-02` flagged for retest. |
| mgmt-team-management | mgmt2-065 | Error codes needed | Widen "Raised by" of `mgmt.declined.original-tmlu-for-termination-cases-only` | Applied. |
| mgmt-team-management | mgmt2-064 | Error codes needed | Widen "Raised by" and meaning of `mgmt.not-permitted.member-tmlu-content-stays-in-team-records` | Applied. |
| pt-management | pt2-039 | Error codes needed | Widen `pt.declined.escalation-outcome-not-the-teams-decision` (matches the `mgmt.` code) | Not applied: a Product Team code (Product Team steward). The Management code exists and is unchanged. |
| mgmt-risk-compliance | mgmt2-032 | Domain map | Domain map line 47, Compliance row | Applied (generate_agents.py not run, as instructed: the main session must run it). |
| mgmt-shared-operations | mgmt2-053 | Domain map | Open question 9: what is put to Standards | Applied: the three proposals added after the mgmt-098 sentence; none decided. |
| mgmt-strategy-governance; mgmt-finance-investor-relations; mgmt-human-resources; mgmt-team-management | mgmt2-011, mgmt2-065 | Domain map | None | Already done: the notes ask for no domain map change. |
| bss-team-management; pt-management; pt-product-development | pt2-039, pt2-036 | Domain map | Business Support and Product Team domain maps | Not applied: other teams' maps. |
| tech-architecture-standards | tech2-013 | Domain map | Technical Decisions row wording | Not applied: Technical file and a Decisions row. |
| bss-data-management-security | mgmt2-064 | Other domains' files | `member-tmlu-record-keeping` contract and tool design: AI agent access grant lists exactly the agreed facts | Already done: contract guarantee 8 and the tool design's open note say it. |
| bss-financial-advisory | mgmt2-005, mgmt2-006 | Other domains' files | `calculated-allocation-confirmation.yaml`: `decline-calculated-allocation`, decline event | Already done: operation and event `calculated-allocation-declined` are in the file. |
| bss-financial-advisory | mgmt2-006 | Other domains' files | Cross-domain contract carries the decline event with its reason | Already done. |
| bss-financial-advisory | bss2-018, mgmt2-003 | Other domains' files | `calculated-allocation-confirmation.md` Related capabilities | Already done: the `requires` row replaces the old `relates_to`. |
| bss-service-management | bss2-054 | Other domains' files | `service-agreement-management.md` line 93: cite stage 6 | Applied; source line added. |
| mgmt-finance-investor-relations | mgmt2-070 | Other domains' files | Flag and retest `mgmt-hiring-07`, `mgmt-employment-06`, `mgmt-rolepay-01`, `mgmt-benefits-01` | Applied: flagged for retest in `competency-questions.md` (not retested; no result changed). |
| mgmt-finance-investor-relations | mgmt2-070 | Other domains' files | Flag and retest `mgmt-controltest-cert-01`, `mgmt-obligation-01` | Applied (flagged). |
| mgmt-finance-investor-relations | mgmt2-070 | Other domains' files | Flag and retest `mgmt-insclaim-02` | Applied (flagged). |
| mgmt-finance-investor-relations | mgmt2-031 | Other domains' files | `controller-fraud-outside-investigation` contract and tool design: outputs only loss amount and control failures | Already done: contract outputs and guarantee 9 say it. |
| pt-finance | pt2-024 | Other domains' files | `common-operating-budget-planning` contract (Q9 to 11) and entry; write the invariant | Applied: entry, contract and specification header updated (Q9 narrowed, Q10 settled, Q11 closed in part with the Proposal kept as a Proposal, Q12 settled); invariant `mgmt:catalog/invariant/budget-check-result-binds-the-vacancy` written with its graph node and a `governed_by` edge. The id and the steward were not named by the row: slug taken from the rule's wording, steward TBD like every entry (to confirm). |
| pt-finance | pt2-026 | Other domains' files | `shared-vendor-contract-ownership.yaml`: operation that receives a team's order under the shared contract | Not applied: the row names no operation id, verb, caller role or output, and the verb and caller are design choices (a role question for the order's placer is parked); for `mgmt-shared-operations`. |
| pt-finance | pt2-027 | Other domains' files | `team-and-consolidated-bookkeeping.yaml` consumes `agreed-budget-handed-over` | Already done: event and consumer are in the file. |
| pt-finance | pt2-027 | Other domains' files | `investment-case-management.yaml` consumes the extra-funding events | Not applied: the row depends on a Proposal not yet confirmed by `mgmt-finance-investor-relations`, and the events have no id yet. |
| pt-go-to-market | pt2-034 | Other domains' files | `payment-dispute-handling.yaml`: replace the stale code and open question | Already done: the tool design names the existing row; the contract open question 1 says the code is no longer used. |
| tech-talent-development | tech2-056 | Other domains' files | `role-and-pay-frameworks` contract inputs and tool design: name the cross-domain contract; add a consuming event | Applied: both input rows name the contract; an input and the consuming event `tech:event/advancement-and-transfer-reporting/advancement-criteria-reported` added, operation `propose-framework-revision` (the row names none: to confirm). Source line added. |
| tech-team-management | tech2-018 (W) | Other domains' files | Close open question 12 (contract), 13 (entry) and the specification header with tech-066 | Applied: contract 12, entry 13 and specification header close it; source lines added. |
| mgmt-human-resources | mgmt2-028 (W) | Other domains' files | `hr-payroll-system-configuration.yaml` carries test-before-effect | Already done by the owner (checked). |
| (register-management.md) | mgmt2-019 | W row (register-management.md) | 36 codes the decisions settle that stay defined while cited | Not applied: the register gives no list of the 36. Retirements that the other rows name were applied (see error rows). |
| (register-management.md) | mgmt2-020 | W row (register-management.md) | Annotate older review notes and competency questions that cite old stage numbers or retired codes | Not applied: no notes or stage numbers are named; the competency questions citing the codes retired here were flagged. |
| (register-management.md) | mgmt2-021 | W row (register-management.md) | Reword the "not yet carried through" text | Applied: bullet at line 18 of `decisions-steward-survey.md` (not a Decisions row) reworded; no Decisions row changed. |
| (register-management.md) | mgmt2-068 | W row (register-management.md) | Permission descriptions and access-capability labels still TODO | Not applied: several hundred generated descriptions that would have to be written from each operation; the files are assembled by `generate_tools.py`, which this step does not run. |
| (register-management.md) | mgmt2-069 | W row (register-management.md) | Events no tool design consumes (Management's share) | Not applied: for each event the register says a consumer or a recorded "none meant" is a choice; no consumer is named. |
| (register-management.md) | mgmt2-096 | W row (register-management.md) | Who owns the Positivity IP (E item) | Not applied: carried over unchanged; evidence item, stays open. |
| (register-management.md) | mgmt2-025 | W row (register-management.md) | Retire `mgmt.undecided.offering-counsel-engagement` | Already done: the row is marked retired and nothing cites it. |
| (register-management.md) | mgmt2-070 | W row (register-management.md) | Flag and retest questions citing retired codes | Applied for the Management questions the notes list; the Business Support, Technical and Product Team questions are theirs. |

Counts: 49 applied, 16 already done, 16 not applied (81 rows; a change two notes name is one row).

## Points to confirm (not decided by the record)

- `mgmt:catalog/invariant/budget-check-result-binds-the-vacancy` (pt2-024): the row named no id or steward; the slug is taken from the rule's wording and the steward is TBD like every entry. Its graph node `mgmt:invariant/budget-check-result-binds-the-vacancy` (type `Rule`) and the edge `common-operating-budget-planning` `governed_by` it were added.
- mgmt2-011: which steps of `mgmt:journey/mgmt-member-hiring` assist the board's appointment of a successor CEO or CTO, where the hand-over to the board sits, whether the team gives its view by consensus, and how an appointee reaches new-hire intake stay open (stated in the stage 1 gap of `mgmt:journey/c-level-role-change`). The context-map row "Founder-role need, vacancy and selection" is the cartographer's.
- mgmt2-009: the edge carries both the `role` text and the `note` (the answer left the note to the apply).
- tech2-056: the consuming event is attached to `propose-framework-revision` (the row names no operation).
- mgmt2-012: applied as an optional work row, with the agent's proposed stage name.
- Competency questions flagged for retest (not retested): `mgmt-hiring-07`, `mgmt-employment-06`, `mgmt-rolepay-01`, `mgmt-benefits-01`, `mgmt-controltest-cert-01`, `mgmt-obligation-01`, `mgmt-insclaim-02`, `mgmt-newmembertmlu-02`, `mgmt-emergency-01`.

## Codes not retired because something still cites them

- `mgmt.undecided.emergency-closure`: `ontologies/technical/knowledge-catalog/contracts/emergency-referral-and-response.md`, `ontologies/technical/tools/operations/emergency-referral-and-response.yaml`, `ontologies/product-team/knowledge-catalog/contracts/emergency-referral-and-response.md`, `ontologies/product-team/tools/operations/emergency-referral-and-response.yaml`.
- `mgmt.undecided.management-tmlu-not-ratified`: the Team Management contracts and tool designs (`member-tmlu-agreement`, `member-departure-handover`, `new-member-onboarding`, `responsibility-allocation`, `commitment-matching`, `responsibility-coverage-review`, `member-tmlu-record-keeping`) and, although its note says otherwise, `tmlu-procedure-stewardship` (contract), plus Business Support's `errors.md`.

## Generators the main session must run (none was run here)

`generate_agents.py` (domain map line 47 and open question 9 changed), `generate_capability_maps.py` (graph labels, descriptions, edges and stage names changed), `generate_catalog_index.py` (new invariant entry; indexes), `generate_tools.py` (assembled permissions; see below).

## Check errors left in Management files

- `validate_graphs.py`: 0 errors, 0 warnings.
- `validate_catalog.py`: 0 errors (whole repository, after this step).
- `validate_tools.py`: 16 errors in Management files, all "run scripts/generate_tools.py": the permissions are missing from `permissions.yaml` and in no access capability in `access-capabilities.yaml` for `board-reporting/issue-shared-emergency-notice`, `emergency-declaration-and-coordination/record-binding-decision-review`, `joiner-and-leaver-setup/record-leaver-account-closure`, `member-tmlu-record-keeping/hand-over-member-tmlu-original`, `obligations-register-publication/read-required-condition-entry`, `renewal-and-licence-tracking/record-licence-release`, `shared-vendor-contract-ownership/record-shared-vendor-contract-end` and `standards-exception-and-non-conformance-handling/record-exception-lapse-review`. The 157 warnings in Management files (events no tool design consumes or emits, generated descriptions still TODO) are not changed.
