---
id: mgmt:review/open-register-5-evidence-review-results
status: draft
owner: mgmt:subdomain/governance
---

# Evidence review results (11 December 2026)

Summary of the 22 owner reviews in this folder. Counts are the owners' own, as written in each review file. Rows count each flag in each file, so one policy can appear on several rows. Some counts include rows the owner only recorded and did not edit (see "Counts that include unedited rows").

## Counts by agent

| Agent | Clear | Narrow | Keep | Conflict |
|---|---|---|---|---|
| bss-coaching-advice | 0 | 4 | 7 | 0 |
| bss-data-management-security | 1 | 10 | 10 | 0 |
| bss-financial-advisory | 0 | 1 | 2 | 0 |
| bss-legal | 0 | 5 | 0 | 0 |
| bss-people-enablement | 0 | 2 | 0 | 0 |
| bss-service-management | 0 | 1 | 0 | 0 |
| bss-team-management | 0 | 0 | 16 | 0 |
| mgmt-finance-investor-relations | 0 | 4 | 19 | 0 |
| mgmt-risk-compliance | 0 | 0 | 15 | 0 |
| mgmt-strategy-governance | 0 | 1 | 3 | 0 |
| mgmt-team-management | 0 | 0 | 9 | 0 |
| pt-customer-experience | 0 | 3 | 22 | 0 |
| pt-finance | 0 | 0 | 5 | 0 |
| pt-go-to-market | 0 | 0 | 4 | 0 |
| pt-management | 0 | 1 | 0 | 0 |
| pt-product-development | 0 | 9 | 17 | 0 |
| pt-product-evolution | 0 | 4 | 2 | 0 |
| pt-product-ontology | 0 | 16 | 17 | 0 |
| tech-experimentation-innovation | 0 | 5 | 13 | 0 |
| tech-knowledge-engineering | 0 | 1 | 0 | 0 |
| tech-talent-development | 0 | 2 | 3 | 0 |
| tech-team-management | 0 | 1 | 9 | 0 |
| **Total** | **1** | **70** | **173** | **0** |

### Counts that include unedited rows

- bss-coaching-advice: 7 keep rows and 1 narrow row are in the decisions file, which the owner did not edit.
- pt-product-ontology: 2 narrow and 8 keep rows are for the Technical decisions file only.
- tech-team-management: the 1 narrow (P-21, `errors.md`) was not applied by the owner.
- bss-service-management and bss-financial-advisory: the narrow row is in the graph (and its generated `journey-map.md`); the owners did not edit it.
- pt-product-evolution counts the keep as 2 rows (4 flag mentions).

## What the steward applied

