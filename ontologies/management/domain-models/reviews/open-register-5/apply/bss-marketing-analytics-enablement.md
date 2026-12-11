---
id: mgmt:review/open-register-5-apply/bss-marketing-analytics-enablement
status: draft
owner: Business Support Team
---

# Apply, step 1: bss-marketing-analytics-enablement

Items carried: bss5-036, bss5-037, bss5-038, bss5-039 (FINAL-SET.md), P-15 A (bss5-064), W bss5-013 (own questions), W bss5-092 (two-boards sweep). bss5-034 and bss5-035 name this agent but change none of its files (ROUND-2-OUTCOME: "named the row but takes no part").

## Changed

All under `ontologies/business-support/`.

- **bss5-036 A and P-15 A (retention of the archive), draft.** Records management & retention's retention schedule covers the archive; the owning subdomain keeps it; the archive keeps a retired item for one retention period for retired reference material, counted from the date it is withdrawn. No figure written ("The figure is not yet set; P-15 leaves it to The Board").
  - Capability entries, "The archive" bullet and the C10 open question: `knowledge-catalog/capabilities/marketing-method-library.md`, `analytics-method-library.md`, `marketing-template-provision.md`, `marketing-training-delivery.md`, `analytics-training-delivery.md`.
  - Contracts, the C10 sentence in the settled open question: `knowledge-catalog/contracts/` same five files.
  - Tool designs, retention note (`when_not_to_use` and `open_note` of each withdraw and read-archived operation, and `open_questions`): `tools/operations/` same five files.
- **bss5-037 (Proposal, as agreed).** `tools/operations/reporting-standards-definition.yaml`: new `withdraw-retired-standard` (command, `ai_agent: with_person`, approval by `bss:role/analytics-methods-steward` before effect, guarantee 8, error `bss.not-ready.notice-period-not-ended`) and `read-archived-standard` (query, same callers as `read-published-standard`, guarantee 9, reuses `bss.not-found.no-reporting-standard-published`); one `open_questions` line. `knowledge-catalog/contracts/reporting-standards-definition.md`: output row "Archived reporting standard", guarantees 8 and 9, two error rows, open question 8 (a Standards-approved standard's retirement stays open). `knowledge-catalog/specifications/reporting-standards-definition.feature`: scenarios "A retired reporting standard goes to the archive after its notice period" and "An archived reporting standard can be read for reference". `knowledge-catalog/capabilities/reporting-standards-definition.md`: "The archive" bullet.
- **bss5-038.** The steward's confirmation before effect is kept on all six withdraw operations (no change to the five existing ones; the new one has it). No `deterministic` secondary mode.
- **bss5-039.** `bss.not-ready.notice-period-not-ended` added to the `errors` list of the six withdraw operations (`withdraw-retired-method` x2, `withdraw-retired-template`, `withdraw-retired-training-offer` x2, `withdraw-retired-standard`) and an error row to the six contracts. ROUND-2-OUTCOME names `knowledge-steward` to apply it; done here in this domain's own files so the steward only needs the `errors.md` row (below).
- **W bss5-013.** Retest lines added in `domain-models/competency-questions.md` under `bss-library-review-04` and `bss-strategy-05` (both still partly). None of the flagged questions (lines 290, 299, 373, 374, 1548, 1556; `bss-capacity-shortfall-*`; the privacy-check code) is about this domain's capabilities.

## Graph changes needed

None. The new operations are not graph nodes; the capability's mode (`ai-assisted`) is unchanged.

## Error codes needed

- **Add** to `ontologies/business-support/knowledge-catalog/contracts/errors.md`: `bss.not-ready.notice-period-not-ended`. Meaning (candidate wording, bss5-039): "The item's 90-day notice period has not ended; it stays readable, marked retired, until then." Now cited by six contracts and six tool designs; `validate_tools.py` and `validate_catalog.py` fail until it is added.
- **Retire:** none. `bss.undecided.method-revision-or-retirement` is still cited by `contracts/goal-and-measure-setting-methods.md`, `contracts/market-and-competitor-research-methods.md` and their tool designs.
- **Widen:** none.

## Context-map links implied

None. The archive stays inside Business analytics methods & training and Marketing methods & training; read-archived-standard goes to the same readers as read-published-standard, on the existing row "reporting standards" (Business analytics methods & training to Product economics & profit participation). bss5-036 keeps the archive in the owning subdomain, so no row to Records management & retention is implied.

## Other domains' files

- `ontologies/business-support/knowledge-catalog/contracts/errors.md` (steward-business-support): add the code above.
- `ontologies/business-support/domain-models/domain-map.md` (steward-business-support): the open question on C10 (how long the archive keeps a retired method, template or training offer) is settled in part by bss5-036 A and P-15 A; only the figure is left.
- `bss-data-management-security`: the retention schedule's entry for "reference material" (retention-schedule-management) should name retired methods, templates, training offers and reporting standards, period counted from withdrawal, figure not set (P-15 A). Its call whether that needs a file change.

## W rows done and not done

- bss5-092 two-boards sweep: **done**, nothing to change. Every "The Board" in this domain's files is a decision citation (C-11, E-01, P-15, "policy content The Board set"); none describes a human-team step.
- bss5-013: **done** for this domain's two questions (above).
- bss5-001: nothing to run (README says all checks passed).

## Open points

1. The figure for the archive's retention period (P-15; set later, not by this agent).
2. Market and competitor research methods and Goal and measure setting methods have no review, withdraw or archive operations; they still stop on `bss.undecided.method-revision-or-retirement`. No source names operations for them (bss4-035, bss4-053 and bss5-037 name six designs only).
3. How the retirement of a reporting standard that Standards has approved for company-wide reporting works (Marketing & Analytics Enablement 10; contract open question 8).
4. bss5-084 (identifiable customer data by state or province): parked again by E-03; federal only. bss5-088 (advertising and marketing-consent rules): the host is kept listed for a retry (E-04); nothing for this agent to change until the research librarian returns.
5. The specifications of the five existing withdraw operations have no scenario for an early move refused with `bss.not-ready.notice-period-not-ended`; no source asks for one, so none was added.

## Stage 2

No row in `apply/` is addressed to this domain's files (searched every notes file for the agent name and the eleven capability slugs); `validate_tools.py` and `validate_catalog.py` report no error in this domain's files (the three tool errors are in `quote-comparison.yaml`, `break-glass-access-custody.yaml` and `risk-insight-sharing.yaml`, owned by other domains), so nothing was applied and nothing is needed from a steward.
