---
id: mgmt:domain-model/review/open-register/apply/stage2-product-team
status: draft
owner: Management Team (Governance)
---

# Open register apply, stage 2: Product Team steward

Source of every change: `ontologies/management/domain-models/reviews/open-register/FINAL-SET.md` (the item id). Files changed: `ontologies/product-team/knowledge-graph/graph.yaml`, `knowledge-catalog/contracts/errors.md`, `domain-models/domain-map.md`, `domain-models/competency-questions.md` (retest flags only), `knowledge-catalog/glossary.md`, and a few entries, contracts and one tool design named below. No generator was run. Notes read: every `apply/*.md`. Rows owned by the cartographer (context-map links) and rows whose file is in another team's folder are not listed except where they named a Product Team file.

## Rows

| Notes file | Item | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| pt-customer-experience | pt-056 | Graph | New node `customer-breach-notice-delivery`, `part_of` Customer success & accounts, `owned_by` Customer success partner, Support specialist contributing, `triggers` support-request-handling, spec and contract Documents | Applied |
| pt-customer-experience | pt-056 | Graph | Edge `bss:capability/breach-notification` `precedes` the new capability | Not applied: the notes say the final answer does not state it and the steward may leave it out |
| pt-customer-experience | pt-056 | Graph | `relates_to` the domain `pt:domain/customer-experience` | Not applied: no other capability has such an edge (one only in the whole graph), so there is no pattern to follow |
| pt-customer-experience | pt-056 | Graph | Business Support journey `personal-data-breach-notification` stage 3 use | Not applied: Business Support graph, the Business Support steward's, and it needs `bss-data-management-security`'s agreement |
| pt-customer-experience | pt-109 | Graph | New node `support-launch-readiness-confirmation` (part_of Customer support, owned_by Support specialist, documents), `release-education-readiness` `uses` it at stage 3 | Applied |
| pt-customer-experience | pt-109 | Graph | `support-service-design` `precedes` the new capability | Not applied: the notes call it implied; the decision names only that support readiness is reached through the journey |
| pt-go-to-market | pt-109 | Graph | New node `sales-readiness-confirmation`, `part_of` Sales & customer contracts, `owned_by` Account executive, `product-launch-coordination` `requires` it, it `requires` billing-service-configuration, `relates_to` the Management capability, `product-launch` `uses` it at stage 4, documents, plus `governed_by` consensus-not-voting (the catalog check asked for it) | Applied |
| pt-go-to-market | pt-109 | Graph | Remove Account executive `relates_to` product-launch-coordination | Not applied: the notes say not required by the answer |
| pt-product-development | pt-052 | Graph | New node `plan-service-level-confirmation` (SRE, owner Site reliability engineer, mode, provider), `plan-and-subscription-design` `requires` it | Applied (the edge row also in pt-go-to-market) |
| pt-go-to-market | pt-052 | Graph | `plan-and-subscription-design` `requires` `plan-service-level-confirmation` | Already done by the row above (applied once) |
| pt-product-development | pt-053 | Graph | New node `imposed-change-assessment`, `part_of` Product engineering, `requires` change-impact-tracing, journey `external-change-into-roadmap` stage 2 uses it instead of change-impact-tracing | Applied |
| pt-product-evolution | pt-053 | Graph | Same node; `owned_by` Product engineer, `precedes` roadmap-prioritization; keep production-ai-agent-oversight at stage 2 | Applied (the use of production-ai-agent-oversight at stage 2 already existed) |
| pt-product-development | pt-043 | Graph | `go-live-readiness-check`: mode, secondary mode, provider, mode reason; spec and contract Documents | Applied; owner role not added (R, pt-044, parked) |
| pt-product-development | pt-046 | Graph | `vendor-data-recovery`: mode, secondary mode, provider, mode reason; spec and contract Documents | Applied; owner role not added (R, pt-047, parked) |
| pt-product-development | bss-039 | Graph | Remove `live-product-maintenance` `requires` retention-schedule-management and legal-hold-handling and `parallel_with` production-ai-agent-oversight; add the two `requires` on `backup-and-restore-operation` | Applied; whether `production-ai-agent-oversight` keeps its own `requires` edges left as it was (open in the notes) |
| pt-product-development | bss-039 | Graph | Business Support journey stage 5 | Not applied: Business Support graph |
| pt-product-development | bss-037 | Graph | Business Support `relates_to` edge | Not applied: Business Support graph; the `part_of` DevOps of `vendor-data-recovery` already stands |
| pt-go-to-market | pt-048 | Graph | `marketing-material-compliance-check`: mode, secondary mode, provider, mode reason | Applied; no `owned_by` (pt-049 parked) |
| pt-go-to-market | pt-071 | Graph | `billing-service-configuration`: label "Agreed price and plan handover", new mode reason (id unchanged) | Applied |
| pt-go-to-market | pt-066, pt-068, pt-069 | Graph | Mode reasons and description | Already done (the notes say so; checked) |
| pt-go-to-market | pt-070 | Graph | `usage-analysis` `mode_secondary: [ai-led-human-approved]` | Not applied: a proposal for the steward, and `validate_tools.py` reads the primary mode only, so the added value would not clear its error (see check errors below) |
| pt-go-to-market | pt-018 | Graph | Gap of `lead-to-signed-contract`, signature stage | Applied (gap text only; the role `bss:role/delegated-contract-signatory` stays, the notes make its replacement depend on a role map that names one) |
| pt-go-to-market | pt-067 | Graph | Gap of `self-service-subscription`, trade screening stage | Applied |
| pt-go-to-market | pt-022 | Graph | Management node `above-limit-price-decision` | Not applied: Management graph; the `price-setting` edge to it is not stated by the answer |
| pt-go-to-market | pt-110 | Graph | None | Nothing to apply |
| pt-finance | pt-032 | Graph | Remove `financial-risk-reporting` `relates_to` Enterprise risk; its `precedes` to the risk register; confirm `precedes` team-risk-reporting | Applied (the `precedes` to the risk register did not exist; the edge to team-risk-reporting exists) |
| pt-management | pt-032 | Graph | Same row | Already done (applied once) |
| pt-finance | pt-032 / pt-028 | Graph (open point) | Remove `relates_to` consensus-decisions-escalation and reword the description of `financial-risk-reporting` | Not applied: neither is named by the decision |
| pt-finance | pt-050 | Graph | New Management node `corporate-bonus-rule-setting` | Not applied here: Management graph (the Management steward added it); the Product Team side was applied: `bonus-structure-and-payout` `uses` it at stage 1 and it `precedes` `bonus-structure-design` |
| pt-finance | pt-085 | Graph | `product-purchasing` `relates_to` `tech:capability/recommendation-and-adoption-register` | Applied |
| pt-management | pt-030 | Graph | `key-dependency-tracking` `precedes` `team-risk-reporting` | Applied (also in pt-product-evolution; applied once) |
| pt-management | pt-073 | Graph | `tmlu-review` `precedes` `deadlock-escalation` | Applied |
| pt-management | pt-063 | Graph | `vacancy-definition` mode reason | Applied (the description was already reworded) |
| pt-management | pt-065 | Graph | Descriptions of `facilitation-and-mediation-requests` and `team-governance-liaison` | Applied |
| pt-management | pt-034 | Graph | Stage 4 of `financial-risk-reporting` and stage 5 of `team-vendor-exit` become "Input to the team's risk report" using `team-risk-reporting` | Applied with the notes' proposed wording (stage name, roles, description, outcome); the journey's `uses` of `enterprise-risk-register` (both journeys) and `risk-assessment-and-treatment` (financial journey) were replaced by `team-risk-reporting`. Not changed: `team-vendor-exit` still `uses` `mgmt:capability/supplier-risk-and-exit-planning` at stage 5, because no row names its removal |
| pt-management | mgmt-061, pt-074 | Graph | Management and Business Support journeys | Not applied: other teams' graphs |
| pt-management | bss-085 (from bss-coaching-advice) | Graph | `pt:capability/tmlu-negotiation` `precedes` the folded `bss:capability/tmlu-commitment-mediation` | Applied: redirected to `bss:capability/disagreement-mediation` (the Business Support steward had removed the folded node, which made the graph check fail) |
| pt-product-evolution | pt-075, tech-079 | Graph | `local-innovation-sharing`: remove stages 6 and 7 and their `uses` edges; reword the outcome | Applied; the outcome wording is the notes' Proposal (the decision says only "outcome reworded") |
| pt-product-evolution | pt-075, pt-093 | Graph | Reword the stage 2 gap | Nothing to change: the stage carries no gap |
| pt-product-evolution | pt-076 | Graph | `innovation-sharing` `triggers` `semantic-model-registration` as an offer | Applied (edge props carry "an offer, not an obligation"; no stage added) |
| pt-product-evolution | pt-077 | Graph | `catalog-version-history` `precedes` `approved-knowledge-publishing` | Applied; `precedes` is the notes' reading (no edge type is named) |
| pt-product-evolution | pt-093 | Graph | `local-innovation-trials` `relates_to` Profit participation allocation and Team budget & P&L | Applied |
| pt-product-evolution | pt-030 | Graph | Duplicate of the pt-management row | Applied once |
| pt-product-ontology | pt-007 | Graph | `catalog-error-correction` stage of the rule correction method 2 to 5 (optional kept); remove `rule-correctness-review` `parallel_with` the method | Applied; the Technical note's further edges (`precedes` method, `parallel_with` error correction) are not applied: the decision does not name them |
| pt-product-ontology | pt-080 | Graph | `existing-product-ontology-build` use of `bss:capability/ip-recording` stage 4 to 6 | Applied (also bss-legal's row) |
| pt-product-ontology | pt-081 | Graph | Remove the opposite edge in the Business Support graph | Not applied: Business Support graph, and it waits for `bss-legal`'s confirmation |
| pt-product-ontology | pt-078 | Graph | Reword the description of `scope-change-modeling`; remove its `relates_to` New product & ontology proposals and the Venture proposer edge | Applied; the entry's two sentences saying these were "to be removed" now say they were |
| tech-delivery-practices-tooling | tech-075 | Graph | `post-incident-review` `triggers` `tech:capability/release-and-roll-back-practice` | Applied (`pt-product-development` agrees, per its notes) |
| tech-knowledge-engineering | pt-076, pt-007 | Graph | Same edges as above | Already done |
| pt-customer-experience | pt-079 | Graph | `account-expansion` stages 4 and 5 swapped; `uses` stages; edge between onboarding and subscription order handling reversed | Applied (the reversed edge is the notes' reading; stage reorder kept as the minimum) |
| pt-customer-experience | pt-056 | Errors | `breach-notice-row-not-recorded`, `breach-notice-wording-added-in-delivery` | Applied (new rows) |
| pt-customer-experience | pt-109 | Errors | `support-limits-not-set` | Applied (new row) |
| pt-go-to-market | pt-109 | Errors | `billing-handover-not-accepted` | Applied (new row; next step taken from the contract's error table) |
| pt-product-development | pt-043, pt-046, pt-052, pt-053 | Errors | 13 new codes (go-live four, vendor data recovery four, plan service level three, imposed change two) | Applied (new rows; next steps from the contracts' error tables) |
| pt-customer-experience | pt-108 | Errors | Widen `help-content-accessibility-not-checked` to training material; retire `undecided.training-accessibility-check` | Applied |
| pt-customer-experience | pt-126 | Errors | Retire `currency-and-authoring-boundary`, `content-update-timing-against-release`, `alignment-without-agreed-customer-experience-design`, `customer-experience-misalignment`, `customer-integration-approval-before-handback`; `customer-reply-channel-not-agreed` | Applied; the last was already retired. Retest flags added to the five competency questions that cite them |
| pt-go-to-market | pt-110, pt-021 | Errors | Retire `corporate-brand-rules-for-product-marketing` and `above-limit-request-route` | Applied |
| pt-go-to-market | pt-023 | Errors | None (`pt.declined.prospect-blocked-by-screening` reused) | Nothing to apply |
| pt-finance | pt-028 | Errors | Retire `financial-risk-report-agreement-route` | Applied |
| pt-finance | pt-085 | Errors | Retire `order-under-shared-vendor-contract`; widen `shared-vendor-stays-with-procurement` | Applied |
| pt-management | pt-097 | Errors | Retire `absence-notice-route` (replacement `pt.not-permitted.leave-administered-outside-the-team`) | Applied |
| pt-management | pt-099 | Errors | Reword `personal-stake-in-decision`; flag competency questions | Applied (not retired; flags added to the four lines) |
| pt-management | pt-125 | Errors | Retire `tmlu-acceptance-procedure`, `resolution-before-removal` | Not applied: Business Support contracts and a tool design still cite them (the Business Support steward's files); `ci-rejection-of-stale-documentation` is still cited by a Technical entry |
| pt-product-development | bss-039, pt-043 | Errors | Retire `product-records-disposal-capability` and `go-live-without-met-recovery-rehearsal`; change "raised by" of three product-records codes to `backup-and-restore-operation` | Applied; the codes are cited also by `production-ai-agent-oversight`, kept in the "raised by" column |
| pt-product-ontology | pt-006 | Errors | Reword `catalog-entries-on-withdrawn-source` (not retired) | Applied |
| pt-product-ontology | pt-078 | Errors | Retire `proposed-ontology-not-approved` | Not applied: `proposed-ontology-drafting` and a cross-domain contract still use it |
| pt-customer-experience | pt-106 | Errors / other files | Close open question 2 of `ontology-grounded-answering` (entry and contract), drop the input row and error row, drop the code from the tool design; then retire `undecided.correction-notice-on-grounded-answers-row` | Applied (the cross-domain contract was already changed by the owner) |
| pt-management | pt-123, pt-124 | Domain map | Open question 7 (what follows "does not fit"; delegation) | Applied: the two sub-questions are answered with the decision text; the decline-at-intake question stays open |
| pt-finance | pt-123 | Domain map | Same | Applied once |
| pt-management | tech-066, pt-116 | Domain map | Open question 2: no second escalation; Board with each member's position | Applied; the criteria for persistent deadlock stay open (pt-117) |
| pt-management | pt-099 | Domain map | Correct "not recorded anywhere" | Nothing to change in the Product Team domain map (the phrase is not in it); the review notes and `CLAUDE.md` are other files |
| pt-management | pt-129 | Domain map | Last Decisions rows | Not applied: left to the main session; Decisions rows untouched |
| pt-finance | pt-085, pt-028 | Domain map | Park remainder in context-map open questions; close financial-risk consensus question | Nothing to change in the domain map (no such text); the context-map open question is the cartographer's |
| pt-product-development | pt-043, pt-046, bss-039, pt-014 | Domain map | Close open points on go-live check, vendor data recovery, disposal capability, test-data flags | Nothing to change: the Product Team domain map has no such open points (they are in catalog entries, which their owner changed) |
| pt-customer-experience, pt-go-to-market, pt-product-evolution, pt-product-ontology | various | Domain map | None found | Nothing to apply |
| pt-product-development | pt-010 | Other files | Glossary term "product research repository", held by Product design & UX | Applied (definition from the decision text; whether it is the restricted store stays open) |
| pt-product-ontology | pt-010, pt-009 | Other files | `research-privacy-safeguards` entry open question 7 and contract open question 8 | Already done by the owner (entry item 8 states the decision); not changed further |
| pt-product-development | bss-037 | Other files | `team-vendor-management` contract guarantee 8 names `vendor-data-recovery` | Applied |
| pt-product-development | pt-052, pt-053 | Other files | `plan-and-subscription-design`, `roadmap-prioritization`, `change-impact-tracing` | Already done by the owners (checked) |
| pt-finance | pt-054, pt-055, pt-123 | Other files | `live-product-maintenance`, `product-results-reporting`, `operating-budget-planning` | Already done by the owners (checked) |
| pt-management | pt-002 | Other files | `release-deployment.yaml` source `consensus-decisions-escalation` | Already done |
| pt-customer-experience | pt-109, pt-108, pt-092, pt-079 | Other files | `product-launch-coordination`, accessibility design, support service design, account expansion | Already done by the owners (checked for the first two and the last; pt-092 depends on the cartographer) |
| pt-customer-experience | pt-056 | Other files | `service-credit-and-refund-decisions`: contract guarantee 11 was run into guarantee 10's line | Applied: line break restored (the tool check had reported "the contract has no guarantee 11") |
| mgmt-risk-compliance | mgmt-099 | Other files | `emergency-referral-and-response` contract and tool design stop using `mgmt.undecided.emergency-closure` | Not applied: the notes name no replacement wording for the Product Team side |
| pt-product-evolution | pt-111 | Other files | `team-vendor-exit-planning` and `reliability-monitoring` contract rows | Not applied: no edge type is named; the owners' pass was not checked here |
| register-product-team | pt-016 | W row | Remove the older `parallel_with` between `contract-signature-routing` and `bss:capability/signature-routing` | Not applied: needs the owner's confirmation that it is superseded |
| register-product-team | pt-064 | W row | Description of `work-planning` | Already done (the graph description already covers other journeys) |
| register-product-team | pt-004, pt-128, pt-130 | W row | Rewrite older review notes; retest competency questions | Not applied: question-by-question work; flags for retest were added to the lines citing a retired or reworded code |
| register-product-team | pt-102, pt-088, pt-089, pt-101, pt-070 operations | W row | Operations and permissions | Not applied: the permissions, access capabilities and lexicon are for `generate_tools.py` (main session) |

## Check errors left in Product Team files

`validate_graphs.py`: 0 errors. `validate_catalog.py`: 0 errors in Product Team files. `validate_tools.py`: besides the permissions and access capabilities that `generate_tools.py` will assemble, two errors remain in Product Team files:

- `tools/operations/commitment-and-capacity-matching.yaml`: `approve-commitment-match` has `approver: "the member concerned"` and no `approver_role` (pt-039); the notes leave it to the Technical Team (template) and the steward.
- `tools/operations/usage-analysis.yaml`: `approve-insight-for-decision` is a before-effect approval on an AI-autonomous capability, which the check rejects (pt-070); the fix lies in the tool design or the capability's mode, not named by a decision.