1. **Graph gap text, P-16 (Business Support, `ontologies/business-support/knowledge-graph/graph.yaml`, journey "sharing anonymised coaching patterns", stage "Check for re-identification risk before a pattern leaves Business Support"): NOT applied.** Both proposals touch this stage but differ in substance. `bss-service-management.md` keeps the flag on two points (the coach's judgement alone inside Business Support, and the US federal test) and counts California (carried) as support. `bss-financial-advisory.md` treats only Canada federal as sourced, keeps the flag for the US, treats California as carried and unsupported, and does not mention the coach's-judgement point. Applying one would drop or add a flag the other owner does not accept. The graph and `journey-map.md` are unchanged. The two owners need to agree on one wording. **Applied afterwards:** `bss-financial-advisory` did not object to `bss-service-management`'s wording, and `bss-service-management` applied it to the stage with `bss-financial-advisory`'s US-law clarification (11 December 2026).
2. **`ontologies/technical/knowledge-catalog/contracts/errors.md`, `tech.declined.data-not-allowed-in-sandbox`, P-21: applied.** "needs evidence" now reads "needs evidence for US federal and state law; Canada federal: `tech:rag/research-note-public-data-about-people-california-and-canada`, finding 2" (wording from `tech-team-management.md`).
3. **Decisions files: applied.** A subsection "### Evidence review (11 December 2026)" was added at the end of "## The fifth open register (11 December 2026)" in four files. Recorded answers were not changed.
   - Business Support: 9 rows from `bss-coaching-advice.md` (P-16 narrow; R-12, P-09, P-10, P-11, P-12, P-18, P-18 failed setup, P-20 keep).
   - Technical: 8 rows from `pt-product-ontology.md` (P-78 and P-21 narrow; P-69, P-71, P-72, P-74, P-24, P-27/P-28/P-29 keep).
   - Product Team: 1 row from `mgmt-team-management.md` (P-27 keep).
   - Management: 2 rows from `mgmt-team-management.md` (P-27, P-29 keep).
   - No other review reports decisions-file rows. `mgmt-strategy-governance.md` and `pt-product-evolution.md` say only that the decisions files were not edited.
4. Checks after the edits: `validate_graphs.py` 0 errors, 0 warnings; `generate_capability_maps.py` then `--check` up to date; `validate_catalog.py` 0 errors.

## For The Board

- P-72, one-year federal minimum if talent feedback is used in a decision about a person (29 CFR 1602.14 would make "within 12 months" too short): `bss-data-management-security.md`, `tech-talent-development.md`.
- P-53, Canadian regulator guidance lists destroying copies and backups as a disposal method, while P-53 lets backups expire normally: `bss-data-management-security.md`. Also `pt-product-evolution.md`: no federal rule found on backups expiring, vendor confirmation or disposal record as proof.
- P-21, California excludes some publicly available information from personal information, so Durion's sandbox rule is stricter than California (not a conflict; search summary only): `bss-data-management-security.md`, `tech-experimentation-innovation.md`, `tech-team-management.md`.
- P-16, the Canada federal finding that removing names, phone numbers and emails did not show data was anonymised, set against P-16's reliance on the coach's judgement: `bss-coaching-advice.md`, `bss-service-management.md`. The two owners' graph wordings differ (see above): `bss-service-management.md`, `bss-financial-advisory.md`.
- Delaware as fallback state for an unknown payer in `record-suspense-money-return` (the operation currently stops with `mgmt.undecided.unclaimed-property-state-not-known`; finding 1 is a paraphrase, check wording first): `mgmt-finance-investor-relations.md`.
- `tech-talent-development` used `mgmt:rag/research-note-record-retention-legal-hold-sanctions`, which `EVIDENCE-PASS.md` does not list for these rows, and narrowed P-74 and P-29 on it: `tech-talent-development.md`.
- `www.canada.ca` is not on bss-legal's allow-list and is a candidate; the open question is whether its terms restrict commercial reproduction of statute text: `bss-legal.md`.
- P-ids repeat across registers, so the P-ids in `EVIDENCE-PASS.md` section 6 can point to a different row (for example P-18, P-26, P-33, P-42, P-21, and P-06 in section 6 is mgmt4-066, not the risk appetite row mgmt5-046): `pt-customer-experience.md`, `pt-product-development.md`, `tech-experimentation-innovation.md`, `mgmt-risk-compliance.md`.
- pt5-090 now has a stated question (contract open question 8 of subscription order handling, P-34 to P-36) and is ready to go to the research librarian; `EVIDENCE-PASS.md` section 5 and `LEFT-OPEN-5.md` D-37 still say it has none: `pt-go-to-market.md`.
- Stale sentences owners left because the brief says to leave kept flags: `controller-fraud-outside-investigation` and the related capability still say no research on duties to report is in the RAG (the sanctions note now covers the topic with a carried finding): `mgmt-risk-compliance.md`. `placed-person-admission` capability line 60 says the evidence "is not yet in the RAG" (a carried US federal finding now is): `tech-team-management.md`. `graduate-intake`/learning-effectiveness-review open question 9 still says figures are "needs evidence": `tech-talent-development.md`.
- Research notes still mark findings as carried [C] that owners read again on 11 December 2026 (the two P-11 notes and the IP note); the notes belong to the steward and were not edited: `bss-legal.md`.
- `FILES.md` lists decisions files and `errors.md` for agents while `BRIEF.md` forbids editing them; the owners left those results unapplied: `bss-coaching-advice.md`, `pt-product-ontology.md`, `tech-team-management.md`, `mgmt-team-management.md`.
- Possible wrong ownership: the Technical decisions-file flags belong to Technical agents, not `pt-product-ontology`: `pt-product-ontology.md`. The P-58 flag in the decisions files names `pt-finance` as owner: `mgmt-strategy-governance.md`.
- P-57 in `pt-product-ontology`'s capability entry should match `pt-customer-experience`'s result for `customer-discovery-research` (narrowed there): `pt-product-ontology.md`, `pt-customer-experience.md`.
- To clear the kept flags: research on conflicts of interest under Delaware law (`delcode.delaware.gov` is allow-listed) and on risk-appetite scales (`mgmt-strategy-governance.md`); state-law research for the P-27/P-29 TMLU flags, parked under E-03 (`mgmt-team-management.md`, `bss-team-management.md`); outside-investigator standards and fraud duties to report (`mgmt-risk-compliance.md`).
- pt5-089 (survey law) has no research note; `bss:rag/research-note-marketing-and-consent` may bear on CASL but section 6 does not name it: `pt-customer-experience.md`.
