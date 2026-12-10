---
id: mgmt:domain-model/review/open-register-2/apply/stage2-product-team
status: draft
owner: Product Team steward (knowledge-steward)
---

# Second open register, stage 2: Product Team

Applied by the knowledge steward for `ontologies/product-team/` only. No generator was run (`generate_*.py`); the Decisions-from-review rows, the `apply/*.md` notes files and every other team's files were not touched. Graph edges follow the repository convention that an edge sits in the graph of its `from` node. Where several notes files give the same row, it is applied once and listed under each file.

Source of each edit: `open-register-2/FINAL-SET.md` (the item id) and the notes row.

## Rows

| Notes file | Item | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| pt-customer-experience | pt2-001 | Graph | Add `customer-breach-notice-delivery` `requires` `bss:capability/breach-notification`, no `relates_to` | Applied |
| pt-customer-experience | pt2-001 | Graph | Remove BSS edge `breach-notification` `precedes` `support-request-handling` | Not applied: Business Support graph (Business Support steward) |
| pt-customer-experience | pt2-002 | Graph | `support-service-design` `precedes` `support-launch-readiness-confirmation` | Applied |
| pt-customer-experience | pt2-023 | Error codes | Retire `pt.undecided.promised-service-levels-to-customer-support-not-agreed`, no replacement | Applied (no contract or tool design uses it; row kept, marked retired) |
| pt-customer-experience | pt2-019 | Context-map | Widen the Privacy row to two-way; new Sales to Customer success row | Not applied: cartographer's rows (`stage2-context-maps.md`) |
| pt-customer-experience | pt2-001, pt2-019 | Other domains' files | BSS breach-notification entry and contract | Not applied: Business Support files; the notes say already done |
| pt-customer-experience | pt2-061 | Other domains' files | Realization proposal for new tool designs | Not applied: Component sourcing's work (`tech-component-sourcing`); `realization` stays `not_decided` |
| pt-finance | pt2-004 | Graph | Remove `financial-risk-reporting` `relates_to` `consensus-decisions-escalation` | Applied |
| pt-finance | pt2-004 | Graph | Reword node description and `mode_reason` | Applied (wording as the row gives it) |
| pt-finance | pt2-025 | Graph | Remove `bonus-structure-and-payout` `uses` `role-and-pay-frameworks`; rename stage 1 "Reading of the corporate bonus rules" | Applied |
| pt-finance | pt2-025 | Graph | Remove Management edge `role-and-pay-frameworks` `precedes` `bonus-structure-design` | Not applied: Management graph (Management steward) |
| pt-finance | pt2-027 | Graph | Add Document nodes for the two cross-domain contracts, `team-budget-pl` `documented_by` each | Applied |
| pt-finance | pt2-005 | Graph | Remove `team-vendor-exit` `uses` `supplier-risk-and-exit-planning`; change `hands_to` | Applied |
| pt-finance | pt2-051 | Graph | `team-vendor-exit` stage 4 `uses` `vendor-data-recovery` in place of `customer-environment-and-data-migration` | Applied |
| pt-finance | pt2-026 | Error codes | Add `pt.not-permitted.need-outside-shared-contract` | Applied |
| pt-finance | pt2-027 | Error codes | Widen "Raised by" of `operating-budget-missing` and `unplanned-need-cost-not-stated` | Applied |
| pt-finance | bss2-021, pt2-026, pt2-018, pt2-027 | Context-map | Reword, make two-way, none, none | Not applied: cartographer's rows (pt2-018 and pt2-027 need no change) |
| pt-finance | pt2-024 | Domain map | Append the Board-answer-5 text to open question 7 | Applied |
| pt-finance | pt2-024 | Other domains' files | Management `common-operating-budget-planning` contract and invariant | Not applied: Management files; the invariant needs an owner and id that no row names |
| pt-finance | pt2-026 | Other domains' files | Management `shared-vendor-contract-ownership.yaml` operation | Not applied: Management file |
| pt-finance | pt2-027 | Other domains' files | Management tool designs consume the events | Not applied: Management files. The Product Team side is done: the two contracts exist (`team-budget-pl-to-accounting-financial-reporting-agreed-budget.md` and `team-budget-pl-to-product-portfolio-management-funding-requests.md`) and `operating-budget-planning.yaml` and `budget-tracking-and-variance.yaml` emit the events |
| pt-finance | bss2-023 | Other domains' files | `bss:capability/funding-and-phasing-options` files | Not applied: Business Support files |
| pt-finance | pt2-005 | Open points | `team-vendor-exit-planning` `relates_to` `mgmt:subdomain/procurement` and `enterprise-risk` | Not applied: pt2-005 names neither edge; whether they go is for the team to confirm |
| pt-finance | pt2-026 | Open points | Permission for `request-order-under-shared-contract` | Not applied: needs `generate_tools.py` (see check errors) |
| pt-go-to-market | pt2-003 | Graph | Remove `account-executive` `relates_to` `product-launch-coordination` | Applied |
| pt-go-to-market | pt2-007 | Graph | Remove `contract-signature-routing` `parallel_with` `signature-routing` | Applied (also listed by bss-legal; applied once) |
| pt-go-to-market | mgmt2-010 | Graph | `price-setting` `precedes` `above-limit-price-decision` with condition | Applied once (also listed by mgmt-strategy-governance) |
| pt-go-to-market | pt2-035 | Graph | Relabel the specification and contract nodes "Agreed price and plan handover" | Applied (ids unchanged) |
| pt-go-to-market | bss2-026 | Error codes | `bss.declined.within-limit-signature-declined` | Not applied: Business Support code. The earlier validator error for it in a Product Team contract is gone |
| pt-go-to-market | pt2-028 | Error codes | Retire `pt.undecided.price-request-to-governance-handover-not-agreed` | Applied (replacement none: the existing row carries the request) |
| pt-go-to-market | pt2-034 | Error codes | Retire `pt.undecided.chargeback-evidence-handover-not-agreed` | Applied (replacement none: the existing two-way row) |
| pt-go-to-market | pt2-035 | Error codes | Wording "Billing service configuration" to "Agreed price and plan handover" | Applied to `billing-setup-sets-no-prices` and `billing-handover-not-accepted`. `plan-not-configured-in-billing` left as it is: its contract (`subscription-order-handling`) means the Management capability `mgmt:capability/billing-service-configuration`, whose label stands |
| pt-go-to-market | pt2-023 | Other domains' files | Remove "agreement of pt-go-to-market not recorded" statements | Already done (checked in `support-service-design` and `support-request-handling` entries, contracts and tool design) |
| pt-go-to-market | pt2-034 | Other domains' files | Management `payment-dispute-handling.yaml` | Not applied: Management file |
| pt-go-to-market | bss2-026, bss2-027 | Other domains' files | `delegated-contract-signing` files | Not applied: Business Support files. The Product Team `customer-contract-register` contract already carries bss2-027 (source line present) |
| pt-go-to-market | pt2-035 | Other domains' files | Regenerate maps, indexes, lexicon | Not applied: no generator may be run here |
| pt-management | pt2-036 | Graph | `release-planning-and-rollback` and `production-ai-agent-oversight` `precedes` `team-risk-reporting` | Applied (both notes files; once) |
| pt-management | pt2-005 | Graph | Remove stage 5 use; change `hands_to` | Applied (same as pt-finance's row) |
| pt-management | pt2-039 | Error codes | Retire `pt.undecided.escalation-outcome-for-other-matters`, replacement `pt.declined.escalation-outcome-not-the-teams-decision` | Applied |
| pt-management | pt2-039 | Error codes | Widen `pt.declined.escalation-outcome-not-the-teams-decision` | Applied |
| pt-management | pt2-008 | Error codes | Retire `pt.undecided.tmlu-acceptance-procedure` (replacement none: decided) | Applied (only prose notes of removal remain in contracts) |
| pt-management | pt2-008 | Error codes | Retire `pt.undecided.resolution-before-removal` (replacement none: decided) | Applied (the BSS `disagreement-mediation` contract only says it was retired) |
| pt-management | pt2-008 | Error codes | Retire `pt.undecided.ci-rejection-of-stale-documentation` | Not applied: the Technical entry `documentation-and-permissions-checks.md` (open question 2) still cites it as undecided, and `pt-product-ontology`'s notes do not agree to retire it |
| pt-management | pt2-008, pt2-039 | Error codes | Flag competency questions for retest (lines 401, 556, 587, 956, 1116) | Applied: retest note added to each of the five lines in the Product Team `competency-questions.md` |
| pt-management | pt2-039 | Domain map | State Strategy & Governance 6 where the outcome on other matters is open | Applied to open question 2 |
| pt-management | pt2-010 | Domain map | Rewrite Decisions rows that say "not yet carried through" | Not applied: edits Decisions-from-review rows, which this apply must not change |
| pt-management | pt2-005, pt2-017 | Other domains' files | Journey (done above); context-map row | Journey applied; context-map row is the cartographer's |
| pt-management | pt2-039 | Other domains' files | Technical `errors.md` and contracts; BSS contracts; `mgmt:journey/escalated-deadlock-resolution` outcome text | Not applied: other teams' files; the journey outcome has no exact wording |
| pt-management | tech2-048 | Other domains' files | Technical `research-method-piloting` contract | Not applied: Technical file |
| pt-management | pt2-013 | Open points | Retest the competency questions and rewrite older notes | Not applied: a question-by-question pass (register W row); the five flags above are the only change |
| pt-management | pt2-015 | Open points | Stale ids `receive-departure-notice`, `end-cover-after-non-return` | Already done (grep: no occurrence in `ontologies/product-team/`) |
| pt-management | pt2-039 | Open points | Carry Strategy & Governance 7 into `deadlock-escalation`; retire `pt.undecided.escalation-procedure-not-defined` | Not applied: the decision's knock-on names only Strategy & Governance 6; left for the team to confirm |
| pt-product-development | pt2-036 | Graph | The same two edges | Applied (once) |
| pt-product-development | pt2-051 | Graph | Add and remove the stage 4 edges | Applied (once) |
| pt-product-development | pt2-017, pt2-036 | Error codes | Add `pt.not-ready.delivery-risk-input-not-approved` | Applied |
| pt-product-development | pt2-017, pt2-036 | Error codes | Widen `pt.undecided.delivery-risk-content` | Applied |
| pt-product-development | pt2-036 | Domain map | Park the `release-deployment` / `devops-to-enterprise-risk-delivery-risk` Proposal as an open question | Applied as open question 8 |
| pt-product-development | pt2-011 | Other domains' files | `emergency-referral-and-response` contract: closure row, guarantee 8, delete the error row, close open question 5 | Applied (source line added) |
| pt-product-development | pt2-011 | Other domains' files | `emergency-referral-and-response.yaml`: remove `mgmt.undecided.emergency-closure` and the closure open note | Applied |
| pt-product-development | pt2-011 | Other domains' files | Management closure row; retire `mgmt.undecided.emergency-closure` | Not applied: Management files; the Technical files still cite the code too |
| pt-product-development | bss2-014 | Other domains' files | Drop the sentence from glossary "Product research repository" | Applied (contract open question 7 of `research-privacy-safeguards` was already closed) |
| pt-product-development | pt2-036 | Other domains' files | Glossary "Delivery risk": add the periodic part reaching Enterprise risk inside the risk report | Applied |
| pt-product-development | pt2-017 | Other domains' files | `team-risk-reporting` entry, contract, tool design | Already done (contract input row and open question 4 name the capability) |
| pt-product-development | pt2-051 | Open points | `outside-service-contracting` `precedes` `customer-environment-and-data-migration` has no basis once stage 4 changes | Not applied: the decision names no change to this edge; for the team to confirm with pt-finance |
| pt-product-evolution | pt2-054, pt2-055, pt2-050 | Graph, Error codes, Domain map | None | Nothing to apply |
| pt-product-evolution | pt2-050 | Other domains' files | Close open question 1 of `imposed-change-assessment` (entry and contract) | Already done (contract open question 1 states the decision) |
| pt-product-evolution | tech2-044 | Other domains' files | Technical `innovation-generalization` and `product-team-innovation-intake` files | Not applied: Technical files |
| pt-product-ontology | pt2-006 | Graph | `rule-correctness-review` `precedes` `tech:capability/ontology-rule-correction-method` | Applied |
| pt-product-ontology | pt2-006 | Graph | `tech:capability/ontology-rule-correction-method` `parallel_with` `pt:capability/catalog-error-correction` | Not applied: the `from` node is Technical, and `tech-knowledge-engineering`'s notes give the same edge for the Technical graph (apply once there) |
| pt-product-ontology | pt2-006 | Graph | Remove the two stale edges in the Technical graph | Not applied: Technical graph |
| pt-product-ontology | tech2-049 | Error codes | Add `pt.not-permitted.practitioner-withdrawn` | Applied |
| pt-product-ontology | tech2-049 | Error codes | Narrow `pt.undecided.practitioner-participation-shortfall-or-withdrawal` (id kept) | Applied |
| pt-product-ontology | pt2-009 | Error codes | Retire `pt.not-ready.proposed-ontology-not-approved` | Not applied: still used by `proposed-ontology-drafting` (contract and tool design) and the Scope-change cross-domain contract; the notes say retire once they stop citing it |
| pt-product-ontology | pt2-057 | Error codes | Cite "open-register-2 pt2-057 (id kept)" | Applied |
| pt-product-ontology | pt2-009 | Other domains' files | `pt-product-evolution` files stop citing the code | Not applied: the row asks for an owner's rewrite; no exact wording (the contract already says the outline reaches Strategic domain modeling) |
| pt-product-ontology | bss2-014 | Other domains' files | Glossary sentence | Applied (once, see pt-product-development) |
| pt-product-ontology | tech2-049, pt2-060, pt2-014 | Other domains' files | Technical contract; personal-data flag review; `generate_tools.py` | Not applied: Technical and Business Support files; no generator |
| bss-data-management-security | pt2-001, pt2-019, bss2-014 | Graph; Other domains' files | Product Team edge; entry and contract; glossary | Applied or already done as above (edge applied; entry and contract already carry the "notice delivered" return) |
| bss-legal | pt2-007, pt2-051 | Graph | Remove `parallel_with`; add stage 4 `uses` | Applied (same rows as above) |
| bss-legal | pt2-007 | Other domains' files | Drop Related-capabilities row citing `parallel_with` | Already done (the contract row and entry say it was replaced) |
| bss-legal | bss2-027, bss2-028 | Other domains' files | `customer-contract-register` contract and entry | Already done (inputs and source line present) |
| bss-procurement-advisory | bss2-051 | Other domains' files | Optionally cite the new contract in `team-vendor-management` | Not applied: optional, names no exact change |
| bss-service-management | pt2-023 | Other domains' files | Product Team `errors.md` and `support-service-design` files | Applied / already done (see pt-customer-experience) |
| mgmt-finance-investor-relations | pt2-027 | Other domains' files | Write the cross-domain contract and emit the event | Already done: `pt-finance` wrote `team-budget-pl-to-accounting-financial-reporting-agreed-budget` (id as the Management tool design cites it) and `operating-budget-planning.yaml` emits `pt:event/operating-budget-planning/agreed-budget-handed-over`; the graph now has its Document node |
| mgmt-human-resources | pt2-025 | Graph | Product Team side (stage 1 use, rename) | Applied |
| mgmt-risk-compliance | pt2-011, mgmt2-048 | Other domains' files | Product Team emergency files; `team-risk-reporting.yaml` open question | pt2-011 applied; mgmt2-048 not applied: it asks for nothing in Product Team files ("Nothing in this agent's files") |
| mgmt-shared-operations | pt2-005 | Graph; Other domains' files | Stage 5 use and `hands_to`; `customer-environment-and-data-migration` contract row and graph edge `precedes` `supplier-risk-and-exit-planning` | First applied; the edge and contract row not applied: the decision does not name them (the notes ask the owner to confirm) |
| mgmt-strategy-governance | mgmt2-010 | Graph | `price-setting` `precedes` `above-limit-price-decision` | Applied once (see pt-go-to-market) |
| mgmt-strategy-governance | pt2-027 | Other domains' files | Name `investment-case-management` as the Management side of the funding-requests contract | Not applied: a Proposal not confirmed by `mgmt-finance-investor-relations` |
| tech-ai-agent-engineering | tech2-037 | Other domains' files | Consume `tech:event/mcp-tool-catalog-generation/generator-version-released` in `mcp-catalog-generation.yaml` | Applied (operation `publish-mcp-tool-catalog`) |
| tech-ai-agent-engineering | tech2-037 | Other domains' files | Consume `tech:event/model-provider-watch/model-change-notice` in `live-product-maintenance.yaml` | Applied (operation `propose-live-product-change`) |
| tech-ai-agent-engineering | tech2-037 | Other domains' files | `customer-environment-closure.yaml` consumer of the off-boarding tools event | Not applied: the notes say the consuming side is for the Product Team owner to settle (the event's contract names Customer success & accounts, not DevOps) |
| tech-ai-agent-engineering | tech2-037 | Other domains' files | Four domain-agent method events on `pt:subdomain/knowledge-acquisition-practitioner-research` | Not applied: the notes say no operation there reads the methods |
| tech-architecture-standards | pt2-018 | Other domains' files | Remove the adoption output from `product-purchasing` `approve-order` | Already done (its open note says so) |
| tech-experimentation-innovation | tech2-044 | Other domains' files | `innovation-sharing` contract names | Already done (the notes say inputs 50, 51 and output 61 match) |
| tech-knowledge-engineering | pt2-006 | Graph | Both new edges | First edge applied once, second left to the Technical graph (see pt-product-ontology) |
| tech-team-management | pt2-039 | Other domains' files | Product Team escalation contracts and `errors.md` | Applied / already done: contracts carry Strategy & Governance 6; `errors.md` retired and widened as above |

