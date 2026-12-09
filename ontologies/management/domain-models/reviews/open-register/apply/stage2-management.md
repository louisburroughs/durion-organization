---
id: mgmt:domain-model/review/open-register/apply/stage2-management
status: draft
owner: Management Team (knowledge steward)
---

# Stage 2, Management steward: result

Applied to `ontologies/management/` from every `apply/*.md`. No generator was run (the main session does that). Decisions-from-review rows and `decisions-steward-survey.md` were not changed. The 84 P, R and E items are listed, unanswered, as open question 13 of the Management domain map (source `open-register/FINAL-SET.md`).

| Notes file | Item | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| mgmt-risk-compliance | mgmt-065 | Graph | new capability `controller-fraud-outside-investigation` (human-only, third-party) with part_of, owned_by, requires, relates_to edges, journey use stage 4 | Applied. The branch is on the edge as `props.branch` (validator accepts) and in the stage gaps of stages 4 to 6. |
| mgmt-risk-compliance | mgmt-065 | Graph | `domain/risk-compliance` relates_to the new capability | Not applied: the row says only if the convention requires it; capabilities are part_of their subdomain. |
| mgmt-finance-investor-relations | mgmt-056 | Graph | new capability `financing-counsel-instruction` (ai-assisted), edges, journey uses (capital-raise 5, credit-facility-lifecycle 3) | Applied. |
| mgmt-finance-investor-relations | mgmt-058 | Graph | capital-raise stage 5 gap | Applied. |
| mgmt-finance-investor-relations | mgmt-059 | Graph | credit-facility-lifecycle stage 3 roles | Applied. |
| mgmt-finance-investor-relations, bss-financial-advisory | mgmt-077, bss-027 | Graph | complete `calculated-allocation-confirmation`; relates_to edges; journey use stage 3 | Applied (description from the owner's row; mode, secondary, provider as both rows agree). |
| mgmt-finance-investor-relations, bss-financial-advisory | mgmt-077, bss-027 | Graph | `owned_by` financial-controller; `requires` team-and-consolidated-bookkeeping | Not applied: no decision names the owner (bss-028 is an open role question) or the requires edge. |
| mgmt-finance-investor-relations | mgmt-077 | Graph | reword stage 3 gap of profit-participation-determination | Not applied: the row calls the wording a proposal for the steward to decide. |
| bss-financial-advisory | bss-101 | Graph | yearly-pay-rate-adjustment stage 2 uses `bss:capability/budget-planning-advice` | Not applied: the decision names the subdomain, not the capability. |
| mgmt-strategy-governance | mgmt-066 | Graph | new capability `risk-appetite-setting`; edges (delegated-limit-setting requires, risk-appetite-reporting requires, board-reporting relates_to) | Applied (the duplicate row in mgmt-risk-compliance applied once). |
| mgmt-strategy-governance | mgmt-066 | Graph | optional relates_to enterprise-risk | Not applied: optional, "if the steward places it". |
| mgmt-strategy-governance | pt-022 | Graph | new capability `above-limit-price-decision` and edges | Applied. |
| mgmt-strategy-governance | pt-022 | Graph | `pt:capability/price-setting` precedes it | Not applied: the row says it is not in the final answer. |
| mgmt-strategy-governance, pt-finance | pt-050 | Graph | new capability `corporate-bonus-rule-setting`; bonus-payout requires it; relates_to profit-participation-rule-setting | Applied (Governance's description; pt-finance's duplicate node row applied once). |
| pt-finance | pt-050 | Graph | `corporate-bonus-rule-setting` precedes `pt:capability/bonus-structure-design` | Not applied: not in FINAL-SET and not in the owning agent's rows. Stage 1 use in the Product Team graph is for the Product Team steward. |
| mgmt-team-management, bss-coaching-advice | bss-035 | Graph | new capability `member-tmlu-record-keeping` (deterministic, secondary ai-led-human-approved), edges, mgmt-member-tmlu stage 3 use and gap | Applied. The Business Support journey side is for the Business Support steward. |
| mgmt-team-management | mgmt-064 | Graph | `team-decision-recording` mode ai-assisted, secondary deterministic | Applied. |
| mgmt-team-management | mgmt-069 | Graph | mgmt-member-hiring stage 1 uses `responsibility-allocation`; deviation | Applied (a `uses` edge and an `add-capability` deviation). |
| mgmt-team-management | mgmt-026 | Graph | founder-role deviation on mgmt-member-hiring | Not applied: the row says none of the six deviation kinds fits and the steward chooses the kind. |
| mgmt-team-management | mgmt-027 | Graph | mgmt-own-deadlock description; stage 3 gap | Applied. |
| mgmt-team-management | mgmt-028 | Graph | mgmt-code-of-conduct-in-team stage 2 name, roles, outcome | Applied. The row's "set the trigger's hand-over text to match" names no wording and was not applied. |
| mgmt-team-management | mgmt-029 | Graph | mgmt-consensus-decision stage 4 name | Applied (optional row). |
| mgmt-human-resources | mgmt-063 | Graph | technical-team-placement relates_to becomes precedes `tech:capability/placed-person-admission` | Applied (the target id resolves). |
| mgmt-human-resources, tech-talent-development | mgmt-062 | Graph | technical-team-placement stage 2 gap | Applied. The Technical journey note is for the Technical steward. |
| mgmt-human-resources | mgmt-070 | Graph | `well-being-programmes` provider third-party | Applied. |
| mgmt-human-resources | mgmt-067 | Graph | hr-payroll-system-change stage 4: gap replaced by the use of `hr-payroll-system-configuration` | Applied (the use already existed; the gap was removed). |
| mgmt-human-resources, mgmt-risk-compliance | mgmt-089 | Graph | conditions-of-employment-publication relates_to obligations-register-publication | Applied once. |
| mgmt-human-resources | mgmt-094 | Graph | new-hire-employment: nine stages in the conditional-offer order; edge stage moves; offer precedes background check; eligibility and background check precede the agreement | Applied. The old edge `employment-agreements precedes employment-eligibility-verification` was removed because it contradicts the new order (the row does not say so). Stage names and roles for stages 2 to 4 are the row's. |
| mgmt-human-resources | mgmt-095 | Graph | stage 3 gap on a failed eligibility check | Applied (joined to the earlier stage 3 gap about conditions and law). |
| mgmt-human-resources | mgmt-093 | Graph | journeys reaching new-hire intake use the conditions and eligibility verification | Applied for `new-venture-to-running-team` (stage 5) and `product-team-rebuild` (stage 3). Transfer and exchange journeys: verified, no change. `workplace-joiner-equipping` and `technical-team-placement` are not hires through intake: no change. |
| mgmt-human-resources | mgmt-032 | Graph | leaver journey: hold check stage inserted after stage 4; voluntary-separation stage 6 renamed | Applied. The inserted stage and the Technical certification stage below carry no roles (the rows give none). Termination stage 6 left as it is: the row names only voluntary-separation. |
| mgmt-shared-operations, tech-architecture-standards | tech-072 (b) | Graph | certification-and-external-audit: new stage 5 using `tech:capability/standards-exception-advice` | Applied; later stage edges moved by one; no roles (the rows leave them open). |
| mgmt-shared-operations | mgmt-053, tech-073 | Graph | edges in the Technical graph | Not applied: Technical graph (Technical steward). |
| mgmt-risk-compliance, pt-management | mgmt-061 | Graph | remove `uses pt:capability/financial-risk-reporting` from enterprise-risk-reporting-cycle stage 1 | Applied. |
| tech-talent-development, tech-architecture-standards | tech-063 | Graph | remove `uses tech:capability/readiness-review` from pay-change-after-advancement stage 1 | Applied. |
| bss-people-enablement, tech-talent-development | bss-038 | Graph | hiring-procedure-maintenance stage 1: use `bss:capability/people-practice-materials-feedback` in place of recruiting-partner-performance-review; gap dropped | Applied. |
| (contracts of the new capabilities) | n/a | Graph | `documented_by` and `governed_by` edges and Document nodes | Applied for all seven new or completed capabilities, plus three `governed_by` edges the contracts name (corporate-buying-sits-in-procurement, team-keeps-its-own-tmlu-records, tmlu-facilitation-holds-no-tmlu-record) so `validate_catalog.py` passes. |
| mgmt-finance-investor-relations | mgmt-040 | Graph | operations and permissions are not graph nodes | Already done / nothing to apply. |
| mgmt-finance-investor-relations, mgmt-risk-compliance, mgmt-strategy-governance, mgmt-team-management | mgmt-077, mgmt-056, mgmt-065, mgmt-066, pt-022, pt-050, bss-035, mgmt-037 | Error codes | 6 + 4 + 2 + 5 codes defined; plus mgmt-067 (1), pt-022 (3), pt-050 (2), bss-035 (4), mgmt-037 (3): 25 new `mgmt.*` codes | Applied: 25 rows added at the end of `errors.md`, status draft, "raised by" and "what the caller does next" taken from the using contracts; meanings from the notes. |
| mgmt-team-management | mgmt-038 | Error codes | reword `deadlock-decider-not-set`, `executive-outcome-carrying-out` | Applied. |
| mgmt-shared-operations | mgmt-068 | Error codes | narrow `exception-register-and-review` | Applied. |
| mgmt-finance-investor-relations, mgmt-human-resources, mgmt-risk-compliance, mgmt-shared-operations, mgmt-team-management | mgmt-099 and item ids | Error codes | retire 16 codes | Applied to 15 and one row; 14 retired in this run and 2 earlier in the run: `offering-counsel-engagement`, `stopped-subscription-end-not-defined`, `sales-tax-difference-follow-up`, `finance-system-change-testing`, `legal-support-for-financing-documents`, `term-sheet-approval-authority`, `configuration-change-testing`, both `pay-and-reward-decision-not-approved` codes, `eligibility-unverified-after-agreement`, `emergency-declaring-authority`, `supplier-checks-before-choice`, `translation-before-obligation-publication`, `certification-decision-owner`, `certification-body-contact-point`, `standards-publication-boundary-with-technical-team`. A mention in prose ("no longer used", "replaces") was not counted as use; a table row or an `errors:` list item was. Competency questions citing them are not flagged here (see below). |
| mgmt-human-resources | mgmt-095 | Error codes | retire `eligibility-unverified-after-agreement` once the other contracts stop citing it | Applied: the three contracts and three tool designs that cited it now cite `mgmt.declined.published-condition-not-met`; then retired. |
| mgmt-risk-compliance | mgmt-047 | Error codes | keep `emergency-closure` defined | Kept: the Business Support, Product Team and Technical Team files still use it (their stewards). |
| mgmt-team-management | bss-035 | Error codes | retire `management-tmlu-record-keeping-not-modelled` | Not applied: `member-tmlu-agreement` contract and tool design still use it and no row names the replacement edit. |
| mgmt-risk-compliance | mgmt-087 | Error codes | `emergency-binding-decision-scope` unchanged | No change. |
| bss-*, pt-*, tech-* notes | various | Error codes | codes in other teams' vocabularies | Not mine (their stewards). |
| bss-marketing-analytics-enablement | mgmt-086 | Domain map | close open question 3 | Applied. |
| bss-people-enablement | bss-067 / mgmt-078 | Domain map | applicant record's receiving subdomain | Applied in open question 9. |
| mgmt-finance-investor-relations, mgmt-strategy-governance | mgmt-056, 057, 058, bss-119, bss-120 | Domain map | close open question 11 L5 | Closed in part: the role that instructs stays open (mgmt-111, R). `bss.undecided.transaction-contract-support-scope` retirement is a Business Support code: not applied here. |
| mgmt-finance-investor-relations | mgmt-059 | Domain map | remove a statement about contract counsel | Nothing to change (the map does not state it). |
| mgmt-finance-investor-relations | mgmt-077 | Domain map | AFR text says the confirming capability is not named | Nothing to change (no such text). |
| mgmt-finance-investor-relations, mgmt-human-resources, mgmt-risk-compliance, mgmt-shared-operations, tech-team-management | mgmt-099 | Domain map | vocabulary rule as an open point | Applied (open question 12). |
| mgmt-human-resources | mgmt-030 | Domain map | Employment & separation row wording | Applied (the row's proposed wording, replacing the last clause). |
| mgmt-human-resources | mgmt-094, 095, 093, 092, 091, 090, 078, 089 | Domain map | close open questions 8 and 9 | Applied. |
| mgmt-human-resources | mgmt-079 | Domain map | Payroll & benefits sends the non-return notice | Nothing to change: Human Resources 16 stands and the map does not say otherwise. |
| mgmt-human-resources | mgmt-062 | Domain map | declined placement in the graph: stage text only | Nothing to change in the map (no open question stated it). |
| mgmt-risk-compliance, mgmt-strategy-governance | mgmt-087, mgmt-088 | Domain map | close open question 6 | Applied. |
| mgmt-risk-compliance | mgmt-089 | Domain map | open question 8, first bullet | Applied. |
| mgmt-risk-compliance | mgmt-065 | Domain map | Compliance row may name the capability | Applied. |
| mgmt-shared-operations | mgmt-055, mgmt-060 | Domain map | close L4 | Applied. |
| mgmt-shared-operations | mgmt-068 | Domain map | the point that no register of exceptions exists | Nothing to change (not stated in the map). |
| mgmt-shared-operations, tech-knowledge-engineering | mgmt-098 | Domain map | Technical Team's proposals to Standards | Applied in open question 9, with the node-type check. |
| mgmt-strategy-governance, mgmt-team-management | mgmt-085 | Domain map | close "which matters fall under which subject"; weighty enough stays open | Applied in open question 1. |
| mgmt-team-management | bss-035 | Domain map | Responsibilities & TMLUs row | Applied. |
| mgmt-team-management | mgmt-069 | Domain map | note in hiring text | Not applied: that text is in Decisions-from-review rows. |
| mgmt-finance-investor-relations | mgmt-104, 105, 111, 113, 114 | Domain map | stay open (P and R) | Listed in open question 13, unanswered. |
| bss-*, pt-*, tech-* notes | various | Domain map | rows for other teams' maps | Not mine. |
| mgmt-finance-investor-relations | mgmt-056 | Other files | `corporate-purchasing.md` sentence on instructing financing counsel | Already done. |
| mgmt-finance-investor-relations | mgmt-056 | Other files | `outside-counsel-instruction.md` exceptions 61 and 62 | Already done. |
| mgmt-human-resources | mgmt-095 | Other files | device-provisioning-and-lifecycle, joiner-and-leaver-setup (contracts and tool designs) | Applied. |
| mgmt-human-resources | mgmt-095 | Other files | new-member-onboarding (contract and tool design) | Applied. Source line added to the three contracts. |
| mgmt-risk-compliance | mgmt-065 | Other files | financial-fraud-investigation contract: fill "Code to be added" | Applied, with source line. |
| mgmt-risk-compliance | mgmt-065 | Other files | `corporate-purchasing.md`: engagement route for the outside investigator | Applied (one bullet, with source line). |
| mgmt-risk-compliance | mgmt-066, mgmt-089, mgmt-068, mgmt-087 | Other files | risk-appetite-setting entry; conditions-of-employment-publication; standards-exception handling; board-reporting | Already done by the owning agents (entry files exist and cite the items). |
| mgmt-risk-compliance | mgmt-099 | Other files | emergency-closure in Business Support, Product Team and Technical files | Not mine; code kept defined. |
| tech-talent-development | tech-021, tech-063 | Other files | technical-team-placement contract; advancement-outcome-intake entry | Already done. |
| tech-ai-agent-engineering | tech-026 | Other files | `steward-survey-sources.md` line 2196 | Applied: the retired code is marked retired with its replacement. |
| pt-management | pt-123 | Other files | `common-operating-budget-planning.md` questions 9 to 11 | Applied to question 9, closed in part with source line; questions 10 and 11 stay open (pt-123 does not answer them). |
| bss-team-management | bss-049 | Other files | Management graph journey `service-performance-review` has no kaizen stage | Nothing to change. |
| (other rows naming Management files) | various | Other files | rows for Business Support, Product Team and Technical files | Not mine. |
| register-management | mgmt-035 | W | domain-coupling table and diagram | Not applied: diagram and context-map work for the cartographer; no generator or render run by me. |
| register-management | mgmt-036 | W | 36 codes that stay defined because something cites them | Partly applied: the codes in the notes were retired where nothing used them (see above); no full list of the 36 is in the notes, so the rest is not applied. |
| register-management | mgmt-046 | W | older review notes citing old stage numbers or retired codes | Not applied: no exact change named; the notes are historical. |
| register-management | mgmt-054 | W | "not yet carried through" text | Not applied: the only such text is in a Decisions-from-review row and in `decisions-steward-survey.md`, which are not to be changed. |
| register-management | mgmt-016 | S | older Decisions rows | Nothing to do (row says so). |
| register-management | mgmt-086, mgmt-099 | T | questions | Answered by the final set; applied as above. |
| register-management | mgmt-108, 109, 118 to 124, 127 | P, R, D, E | policy, role and evidence items | Listed unanswered in open question 13 (mgmt-121 is a duplicate of pt-058 and is not in the 84). |

## Counts

- New capability nodes: 6 (controller-fraud-outside-investigation, financing-counsel-instruction, risk-appetite-setting, above-limit-price-decision, corporate-bonus-rule-setting, member-tmlu-record-keeping); 1 completed (calculated-allocation-confirmation); 14 Document nodes.
- New error codes: 25 (one more the notes list under mgmt-067 is included); 3 rewordings; retired rows: 15 (this run 14 plus two retired by an earlier pass of mine and counted once).
- P, R and E items listed: 84 (41 P, 36 R, 7 E).

## Check errors left in Management files

`validate_graphs.py`: 0 errors. `validate_catalog.py`: 0 errors.

`validate_tools.py` (Management files):
- `tools/operations/corporate-records-keeping.yaml`, `record-official-mail-item`: an AI-led, human-approved command needs approval before effect.
- `tools/operations/financial-fraud-controls.yaml`, `issue-held-transaction-release`: an AI-autonomous command is unattended with review after effect.
- `tools/operations/sales-tax-oversight.yaml`, `record-sales-tax-difference-decision`: same.
- `tools/operations/workplace-user-support.yaml`, `approve-irreversible-or-outward-effect`: same.
- `permissions.yaml` and `access-capabilities.yaml`: permissions for the new operations are missing until `scripts/generate_tools.py` is run (main session).

`generate_capability_maps.py --check` reports the Product Team maps stale; the Management maps are stale until regenerated (main session). Competency questions that cite the retired codes were not flagged for retest.
