---
id: mgmt:review/open-register-3-apply/bss-procurement-advisory
status: draft
owner: Business Support Team (Procurement Advisory)
---

# Third open register, apply: bss-procurement-advisory

Items carried through for Procurement Advisory (Sourcing & purchasing advice, Vendor management advice): bss3-021, bss3-022, bss3-023, bss3-024 (my side), bss3-034, pt3-030 (my side), P-06, P-07, P-08 (bss3-054 values 1 and 2, bss3-055), R-11 (bss3-079, my side), R-37 (pt3-077, my side), and the notes P-11 and P-13 where my files mention vendor checks. The escalation path (E-0 to E-3) touches nothing in this domain: no entry, specification, contract or tool design of mine sends a matter to Governance or The Board. Nothing was committed. I had no shell in this pass, so no check script was run; the stewards should run `validate_catalog.py`, `validate_tools.py`, `generate_tools.py` and `generate_catalog_index.py --check` after Step 2.

## Changed

| File | Change | Source |
| --- | --- | --- |
| `ontologies/business-support/knowledge-catalog/contracts/budget-and-limit-guidance.md` | The team's budget is now only the budget line and amount the team shares with its request, from the team itself. Removed the error row for `bss.undecided.team-budget-handover-to-sourcing`, with a sentence saying it is retired. Reworded the precondition text, the Related capabilities row to `expense-advice` and the Links line. Added a source line. | bss3-034 |
| `ontologies/business-support/knowledge-catalog/capabilities/budget-and-limit-guidance.md` | "Where it sits" and open question 7 (now settled) say the same. | bss3-034 |
| `ontologies/business-support/tools/operations/budget-and-limit-guidance.yaml` | The budget input of `check-fit-within-budget-and-limits` and `propose-budget-and-limit-guidance` now comes `from: pt:subdomain/purchasing-outside-services` (what the team shares), not from Pricing, budgeting & expense advisory. Removed `bss.undecided.team-budget-handover-to-sourcing` from both `errors` lists. | bss3-034 |
| `ontologies/business-support/knowledge-catalog/contracts/sourcing-options-advice.md` | Same budget input change, and the code's error row removed with a retirement note. Guarantee 8: an AI model provider account falls under the team's outside-buying limit, with no separate figure. Open question 2: "used across teams" stays open with no proposal; it is Procurement's to publish. Added a source line. | bss3-034, P-07, bss3-054 value 3 |
| `ontologies/business-support/knowledge-catalog/capabilities/sourcing-options-advice.md` | The model provider exception, open question 2, the "team budgets" sentence and the Contract line say the same. | P-07, bss3-034 |
| `ontologies/business-support/knowledge-catalog/specifications/sourcing-options-advice.feature` | One step added to the model provider scenario: the limit is the team's outside-buying limit, with no separate limit. A source line was added. No new scenario. | P-07 |
| `ontologies/business-support/tools/operations/sourcing-options-advice.yaml` | The budget input now comes from the team (`required: conditional`). The code was removed from `issue-sourcing-options`. | bss3-034 |
| `ontologies/business-support/knowledge-catalog/capabilities/quote-comparison.md` | The eight elements are written into Exceptions. Open question 1 is now settled; the template is still not written. A source line was added. | P-08 (bss3-055) |
| `ontologies/business-support/knowledge-catalog/contracts/quote-comparison.md` | The Inputs row, guarantee 1, guarantee 6 (the eight elements; a missing element is flagged as a gap, never assumed) and open question 1 (settled) are updated. A source line was added. | P-08 |
| `ontologies/business-support/knowledge-catalog/specifications/quote-comparison.feature` | One step added naming the eight elements. **One new scenario**: "An element a quote leaves out is flagged as a gap, never assumed". The header was updated. | P-08 |
| `ontologies/business-support/tools/operations/quote-comparison.yaml` | The input note lists the eight elements. The `open_note` no longer lists the elements as open. | P-08 |
| `ontologies/business-support/knowledge-catalog/capabilities/renewal-and-exit-advice.md` | The warning goes 30 days before the notice date and again 7 days before (Exceptions). Open question 5 cites P-13 and P-11 as policy held elsewhere; neither makes the advice wait. Open question 9 is settled by R-37 and pt3-030. New open question 12 covers a notice date stated fewer than 30 days ahead. A source line was added. | P-06, R-37, pt3-030, P-11, P-13 |
| `ontologies/business-support/knowledge-catalog/contracts/renewal-and-exit-advice.md` | Guarantee 7 now carries the 30-day and 7-day timing and cites two scenarios. Open question 11 is settled, except for a date fewer than 30 days ahead. New open questions 12 (R-37 and pt3-030, settled) and 13 (P-13, in part). A source line was added. | P-06, R-37, pt3-030, P-13 |
| `ontologies/business-support/knowledge-catalog/specifications/renewal-and-exit-advice.feature` | The warning scenario now fires "30 days before the notice date". **One new scenario**: "A second warning goes 7 days before the notice date if the advice is still not ready". The header was updated. | P-06 |
| `ontologies/business-support/tools/operations/renewal-and-exit-advice.yaml` | `issue-advice-not-ready-warning`: `when_to_use`, the input note and the `open_note` carry the 30-day and 7-day timing. The `open_questions` lines on the team's decision (R-37, pt3-030) and the re-check (P-13) are updated. | P-06, R-37, pt3-030, P-13 |
| `ontologies/business-support/knowledge-catalog/contracts/vendor-selection-guidance.md` | The Related capabilities row now starts from `bss:capability/vendor-security-requirements`, still `precedes`, with the note agreed in round 1. | bss3-021 |
| `ontologies/business-support/knowledge-catalog/contracts/vendor-security-requirements-guidance.md` | Removed the `parallel_with data-protection-impact-checks` and `precedes vendor-selection-guidance` rows, and added a paragraph saying where they moved (C-31 B kept). The Inputs row for the signed-off result names R-11 and the event of bss3-024. The sign-off role (R-11) is written in two places. Open question 1 records bss3-023. Open question 6 is now `bss-data-management-security`'s. A source line was added. | bss3-021, bss3-023, bss3-024, R-11 |
| `ontologies/business-support/knowledge-catalog/capabilities/vendor-security-requirements-guidance.md` | "How it is done" records the mode reason as agreed by Business Support and names the sign-off role. Open questions 1 and 6 updated. | bss3-023, R-11, bss3-021 |
| `ontologies/business-support/tools/operations/vendor-security-requirements-guidance.yaml` | **New `consumes` event** `bss:event/vendor-security-requirements/vendor-assessment-result-approved` on `bss:catalog/contract/security-policy-risk-to-vendor-management-vendor-security-requirements`, for operation `read-vendor-check-result`. The input note and the `open_note` (R-11) are updated. | bss3-024 (round 1, `bss-data-management-security`: "so that `read-vendor-check-result` ... consume it"), R-11 |
| `ontologies/business-support/domain-models/competency-questions.md` | Retest lines added under `bss-purchase-01` (P-08 closes gap 1) and `bss-renewal-03` (R-37 closes gap 5; P-06 covers part of gap 3). The results were not regraded. | bss3-009 (my own questions) |