### Extra fix from the checks

| Check | Row | Result |
| --- | --- | --- |
| `validate_catalog.py` | `customer-breach-notice-delivery` contract "enforces" `bss:policy/retention-schedule-and-legal-holds-reach-everything` but the graph had no `governed_by` edge | Applied: edge added (the contract and the entry both state the policy) |

## Counts

Of 97 rows: 54 applied (rows that are applied in part or "applied / already done" count as applied), 9 already done, 34 not applied, plus the one extra fix above. Duplicate rows across notes files are applied once but listed under each file. Check errors left: 8 (all need `generate_tools.py`).

## Check errors left in Product Team files

- `python3 scripts/validate_graphs.py`: clean (0 errors, 0 warnings).
- `python3 scripts/validate_catalog.py`: 0 errors for the whole repository when last run (the Product Team's six earlier errors are cleared: three undefined codes defined, `bss.declined.within-limit-signature-declined` now defined by Business Support, and the missing `governed_by` edge added).
- `python3 scripts/validate_tools.py`: 8 errors in Product Team files, all "permission is missing / is in no access capability", which only `generate_tools.py` clears (not run, by instruction):
  - `pt:permission/billing-service-configuration/record-handover-acceptance` (permissions.yaml and access-capabilities.yaml)
  - `pt:permission/product-purchasing/request-order-under-shared-contract` (both files)
  - `pt:permission/release-planning-and-rollback/issue-periodic-delivery-risk-input` (both files)
  - `pt:permission/research-privacy-safeguards/record-practitioner-withdrawal` (both files)
- The undefined-code errors for `pt.not-permitted.practitioner-withdrawn`, `pt.not-permitted.need-outside-shared-contract` and `pt.not-ready.delivery-risk-input-not-approved` are fixed (rows added to `errors.md`).
- Tool warnings (not errors) remain: generated TODO permission descriptions and events no tool design consumes (pt2-062, pt2-063, owners "pt-* domain agents"; not taken).

## Points left for others

- Domain map text changed (open questions 2, 7 and new 8): `generate_agents.py --check` may now ask for a regeneration of the Product Team agents.
- Context-map rows for pt2-019, pt2-026, bss2-021 and pt2-017: the cartographer's file.
- Generators to run by their owners: `generate_tools.py` (permissions, access capabilities, lexicon for the four new operations), `generate_capability_maps.py` (new label "Agreed price and plan handover" and the graph changes), `generate_catalog_index.py`.
