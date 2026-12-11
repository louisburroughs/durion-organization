# Third open register, apply step 1: Risk & Compliance (`mgmt-risk-compliance`)

All changes are `status: draft`. No figure was added where the decisions give none. No graph, `errors.md`, context map or generated file was edited. Paths below are relative to `ontologies/management/` unless stated otherwise.

## Changed

**Emergency declaration and coordination (P-23, R-15, pt3-037)**
- `knowledge-catalog/capabilities/emergency-declaration-and-coordination.md`: source added. R-15 written in: the Continuity and emergency coordinator declares and closes the emergency, the Enterprise risk officer contributes, and binding decisions stay with the CEO or the CTO. P-23 added as an exception: an emergency decision lapses when the emergency is closed, and only irreversible outside commitments and the records outlast it. Note on the closure event. Open questions 1 and 4 updated.
- `knowledge-catalog/contracts/emergency-declaration-and-coordination.md`: inputs (R-15, P-23); the closure output names the event `mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team`; new guarantee 13 (P-23); the `mgmt.undecided.emergency-binding-decision-scope` row narrowed to "during the emergency, within what a team decides for itself"; new row for `mgmt.not-permitted.emergency-decision-beyond-closure`; open questions 1 and 4.
- `knowledge-catalog/specifications/emergency-declaration-and-coordination.feature`: new scenario "Only irreversible outside commitments and the records outlast the closure"; header updated.
- `tools/operations/emergency-declaration-and-coordination.yaml`: `record-binding-decision` gains the new code; `record-emergency-closure` gains an output to `pt:subdomain/consensus-decisions-escalation` and guarantees [9, 13]; new `emits` event `emergency-closed-for-product-team`; R-15 notes added.
- `knowledge-catalog/contracts/enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md`: the closure row names the event and its consumers (`pt:operation/emergency-referral-and-response/record-management-answer`, `pt:operation/incident-intake-and-reporting/issue-emergency-message`); the scope row narrowed; a beyond-closure row added; open question 4.

**Disputes and settlement authority (P-24, R-18)**
- `knowledge-catalog/capabilities/dispute-settlement-and-resolution.md` and `knowledge-catalog/contracts/dispute-settlement-and-resolution.md`: P-24 written in. The lead decides inside the delegated limit. The board decides when the amount is above the material figure, or when the matter admits wrongdoing publicly, involves criminal or regulator action, restricts a product, or involves a founder or a board member. The CEO decides everything in between. No figures are given. The role is renamed "Disputes and claims lead" (id kept). Guarantee 6 extended; a material-matter output added; `mgmt.undecided.settlement-decision-authority` narrowed to "the figures have no value".
- `knowledge-catalog/specifications/dispute-settlement-and-resolution.feature`: new Scenario Outline "A matter meeting a test of materiality goes to the board whatever its amount".
- `tools/operations/dispute-settlement-and-resolution.yaml`, `tools/operations/supplier-claim-pursuit.yaml`: notes updated (P-24, R-18).
- `knowledge-catalog/capabilities/defence-direction.md`: open question 1 updated (P-24).

**Fraud implicating the controller (P-21, mgmt3-016)**
- `knowledge-catalog/capabilities/controller-fraud-outside-investigation.md`: P-21's three tests (the investigator is independent, competent and bound, and shows evidence of each) added under Exceptions; open questions 1 and 4 (the E-07 research note is pending).
- `knowledge-catalog/contracts/controller-fraud-outside-investigation.md`: new input "The investigator's signed declaration"; precondition 6; guarantee 13; new row for `mgmt.declined.outside-investigator-not-qualified`; the "What to preserve" output names the event `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named` and the new contract.
- `knowledge-catalog/specifications/controller-fraud-outside-investigation.feature`: new Scenario Outline "Only an investigator that is independent, competent and bound is instructed".
- `tools/operations/controller-fraud-outside-investigation.yaml`: `issue-investigator-instruction` preconditions [1, 2, 5, 6], guarantee 13, the new code and input; a new `events` block emitting `records-to-preserve-named` (counterpart `mgmt:subdomain/accounting-financial-reporting`).
- **New** `knowledge-catalog/contracts/compliance-to-accounting-financial-reporting-records-to-preserve.md`: a cross-domain contract from Compliance to Accounting & financial reporting, consumed by `mgmt:operation/finance-system-configuration/record-preservation-instruction`. Open question 1 notes the R-27 collision.

