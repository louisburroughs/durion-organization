---
id: mgmt:domain-model/review/open-register-2/apply/stage2-business-support
status: draft
owner: Business Support Team (knowledge steward)
---

# Stage 2, Business Support steward: what was applied

Scope: `ontologies/business-support/` only, plus this file. No generator was run (`generate_tools.py`, `generate_catalog_index.py`, `generate_capability_maps.py` and `generate_agents.py` are left to the main session). The Decisions-from-review rows were not changed. No file touched says "Governance team". Rows that touch another team's files (Management, Product Team and Technical graphs, context maps, errors files) are not Business Support rows and are not listed, except where a notes file asks for a Business Support change.

A row with "(x n)" stands for n rows of the notes file and counts n.

| Notes file | Item | Section | Row (short) | Applied / already done / not applied: reason |
| --- | --- | --- | --- | --- |
| bss-coaching-advice | bss2-001 | Graph | `bss:journey/new-member-onboarding`: insert stage 3 "Identification of the needs the member's TMLU must cover" | Applied |
| bss-coaching-advice | bss2-001 | Graph | Same journey: `uses` edges renumbered (allocation and consensus-decision-making to 4; negotiation, record keeping and commitment-negotiation support to 5; matching and team work planning to 6; needs identification stays 3) | Applied |
| bss-coaching-advice | bss2-001 | Graph | Edge `new-member-onboarding` precedes `tmlu-negotiation`: note "stage 4" to "stage 5" | Applied |
| bss-coaching-advice | bss2-001 | Graph | Edge `tmlu-needs-identification` precedes `tmlu-negotiation`: note reworded | Applied |
| bss-coaching-advice | mgmt2-065 | Graph | Management graph, `termination-tmlu-custody` stage 2 gap | Not applied: Management graph, the Management steward's |
| bss-coaching-advice | bss2-010 | Error codes | Retire 10 `bss.undecided.*` codes (individual-coaching-fact-told-to-team, conflict-coaching-without-every-person, individual-coaching-asked-for-someone-else, tmlu-facilitation-of-own-team, consensus-facilitation-of-own-team, tmlu-procedure-unusual-case, walk-cadence, tmlu-negotiation-without-agreement, outside-coaching-buyer-and-budget, outside-coaching-for-capacity-shortfall) (x 10) | Applied: grep found no contract, tool design, specification or entry of any team that still uses them; each row kept, marked retired, with its deciding record and replacement |
| bss-coaching-advice | bss2-006 | Error codes | Three codes already retired; "Raised by" no longer names the deleted `tmlu-commitment-mediation` contract (x 3) | Applied |
| bss-coaching-advice | bss2-006 | Error codes | `bss.undecided.tmlu-commitment-coaching-for-team-without-link`: not retirable, "Raised by" re-pointed to `bss:catalog/contract/tmlu-review` | Applied |
| bss-coaching-advice | bss2-001 | Other domains' files | `errors.md` rows citing old stage numbers (allocation at stage 4; planning against onboarding both in stage 6); glossary "First responsibilities" stage 4 | Applied |
| bss-coaching-advice | bss2-001 | Other domains' files | Catalog files of `bss-team-management` (allocation 4, negotiation and recording 5, work plan 6) | Already done: the owning agent renumbered them (checked) |
| bss-coaching-advice | bss2-001 | Other domains' files | `domain-models/journey-map.md` (generated from the graph) | Not applied: generated file; needs `generate_capability_maps.py` |
| bss-coaching-advice | bss2-001 | Other domains' files | `reviews/new-member-onboarding.md` and other older review notes citing old stage numbers | Not applied: older review notes are not rewritten (CLAUDE.md known gaps); no exact change named |
| bss-coaching-advice | bss2-001 | Other domains' files | `competency-questions.md` rows citing stages 3 to 5 of the journey (`bss-onboarding-coaching-01` to `-05`) | Applied: each flagged "Retest" with the new numbering (retest itself not done) |
| bss-coaching-advice | bss2-010 | Open points | Competency questions citing the retired codes flagged for retest | Applied (see the competency-question row below) |
| bss-coaching-advice | bss2-002 | Other domains' files | Run `generate_tools.py` for three new operations | Not applied: no generator by instruction |
| bss-coaching-advice | bss2-006 | Other domains' files | Whether `bss.undecided.tmlu-commitment-coaching-for-team-without-link` is settled (`bss-team-management`) | Not applied: the owner's decision; the code is still cited by `tmlu-review` |
| bss-coaching-advice | bss2-010 | Open points | `bss.undecided.consensus-facilitation-for-team-without-link` still cited | Not applied: no item of this register names it; still used by a contract and a tool design |
| bss-data-management-security | bss2-011 | Graph | `bss:capability/data-catalog-maintenance`: `mode_secondary` to `[deterministic, ai-led-human-approved]` | Applied |
| bss-data-management-security | tech2-063 | Graph | `bss:journey/vulnerability-remediation` stage 5 gap reworded; `hands_to` kept; no `branches` | Applied |
| bss-data-management-security | pt2-001 | Graph | Remove edge `bss:capability/breach-notification` precedes `pt:capability/support-request-handling` | Applied |
| bss-data-management-security | pt2-001 | Graph | Add `pt:capability/customer-breach-notice-delivery` requires `bss:capability/breach-notification` | Not applied: Product Team graph, the Product Team steward's |
| bss-data-management-security | bss2-017 | Error codes | Retire `bss.undecided.breach-notice-approval-and-delivery` | Applied: grep found no user |
| bss-data-management-security | bss2-011 | Error codes | Reword `bss.not-ready.data-catalog-change-not-approved` | Applied |
| bss-data-management-security | bss2-003 | Domain map | Last Decisions-from-review row ("knock-on effects not yet carried through") | Not applied: a Decisions row; the register gives it to the main session |
| bss-data-management-security | bss2-060 | Other domains' files | Agreement recorded in `work-to-commitment-matching` entry and contract, `tmlu-record-keeping` contract and `read-commitment-facts` note | Already done: `bss-team-management` wrote it (checked) |
| bss-data-management-security | pt2-019 | Context-map links | Widen the "breach decision for customers" row to two-way | Not applied: context map, the cartographer's |
| tech-knowledge-engineering | tech2-063 | Graph | Same gap rewording for `bss:journey/vulnerability-remediation` | Already done (once, with the row above) |
| tech-knowledge-engineering | tech2-052 | Other domains' files | `data-catalog-maintenance` contract and tool design: stop citing `bss.undecided.data-catalog-format` where it stands for a storage format | Not applied: `bss-data-management-security` deliberately keeps it cited by this capability contract only (the catalog's own format stays open); the owners differ and no exact change is named. Point to confirm |
| tech-knowledge-engineering | tech2-051 | Other domains' files | `data-catalog-maintenance.yaml`: emit `data-asset-retired`, consume `alignment-difference-listed` | Not applied: the row says which operations carry them is Business Support's to name; not named, so a choice. Tool check still warns that nobody emits `bss:event/data-catalog-maintenance/data-asset-retired` |
| bss-financial-advisory | bss2-018 | Graph | Add `bss:journey/profit-participation-calculation` uses `mgmt:capability/calculated-allocation-confirmation`, stage 4 | Applied |
| bss-financial-advisory | bss2-018 | Graph | Remove stage 4 gap of the same journey | Applied |
| bss-financial-advisory | bss2-018 | Graph | Add `bss:capability/profit-participation-calculation` requires `mgmt:capability/calculated-allocation-confirmation` | Applied (the validator found no cycle) |
| mgmt-finance-investor-relations | bss2-018 | Graph | Same three Business Support rows | Already done (once, with the rows above) |
| bss-financial-advisory | bss2-018, mgmt2-007 | Graph | Management graph rows (remove `relates_to`; add `uses` to `budget-planning-advice`) | Not applied: Management graph |
| bss-financial-advisory | bss2-023 | Error codes | Retire `bss.undecided.no-fitting-alternative` and `bss.undecided.funding-beyond-budget-route` (x 2) | Applied: only "replaced by" narrative remains in the contract and tool design, no error row or `errors:` entry uses them. Point to confirm: the second rests on the clause that the funding route covers an alternative needing more funding as well as the no-fit case |
| bss-financial-advisory | bss2-023 | Error codes | Flag competency questions at lines 405 and 406 for retest | Applied (`bss-initial-budget-03`) |
| bss-financial-advisory | bss2-021 | Context-map links | Reword Product Team row 272 and the "profit rules / allocations" row | Not applied: context maps, the cartographer's |
| bss-legal | bss2-028 | Graph | Add node `bss:contract/contract-support-to-sales-customer-contracts-signed-contract-within-limit` and `documented_by` from `bss:subdomain/contract-support` | Applied |
| bss-legal | pt2-007, pt2-051 | Graph | Product Team graph rows | Not applied: Product Team graph |
| bss-legal | bss2-026 | Error codes | Define `bss.declined.within-limit-signature-declined` | Applied |
| bss-legal | bss2-026, bss2-028 | Other domains' files | Run `generate_tools.py` and `generate_catalog_index.py` | Not applied: no generator |
| bss-legal | bss2-065 | Other domains' files | Propose a realization for `delegated-contract-signing` | Not applied: for the Technical Team's Component sourcing agent |
| bss-legal | bss2-027 | Other domains' files | Set a retention period for the record of a within-limit signing | Not applied: no period is stated anywhere; policy content for Records management & retention |
| bss-legal | bss2-030 | Open points | Rename `bss.declined.financing-documents-not-drafted-in-contract-support` | Not applied: the notes ask a question; a rename is a choice for The Board |
| bss-marketing-analytics-enablement | bss2-035 | Other domains' files | Bring `compliant-path-design` contract and tool design into line once the team-level row is drawn | Not applied: waits on the cartographer's row; retiring `bss.undecided.compliant-path-handover-message` is for `bss-legal` |
| bss-people-enablement | bss2-040 | Error codes | Retire `bss.undecided.training-gap-not-defined` | Applied: only "retired" narrative remains in the contract, entry and tool design (`record-training-gap` has `errors: []`) |
| bss-people-enablement | bss2-047 | Error codes | `bss.not-ready.materials-release-under-revision`: Retry "no", next step, notice not refusal, three raising contracts | Applied |
| bss-people-enablement | bss2-040 | Other domains' files | Glossary "Training gap" replaced with the decided wording | Applied (the lexicon follows when regenerated) |
| tech-talent-development | bss2-042 | Other domains' files | `people-practice-materials-feedback` yaml: consume `tech:event/learning-effectiveness-review/materials-feedback-handed-over`; reword the note and open question that say the contract is not written | Applied (also the contract's "not yet written" sentence) |
| bss-people-enablement | bss2-044 | Other domains' files | Component sourcing proposal for two tool designs | Not applied: for the Technical Team's Component sourcing agent |
| bss-people-enablement | bss2-042 | Context-map links | One row in both maps and `.dot` files | Not applied: cartographer's |
| bss-procurement-advisory | bss2-052 | Graph | `bss:capability/renewal-and-exit-advice`: add `mode_secondary: [deterministic]` | Applied |
| bss-procurement-advisory | bss2-051 | Graph | Add node `bss:contract/vendor-management-to-purchasing-outside-services-vendor-management-advice`, `documented_by` from `bss:subdomain/vendor-management`, four `relates_to` edges | Applied |
| bss-procurement-advisory | bss2-051, bss2-052 | Other domains' files | Run `generate_tools.py` and `generate_catalog_index.py` | Not applied: no generator |
| bss-procurement-advisory | bss2-051 | Other domains' files | `pt-finance`: cite the new contract in `team-vendor-management` | Not applied: Product Team file |
| bss-service-management | bss2-054 | Graph | None (journey unchanged) | Already done |
| bss-service-management | bss2-054 | Other domains' files | `team-capacity-planning.md` and `responsibility-allocation.md` cite `new-service-introduction` "Capacity for the new service" as stage 7 (the notes say "stage 7, not 6"; the graph's seventh stage) (x 2 files, 3 places) | Applied; source line added |
| bss-service-management | bss2-054 | Other domains' files | `errors.md` line 130: publication is stage 8, not 7 | Applied |
| bss-service-management | bss2-054 | Other domains' files | Management `service-agreement-management.md` | Not applied: Management file |
| bss-service-management | bss2-064 | Other domains' files | Retire `pt.undecided.promised-service-levels-to-customer-support-not-agreed` | Not applied: a Product Team code, not Business Support's |
| bss-team-management | pt2-039 | Graph | Edge `consensus-facilitation` precedes `escalation-to-management-team`: basis and note | Applied |
| bss-team-management | pt2-039 | Graph | `bss:journey/unresolved-issue-escalation` outcome | Applied |
| bss-team-management | pt2-039 | Graph | `bss:journey/service-complaint-resolution` stage 4 gap | Applied |
| bss-team-management | bss2-001 | Graph | Notes of six typed edges (`new-member-onboarding` precedes `responsibility-allocation`; `responsibility-allocation` precedes `tmlu-negotiation` and `team-work-planning`; `tmlu-negotiation` precedes `tmlu-record-keeping` and `team-work-planning`; `work-to-commitment-matching` requires `team-work-planning`) (x 6) | Applied |
| bss-team-management | pt2-039 | Error codes | Retire `own-escalation-outcome-for-other-matters`, `own-escalation-procedure-not-defined`, `own-service-complaint-escalation-route` (x 3) | Applied: the contract's error table no longer uses them; only narrative remains |
| bss-team-management | pt2-039 | Error codes | Reword `bss.not-ready.own-consensus-facilitation-not-tried` and `bss.declined.own-escalation-outcome-not-the-teams-decision` (x 2) | Applied |
| bss-team-management | pt2-039 | Domain map | Team Management row "Consensus decisions & escalation": add the outcome and The Board | Applied; `generate_agents.py` not run, so `generate_agents.py --check` will fail until it is |
| bss-team-management | pt2-039 | Context-map links | Reword and widen the escalation row; a row to The Board | Not applied: context map, the cartographer's (the Board row is "listed, not drawn" by the owner) |
| bss-team-management | tech2-017 | Other domains' files | `bss-coaching-advice`: check `tmlu-commitment-negotiation-support` entry, contract, specification state bss-118 for Business Support and Conflict 20 for others | Already done: the owning agent wrote it (checked in its notes) |
| bss-team-management | bss2-005 | Other domains' files | `competency-questions.md` `bss-processimprovement-02`: replace the open walk wording with Team Management 14; remove its Retest line | Applied |
| bss-team-management | bss2-005 | Other domains' files | `bss-first-tmlu-03` and `bss-member-removal-01`: reword Retest to "retest once the code is retired (bss2-007, pt2-008)" (x 2) | Applied |
| bss-team-management | bss2-005 | Other domains' files | `bss-onboarding-coaching-01` to `-05`: retest against new numbering (x 5) | Applied (flagged; the retest itself is not done) |
| bss-team-management | bss2-005 | Other domains' files | The other 9 Retest lines | Not applied: each owner retests its own against its contracts |
| bss-team-management | bss2-005 | Other domains' files | `disagreement-mediation` contract still cites `pt.undecided.resolution-before-removal` | Not applied: for the owner to check; retirement belongs to the Product Team steward (pt2-008) |
| bss-team-management | bss2-058 | Other domains' files | Team Management 18 to 20 to other domains' files (x 3) | Not applied: no exact change named |
| bss-team-management | mgmt2-065 | Open points | Whether mgmt2-065 settles the original TMLU custody for Business Support (`tmlu-record-keeping` open question 7, `bss.undecided.own-original-tmlu-custody`) | Not applied: no Business Support decision records the route; point to confirm |
| (all Business Support notes) | bss2-010, bss2-023, bss2-017, bss2-040, pt2-039 | Error codes | Competency questions that cite a retired code flagged "Retest" (19 questions in `domain-models/competency-questions.md`) | Applied |
| (all Business Support notes) | bss2-061 | Other domains' files | 40 permission descriptions and 44 access-capability labels still TODO in `tools/permissions.yaml` and `access-capabilities.yaml` | Not applied: the owning agents did not write them and no notes row states their meaning |
| (check fix) | pt2-039 | validate_tools | `escalation-to-management-team` contract: guarantee 5 had run into guarantee 4 on one line (`(same decision).5. Nothing...`), so the tool design's guarantee 5 was reported missing | Applied: line split, no wording changed |

