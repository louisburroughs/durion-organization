---
id: mgmt:review/open-register-4-apply-4/mgmt-strategy-governance
status: draft
owner: Management Team
---

# Apply 4, step 1: mgmt-strategy-governance

Sources: `BOARD-ANSWERS.md`, `FINAL-SET.md`, `ROUND-2-OUTCOME.md` (sections 2, 3 and 6), `ROUND-3-OUTCOME.md` and the W rows of `README.md`. Nothing is committed. Nothing is invented beyond one Proposed event id and one Proposed error code, both marked below. Paths are relative to `ontologies/management/` unless they name another team.

## Changed

**Escalated deadlock resolution** (`mgmt4-035`, `mgmt4-036`, `mgmt4-014`, `mgmt4-015`, `mgmt4-022` (S), `bss4-043`, `bss4-059`, `pt4-038`, `tech4-041`, C2, C16, C17, C53, P-09, P-34, P-35, R-12)
- `knowledge-catalog/policies/escalated-deadlocks-resolved-in-governance.md`: the title is now "Escalated deadlocks are decided by the Management Team" (the id is unchanged; C53, E-0). Point 1 names the Management Team as the body that decides. Point 6 now covers the referral recorded in Own-deadlock handling (mgmt4-035 A), no CEO-or-CTO step for a team's matter (mgmt4-022), and The Board's answer labelled "The Board's answer, given on the Management Team's referral", input on hiring (bss4-059, K-03). New points: 7 (P-34, no separate persistence test), 8 (R-12, who receives the escalation), 9 (P-35, the six items), 10 (P-09, the stall notice) and 11 (pt4-038, withdrawal). The Classification and Open questions are updated.
- `knowledge-catalog/contracts/escalated-deadlock-resolution.md`:
  - The input "The escalated decision" now holds P-35's six items.
  - New input "That the team withdrew the escalation" (pt4-038).
  - The Board's answer and the referral now come from `own-deadlock-handling`'s two widened operations (mgmt4-035 A).
  - Output (b): The Board's answer is input on hiring and carries the bss4-059 label (C-32's "direction" is aligned to K-03, mgmt4-014/C16/C17).
  - The stall notice follows P-09.
  - Guarantee 8 adds P-09 and mgmt4-022. Guarantee 10 is reworded to mgmt4-036 option A (no longer "Governance gives a perspective and returns"). Guarantee 15 is reworded (input on hiring, label, route through `record-board-answer`). New guarantee 16 covers withdrawal (pt4-038).
  - The `mgmt.withdrawn.escalated-decision-resolved-in-team` row is settled, and the declined row says "input".
  - Open question 7 is settled. Open questions 9 (no stall-notice operation) and 10 (R-12) are new.
- `knowledge-catalog/capabilities/escalated-deadlock-resolution.md`:
  - The one-line description now uses tech4-041's agreed wording.
  - Roles follow R-12.
  - The "Starts when" sentence of line 54 is reworded per bss4-043: "The Management Team expects direct discussion; Business Support does not verify it."
  - The Exceptions now include P-09, pt4-038, mgmt4-035 and bss4-059. The two "Not settled" bullets are closed (P-09, mgmt4-022).
  - Open questions 2, 3 and 5 are updated (P-09, P-34, P-35, pt4-038).
- `knowledge-catalog/specifications/escalated-deadlock-resolution.feature`:
  - The header is updated.
  - Board scenarios are reworded: the referral is recorded in own-deadlock handling with no CEO-or-CTO step; The Board's answer comes back through the Management Team with the bss4-059 label; on hiring it is input, not direction.
  - The stall scenario is rewritten to P-09.
  - New scenarios: "A matter with no decision after 10 working days is reported as stalled" (P-09); "A team that reaches consensus itself withdraws its escalation" (pt4-038); "The Management Team's Consensus facilitator receives the escalation" (R-12).
  - The service-agreement scenario is replaced by mgmt4-036 option A.