**Risk appetite (P-22)**
- P-22 written in: appetite is set per category, six categories, each with a plain sentence, a level (averse, cautious or open) and up to two measurable tolerances. Which six categories is not recorded. Files: `knowledge-catalog/capabilities/risk-appetite-reporting.md`, `knowledge-catalog/contracts/risk-appetite-reporting.md`, `knowledge-catalog/contracts/enterprise-risk-to-governance-risk-appetite-reporting.md`, `knowledge-catalog/contracts/risk-assessment-and-treatment.md`, `tools/operations/risk-appetite-reporting.yaml`, `tools/operations/risk-assessment-and-treatment.yaml`.

**Enterprise risk register (P-32, P-15, mgmt3-028, mgmt3-051, bss3-044)**
- `knowledge-catalog/contracts/enterprise-risk-register.md`: team-report input (P-32 content, quarterly, within 15 working days; senders under R-26, R-34 and R-30); reminder output and a "not reported" mark; guarantee 13; Related row `financial-fraud-investigation precedes enterprise-risk-register` (mgmt3-028, branch main); open questions 3 and 7 (P-15: fewer than 5).
- `knowledge-catalog/specifications/enterprise-risk-register.feature`: new scenario "A team report that does not come is marked not reported and blocks nothing".
- `knowledge-catalog/capabilities/enterprise-risk-register.md`: P-32, P-15, mgmt3-051 and mgmt3-028; open questions 3 and 6.
- `tools/operations/enterprise-risk-register.yaml`: team-report note, guarantee 13; new operation `mgmt:operation/enterprise-risk-register/record-team-report-overdue` (a Proposal), with permission `mgmt:permission/enterprise-risk-register/record-team-report-overdue`.
- **New** `knowledge-catalog/contracts/enterprise-risk-to-bss-project-management-team-risk-report.md` (bss3-044): `bss:subdomain/project-management` to `mgmt:subdomain/enterprise-risk`. The event `bss:event/team-risk-reporting/team-risk-report-approved` is a Proposal and needs agreement from `bss-team-management`.

**Insurance and conditions of employment (mgmt3-027, mgmt3-050)**
- `knowledge-catalog/contracts/insurance-programme-management.md`, `knowledge-catalog/contracts/risk-assessment-and-treatment.md`: Related rows `precedes` Conditions of employment publication, with a condition.
- `tools/operations/insurance-programme-management.yaml`, `tools/operations/risk-assessment-and-treatment.yaml`: open questions record that both emit `mgmt:event/conditions-of-employment-publication/condition-required-by-insurer-or-risk-position`.

**Claims intake and supplier claims (mgmt3-043, mgmt3-044)**
- `knowledge-catalog/contracts/lawsuit-and-claim-intake.md`, `knowledge-catalog/capabilities/lawsuit-and-claim-intake.md`, `tools/operations/lawsuit-and-claim-intake.yaml`: `mgmt.undecided.served-papers-handover-not-agreed` removed (mgmt3-043: Governance hands served papers to Disputes & claims on the day they are received); `mgmt.undecided.vendor-issue-to-claim-handover` kept, with narrower wording (mgmt3-044); new open question 8.
- `knowledge-catalog/specifications/lawsuit-and-claim-intake.feature`: new scenario "Served papers reach Disputes & claims from Governance on the day received".
- `knowledge-catalog/contracts/supplier-claim-pursuit.md`, `knowledge-catalog/capabilities/supplier-claim-pursuit.md`, `tools/operations/supplier-claim-pursuit.yaml`: mgmt3-044 (`record-pursuit-decision` gains the vendor-issue code); P-24; `claim-pursuit-decision-authority` narrowed to "the figures have no value".

