# Apply 4, step 1: mgmt-human-resources

Domain: Human Resources (Talent acquisition, Talent retention, Organizational well-being, Payroll & benefits, Employment & separation). Sources: `open-register-4/FINAL-SET.md`, `BOARD-ANSWERS.md`, `ROUND-2-OUTCOME.md` (section 6), `CHOICES.md`, `README.md` (W rows). All changes are `status: draft`. No checks were run in this step.

## Changed

All paths under `ontologies/management/`.

**Bonus payout (tech4-044, P-08, mgmt4-046)**
- `knowledge-catalog/contracts/bonus-payout.md`: the input row, precondition 1 and guarantee 1 accept either the team's consensus or a binding Management Team decision recorded by the team's Consensus facilitator (K-03, K-06), for every team. Nothing is paid while neither exists. Guarantee 6 adds the P-08 calendar-day count for a leaver: allocated bonus × days both employed and a member ÷ days in the period. The count starts at the later of period start and joining, and ends at the earlier of period end and the last day of employment or membership. Paid leave counts. The part is paid in the normal run with withholding, and the unpaid rest stays in the team's share. State and Canadian law are not checked (mgmt4-077). Guarantee 9 adds mgmt4-046: a revision goes through the existing `record-bonus-allocations` (no new operation or code). The `not-on-payroll` row cites P-08.
- `tools/operations/bonus-payout.yaml`: `record-bonus-allocations` covers the basis and revisions. Its input fact names the binding Management Team decision. The open note of `issue-bonuses-for-payment` covers the leaver count. Open questions: mgmt4-046 is settled. New entry: the Technical contract for agreed allocations is not written, so there is no events entry for `tech:event/profit-share-allocation/bonus-allocations-agreed`.
- `knowledge-catalog/specifications/bonus-payout.feature`: header updated. The consensus-fails scenario now also needs "no binding decision". Two new scenarios: an allocation set by a binding Management Team decision, and a leaver's calendar-day part.
- `knowledge-catalog/capabilities/bonus-payout.md`: settled bullets added. Open question 12 closed (P-08).

**Withdrawn hire and hire outcomes (mgmt4-045, mgmt4-054)**
- `knowledge-catalog/contracts/employment-agreements.md`: new guarantee 7 closes a withdrawn hire's records as "withdrawn, not used", kept on the P-43 schedule. It mirrors new-hire-intake guarantee 13. New input row from new-hire intake. The `selected-person-withdrew` row is rewritten.
- `tools/operations/employment-agreements.yaml`: new operation `mgmt:operation/employment-agreements/close-withdrawn-hire-records` (guarantee 7, error `mgmt.withdrawn.selected-person-withdrew`, permission `mgmt:permission/employment-agreements/close-withdrawn-hire-records`, caller and approver the employment-and-separation officer, AI agent with a person). The open note of `record-agreement-acceptance` is updated.
- `tools/operations/new-hire-intake.yaml`: three emits entries (hire approved, hire declined on condition, selected person withdrew) under the new contract below. `record-withdrawal` names the new close-out operation.
- `knowledge-catalog/contracts/new-hire-intake.md`: open question 7 settled. Open question 6 points to the new contract.
- NEW `knowledge-catalog/contracts/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes.md`: a cross-domain contract from Talent acquisition to the Management Team's Membership & hiring (receiver `team-hiring-within-procedures` / `hand-over-selected-member`), with the same three events. It carries the existing context-map row (Talent acquisition → Membership & hiring).

**Small groups in aggregate reporting (mgmt4-047, mgmt4-048, P-15)**
- `contracts/engagement-measurement.md`, `.yaml`, `.feature` and capability entry: new guarantee 8. A group of fewer than 5 is merged or withheld, and the reason goes to Enterprise risk. `mgmt.undecided.engagement-signal-aggregation-level` is replaced by `mgmt.not-permitted.fact-identifies-a-person`. New scenario.
- `contracts/exit-feedback-collection.md`, `.yaml` (`hand-over-aggregate-signal`), `.feature` and capability entry: new guarantee 10. Exit feedback is merged across periods or teams until there are 5 people, else withheld. `mgmt.undecided.exit-feedback-aggregation` is replaced by `fact-identifies-a-person`. New scenario.
- `contracts/aggregate-people-risk-reporting.md`, `.yaml`, `.feature` (two new scenarios) and capability entry: new guarantee 9. The Management Team is no exception: it is merged into the corporate group, then the company-wide total, else withheld. Role facts and key-person dependency on the CEO and the CTO are reported at role level only, never why. `contracts/organizational-well-being-to-enterprise-risk-aggregate-people-risk.md`: the error row cites mgmt4-048.

