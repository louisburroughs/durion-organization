---
id: mgmt:domain-model/review/open-register/apply/bss-procurement-advisory
status: draft
owner: Management Team (Governance)
---

# Open register apply: bss-procurement-advisory

Items carried: bss-054, bss-086, bss-022 (T rows decided in `FINAL-SET.md`); bss-021, bss-051, bss-091 (W rows of `register-business-support.md`). The source line added to each entry changed is `- ontologies/management/domain-models/reviews/open-register/FINAL-SET.md (<item id>)`. I edited no graph, `errors.md`, glossary, log, index, domain map, context map, diagram or generated file, and I ran no checks (no shell).

## Changed

Paths are under `ontologies/business-support/` unless they start with another folder.

| Item | File | What changed |
| --- | --- | --- |
| bss-054 | `tools/operations/budget-and-limit-guidance.yaml` | Mode set to `ai-led-human-approved`; version 0.2.0. The `issue-budget-and-limit-guidance` command (review after effect) replaced by `propose-budget-and-limit-guidance` (approval `before_effect`, Sourcing advisor) and `approve-budget-and-limit-guidance` (approval `before_effect`, `ai_agent: none`), as in `budget-planning-advice.yaml`. Event now emitted by the approve operation. Open question on review timing marked settled. No new error code. |
| bss-054 | `knowledge-catalog/capabilities/budget-and-limit-guidance.md` | "How it is done" states the new mode (secondary deterministic, reason citing Finance other 16); open question 6 settled in part; source lines. |
| bss-054 | `knowledge-catalog/specifications/budget-and-limit-guidance.feature` | New scenario "The guidance is reviewed by a person before the team receives it". |
| bss-054 | `knowledge-catalog/contracts/budget-and-limit-guidance.md` | New guarantee 9 (no guidance before the Sourcing advisor's review; review is of the guidance only); open question 4 settled in part; source lines. |
| bss-086 | `knowledge-catalog/capabilities/renewal-and-exit-advice.md` | Exception "A vendor already failing" states the confirmed reading ("also covers a vendor already failing, not only a vendor to be bought"); source line. |
| bss-086 | `knowledge-catalog/contracts/renewal-and-exit-advice.md` | Guarantee 9 cites the confirmation and its scenario; source line. |
| bss-086 | `knowledge-catalog/specifications/renewal-and-exit-advice.feature` | New scenario "A vendor that is already failing is advised on the way out". |
| bss-051 | `knowledge-catalog/capabilities/renewal-and-exit-advice.md` | Exception on exit and data-return terms: Data loss recovery support takes no part in stage 4; the stage is now examined; source line. |
| bss-051 | `knowledge-catalog/contracts/renewal-and-exit-advice.md` | New guarantee 10 (advice on exit and data-return terms at stage 4 of `bss:journey/vendor-dependency-preparation`; Contract support drafts); paragraph on that stage rewritten; source line. |
| bss-051 | `knowledge-catalog/specifications/renewal-and-exit-advice.feature` | New scenario "Advice on exit and data-return terms is given here and the terms are drafted in Contract support". |
| bss-051 | `tools/operations/renewal-and-exit-advice.yaml` | `propose-renewal-and-exit-advice` now lists guarantee 10. |
| bss-091 | `tools/operations/renewal-and-exit-advice.yaml` | New operation `issue-advice-not-ready-warning` (Procurement Advisory 3: the warning before the notice date; carries no advice); the open question that said it was missing replaced. |
| bss-091 | `tools/operations/quote-comparison.yaml` | New operation `issue-corrected-quote-comparison` (correction notice after a wrong comparison, even after ordering); the correction text and output removed from `issue-quote-comparison`, which no longer cites guarantee 9. |
| bss-091 | `knowledge-catalog/capabilities/quote-comparison.md` | Source line. |
| bss-091 | `knowledge-catalog/contracts/quote-comparison.md` | Source line. |
| bss-022 | `knowledge-catalog/capabilities/vendor-dependency-advice.md` | Where it sits: the one row "Vendor management advice" to the Product Team stated; open question 4 settled; source line. |
| bss-022 | `knowledge-catalog/capabilities/vendor-security-requirements-guidance.md` | Where it sits: the same row carries the security part; request and result in the other direction stay open; source line. |
| bss-021 | `domain-models/competency-questions.md` | `bss-vendor-exit-02`: gap (5) closed in part (a team vendor's risk reaches Enterprise risk through the team's own risk report); flagged for retest. |

## Graph changes needed

| Item | Team graph | Change |
| --- | --- | --- |
| bss-054 | Business Support | Node `bss:capability/budget-and-limit-guidance` (existing): `props.mode` from `ai-autonomous` to `ai-led-human-approved`; `props.mode_secondary` stays `[deterministic]`; `props.provider` stays `in-house`; `props.mode_reason` to "AI prepares the explanation of how a purchase fits within published limits and the team's budget; a person reviews the guidance before it reaches the team (Product Team decision Finance other 16); the limits and budget are checked by code." No edge, `owned_by` or journey-stage change. |

## Error codes needed

None. Every code used by the new and changed operations is already defined (`bss.not-ready.renewal-and-exit-advice-not-approved`, `bss.not-found.no-quote-comparison-given`, `bss.declined.vendor-choice-stays-with-team` and those the earlier operations already used).

## Context-map links implied

| Item | From (team, subdomain) | To (team, subdomain) | Message or service | Pattern |
| --- | --- | --- | --- | --- |
| bss-022 | Business Support, Vendor management advice (`bss:subdomain/vendor-management`) | Product Team, Purchasing & outside services (`pt:subdomain/purchasing-outside-services`) | "Vendor management advice": supplier-risk guidance and checklist, on request, for a team's own vendor contract, out to the team, through `bss:capability/vendor-dependency-advice` (with `bss:capability/vendor-security-requirements-guidance` for the security part). The existing row "Sourcing & purchasing advice" is left as it is. Add the row to both teams' maps and diagrams; the Product Team's receiving row gets the same words (`pt:capability/team-vendor-management`, advice only). | Same pattern as the existing row "sourcing and vendor advice" (out to the team, advice and no gate) |

## Domain map

None. The Procurement row already states the guidance and checklist on request (open points P2, applied earlier); nothing in `domain-map.md` states an old position that bss-022, bss-054 or bss-086 contradicts.

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| bss-054, bss-091 | `knowledge-steward` (Business Support) | `tools/permissions.yaml`, `tools/access-capabilities.yaml` (then `generate_tools.py`) | Add permissions `bss:permission/budget-and-limit-guidance/propose-budget-and-limit-guidance`, `.../approve-budget-and-limit-guidance`, `bss:permission/renewal-and-exit-advice/issue-advice-not-ready-warning`, `bss:permission/quote-comparison/issue-corrected-quote-comparison`; remove `bss:permission/budget-and-limit-guidance/issue-budget-and-limit-guidance` (no operation uses it now); regenerate the lexicon. |
| bss-022 | `pt-finance` | `ontologies/product-team/domain-models/context-map.md` (receiving row) | Same words as the Business Support row (supplier-risk guidance and checklist from Vendor management advice, advice only, received by Purchasing & outside services); `pt-finance` stands aside, so no change to its capability files is expected. |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss-052 | P row (values missing for Procurement Advisory 3 and 4): policy content, left open; not answered. |
| bss-105 | P row (the "short fixed set" of quote elements, Procurement Advisory 1): list content, left open; the quote-comparison files still say the set is not listed. |
| bss-019, bss-024 | Duplicates of mgmt-008 and mgmt-010, owned by `mgmt-shared-operations`; nothing in my files to change. |
| bss-068 | Decided: no new row from Procurement Advisory to the Technical record. Nothing in my files states otherwise. |
| bss-033, tech-061, pt-082, pt-085 | Named for agreement from `bss-procurement-advisory`; I can live with each as worded (`training-provider-review` mode kept; paid training bought by the team within its budget line with Procurement Advisory as advice and not a gate; incident summary as a conditional input to `pt:capability/team-vendor-management`; ordering under a shared contract adds no gate). No file of my domain changes. |
| bss-022 | The cross-domain contract for the new row "Vendor management advice" is not written; it needs the row in both context maps first. The other Vendor management capabilities (vendor selection, performance review, renewal and exit advice) still say they have no row of their own to a Product Team; the decision widens the row for supplier-risk guidance and the checklist only, so I did not change them. |
| bss-091 | `issue-advice-not-ready-warning` carries an approval before effect because the capability's mode is `ai-led-human-approved` and the rule for that mode requires it; a person's approval ahead of a deadline warning could delay it. The steward may prefer a deterministic part with review after effect. Left in the operation's `open_note`. |
| bss-021 | `bss-vendor-exit-02` is flagged for retest, not retested; gaps (1) to (4) of the question stand. |
