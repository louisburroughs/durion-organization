---
id: mgmt:review/open-register-5/apply/mgmt-strategy-governance
status: draft
owner: mgmt:subdomain/governance
---

# Fifth open register, step 1: mgmt-strategy-governance

Items carried: mgmt5-001 to mgmt5-006, mgmt5-021, mgmt5-029, mgmt5-030, bss5-044, bss5-049, pt5-040, pt5-042, pt5-046, pt5-051, pt5-053, X10, X13, X23, P-02, P-05, P-30, P-31, P-32, R-05, C-01, and the W rows that name this agent. Only Strategy & Governance files were changed.

## Changed

All under `ontologies/management/`.

- `tools/operations/escalated-deadlock-resolution.yaml`: new operation `issue-stall-notice` (P-09; mgmt5-006 A). Nine emitted events: `management-decision-returned` and `board-answer-returned` from `hand-over-outcome`, and `escalation-stalled` from `issue-stall-notice`, each to the Product Team, Business Support and Technical Consensus decisions & escalation (pt5-042 A, X23, tech5-037 A, bss5-022). Each event cites that team's existing escalation contract (the row made two-way). Open notes and questions updated. Two-boards wording changed (X10).
- `knowledge-catalog/contracts/escalated-deadlock-resolution.md`: output rows name the three events. Open questions 1 and 9 updated, Links updated, sources added. Two-boards wording changed; decision citations kept.
- `knowledge-catalog/specifications/escalated-deadlock-resolution.feature`: two-boards wording only (scenario titles now say "the board").
- `knowledge-catalog/capabilities/escalated-deadlock-resolution.md`: open questions 2 and 6 name the operation and the events. Two-boards wording changed.
- `tools/operations/new-venture-authorization.yaml`: new operation `record-venture-envelope` (pt5-040, mgmt5-004). It emits `mgmt:event/new-venture-authorization/venture-envelope-set` to Accounting & financial reporting (mgmt5-001 (a)).
- `knowledge-catalog/contracts/new-venture-authorization.md` changes:
  - The venture-envelope output now names the receiver, the event, the funding-record rule (pt5-040) and "Product Team ventures only" (mgmt5-004).
  - Guarantee 12 has mgmt5-002's wording on what Capital planning does.
  - New error row `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` (mgmt5-003 (b)).
  - Open question 4 is updated.
- **New** `knowledge-catalog/contracts/product-portfolio-management-to-accounting-financial-reporting-venture-envelope.md`: the cross-domain contract for the widened row, which Finance's tool design waits for (mgmt5-001).
- `tools/operations/above-limit-price-decision.yaml` and `knowledge-catalog/contracts/above-limit-price-decision.md`:
  - The request event id is accepted and its "Proposed" mark is dropped (pt5-053 A).
  - The outputs to Customer success & accounts are now `personal_data: true`, matching the event (mgmt5-075).
  - Two-boards wording changed.
- `knowledge-catalog/contracts/above-limit-purchase-decision.md` changes:
  - New input: the Management Team's own team purchase above its limit (mgmt5-005, P-05).
  - Open question 2 says Governance records the cap's figure (P-02).
  - New open questions 5 (the row for that purchase) and 6 (stage 3 per bss5-049 and R-05).
  - Two-boards wording changed.
- `knowledge-catalog/capabilities/delegated-limit-setting.md`:
  - P-02: Governance records the cap's figure when the first operating budget is approved; each team's limit is the lower of that figure and 10% of its yearly budget; the cap is reviewed each year.
  - P-05: nothing more is chosen now.
  - New "Renegotiated contracts" rule (P-32, draft).
  - Two-boards wording changed.
- `knowledge-catalog/capabilities/team-failure-determination.md` and `knowledge-catalog/policies/team-failure-determination-reserved-to-the-management-team.md`: a failing team and a failing product are now kept apart (P-31). The failing-product review signals are recorded (P-30, draft).
- `knowledge-catalog/capabilities/executive-decision-list.md`:
  - "No weight test" wording (P-10; mgmt5-079).
  - C-01: a matter on the list, or a reserved matter, is referred as the list says, not treated as a deadlock.
- `knowledge-catalog/capabilities/strategic-theme-setting.md` and `knowledge-catalog/contracts/strategic-theme-setting.md`: "weighty enough" replaced with P-10's "no weight test" (mgmt5-079).
- `knowledge-catalog/capabilities/board-reporting.md`, `knowledge-catalog/contracts/board-reporting.md` and `tools/operations/board-reporting.yaml`: on a hiring decision, the board's answer is "input", not "direction" (mgmt5-082; K-03, mgmt4-014). Two-boards wording changed in these three files and in `knowledge-catalog/specifications/board-reporting.feature`.
- `knowledge-catalog/policies/escalated-deadlocks-resolved-in-governance.md`: two-boards wording.
- `tools/operations/strategic-partnership-planning.yaml` and `knowledge-catalog/contracts/strategic-partnership-planning.md`: the two research-partnership events are listed on the Technical contract `tech:catalog/contract/technology-research-experiments-to-strategy-research-partnership-agreement`, which now exists (mgmt5-073).
- `tools/operations/product-succession-and-retirement.yaml`: the "Proposed" mark is dropped from `retirement-completion-confirmed` (pt5-028).
- `domain-models/competency-questions.md`: 19 Strategy & Governance questions retested for the codes they cite that are now retired (mgmt5-068). Each got one "Retested ... mgmt5-068" line, and its recorded result was left unchanged.

## Graph changes needed (exact ids)