**Complaints: C-level wording and outside investigator (mgmt4-049, R-02)**
- `contracts/complaint-investigation.md`: the summary is rewritten. New paragraph defining "C-level executive" (to start, the CEO and the CTO; C-suite titles held as team members follow the member route). New guarantee 9: if every holder of Employee relations investigator is the subject of the complaint or named in it, an outside investigator engaged through Procurement investigates. Needs agreement from `mgmt-shared-operations`. The `investigator-is-subject` row is widened. The `mgmt.undecided.substitute-investigator` row is removed. Open question 1 settled.
- `contracts/complaint-intake.md`: definition paragraph. Guarantee 11 wording. New guarantee 14: if every holder is named, the complaint goes to the Corporate secretary through `management-member-complaint-intake`. Needs agreement from `mgmt-strategy-governance`. `mgmt.undecided.intake-recipient-named-in-complaint` is replaced by `mgmt.not-permitted.management-member-complaint-in-complaint-intake`.
- `contracts/corrective-outcome-decisions.md`: guarantee 9 extended with R-02. New guarantee 10 (the definition). `mgmt.undecided.outcome-decider-named-in-complaint` is replaced by `mgmt.not-ready.executive-or-board-outcome-not-decided`.
- `contracts/governance-report-handling.md`: definition paragraph. The investigator row is widened. The substitute-investigator row is removed.
- Tool designs `complaint-intake.yaml`, `complaint-investigation.yaml`, `corrective-outcome-decisions.yaml` and `governance-report-handling.yaml`: guarantees and error lists are updated to match.
- Specifications `complaint-investigation.feature` and `corrective-outcome-decisions.feature` have new R-02 scenarios. Capability entries: complaint-intake OQ4 closed, complaint-investigation OQ1 closed, corrective-outcome-decisions OQ1 updated (OQ8 still open).

**Device not returned (P-05, mgmt4-065, mgmt4-010)**
- `tools/operations/offboarding.yaml`, `record-device-not-returned-decision`: new conditional input, "the renewed request for a decision on an overdue device" (from Workplace technology & support; no event id yet). The output confirms the event `mgmt:event/offboarding/device-asset-status-decided`. Open note and open question are updated.
- `knowledge-catalog/contracts/offboarding.md`: guarantee 14 adds the event id and the 30-calendar-day rule. After 30 days the device is flagged overdue and Employment & separation is asked again. The device stays locked, and the decision is recovered or written off. The write-off in the books is Finance's. US state wage-deduction law is not checked. New input row for the renewed request. Source added.
- `knowledge-catalog/specifications/offboarding.feature`: new scenario "A device left pending too long comes back for a decision". Header "Not covered" narrowed.

## Graph changes needed

- New role node `mgmt:role/outside-employee-relations-investigator` (label "Outside employee relations investigator"). It is held by an outside firm engaged through Procurement, and it investigates when every holder of `mgmt:role/employee-relations-investigator` is the subject of the complaint or named in it. It reports only to the deciding role (R-02). Edges: `relates_to` `mgmt:capability/complaint-investigation` and `mgmt:capability/governance-report-handling`.
- Close the stage-2 gap of `mgmt:journey/management-member-complaint-investigation` with the R-02 route, if that gap is the substitute-investigator one (steward to confirm).
- Reword the description of `mgmt:role/employee-relations-investigator` with the C-level wording (mgmt4-049).
- `Document` node `mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes`, with `documented_by` edges from `mgmt:capability/new-hire-intake` and the Management Team's `team-hiring-within-procedures` capability.
- A `triggers` edge from `mgmt:capability/new-hire-intake` to the Management Team's `team-hiring-within-procedures`, only if the steward adds the Business Support and Technical equivalents too (left to the steward).
- mgmt4-050: the `requires` edges from commitment matching and responsibility coverage review to member TMLU record keeping. Confirm they are already drawn.
- mgmt4-029 (S row): check that the stage-5 `uses` edge removal from apply 3 is in the graph.

## Error codes needed

