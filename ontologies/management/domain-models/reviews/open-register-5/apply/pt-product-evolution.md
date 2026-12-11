---
id: mgmt:review/open-register-5-apply/pt-product-evolution
status: draft
owner: pt:domain/product-evolution
---

# Fifth open register apply: pt-product-evolution (step 1)

Paths below are relative to `ontologies/product-team/` unless stated.

## Changed

- **pt5-052** (applied). `tools/operations/roadmap-prioritization.yaml`: `record-prioritization-proposal` gains the optional conditional output "A request for compliant alternatives" to `bss:subdomain/regulatory-compliance-advisory`; the `open_questions` note that said it was not added now says it is added, with no event id. `knowledge-catalog/contracts/roadmap-prioritization.md`: the same output row in Outputs; source `open-register-5/FINAL-SET.md (pt5-052)` added. The `compliant-path-design.yaml` input `from` belongs to `bss-legal` (see Other domains' files).
- **pt5-054** (applied, my side). `tools/operations/improvement-outcome-review.yaml`: `propose-outcome-conclusion` gains the conditional input "Feedback evidence on a delivered improvement" from `pt:subdomain/customer-feedback-discovery`; there is a new `events` section that consumes `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued` on `pt:catalog/contract/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs`. The old "not yet designed" note was removed. `knowledge-catalog/contracts/improvement-outcome-review.md`: new input row, the cross-domain contract in Links and in the `sources`, and open question 4 marked settled.
- **pt5-046** (applied, my side). `knowledge-catalog/contracts/product-handover.md` precondition 4 and `tools/operations/product-handover.yaml` (input "The receiving team's consensus to take the product"): an input fact with no context-map row. The receiving team's `pt:role/consensus-facilitator` records it in that team's Consensus decisions & escalation. It is a precondition of stage 1, "Planning of the handover", of `pt:journey/product-transfer`. The graph part is under Graph changes needed.
- **pt5-028** (applied, my side). Management named the id `mgmt:event/product-succession-and-retirement/retirement-completion-confirmed`; its own design still marks it Proposed. `tools/operations/product-retirement-execution.yaml`: a `consumes` entry on `record-retirement-complete`, plus updated input note, `open_note` and `open_questions`. `knowledge-catalog/contracts/product-succession-continuity-to-product-portfolio-management-retirement-completion.md`: Exposed row and open question 1 now settled. `knowledge-catalog/capabilities/product-retirement-execution.md`: open question 5.
- **P-30, P-31 (pt5-075)** (applied, draft). `knowledge-catalog/capabilities/product-health-assessment.md` open question 2 and `knowledge-catalog/contracts/product-health-assessment.md` open question 2 now say:
  - A product's failure is never automatic. Product portfolio management opens a review when named signals hold for a period: sustained losses beyond the approved budget, a declining health assessment, or a key dependency the team cannot cover.
  - The review chooses improve, transfer, split, cover or retire.
  - Figures and periods are not set.
  - A failing team is judged on signs of poor decision-making, not on its product's results. Which signs count is still open.
  - Source `BOARD-ANSWERS.md (P-30, P-31)` added to both.
  - `pt.undecided.product-health-criteria` stays in use because the figures are still open.
- **P-25 (pt5-070)** (applied). The standing default review stays, with its flag "figures not checked against a Durion number". Each statement now cites P-25 and says the default is rechecked after the first venture's results. Files: `knowledge-catalog/contracts/product-results-reporting.md` (guarantee 6), `knowledge-catalog/contracts/new-venture-proposal.md` (guarantee 5), `knowledge-catalog/capabilities/new-venture-proposal.md`, `knowledge-catalog/contracts/product-business-model-outline.md` (guarantee 7), `knowledge-catalog/capabilities/product-business-model-outline.md` (open question 1).
- **pt5-091, two-boards sweep** (applied in my files). "never sends … to The Board itself" now reads "to the board of directors itself", and "The Board weighs in only when the Management Team cannot reach consensus" now reads "the board of directors weighs in …". Files:
  - `knowledge-catalog/capabilities/roadmap-prioritization.md`
  - `knowledge-catalog/contracts/roadmap-prioritization.md`
  - `knowledge-catalog/capabilities/product-continuity-planning.md`
  - `knowledge-catalog/contracts/product-continuity-planning.md` (2 lines)
  - `knowledge-catalog/capabilities/succession-case-preparation.md`
  - `knowledge-catalog/contracts/succession-case-preparation.md`
  - `knowledge-catalog/specifications/succession-case-preparation.feature`

  Decision citations stay as they are ("The Board's choice", "confirmed by The Board", "(The Board, … 2026)", "for The Board to confirm").

## Graph changes needed (exact ids)

1. **pt5-048:** in `pt:journey/product-retirement`, stage 9 "Report of completion to the Management Team", set roles to `["pt:role/retirement-coordinator", "pt:role/team-governance-liaison", "mgmt:role/portfolio-steward"]`. Today the roles are `["pt:role/team-governance-liaison", "mgmt:role/portfolio-steward"]`.
2. **pt5-046:** in `pt:journey/product-transfer`, stage 1 "Planning of the handover", record a precondition: for an existing receiving Product Team, that team's consensus to take the product, recorded by the receiving team's `pt:role/consensus-facilitator` in `pt:subdomain/consensus-decisions-escalation`. No new stage, no new role and no context-map row. The steward chooses the form, for example a stage note or a `gap` text; no source names a field.

## Error codes needed

None. Keep `pt.undecided.product-health-criteria`: P-30 leaves the figures and periods open, and P-31 leaves the team signs open.

## Context-map links implied

None. pt5-046 is explicitly "no context-map row". pt5-052, pt5-054 and pt5-028 use rows already drawn: Product roadmap & improvement / Regulatory compliance advisory (two-way); "feedback & needs"; Product succession & continuity / Product portfolio management (two-way). The pt5-051 coupling pairs are the cartographer's.

## Other domains' files

| Owner | File | Change |
| --- | --- | --- |
| `bss-legal` | `ontologies/business-support/tools/operations/compliant-path-design.yaml`, line 35, input "The team's plan and what blocks it" | Add `from: "pt:subdomain/product-roadmap-improvement"` next to `pt:subdomain/marketing` (pt5-052) |
| `pt-customer-experience` | `tools/operations/feedback-collection-and-consolidation.yaml` (`issue-improvement-feedback-evidence` `open_note`; first `open_questions` item) and `knowledge-catalog/contracts/customer-feedback-discovery-to-product-roadmap-improvement-feedback-needs.md` (Exposed row "Feedback evidence on a delivered improvement") | Drop the "Proposed" mark on the event id and the operation (pt5-054). Say Improvement outcome review now consumes the event |
| `mgmt-strategy-governance` | `ontologies/management/tools/operations/product-succession-and-retirement.yaml`, the comment above the `retirement-completion-confirmed` event and the first `open_questions` item | Optional: note the consumer `pt:operation/product-retirement-execution/record-retirement-complete` (pt5-028, mgmt5-070). Whether to drop "Proposed id" is Management's call |
| `knowledge-steward` (Product Team) | `domain-models/competency-questions.md`, `pt-ending-02` | Set "Answered today" to **partly** (pt5-016), using the retest note under W rows |

## W rows done and not done

- **pt5-016 (done, my part: retest note).** Retest of `pt-ending-02` on 11 December 2026:
  - Now carried by an event:
    - The completion report goes out as `pt:event/product-retirement-execution/retirement-steps-done`.
    - The confirmation comes back as `mgmt:event/product-succession-and-retirement/retirement-completion-confirmed`.
    - Both use `product-succession-continuity-to-product-portfolio-management-retirement-completion`.
  - Rows now drawn: the signed notices, the data rules, the off-boarding case and the switch-off order.
  - Still no row or contract: the retirement decision coming in (contract open question 1). The personal-data flags on the prepared documents are still open.
  - Grade: **partly**. The steward records it.
- **pt5-018 (done).** No `description: TODO` is left in `tools/permissions.yaml` or `tools/access-capabilities.yaml` for my 20 capabilities. The new output adds no permission.
- **pt5-024 (done, my part: agreement).** I agree with `knowledge-catalog/contracts/marketing-to-product-roadmap-improvement-launch-review.md` as written: the review comes back only once a person records it, and it changes no roadmap. pt-go-to-market can close its open question 1 on agreement. *Proposal (not applied; needs a decision):* Roadmap prioritization's `record-prioritization-proposal` takes the launch review in as a conditional input, the same way it takes usage insights. It builds on that contract's "Use the review in its own roadmap work". No receiving operation is added until it is agreed.
- **pt5-028 (done)**, see Changed.
- **pt5-091 (done in my files)**, see Changed.
- **pt5-052, pt5-054, pt5-046 (done, my side)**; **pt5-048 (not done: graph, steward)**.
- **pt5-082, pt5-086 (not mine to do):** evidence items for the research librarian (E-04: keep listed, retry).

## Open points

1. P-30: the loss, health and dependency figures and periods are not set (for The Board to set). P-31: which signs of poor decision-making count is not set. Nothing was invented.
2. pt5-028: the event id is still marked Proposed on Management's side.
3. pt5-052: no event id is named for the request for compliant alternatives, so no `emits` entry was written. The tool check may warn.
4. pt5-046: the graph form of a stage precondition is not named by any source (Graph changes needed 2).
5. No checks or generators were run (`validate_tools.py`, `validate_catalog.py`, `generate_tools.py`); the four edited YAML files parse.

## Stage 2

Searched every file in `apply/` for `pt-product-evolution` and my 20 capability slugs. Three rows name me.

**Rows applied**

- `apply/pt-customer-experience.md`, pt5-054: conditional input and `consumes` entry for `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued` in `tools/operations/improvement-outcome-review.yaml` (applied in step 1; checked present, lines 56 and 210). No new edit.
- `apply/pt-management.md`, pt5-046: the receiving team's consensus as a precondition of stage 1 of `pt:journey/product-transfer` (applied: my files in step 1; the graph `gap` text by the Product Team steward, `apply/steward-product-team.md`). No new edit.

**Rows not applied**

- `apply/pt-go-to-market.md`, pt5-024, "name its receiving operation" for `marketing-to-product-roadmap-improvement-launch-review` (not applied: no source names the operation; my step 1 Proposal, a conditional input on `roadmap-prioritization`'s `record-prioritization-proposal`, needs a decision first). The agreement part is done (step 1, W rows).

**Checks**

- `python3 scripts/validate_tools.py`: 2 errors, neither in my files (`bss` `quote-comparison.yaml`, `mgmt` `break-glass-access-custody.yaml`). One warning in my files: `pt:event/product-results-reporting/product-results-reported` has no consumer. Left as is: no source names the consumer, and the consumer would be in another domain.
- `python3 scripts/validate_catalog.py`: 0 errors.

**Still needed from a steward**

- None. `pt-ending-02` is already **partly** (pt5-016, `apply/steward-product-team.md`).