**Other items**
- `knowledge-catalog/contracts/continuity-plan-exercising.md`: wording of the continuity code row narrowed to match `errors.md` (mgmt3-046).
- `tools/operations/defence-direction.yaml`: open question that Q-050 has no event and no consumer (mgmt3-048).
- `knowledge-catalog/contracts/regulatory-filings-and-inspections.md`: the `parallel_with` Offering filings row removed; introduction and open question 1 reworded (mgmt3-052 b, A12).
- `knowledge-catalog/capabilities/sanctions-and-export-screening.md`: notes on mgmt3-055 and P-11; open question on E-07 and mgmt3-114.
- Checked: `knowledge-catalog/contracts/compliance-to-product-engineering-trade-compliance-programme-and-screening.md` is already `status: retired` (mgmt3-053). Nothing to do.
- E-0 to E-3 (the escalation path): none of my files describes team escalation in other words. Nothing to change.

## Graph changes needed

- **R-18:** relabel `mgmt:role/disputes-and-claims-coordinator` to "Disputes and claims lead" (keep the id).
- **mgmt3-027:** add `mgmt:capability/insurance-programme-management` `precedes` `mgmt:capability/conditions-of-employment-publication`, and `mgmt:capability/risk-assessment-and-treatment` `precedes` `mgmt:capability/conditions-of-employment-publication`. Both carry the condition "when an insurer or the risk position requires a condition".
- **mgmt3-028:** add `mgmt:capability/financial-fraud-investigation` `precedes` `mgmt:capability/enterprise-risk-register`, with a basis, a note and `branch: main`.
- **mgmt3-025:** remove the `uses` edge from `mgmt:journey/mgmt-key-person-dependency` to `mgmt:capability/aggregate-people-risk-reporting` at stage 5, and reword the stage outcome. Stage 5 keeps `team-risk-reporting`.
- **mgmt3-030:** in `mgmt:journey/vendor-performance-issue` stage 4, add `uses` edges to `mgmt:capability/corporate-vendor-management` and `mgmt:capability/shared-vendor-contract-ownership`; add `mgmt:role/corporate-buyer` to the stage's roles (today the only role is `mgmt:role/disputes-and-claims-coordinator`); keep the gap.
- **mgmt3-033:** add `relates_to` from `mgmt:capability/shared-vendor-contract-ownership` to `mgmt:subdomain/disputes-claims` if it is missing. `corporate-vendor-management` already has this edge.
- **R-07:** in `mgmt:journey/lawsuit-defence` stage 6, add `bss:role/regulatory-advisor` as the accountable Legal role. `bss:role/contract-counsel` stays a contributor only where the claim concerns a contract. The gaps in stages 6 and 7 are now answered by P-24 and can be reworded.
- **New event ids** (no graph node, but recorded here for the tool check): `mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team`, `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named`, and `bss:event/team-risk-reporting/team-risk-report-approved` (a Proposal).
- **New contracts as `Document` nodes**, if contracts are graphed: `compliance-to-accounting-financial-reporting-records-to-preserve` and `enterprise-risk-to-bss-project-management-team-risk-report`.
- **No new roles.** R-15 (Continuity and emergency coordinator) already exists.

## Error codes needed

- **Retire** `mgmt.undecided.served-papers-handover-not-agreed` (mgmt3-043). My files no longer cite it. The `errors.md` row still names Governance's `corporate-records-keeping` Outputs, so retire it only after Governance removes that citation (rule 12).
- **Narrow** `mgmt.undecided.vendor-issue-to-claim-handover` (mgmt3-044) to the hand-over from Procurement's vendor issue to a claim, which is still not agreed. `lawsuit-and-claim-intake` and `supplier-claim-pursuit` raise it, and `domain-models/competency-questions.md` (line 2319 and others) still cites it.
- **Narrow** `mgmt.undecided.emergency-binding-decision-scope` to "during the emergency, within what a team decides for itself" (P-23). Product Team and Technical Team contracts and tool designs also cite it.
- **Narrow** `mgmt.undecided.settlement-decision-authority` and `mgmt.undecided.claim-pursuit-decision-authority` to "the delegated limit and the material figure have no value yet" (P-24).
- **Add** `mgmt.not-permitted.emergency-decision-beyond-closure`: an emergency decision is used or relied on after the emergency is closed, and it is neither an irreversible outside commitment nor a record (P-23).
- **Add** `mgmt.declined.outside-investigator-not-qualified`: the proposed outside investigator does not show evidence that it is independent, competent and bound (P-21).
- The continuity code (mgmt3-046) is already narrowed in `errors.md`. Nothing more to do.