No new code.
- Retire, once the steward has searched for every file that still cites them: `mgmt.undecided.engagement-signal-aggregation-level`, `mgmt.undecided.exit-feedback-aggregation`, `mgmt.undecided.intake-recipient-named-in-complaint`, `mgmt.undecided.outcome-decider-named-in-complaint`, `mgmt.undecided.substitute-investigator`. In `knowledge-catalog/contracts/errors.md` (about line 1383), the "what next" of `investigator-is-subject-of-complaint` cites substitute-investigator. Reword it to the R-02 route.
- Widen "Raised by" of `mgmt.not-permitted.fact-identifies-a-person` to add the engagement-measurement and exit-feedback-collection contracts.
- Widen `mgmt.not-permitted.management-member-complaint-in-complaint-intake` to "every holder named".
- Widen `mgmt.not-ready.executive-or-board-outcome-not-decided` "Raised by" to add corrective-outcome-decisions.
- Widen `mgmt.not-permitted.investigator-is-subject-of-complaint` to "or named in it".
- Widen `mgmt.withdrawn.selected-person-withdrew` "Raised by" to add employment-agreements and the new hire-outcomes contract.

## Context-map links implied

- None new. The existing row Talent acquisition → Membership & hiring now has its contract.
- The device row is already two-way (cartographer).
- Not drawn: Employment & separation ↔ Procurement for engaging the outside investigator, and the findings route to the deciding role. No source names both subdomains (see Open points).

## Other domains' files

- `mgmt-team-management`, `tools/operations/team-hiring-within-procedures.yaml`: in `hand-over-selected-member`, add three consumes entries under `mgmt:catalog/contract/talent-acquisition-to-mgmt-membership-hiring-hire-outcomes` and drop the note that says no contract exists. Separately, `team-risk-reporting` guarantee 10 needs the role-facts wording (mgmt4-048).
- `mgmt-strategy-governance`: the `management-member-complaint-intake` contract, yaml and spec, and `governance-to-employment-separation-complaints-about-management-team-members.md`. They need the C-level wording (mgmt4-049) and the R-02 intake fallback to the Corporate secretary.
- `mgmt-shared-operations`: name the event for `request-overdue-device-decision` (the consumer is `record-device-not-returned-decision`), and add Procurement's engagement of the outside investigator (R-02).
- `tech-team-management`, Technical `profit-share-allocation.md`: widen guarantee 7 (tech4-044) and write the contract for agreed allocations (A10, tech3-040).
- `pt-finance`: `bonus-structure-design.md`, `profit-participation-allocation-to-payroll-benefits-bonus-allocations.md` and `bonus-structure-design.yaml`, plus the Business Support and Technical profit-share-allocation entries. Retire `pt.undecided.bonus-coverage-on-membership-change` now that P-08 is decided.
- `mgmt-finance-investor-relations`, `policies/profit-sharing-follows-team-membership.md`: P-08 answers its open question on membership dates.
- `bss-data-management-security`: privacy policy point 10 should add engagement and exit feedback (mgmt4-047).
- `mgmt-risk-compliance`, `policies/people-risk-reported-in-aggregate-only.md`: its open question (about line 37) is now answered (mgmt4-047, mgmt4-048).

## W rows done and not done

- Done: mgmt4-010 (event id confirmed in the offboarding contract and yaml). mgmt4-045 and mgmt4-054 work (new contract, emits, close-out operation).
- Partly done: mgmt4-003 (the new contract's emits are added; consumes on other domains' side are listed above).
- Not done:
  - mgmt4-009: waiting on the Technical allocation contract.
  - mgmt4-002: the TODO descriptions are in generated files; run `generate_tools.py` first, then write them.
  - pt4-029 with tech4-022: the case-start contracts exist from apply 3; the consumes are the Product and Technical Teams'.

## Open points

- mgmt4-049: the R-21 role description wording in the graph (see Graph changes).
- A corrective outcome where the decider made the pay decision complained about but is not named in the complaint (corrective-outcome-decisions OQ8).
- How the outside investigator is engaged, and the findings route to the deciding role: no context-map row, and no source names the subdomains.
- P-11: no change beyond keeping P-41 (high-wage adjustment decided later).
- mgmt4-077 and mgmt4-078 (E-01, E-02): parked with `research-librarian`. Not checked: P-08 against US state final-pay law, FMLA and Canadian provinces; P-43 retention beyond US federal law; device write-offs against state wage-deduction law.
- No checks were run. The steward should run `generate_tools.py` (there is a new permission), then `validate_tools.py` and `validate_catalog.py`.
- An empty stray file was created by mistake and should be deleted: `ontologies/management/knowledge-catalog/specifications/offboarding.feature.tmp-unused`.
