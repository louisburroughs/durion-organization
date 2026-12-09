---
id: mgmt:domain-model/review/survey-knock-on/conflicts/apply/stage2-business-support
status: draft
owner: Management Team (Governance)
---

# Stage 2: knowledge steward, Business Support (conflict decisions of 9 December 2026)

Source of every change: `../OUTCOME.md`. Paths are under `ontologies/business-support/`. No generator was run. Source lines were added to the entries changed in this pass.

| Notes file | Conflict | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| bss-coaching-advice | 3 | Graph | Edge `mediation-suitability-screening` `precedes` `escalation-process-history` | Applied (`knowledge-graph/graph.yaml`, marked proposed) |
| bss-coaching-advice | 3 | Error codes | Retire `bss.undecided.suitability-check-record` | Applied: no file outside `errors.md` used it; row removed |
| bss-coaching-advice | 20 | Error codes | Reword `bss.undecided.tmlu-negotiation-without-agreement` to "agreed by those affected" | Applied (`contracts/errors.md`) |
| bss-coaching-advice | 3 | Domain map | "What is shared on escalation?" carries the suitability-check fact | Applied (`domain-models/domain-map.md`, existing row extended) |
| bss-coaching-advice | 20 | Other domains' files | `bss-team-management` `tmlu-record-keeping` entry, specification, contract | Applied (entry, specification, contract; code name `bss.declined.own-consensus-not-reached` unchanged) |
| bss-coaching-advice | 20 | Other domains' files | `tech-team-management` Technical entries | Not applied: Technical Team's folder |
| bss-coaching-advice | 3, 4 | Other domains' files | `mgmt-strategy-governance` entries | Not applied: Management's folder |
| bss-data-management-security | 1 | Graph | Do not draw `mgmt:capability/offboarding` `triggers` `access-revocation` | Already done: no such edge in the Business Support graph (Management's graph is the Management steward's) |
| bss-data-management-security | 1 | Graph | Reword `access-revocation` `relates_to` Employment & separation "source of leaver signals" | Already done: the only such edge goes to Workplace technology & support and reads "joiner and leaver setup triggers revocation"; none to Employment & separation |
| bss-data-management-security | 2 | Other domains' files | `bss-team-management` member departure handover entry | Applied (entry, contract guarantee 9 and open question 4, specification scenario retitled and reworded): handover planned first, revocation at effect, unfinished handover continues from preserved records and custody |
| bss-data-management-security | 1, 2, 25 | Other domains' files | Management entries (HR, Shared operations), leaver journey stage order | Not applied: Management's files; stage order is the cartographer's and Management's |
| bss-data-management-security | 24 | Other domains' files | Product Team entries naming the research repository | Not applied: Product Team's folder |
| bss-data-management-security | 1 | Context map | Widen the joiner row | Not applied here: cartographer's |
| bss-financial-advisory | 5, 6 | Other domains' files | Spend report arrives from the team; budget in the books | Already done: `budget-planning-advice` ("Ends when") and `expense-advice` (entry, contract) say it |
| bss-financial-advisory | 6 | Context map | Redraw FA 8 row | Not applied here: cartographer's |
| bss-legal | 10 | Graph | `pt:contract-signature-routing` `requires` `bss:signature-routing` (and outside-service-contracting) | Not applied: Product Team graph |
| bss-legal | 10 | Graph | `bss:signature-routing` `requires` `mgmt:signing-authority-register` | Already done (edge present) |
| bss-legal | 10 / pt-go-to-market | Graph | Remove `bss:capability/signature-routing` `precedes` `pt:capability/contract-signature-routing` | Applied (`graph.yaml`) |
| bss-legal | 11 | Error codes | Retire `mgmt.undecided.ip-record-holder` | Not applied: Management vocabulary |
| bss-legal | 13 | Error codes | `bss.undecided.legal-change-to-mandatory-change`: retire or reword | Applied as reword (the contract and tool design still use the code, so it is not retired); meaning now states Compliance declares and Shared services management publishes |
| bss-legal | 13 | Error codes | Reword `bss.not-permitted.mandatory-change-declared-in-shared-services-management` | Applied (`contracts/errors.md`) |
| bss-legal | 13 | Domain map | Legal 14: Shared services management publishes, tracks, takes later-date requests | Not applied: the domain map holds no Legal 14 text to correct, and Decisions from review rows already added are not changed; the decision is in the entries and contracts the Legal agent changed |
| bss-legal | 10-13 | Other domains' files | Management, Product Team entries | Not applied: other teams' folders |
| mgmt-risk-compliance | 13 | Other domains' files | `bss-legal`: keep "Compliance declares", Compliance does not publish | Already done (`legal-awareness-training`, `legal-obligation-tracking`) |
| mgmt-shared-operations | 12 | Other domains' files | `signature-routing` contract: "for vendors, the results Procurement records"; open question 10 | Already done (guarantee 11, scenario, open question 10 partly closed; scope and producer stay open) |
| mgmt-finance-investor-relations | 26 | Other domains' files | `bss-legal` outside counsel engagement entry "supports the terms of the engagement" | Not applied: names no exact change, and the wording of conflict 26 gives Legal none; "which F&IR subdomain instructs" stays open |
| mgmt-human-resources | 23 | Other domains' files | `bss-people-enablement` PE 17 wording | Not applied: bss-people-enablement found the entries already say it; the notes name no Business Support file |
| pt-go-to-market | 10 | Other domains' files | Role `bss:role/delegated-contract-signatory` "still shows the old signer" | Not applied: its description (signs within delegated limits; passes the rest on) names no old signer; no exact change given |
| pt-go-to-market, mgmt-strategy-governance | 3, 4, 10, 11 | Other domains' files | Coaching, signature-routing and IP record wording in Business Support files | Already done (checked in the entries changed by the owning agents) |
| pt-go-to-market, pt-product-development | 24 | Other domains' files | Retention for usability material under the schedule | Already done (`retention-schedule-management`) |
| bss-procurement-advisory | 3 | Other domains' files | Decisions rows (Procurement Advisory other 11, Financial Advisory other 17) | Not applied: Decisions rows already recorded are not changed |
| bss-procurement-advisory, mgmt-shared-operations | 22 | Other domains' files | Verb on Procurement's step | Not applied: stays open in OUTCOME.md |
| bss-people-enablement, bss-service-management | 23, 10 | all sections | Nothing for Business Support, or already carried in the agent's own pass | Already done |
| tech-team-management | 20 | Error codes | `bss.undecided.tmlu-negotiation-without-agreement` reads "agreed by those affected" | Applied (same row as above) |

## Counts

| Section | Applied | Already done | Not applied |
| --- | --- | --- | --- |
| Graph changes | 2 | 3 | 1 (Product Team graph) |
| Error codes | 4 (3 rows reworded, 1 retired; tech row counted once) | 0 | 1 (Management vocabulary) |
| Domain map | 1 | 0 | 1 |
| Other domains' files (Business Support files) | 2 (handover; TMLU record keeping) | 8 | 7 |

## Check errors left in Business Support files

- `validate_graphs.py`: 0 errors, 0 warnings.
- `validate_catalog.py`: 0 errors. `validate_tools.py`: 0 errors.
- `generate_catalog_index.py --check` reports `knowledge-catalog/specifications/index.md` stale (not regenerated: no generator is run in this pass). I did not trace whether my specification edits or the earlier pass caused it.
- Leftover, not an error: the retired code `bss.undecided.suitability-check-record` is not cited anywhere; the competency questions still cite `bss.undecided.tmlu-negotiation-without-agreement` (it stays defined).