- `tools/operations/escalated-deadlock-resolution.yaml`:
  - Notes cite P-35. `record-resolution` gains caller `mgmt:role/management-consensus-facilitator` (R-12), the withdrawal input, guarantee 16, and is now `open: false`.
  - `hand-over-outcome` takes The Board's answer from `mgmt:subdomain/consensus-decisions-escalation` (own-deadlock-handling `record-board-answer`, mgmt4-035) and says "input" on hiring; guarantee 16 is added.
  - New `consumes` entry: `pt:event/deadlock-escalation/escalation-withdrawn` on `pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations`, operation `record-resolution` (pt4-038).
  - Open questions are updated.

**Strategic partnership planning** (`mgmt4-052`, R-11, C48)
- `tools/operations/strategic-partnership-planning.yaml`:
  - New input on `record-potential-partner`: "Request for the Management Team's agreement to a research partnership", from `tech:subdomain/technology-research-experiments`, `personal_data: false`.
  - New output on `record-partnership-decision`: the Management Team's answer, to the same subdomain.
  - The CTO is added as a caller of `record-partnership-decision` (R-11).
  - `mgmt.undecided.research-partnership-as-strategic-partnership` is removed from the errors list.
  - The two events (`tech:event/research-partnership-coordination/partnership-agreement-requested`, `mgmt:event/strategic-partnership-planning/research-partnership-decided`) are named in notes only: `validate_tools.py` needs an existing cross-domain contract, and tech4-019 has not written it yet.
- `knowledge-catalog/contracts/strategic-partnership-planning.md`: the input and output rows above are added. The retired code's row is removed from the error table. Open question 2 is settled by Q-084, and open question 3 is narrowed.
- `knowledge-catalog/capabilities/strategic-partnership-planning.md`: the roles follow R-11 (the CTO puts the request and records the answer; the CEO stays accountable). Open question 2 is settled.

**Management member complaint intake** (`mgmt4-049`, R-02)
- `knowledge-catalog/contracts/management-member-complaint-intake.md`:
  - The summary uses "the C-level executives (to start, the CEO and the CTO)".
  - New guarantee 13 (R-02): when every holder of the two HR roles is named, intake still receives the complaint; an outside employee-relations investigator engaged through Procurement investigates; the CEO and the CTO decide jointly, or the board where either is named.
  - Open questions 7 and 8 are updated.
- `knowledge-catalog/capabilities/management-member-complaint-intake.md`: the description carries the same two points.

**Delegated limits and signature** (P-03, C-01, C-02, P-41, `mgmt4-037`, `bss4-046`, C25)
- `knowledge-catalog/capabilities/delegated-limit-setting.md`:
  - The Upper cap bullet now holds P-03's rule. No dollar figure is given: it follows at the first operating budget, and the percentages are flagged as unchecked.
  - New Corporate purchases bullet (mgmt4-037).
  - Open question 1 now covers P-03, C-01 and C-02.
- `knowledge-catalog/contracts/delegated-limit-setting.md`: the summary carries P-03's rule.
- `knowledge-catalog/contracts/above-limit-contract-signature.md`: precondition 1 is widened (non-standard customer terms, contracts with no purchase). New guarantees 8 (C-01, K-17, P-62, P-41) and 9 (C-02).
- `knowledge-catalog/contracts/above-limit-price-decision.md`: the limit row carries P-17 and P-03. Open question 3 is settled (the cross-domain contract exists).
- `knowledge-catalog/contracts/above-limit-purchase-decision.md`: the limit row carries P-03 and mgmt4-037.

**Above-limit price decision events** (`mgmt4-011`, `pt4-023`, `pt4-057`)
- `tools/operations/above-limit-price-decision.yaml`:
  - `events: []` is replaced by three entries on `pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund` (written by `pt-customer-experience`; I agree it): `consumes` `pt:event/service-credit-and-refund-decisions/above-limit-credit-or-refund-requested` on `propose-price-review`, and `emits` `mgmt:event/above-limit-price-decision/price-exception-decided` from both `approve-price-exception` and `decline-price-exception`.
  - The input notes cite the contract, P-17, P-03 and the stage-4 branch.
  - The events carry `personal_data: true`, as the contract's "Open: yes where the customer is a person". The outputs still read `false`; this is flagged in open questions for Data Management & Security.

