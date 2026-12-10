---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/steward-product-team
status: draft
owner: Product Team (knowledge steward)
---

# Second confirmation cycle, Step 2: knowledge steward for the Product Team (10 December 2026)

Sources: [`../APPLY-2.md`](../APPLY-2.md), [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md) (with "Asked during the apply", C-32), `ROUND-3-OUTCOME.md`, `ROUND-2-OUTCOME.md` and every notes file in this folder. Three additions from the main session: (1) C-26 item 3 is no longer held (`bss-legal` agreed, `bss-legal.md`); (2) `pt-product-evolution`'s condition on the `product-handover` edge; (3) C-32 in `member-selection-and-hiring` and the `deadlock-escalation` files. Nothing was committed. Only Product Team files and the Product Team graph were changed.

## Applied

**Graph** (`ontologies/product-team/knowledge-graph/graph.yaml`; `validate_graphs.py`: 0 errors, 0 warnings)

| Item | Change |
| --- | --- |
| C-30 item 1 (Q-137) | `pt:journey/security-incident-product-side` stage 6: `uses` `incident-intake-and-reporting` replaced by `uses` `customer-breach-notice-delivery`; `pt:role/customer-success-partner` added to the stage's roles. |
| C-30 item 2 (Q-138) | `pt:journey/price-and-plan-change`: `uses` `billing-integration-operation` (stage 6) removed. Roles and name unchanged. |
| C-25 (Q-135) | `pt:journey/production-release` stage 7 renamed "Periodic delivery-risk input to the team's risk report", roles `delivery-engineer` and `work-coordinator`, gap reworded (Enterprise risk's policy content, mgmt-103); `uses` `release-deployment` (stage 7) and `mgmt:capability/enterprise-risk-register` removed; `uses` `release-planning-and-rollback` (stage 7) added; "Team risk reporting (pt-management)" added to `hands_to`. |
| C-26 item 2 (Q-059) | Removed `customer-environment-and-data-migration` `precedes` `mgmt:capability/supplier-risk-and-exit-planning`. |
| C-26 item 3 (Q-064), as instructed | Removed `customer-environment-and-data-migration` `parallel_with` `bss:capability/contract-ending-and-transfer-support`; added `pt:capability/vendor-data-recovery` `requires` `bss:capability/contract-ending-and-transfer-support` with `bss-legal`'s basis, condition and note (the note adds "bss-legal agreed, 10 December 2026"). |
| C-26 item 4 (Q-065) | Added `vendor-data-recovery` `requires` `team-vendor-exit-planning` (basis: its contract precondition 2). |
| Q-063 | Removed `outside-service-contracting` `precedes` `customer-environment-and-data-migration`; added `outside-service-contracting` `precedes` `vendor-data-recovery` (basis and note as agreed). |
| Q-061, Q-062 | Removed the two `relates_to` edges from `team-vendor-exit-planning` to `mgmt:subdomain/procurement` and `mgmt:subdomain/enterprise-risk`. |
| Q-049 / C-31 item 1 | Added `deadlock-escalation` `requires` `bss:capability/consensus-facilitation` (basis and note as agreed); reworded the note of `facilitation-and-mediation-requests` `precedes` `deadlock-escalation`. |
| Q-049 edge 3 (`pt-product-evolution`) | `product-handover` `requires` `on-call-and-operating-procedures` gains `condition` "Only to confirm a transfer's handover (pt:journey/product-transfer stage 7); not the handover to cover (pt:journey/product-cover-handover)" and Q-049 in its `basis`. No new edge. |
| Q-038 | Added `tmlu-record-keeping` `precedes` `mgmt:capability/tmlu-procedure-stewardship` (the agreed condition, basis and note). |
| Q-048 | Added `long-absence-cover` `requires` `mgmt:capability/leave-administration`. |
| Q-093 | Added `service-credit-and-refund-decisions` `precedes` `mgmt:capability/above-limit-price-decision` (basis, condition and note as given). |
| Q-087 | New `Document` node `pt:contract/consensus-decisions-escalation-to-governance-matters-for-the-board`, with `documented_by` from `pt:subdomain/consensus-decisions-escalation`, as for the sibling contract. |

**Error vocabulary** (`ontologies/product-team/knowledge-catalog/contracts/errors.md`; no contract table or tool-design `errors` list in any team cites a retired code now: only prose notes and review notes do)

- Retired (row kept, "second confirmation cycle, 10 December 2026", replacement stated): `pt.not-ready.proposed-ontology-not-approved` (C-08 B; replaced by `pt.declined.ontology-outline-not-approved`), `pt.undecided.opportunity-won-not-defined` (Q-134), `pt.undecided.escalation-without-failed-consensus` (Q-046), `pt.undecided.budget-comparison-handover-not-agreed` (Q-130), `pt.undecided.technical-choice-destination` (Q-057), `pt.undecided.bundle-licence-advice` (Q-129).
- Widened: `pt.declined.ontology-outline-not-approved`, `pt.not-ready.retirement-steps-not-complete` (Q-139), `pt.not-found.customer-contract-not-in-register` (Q-134), `pt.not-permitted.matter-reserved-outside-team`, `pt.not-found.no-escalated-issue`, `pt.not-ready.consensus-not-sought`, `pt.declined.escalation-outcome-not-the-teams-decision` (board's answer, C-32 handling), `pt.not-permitted.tmlu-content-stays-in-team` (Q-033), `pt.not-ready.above-limit-item-not-decided` (Q-093).
- Narrowed: `pt.undecided.pricing-inputs-handover-not-agreed` (the published limit only, Q-089 b); `pt.not-found.consolidated-feedback-not-found` (no longer raised by the feedback-needs contract, Q-140).
- No code added.

**Other domains' files (Product Team files only)**: `contracts/product-p-l-review.md` and `tools/operations/product-p-l-review.yaml` now say `bss.undecided.cost-allocation-method-not-defined` is replaced by `bss.not-ready.cost-allocation-method-not-in-force` (Q-091, from `bss-financial-advisory`); `contracts/vendor-data-recovery.md`, `contracts/customer-environment-and-data-migration.md` and its capability entry: the held `bss-legal` item is now drawn (the `requires` row added, the held `parallel_with` row removed).

**C-32 (The Board's answer on a hiring decision)**: on a hiring decision the board's answer is direction; the team must still reach consensus; nobody is handed over on it alone; C-02 binds for every other matter.
- `contracts/member-selection-and-hiring.md`: open question 11 closed with The Board's words; open question 9 reworded; source line adds C-32. Capability entry: open question 9 reworded, source line adds C-32.
- `deadlock-escalation` (contract, capability entry, specification, tool design): the board's answer "binds the team" now reads "except on a hiring decision, where it is direction" in the promise, inputs and outputs, guarantee 10, open question 7, the specification header and `record-escalation-outcome`; new scenario "The board's answer on a hiring decision is direction and nobody is handed over on it alone". Same exception in `contracts/consensus-decisions-escalation-to-governance-matters-for-the-board.md`, `contracts/consensus-decision-making.md` (open question 9) and `tools/operations/consensus-decision-making.yaml`.

**Decisions**: section "The second open register: questions left by the carry-through (10 December 2026)" added to `ontologies/product-team/domain-models/decisions-steward-survey.md`: 23 rows (13 Board answers: C-01, C-02, C-06, C-08, C-15, C-24, C-25, C-26, C-27, C-29, C-30, C-31, C-32; and 10 rows of round-2 or round-3 consent items grouped by topic).

**Generated**: `generate_catalog_index.py` rewrote the Product Team indexes (the check passes for all teams); `generate_tools.py` was run once (it writes every team's generated tool files; the Product Team's did not change in substance, no operation was added). `validate_tools.py`: 0 errors. `validate_catalog.py`: no Product Team error except the Management code `mgmt.not-ready.above-limit-purchase-not-decided` (two Product Team contracts cite it; it is not yet defined in the Management `errors.md`, the Management steward's to add).

## Not applied (with reason)

| Item | Reason |
| --- | --- |
| `pt:journey/emergency-referral` stage 4 `uses` `support-request-handling` (C-24) | `pt-customer-experience` found it contradicts C-24, but no source names a replacement (`incident-intake-and-reporting` is its suggestion only). Left; for The Board or the owner. |
| `pt-go-to-market`'s role-and-rename Proposal for stage 6 of `pt:journey/price-and-plan-change` (drop `delivery-engineer`, rename the stage) | C-30: stays open. |
| `pt:capability/product-purchasing` `precedes` `mgmt:capability/above-limit-purchase-decision` (`pt-finance` Proposal) | In no source; needs `mgmt-strategy-governance`'s agreement. |
| `operating-budget-planning` `relates_to` `bss:subdomain/pricing-budgeting-expense-advisory`: `role` wording narrowed to "expense, budget and funding advice" (optional, Q-089) | Optional and named by no source; left. |
| Q-140: stages that put `pt:role/roadmap-steward` beside feedback (*Agreeing the product roadmap* stage 2, *Reviewing whether an improvement achieved its aim* stage 3) | No `uses` change named; listed only. |
| Q-057 optional input row for `architecture-and-framework-selection`; Q-126 validation in a Product Team sandbox | Named by no source as a change. |
| Product Team code for "above the limit and Governance has not decided" (Q-024) | No source names it; `bss.undecided.purchase-above-outside-buying-limit` stays in `product-purchasing.yaml` until a code replaces it. |
| Rows for the Business Support and Management graphs (remove `bss:capability/consensus-facilitation` `precedes` `pt:capability/deadlock-escalation`; remove `mgmt:capability/leave-administration` `precedes` `pt:capability/long-absence-cover`; Q-038 edges for `bss:` and `tech:`; re-point `vendor-security-requirements-guidance` `precedes` `team-vendor-management` to `vendor-security-requirements`; C-31 item 2 and J7 to J9 edges) | Other teams' files; their stewards' work. Also `bss-legal`'s own contract (`contract-ending-and-transfer-support.md`) row for the new `requires` edge. |
| `bss.undecided.*` and `mgmt.undecided.*` retirements named in the Product Team notes (for example `bss.undecided.credit-or-refund-outside-pricing-limit`, `mgmt.undecided.credit-or-refund-above-pricing-limit`) | Other teams' `errors.md`. |
| Competency questions and the older review notes that still name retired codes (`ontologies/product-team/domain-models/competency-questions.md`; the generated journey map) | Not updated, as in earlier applies. |
| Context-map rows implied in the notes | The cartographer's. |
| `errors.md` line 333 (`financial-risk-report-handover-not-agreed` row) still mentions `budget-comparison-handover-not-agreed` in its text | A prose mention in another code's row; left as history. |

## Still open

- The accountable role for `above-limit-purchase-decision`, who sends a matter to the board and records its answer, who covers the governance role (Management open question 13): role questions.
- Open-register item for `mgmt-finance-investor-relations`' confirmation of the second leg of Q-095 is still without an answer.
- Events with no other side (Q-100 vendor-check result, Q-089 (a) pricing advice for a proposed product, the case-start notice to the member's team, the closure of a declared emergency): no event id exists; the inputs are designed and nothing is consumed.
- `hiring-ended` for "nobody selected, vacancy given up" still has no end event (`member-selection-and-hiring` open question 8).

## For The Board

- C-32 is carried through as stated (hiring: direction only). It also bears on the tool design of `mgmt:operation/escalated-deadlock-resolution/hand-over-outcome` and on the Management and Technical copies of the board-answer wording (`mgmt-strategy-governance`, `tech-team-management`), which those stewards should match: a Technical or Business Support hiring decision follows the same rule.
- One choice for The Board or `pt-customer-experience`: the stage 4 `uses` of `pt:journey/emergency-referral` (see Not applied).