## Counts

Applied: 67. Already done: 6. Not applied: 33. (Counted by notes row, a "(x n)" row as n.)

## Points to confirm

- `bss.undecided.funding-beyond-budget-route` was retired on the clause of bss2-023 that the advice names the separate funding request; whether that clause covers only the no-fit case is the owner's point.
- `bss.undecided.data-catalog-format` stays cited by the Business Support data-catalog contract (owner's choice) although FINAL-SET tech2-052 says it is no longer cited on the Technical side.
- The Board is not asked for a rename of `bss.declined.financing-documents-not-drafted-in-contract-support` (bss2-030) unless it wants one.

## Check errors left in Business Support files

- `validate_graphs.py`: 0 errors, 0 warnings (all four graphs).
- `validate_catalog.py`: 0 errors in Business Support files (20 errors remain in Management, Product Team and Technical files: undefined codes and one missing `governed_by` edge; those teams' stewards').
- `validate_tools.py`: 0 content errors in Business Support files. 14 lines remain that clear only when `generate_tools.py` runs: `bss:permission/...` missing from `permissions.yaml` and in no access capability, for the 7 new operations (`breach-notification/record-notice-delivery`, `consensus-facilitation/issue-facilitation-offer`, `data-catalog-maintenance/approve-catalog-change`, `delegated-contract-signing/decline-within-limit-signature`, `delegated-contract-signing/hand-over-to-another-signatory`, `quarterly-tmlu-review-facilitation/request-review-reminders`, `tmlu-procedure-guidance/issue-facilitator-help`). Warnings (events no tool design emits or consumes, TODO descriptions) are as before, plus `bss:event/data-catalog-maintenance/data-asset-retired` (tech2-051, above).
- Left for the generators: `generate_tools.py` (permissions, access capabilities, lexicon incl. the glossary "Training gap"), `generate_catalog_index.py` (two new cross-domain contracts), `generate_capability_maps.py` (journey map: new onboarding stage), `generate_agents.py` (Team Management row in the domain map).