**Product portfolio management** (C-08, P-36, `pt4-066`, `pt4-030`)
- `knowledge-catalog/contracts/new-venture-authorization.md`: guarantee 6 is reworded (no portfolio envelope here). New guarantees 12 (C-08: the venture envelope is set within the portfolio envelope, with the go-back rule) and 13 (P-36: no company-wide figures; the review default; figures flagged as unchecked). New input "The portfolio funding envelope" and new output "The venture envelope".
- `knowledge-catalog/capabilities/new-venture-authorization.md`: the "sets no funding envelope" bullet is replaced by C-08 and P-36.
- `knowledge-catalog/capabilities/investment-case-management.md`: the exception and open question 2 are settled in part by C-08.
- `knowledge-catalog/contracts/investment-case-management.md`, `knowledge-catalog/contracts/product-portfolio-management-to-capital-planning-investment-cases.md` and `tools/operations/investment-case-management.yaml`: `mgmt.undecided.investment-case-outside-funding-envelope` is replaced by the Proposed `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` (see Error codes).
- **New** `knowledge-catalog/contracts/product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms.md`: the cross-domain contract for pt4-066 (label A), Management side, `status: draft`. It has no event id; it names pt4-044's membership condition and pt3-039's privacy and legal-hold rule.
- `knowledge-catalog/contracts/product-sale-and-spin-off.md`: Links now cite the new contract.
- `tools/operations/product-succession-and-retirement.yaml`: new `emits` entry for `mgmt:event/product-succession-and-retirement/retirement-completion-confirmed` (**Proposed id**, named for pt4-030) from `record-succession-decision`, on `pt:catalog/contract/product-succession-continuity-to-product-portfolio-management-retirement-completion`. The output note and open questions are updated.

**Domain map** (`mgmt4-016`, `mgmt4-060`/C43, P-10/C26, `mgmt4-014`, `mgmt4-049`)
- `domain-models/domain-map.md`:
  - Open question 1: weightiness is resolved by P-10 (no test; P-28). "A hiring decision stays direction" becomes input (K-03, K-04). The C-level wording follows mgmt4-049, and mgmt4-022 is added.
  - Open question 7: each role question is marked *Resolved*, with R-24, R-25 (+ R-02), R-38, R-26 (+ R-08), R-27 (+ R-01, C-06), R-28 and R-14.
  - Open question 14: the second part is closed by C-13 A.
  - Open question 10 (E-04) and the 11 December update to open question 13 were already there and are untouched. I made no change to the domain sections, so `generate_agents.py` should show no drift; the main session should confirm.

**Permissions** (`mgmt4-002`, my rows): `tools/permissions.yaml`: the six TODO descriptions of `above-limit-price-decision` and `above-limit-purchase-decision` are written and marked `described: true`. Other agents were editing the file at the same time; the edits applied cleanly.

## Graph changes needed