- Business Support graph, `bss:journey/over-limit-purchase-advice`:
  - Remove the edge `uses` → `mgmt:capability/team-spending-decisions` (`props.stage: 3`) (bss5-049).
  - Remove `mgmt:role/financial-controller` from stage 3's `roles`, leaving `mgmt:role/chief-executive-officer` and `mgmt:role/corporate-secretary` (R-05).
  - Narrow stage 3's `gap` text accordingly. Keep `above-limit-purchase-decision` and `above-limit-contract-signature` at stage 3.
- Management graph: none required. If the steward keeps `Document` nodes for contracts, the new contract `mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope` needs one.
- No new roles. Confirmed: the edges of `mgmt:role/outside-employee-relations-investigator` to `mgmt:domain/strategy-governance` and `mgmt:capability/management-member-complaint-intake` are right for this domain (mgmt5-019).

## Error codes needed

- None to add, retire or widen from this agent.
- `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` stays (mgmt5-003 (b)) and is now also cited by `new-venture-authorization` (contract and tool design) and the new cross-domain contract. Its "how to resolve" text is the steward's to change.
- mgmt5-029 (renaming the service-agreement code) and mgmt5-030 (keeping the emergency code): this domain's files don't cite them. Nothing to do here.

## Context-map links implied

- Management map, row "Product portfolio management | Accounting & financial reporting" (Strategy & Governance and Finance & Investor Relations, both in the Management Team): widen it with "the venture envelope set at authorization (amount, time box, milestones)" (mgmt5-001 (a)).
- The escalation rows between Governance (Management Team) and Consensus decisions & escalation in the Product Team, the Business Support Team and the Technical Team become two-way. Add, in both teams' maps: "the Management Team's decision, the board's answer and the stall notice back" (pt5-042, tech5-037, bss5-022; E-0 to E-3).
- Not drawn: Team budget to Governance (both in the Management Team) for the Management Team's own purchase above its limit. No source names a row or label (mgmt5-005).

## Other domains' files

- `ontologies/product-team/knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-escalations.md` (pt-management): list the return events `mgmt:event/escalated-deadlock-resolution/management-decision-returned`, `board-answer-returned` and `escalation-stalled`. Add `consumes` for all three on `pt:operation/deadlock-escalation/record-escalation-outcome`.
- `ontologies/business-support/knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-own-hiring-decisions-escalated.md` (bss-team-management): the same three events. Add `consumes` on `bss:operation/escalation-to-management-team/record-escalation-outcome`.
- `ontologies/technical/knowledge-catalog/contracts/consensus-decisions-escalation-to-governance-hiring-decisions-escalated.md` (tech-team-management): the same three events. Add `consumes` on `tech:operation/escalation-to-management/record-escalation-outcome`.
- `ontologies/management/tools/operations/funding-envelope-accounting.yaml` (mgmt-finance-investor-relations): add `consumes` for `mgmt:event/new-venture-authorization/venture-envelope-set` on `record-funding-envelope`, citing `mgmt:catalog/contract/product-portfolio-management-to-accounting-financial-reporting-venture-envelope`.
- `ontologies/management/knowledge-catalog/contracts/capital-allocation.md` (mgmt-finance-investor-relations): add mgmt5-002's wording on what Capital planning does when an envelope comes back. It is that agent's capability.
- `ontologies/technical/knowledge-catalog/contracts/technology-research-experiments-to-strategy-research-partnership-agreement.md` (tech-experimentation-innovation), open question 3: the Management side now lists both events, so the "named as proposed" remark can close.

## W rows done and not done

- **Done:**
  - mgmt5-068: 19 questions retested.
  - mgmt5-073.
  - mgmt5-075: the flags now agree; Data Management & Security's review is still theirs.
  - mgmt5-078: no file in this domain still says that "the board" sets the cap.
  - mgmt5-079: in this domain's files.
  - mgmt5-082: in board-reporting. For the Management Team's own route, the CEO's or the CTO's "direction" stays, as CLAUDE.md and mgmt5-021 word it.
  - mgmt5-085: this domain's files (escalated-deadlock-resolution, strategic-partnership-planning, above-limit-price-decision).
  - mgmt5-086: two-boards sweep in this domain's files. A grep shows no "The Board" left outside decision citations.
  - bss5-022: event ids named.
  - pt5-028.
  - mgmt5-019: edges confirmed.
- **Already done before this apply:** tech5-029 (the domain map records C-13 as answered).
- **Not done:**
  - mgmt5-070, `price-exception-decided`: the Product Team's `consumes` is on their side and wasn't checked here.
  - mgmt5-057: no source gives an event id for the sale or spin-off terms.
  - mgmt5-055 and mgmt5-083: domain map wording; that is the steward's.

## Open points

1. **Stall-notice operation name.** The agreed name is `send-stall-notice` (mgmt5-006, X23). The tool check accepts no "send" verb, so the operation is written as `issue-stall-notice`. To confirm.
2. **`record-venture-envelope`.** No source names this operation or its caller. The name, and the Portfolio steward as caller, follow `record-venture-decision`. To confirm.
3. **Return events and contracts.** The three return events cite the teams' existing escalation contracts, which don't list them yet. Whether a separate return contract is wanted is not decided.
4. **Failing team and failing product.**
   - Which signs of poor decision-making mark a failing team is still open (P-31).
   - Which capability holds the failing-product review is not named (P-30).
   - The figures and periods for the failing-product signals are not set.
5. **The Management Team's own purchase above its limit.** No row or message is named from Team budget to Governance (mgmt5-005).
6. **The upper dollar cap's figure** waits for the first operating budget (P-02).
7. **Generators.** `generate_tools.py` must run for the two new permissions (`issue-stall-notice`, `record-venture-envelope`), and `generate_catalog_index.py` for the new contract. `validate_tools.py` reports only those missing permissions for this domain's files. `validate_catalog.py` reports no errors in this domain's files.