## Context-map links implied

- **mgmt3-043:** Governance to Disputes & claims, Management Team map, label "Served papers, on the day received". Add it if no row carries it yet.
- **bss3-044:** Business Support Project management to Management Enterprise risk, label "Team risk report (quarterly)". It goes in both maps: Business Support's `context-map.md` and Management's team table.
- Records to preserve, Compliance to Accounting & financial reporting: the existing Management row (row 87) already carries it. No new row.
- Emergency closure, Enterprise risk to the Product Team's Consensus decisions & escalation: covered by the existing cross-domain contract and link. If the row's label lists what crosses, add "emergency closed" to it in both teams' maps.

## Other domains' files

- `mgmt-finance-investor-relations`: in `tools/operations/finance-system-configuration.yaml`, operation `record-preservation-instruction`, add a `consumes` entry for `mgmt:event/controller-fraud-outside-investigation/records-to-preserve-named` (contract `compliance-to-accounting-financial-reporting-records-to-preserve`).
- `bss-team-management` (Business Support): in the `team-risk-reporting` contract and tool design, open questions 1 and 7, adopt or replace the event id `bss:event/team-risk-reporting/team-risk-report-approved` and the P-32 cycle (quarterly, within 15 working days).
- Product Team (`pt-management` / `pt-product-development`): in `ontologies/product-team/tools/operations/emergency-referral-and-response.yaml` (`record-management-answer`) and `incident-intake-and-reporting.yaml` (`issue-emergency-message`), add `consumes` of `mgmt:event/emergency-declaration-and-coordination/emergency-closed-for-product-team`.
- Product Team and Technical Team contracts and tools that cite `mgmt.undecided.emergency-binding-decision-scope`: bring their wording in line with the narrowed meaning.
- `mgmt-strategy-governance`: the `risk-appetite-setting` entry and contract should take P-22's form (six categories, each with a sentence, a level and tolerances). The `corporate-records-keeping` Outputs row should drop the served-papers code and name the same-day hand-over to Disputes & claims (mgmt3-043).
- `mgmt-team-management`: the Management `team-risk-reporting` entry, contract and tool should take P-32's cycle and content.
- Product Team steward (pt3-047): the codes for delivery-risk content and agent-risk report content may now retire, since P-32 sets the content.
- `mgmt-shared-operations` (Procurement): in `corporate-vendor-management` and `shared-vendor-contract-ownership`, stage 4 of the vendor performance issue journey (mgmt3-030) and the narrowed vendor-issue hand-over code.

## Collisions with points to confirm

- **R-27 against Risk & Compliance 10, mgmt2-034, confirmation 5 and Q-028:** on the route where the controller is implicated, Accounting "may be implicated" in every case. If the Records manager places the hold, the receiver of the new records-to-preserve contract changes from Accounting & financial reporting to the Records manager's subdomain. I kept Accounting as the receiver and noted the collision in the contract's open question 1.
- **E-2 against P-24 and the reserved matters:** none of my files is changed by it, but P-24's board tests should match the board's reserved-matters list once that list exists.
- **mgmt3-054, options A and B:** neither was chosen, so I changed nothing. My preference is A.
- **bss3-039:** the receiving Compliance capability is not named, so I changed nothing.
- **mgmt3-063:** the Compliance check is a pending record only. Nothing changed.
- **mgmt3-064, option A:** consistent with my files.

## Open points

- Which six risk-appetite categories P-22 uses: not recorded.
- The P-24 figures (the delegated limit and the material figure): not given.
- How Compliance chooses the outside investigator (P-21 sets the tests, not the method).
- Which code applies to a second team risk report in the same quarter: none named.
- The event that carries risk insight back to teams: none named.
- mgmt3-021: my competency questions were not retested.
- mgmt3-023: the generated permission descriptions still marked TODO were not written.
- E-07: the research notes (outside-investigator standards, trade compliance, mgmt3-114) were not added. The files that depend on them say so.
- Some files changed for P-22 do not yet list the third open register in their front-matter `sources`.
- None of the checks was run. `generate_tools.py` must be run for the new operation and permission, then `validate_catalog.py`, `validate_tools.py` and `generate_catalog_index.py` for the two new contracts.