Scenario count: two scenarios added (quote comparison +1, renewal and exit advice +1).

bss3-022 is already applied in my files: `bss.declined.vendor-check-result-not-accepted` is cited by none of my files, and `errors.md` line 454 already marks it retired. The condition of `bss-data-management-security` is met. None of the five kept codes (`errors.md` lines 397, 413, 453, 457, 461) says that the guidance holds, approves or signs off the check.

## Graph changes needed

In `ontologies/business-support/knowledge-graph/graph.yaml`:

1. **Remove** (bss3-021) these edges:
   - `bss:capability/vendor-security-requirements-guidance` `precedes` `bss:capability/vendor-selection-guidance` (around line 24663);
   - `bss:capability/vendor-security-requirements-guidance` `parallel_with` `bss:capability/data-protection-impact-checks` (around line 24657);
   - its reverse, `bss:capability/data-protection-impact-checks` `parallel_with` `bss:capability/vendor-security-requirements-guidance` (around line 24603).
2. **Add** (bss3-021) these edges:
   - `bss:capability/vendor-security-requirements` `precedes` `bss:capability/vendor-selection-guidance`, with `basis` "bss:catalog/contract/vendor-security-requirements; bss:catalog/contract/vendor-selection-guidance; BOARD-ANSWERS C-27; open-register-3 bss3-021" and `note` "The check before the team's choice; the result is advice, so not requires. Stage 3 before stage 4. Moved from vendor-security-requirements-guidance (Q-067 rule).";
   - `bss:capability/vendor-security-requirements` `parallel_with` `bss:capability/data-protection-impact-checks`, and the reverse, with the same `basis` as the removed pair and `note` "Same stage 3; no source orders them or joins their results. Moved from vendor-security-requirements-guidance (Q-067 rule).".

   Do not draw `sourcing-options-advice` `precedes` `vendor-security-requirements` (C-31 B).
3. **No change** (bss3-023): keep `props.mode_reason` of `bss:capability/vendor-security-requirements-guidance` as it is. Record it as agreed by Business Support.
4. **R-11** (bss3-079): `bss:role/security-risk-architect` signs off the check, and `bss:role/privacy-officer` contributes where personal data is involved. Both roles and the capability `bss:capability/vendor-security-requirements` belong to `bss-data-management-security`. Any `owned_by` or `relates_to` edge (for example, the Privacy officer `relates_to` `bss:capability/vendor-security-requirements` with role "contributes where personal data is involved (R-11)") is for that agent and the steward to confirm. No role in my domain changes. `bss:role/vendor-security-liaison` keeps no sign-off.
5. **No journey stage change** from my items.

## Error codes needed