1. **New role** `mgmt:role/outside-employee-relations-investigator` (type `Actor`, candidate; R-02 option A: an outside firm engaged through Procurement, reporting only to the deciding role). It should `relates_to` `mgmt:domain/human-resources` and `mgmt:domain/strategy-governance`, and contribute (`relates_to`) to `mgmt:capability/complaint-investigation` and `mgmt:capability/management-member-complaint-intake`. The mgmt-human-resources steward should confirm the domain edges.
2. **Capability description** of `mgmt:capability/escalated-deadlock-resolution`: "Decides, as the Management Team, a matter that belongs to a team and that the team and Business Support's facilitation could not settle; binding, except on a hiring decision, where it is input (E-0 to E-3, K-03)." (tech4-041; the label is unchanged).
3. **R-12 roles at the decision stage**: in `bss:journey/unresolved-issue-escalation` and `tech:journey/unresolved-issue-escalation` (stage 3), and in `mgmt:journey/escalated-deadlock-resolution` (stage 3, receipt). I did not identify the Product Team journey stage that uses `escalated-deadlock-resolution`; the Product Team steward should check it. At these stages, the receiving role is `mgmt:role/management-consensus-facilitator`. `mgmt:role/chief-executive-officer` stays accountable for the process (R-20), and `mgmt:role/governance-rules-steward` contributes (the reserved-matter check). `tech-team-management` aligns the Technical stage (C35).
4. **R-11**: `mgmt:role/chief-technology-officer` `relates_to` `mgmt:capability/strategic-partnership-planning` (contributing: "puts a research partnership to the Management Team and records its answer"), if the edge is not already there. Stage 2 of `tech:journey/research-partnership` already names the CTO.
5. **pt4-045** (Product Team graph): edge `pt:capability/product-retirement-execution` `triggers` `mgmt:capability/product-succession-and-retirement`, with `props.condition`: "when the team reports that the retirement's steps are done (`pt:event/product-retirement-execution/retirement-steps-done`); Product portfolio management confirms completion (Q-139, pt3-038)" and `props.basis: pt3-038 B, R-43`.
6. **New contract node**: `mgmt:contract/product-portfolio-management-to-product-succession-continuity-sale-or-spin-off-terms` (`Document`), `documented_by` from `mgmt:subdomain/product-portfolio-management` and `pt:subdomain/product-succession-continuity`, as the steward did for earlier cross-domain contracts.
7. **pt4-057** (Product Team graph, `pt-customer-experience`'s): branch `above-limit-credit-or-refund` at stage 4 of `pt:journey/service-credit-or-refund`, with a branched `uses` edge to `mgmt:capability/above-limit-price-decision` and a stage 4 variant with `pt:role/customer-success-partner`, `mgmt:role/chief-executive-officer` and `mgmt:role/corporate-secretary`. Listed because the target is mine; nothing needed on the Management side.
8. **mgmt4-051**: `mgmt:journey/capital-raise` `uses` `mgmt:capability/outbound-disclosure-compliance-check`, `props.stage: 6`, with `mgmt-risk-compliance`'s edge note. `mgmt:capability/disclosure-policy` is **not** added at stage 6 (my position, recorded in round 2).

## Error codes needed

- **Retire** `mgmt.undecided.research-partnership-as-strategic-partnership`, with no replacement (Q-084; mgmt4-052; fourth open register, 11 December 2026). No contract table or tool design cites it now; only prose in `strategic-partnership-planning.md` open question 2 names it.
- **Retire** `mgmt.undecided.investment-case-outside-funding-envelope`; replacement `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` (C-08). It is no longer cited in a table or errors list; one parenthetical in `investment-case-management.md` names the undecided code in words only.
- **Add** `mgmt.not-ready.venture-envelope-beyond-portfolio-envelope` (*Proposed*): "The venture envelope a case or an authorization needs would go beyond the portfolio funding envelope Capital planning has set, or its conditions; no investment decision is made and no venture envelope is set until Capital planning has dealt with it (The Board, C-08, 11 December 2026)." It is raised by `mgmt:catalog/contract/investment-case-management` and `mgmt:catalog/contract/product-portfolio-management-to-capital-planning-investment-cases`, and by the tool design `propose-investment-case`.
- **Widen** `mgmt.withdrawn.escalated-decision-resolved-in-team`. What next: the team's consensus stands and the escalation is withdrawn; the resolution stops; a decision handed back before the withdrawal stands as recorded (pt4-038). It is now raised by `record-resolution` on `pt:event/deadlock-escalation/escalation-withdrawn`.
- **Reword** `mgmt.declined.escalation-outcome-not-the-teams-decision`: "direction" becomes "input" (K-03; mgmt4-014). The meaning is unchanged.
- **Reword** `mgmt.undecided.service-agreement-disagreement` to mgmt4-036 option A: E-2 does not apply; a Coaching & Advice member helps; then the Management Team's own route (CEO or CTO, then The Board); the current agreement stays in force. Raised by Shared Operations' contract. Whether it stays `undecided` or becomes a settled code is for the steward with `mgmt-shared-operations`.
- **Kept, cited:** `mgmt.undecided.credit-or-refund-above-pricing-limit` retires only when the Management Team sets the dollar figure (C30, pt4-056). P-03 sets the rule, not the figure, so it stays.

## Context-map links implied

1. pt4-066: Product portfolio management (Management) → Product succession & continuity (Product Team), out to the team, label A: "The signed terms of a product's sale or spin-off that bind the hand-over (what transfers, to whom, and by when) and the approved IP assignment; never the price or negotiation papers". The row goes in both maps. Product Team line 253 and the Q-139 row are unchanged. Contract: the new file above.
2. mgmt4-011 / pt4-023: Customer success & accounts (Product Team) ↔ Governance (Management), two-way: "Above-limit credit or refund: the team's request; Governance's recorded exception or decline back". It is to be drawn in both maps if not yet there. Contract: `pt:catalog/contract/customer-success-accounts-to-governance-above-limit-credit-or-refund`.
3. pt4-030 / Q-139: Product succession & continuity (Product Team) ↔ Product portfolio management (Management), two-way, "the report that a retirement's steps are done; the confirmation that the retirement is complete back". The Product Team row exists; the cartographer confirms the Management mirror.
4. mgmt4-052 / Q-084: Technology research & experiments (Technical) ↔ Strategy (Management), two-way: "Request for the Management Team's agreement to a research partnership; the answer back". If the existing Q-084 row carries another label, it is widened to this one in both maps.
5. Not a new row (bss4-059, pt4-038): The Board's answer and a withdrawal travel on the existing escalation rows (Product Teams, Business Support and Technical to Governance, made two-way).

## Other domains' files

- **`mgmt-team-management`**, `tools/operations/own-deadlock-handling.yaml` (mgmt4-035 A):
  - Add the input "whose matter" (own, or a team's escalated matter) to `hand-over-matter-to-board` and `record-board-answer`.
  - For a team's matter, `record-board-answer` adds an output "The Board's answer on a team's matter the Management Team could not agree" to `mgmt:subdomain/governance`, received by `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome`.
  - The Management Team's Consensus facilitator is the caller (K-07).
  - The same applies to its contract's inputs and guarantees.
- **`mgmt-shared-operations`**, `knowledge-catalog/contracts/service-agreement-management.md` guarantee 9 (mgmt4-036 A; C14, C24): "E-2 does not apply. A Coaching & Advice member with no part in the service helps the two sides agree (K-01). If they still disagree, the Management Team's own route applies (E-1): the CEO or the CTO (direction), then The Board. The current agreement stays in force." The matching specification and code also change.
- **`bss-service-management`**, `ontologies/business-support/knowledge-catalog/capabilities/service-catalog-publication.md`: reword the matching exception (Service Management 6) to the same option A.
- **`bss-legal`**, the IP cross-domain contract `contracts/intellectual-property-support-to-product-portfolio-management-ip-assignments-for-approval.md` (bss4-051):
  - After the `mgmt.declined.ip-assignment-not-approved` row, add: "The Management Team declines a prepared registration application | `mgmt.declined.ip-registration-not-approved` | Intellectual property support prepares it again, or the need is dropped".
  - Drop the sentence below the table and close open question 4.
  - I am the owner of the code and agree the wording.
- **`pt-management`**, `ontologies/product-team/tools/operations/deadlock-escalation.yaml` (pt4-038): the new operation `withdraw-escalation` emitting `pt:event/deadlock-escalation/escalation-withdrawn` to `mgmt:subdomain/governance` on `pt:catalog/contract/consensus-decisions-escalation-to-governance-escalations`. My `consumes` entry depends on it.
- **`pt-product-evolution`**, `ontologies/product-team/tools/operations/product-retirement-execution.yaml`: add a `consumes` entry for `mgmt:event/product-succession-and-retirement/retirement-completion-confirmed` on `record-retirement-complete`. In `contracts/product-succession-continuity-to-product-portfolio-management-retirement-completion.md`, close open question 1 with that id (pt4-030). Also, in `product-handover`, read the new sale-or-spin-off terms contract.
- **`tech-experimentation-innovation`**: write the tech4-019 cross-domain contract for the Q-084 rows. I will then add the two events to `strategic-partnership-planning.yaml`, or the steward may.
- **`mgmt-human-resources`** (mgmt4-049; R-02):
  - Reword "C-level executives" to "the C-level executives (to start, the CEO and the CTO)" in `complaint-intake`, `complaint-investigation`, `governance-report-handling` and the description of `mgmt:role/employee-relations-investigator`.
  - Check whether R-02 settles `mgmt.undecided.intake-recipient-named-in-complaint` and `mgmt.undecided.outcome-decider-named-in-complaint` (cited in `contracts/complaint-intake.md` and `contracts/corrective-outcome-decisions.md`).
- **Management steward**, `domain-models/decisions-steward-survey.md`: rows D-02, E-2 and Q-086/087 still read "direction" for hiring. They are decision records, so I did not edit them. A line noting that K-03 reads it as input (mgmt4-014) is the steward's to add.
- **mgmt4-017**: `mgmt.undecided.emergency-binding-decision-scope` is still cited, already marked "narrowed", in Risk & Compliance's `emergency-declaration-and-coordination` (contract and tool design) and `enterprise-risk-to-pt-consensus-decisions-escalation-emergency-declaration-and-coordination.md`, the Product Team's `emergency-referral-and-response` (contract and tool design), and the Technical Team's `emergency-referral-and-response` and `work-coordination` (contracts, entry and tool designs). No source gives new wording, so I changed none; it is not my domain's.

## W rows done and not done

- mgmt4-011: **done** on the Management side (events on the Product Team's contract).
- pt4-023: **done** for my part (agreeing the contract and the events).
- pt4-030: **done** (Proposed id named and emitted).
- mgmt4-014: **done** in my catalog files and the domain map. The decision records are left for the steward (above).
- mgmt4-015: **done** for my files (escalated-deadlock-resolution entry, contract, specification and policy). Context-map row 271 is the cartographer's. The research agenda is the Technical Team's (tech4-029).
- mgmt4-016: **done** (open question 7).
- mgmt4-060 / C43: **done** (open question 14).
- mgmt4-002: **partly done**. The six TODO permission rows of my domain are described. I did not check `access-capabilities.yaml`, and I did not run `generate_tools.py` (no shell available in this pass).
- mgmt4-017: **not done** (see Other domains' files). No source gives replacement wording, and the citing files are other domains'.
- mgmt4-001: **not done**. I did not retest my domain's competency questions in this pass.
- mgmt4-003: **not done**. Two of my new `emits` entries (price-exception-decided, retirement-completion-confirmed) will have consumers once the Product Team adds them. I did not count my other unconsumed events, because `validate_tools.py` was not run.

## Open points

1. No operation sends the P-09 stall notice. No source names one, so none was added (contract open question 9).
2. mgmt4-052's two events cannot be listed until the tech4-019 cross-domain contract exists.
3. C-08: the venture envelope goes to "the first budget". No context-map row or contract names that receiver, so it is listed as open in the new output row of `new-venture-authorization`.
4. The venture-envelope code is a Proposal. The steward may prefer to widen an existing code.
5. R-02: Procurement's engagement of the outside investigator has no context-map row from Governance. The new role is not in the graph.
6. The personal-data flag of `price-exception-decided` differs between the event (`true`) and the outputs (`false`). Data Management & Security should review it.
7. P-35 also changes what each team's escalation event carries. Those events and contracts belong to the teams.
8. E-04: the Positivity IP stays undecided (domain map open question 10, already recorded).
9. Kind in doubt, unchanged: mgmt4-037 may be P. pt4-044 and pt4-054 may be P. If The Board treats them so, the applied wording stands as the Proposal.