| Code | Action | Note |
| --- | --- | --- |
| `bss.undecided.team-budget-handover-to-sourcing` | **Retire** (bss3-034); replacement: none (the team shares the budget line and amount with its request) | I removed it from my files. It is still cited in `contracts/expense-advice.md`, `tools/operations/expense-advice.yaml` and `contracts/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md` (`bss-financial-advisory`'s files), and in `domain-models/competency-questions.md` and `domain-models/reviews/recruiting-partner-engagement.md` (records). Retire it once those contracts and tool designs no longer cite it. |
| `bss.declined.vendor-check-result-not-accepted` | Already retired (`errors.md` line 454); nothing more | bss3-022 |
| `bss.not-ready.vendor-evidence-not-provided`, `bss.undecided.vendor-evidence-acceptable`, `bss.not-ready.vendor-check-result-not-approved`, `bss.not-found.no-vendor-check-result`, `bss.declined.vendor-check-is-not-a-purchase-decision` | Keep as worded | bss3-022: the condition is met |
| `bss.undecided.vendor-check-required` | Keep for now | P-13 sets when a renewal needs a re-check. Carrying it into the check, and narrowing or retiring the code, is for `bss-data-management-security`. |

No new code is needed.

## Context-map links implied

None new. The budget row "team budgets" (Pricing, budgeting & expense advisory to Sourcing & purchasing advice, Business Support internal row 80) is to be **reworded** under bss3-034 so it does not imply an automatic hand-over. Suggested label: "the budget line and amount a team shares with its request". The rewording is for the cartographer; both ends are in Business Support, so only one map changes.

## Other domains' files

| File | Change | Owner |
| --- | --- | --- |
| `ontologies/business-support/knowledge-catalog/contracts/pricing-budgeting-expense-advisory-to-sourcing-purchasing-team-budgets.md` | Under bss3-034: remove the error row for `bss.undecided.team-budget-handover-to-sourcing`. Change "Exposed" to "the budget line and amount the team shares with its request; nothing passes automatically". Close open questions 2 and 3 (the budget passes only with the team's request and on its say). Also change line 80, "Procurement Advisory side: none written yet": my side is now the budget inputs of `budget-and-limit-guidance` and `sourcing-options-advice`. | `bss-financial-advisory` |
| `ontologies/business-support/knowledge-catalog/contracts/expense-advice.md`, `ontologies/business-support/tools/operations/expense-advice.yaml` | Remove `bss.undecided.team-budget-handover-to-sourcing` (bss3-034) | `bss-financial-advisory` |
| `ontologies/business-support/knowledge-catalog/contracts/security-policy-risk-to-vendor-management-vendor-security-requirements.md` | Add the event `bss:event/vendor-security-requirements/vendor-assessment-result-approved`, read-only, with `read-vendor-check-result` as the consumer on my side (bss3-024). Without it my new `consumes` entry warns "consumed, not emitted". | `bss-data-management-security` |
| `ontologies/business-support/tools/operations/vendor-security-requirements.yaml` | `emits` `vendor-assessment-result-approved` from `approve-vendor-assessment-result` (bss3-024). Name the Privacy officer's contribution (R-11). | `bss-data-management-security` |
| `ontologies/business-support/knowledge-catalog/contracts/vendor-security-requirements.md`, `data-protection-impact-checks.md` | Related capabilities rows for the two edges moved under bss3-021 | `bss-data-management-security` |
| `ontologies/product-team/tools/operations/team-vendor-management.yaml`, `ontologies/product-team/knowledge-catalog/contracts/team-vendor-management.md` | pt3-030 with R-37 settled: add `record-vendor-renewal-decision` and retire `pt.undecided.vendor-renewal-decision-route`. The renewal advice is a conditional input, never a precondition of an order. | `pt-finance` |

## Collisions with points to confirm

None of the FINAL-SET section 9 points touches my files. P-07 and point 10 (bss3-054 value 3) are consistent with what I wrote: value 3 stays open in `sourcing-options-advice` with no proposal.

## Open points

1. **A notice date stated fewer than 30 days ahead.** P-06 sets warnings at 30 and 7 days before the date. It does not say whether the first warning goes at once when the team states a date that is already closer than 30 days. This changes no stage, owner or outcome. It is parked in the `renewal-and-exit-advice` entry (open question 12). Park it in the Business Support domain map's open questions.
2. **How each P-08 element is shown** (for example, one-off and recurring costs apart, or how taxes and fees are shown) is not part of The Board's answer. My round-1 Proposal A had more detail, which I did not write in. The template is still not written. This changes no outcome; it is parked.
3. **"Used across teams"** (bss3-054 value 3) stays open with no proposal and belongs to `mgmt-shared-operations`.
4. **The outside-buying limit has no value** (mgmt3-075). P-07 and the budget-and-limit guidance depend on it.
5. **Not in this register, noticed while reading:** `budget-and-limit-guidance` still raises `bss.undecided.purchase-above-outside-buying-limit` and says "no route is recorded" above a limit. Since then, D-07 (open register 2) records an above-limit purchase branch to `mgmt:capability/above-limit-purchase-decision`, and R-31 names the CEO as the decider, with the Corporate secretary recording the exception. No source in this register addresses my files on this point, so I changed nothing. List it for the next register: it would change a specification outcome of `budget-and-limit-guidance` and `bss:journey/over-limit-purchase-advice`.
6. **The P-11 and P-13 wording** in my files only points to Legal's and Data Management & Security's policy content. I did not write those policies into my files.
