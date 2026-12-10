---
id: mgmt:domain-model/review/open-register-2/confirm-apply/apply-2/bss-procurement-advisory
status: draft
owner: Business Support Team (Procurement Advisory)
---

# Apply 2, step 1: bss-procurement-advisory

Carries the second confirmation cycle ([`../APPLY-2.md`](../APPLY-2.md)) into the files of Procurement Advisory (Sourcing & purchasing advice, Vendor management advice). Sources read: [`../BOARD-ANSWERS.md`](../BOARD-ANSWERS.md), [`../CHOICES.md`](../CHOICES.md), [`../ROUND-3-OUTCOME.md`](../ROUND-3-OUTCOME.md), [`../ROUND-2-OUTCOME.md`](../ROUND-2-OUTCOME.md).

What reaches this domain:

- **Q-100 option (a), confirmed by C-27 A** (ROUND-2-OUTCOME, "The items", Q-100; section 2 a, C3; W-49): the check operations leave `bss:capability/vendor-security-requirements-guidance`; it keeps the explanation, help with which evidence to gather, and the read-only `read-vendor-check-result`; event `vendor-check-result` removed. Applied.
- **C-28 A**: the guidance capability becomes AI-autonomous. Applied in the tool design and the entry; the graph is the steward's.
- **Q-067 / C-27 A / C-31 B**: stage links and edges are graph work (below). C-31 B: `bss-procurement-advisory`'s optional edge `sourcing-options-advice` `precedes` `vendor-security-requirements` is **not** applied (held back by The Board).
- **Q-105** (consent on wording): this domain's part (sourcing options advice, quote comparison and vendor selection guidance on request; buys nothing, confirms no spend) matches the existing files. No change.
- Nothing else in the sources names this domain or its capabilities' slugs (C-18 and C-19 are `mgmt-shared-operations`'; Q-101 changes `bss-people-enablement`'s files; this agent stood aside on both Q-101 options).

No shell was available: no validator or generator was run.

## Changed

Paths are under `ontologies/business-support/`.

| Source | File | What changed |
| --- | --- | --- |
| Q-100 (a); C-27 A; C-28 A; W-49 | `tools/operations/vendor-security-requirements-guidance.yaml` | Version 0.2.0. `mode` `ai-autonomous` (C-28). Removed operations `propose-vendor-check-result`, `approve-vendor-check-result`, `decline-vendor-check-result` (and so their permissions on regeneration) and the emitted event `bss:event/vendor-security-requirements-guidance/vendor-check-result`. `read-applicable-vendor-security-requirements`: `when_not_to_use` points to the check in Security policy & risk (round-1 wording); new output "Which evidence to gather for the check"; guarantees [1, 2, 3, 6, 7, 8]. `read-vendor-check-result` kept (Q-100, folded in): reads the result signed off in Security policy & risk (input from `bss:subdomain/security-policy-risk`, signed off by `bss:operation/vendor-security-requirements/approve-vendor-assessment-result`); output "Explanation of the signed-off result"; guarantees [4, 5, 8, 9, 10]; same three error codes. Header and `open_questions` rewritten |
| same | `knowledge-catalog/contracts/vendor-security-requirements-guidance.md` | Summary, inputs (evidence removed; signed-off result added as read-only), outputs (approved result and approval record removed; "which evidence to gather" and "explanation of a signed-off result" added), precondition 3 (a result has been signed off in Security policy & risk), guarantees 3 and 4 rewritten (no check, no result made, approved or declined here; a result explained only once signed off, never changed or relayed), 5 to 9 reworded to explain rather than produce. Guarantee numbers kept stable. Error table: rows for `vendor-evidence-not-provided`, `vendor-check-result-not-accepted` and `vendor-evidence-acceptable` removed, with a "No longer errors here" paragraph; `vendor-check-result-not-approved` and `no-vendor-check-result` reworded to "not signed off in Security policy & risk". Rules enforced: graph mode reason replaced by Legal 3, bss-041, Q-100, C-27. Related capabilities: the `team-vendor-management` edge noted as re-pointed (J10); two edges flagged for the steward (Open points 2). Open questions 1 to 4 rewritten as settled or narrowed. Sources: ROUND-2-OUTCOME and BOARD-ANSWERS |
| same | `knowledge-catalog/specifications/vendor-security-requirements-guidance.feature` | Scenario "The result of a vendor check reaches the team only once it is approved" (approver the Vendor security liaison) replaced by "A team that asks whether a vendor meets the requirements is pointed to the check in Security policy & risk" (Legal 3, bss-041, Q-100 only). "The check comes before the team's choice" and "Privacy requirements are not set or checked by this guidance" reworded to the explanation; "approved result" read as "signed-off result" in two Givens. Header and Feature text updated. Scenario count unchanged (10) |
| same | `knowledge-catalog/capabilities/vendor-security-requirements-guidance.md` | Summary, "Where it sits", "How it is done" (mode AI-autonomous, C-28 A), "Starts when", "Ends when", Exceptions (approval exception replaced by "no check is made here"; evidence-not-provided exception removed) and open question 1 (settled and carried through). Sources: ROUND-2-OUTCOME, BOARD-ANSWERS |
| Q-100 (a) | `knowledge-catalog/contracts/vendor-management-to-purchasing-outside-services-vendor-management-advice.md` | Exposed "security part": explanation, evidence to gather, explanation of a signed-off result; the check, evidence and result travel on the new two-way row Purchasing & outside services to Security policy & risk. Required: "The vendor's evidence" row removed. Permitted interactions: Vendor management advice may not make, approve, decline or relay a check result. Error row for `vendor-check-result-not-approved` reworded to the sign-off. Source ROUND-2-OUTCOME added |
| Q-100 (a) | `knowledge-catalog/contracts/renewal-and-exit-advice.md`, `tools/operations/renewal-and-exit-advice.yaml` | Input "The vendor's standing against current security requirements" now comes from Security policy & risk (`vendor-security-requirements`), explained by Vendor management advice; whether a re-check comes first stays open |

## Graph changes needed

For the Business Support steward (`ontologies/business-support/knowledge-graph/graph.yaml`) unless named otherwise:

1. **`bss:capability/vendor-security-requirements-guidance`** (C-27 A, C-28 A):
   - `description`: "Explaining the security requirements vendors must meet and the vendor security checklist, helping a team work out which evidence to gather, and pointing it to the vendor check in Security policy & risk, whose signed-off result it can explain." (round-1 wording of this agent, extended by the read Q-100 keeps).
   - `props.mode`: `ai-autonomous`; remove `props.mode_secondary` (it was `[ai-autonomous]`).
   - `props.mode_reason`: for example "Only explanation and reads are left; the vendor check and its sign-off are held in Security policy & risk (Q-100 option (a); C-27, C-28)." (Wording is the steward's; no source gives one.)
2. **Five `uses` edges to `bss:capability/vendor-security-requirements`** (C-27 A; J7 to J11), each keeping the stage's existing `uses` of the guidance:
   - `bss:journey/recruiting-partner-engagement` stage 3 (J7);
   - `bss:journey/recruiting-partner-sourcing-advice` stage 3 (J8);
   - `bss:journey/external-programme-adoption` stage 2 (J9);
   - Product Team steward: `pt:journey/product-purchase-to-payment` stage 3 (J10);
   - Technical steward: `tech:journey/technology-scouting-to-experiment` stage 3 (J11; `uses` only, no typed edge; with Q-118 the stage 3 gap is removed).
3. **Re-point** (Q-067; J10; `pt-finance`): `bss:capability/vendor-security-requirements-guidance` `precedes` `pt:capability/team-vendor-management` becomes `bss:capability/vendor-security-requirements` `precedes` `pt:capability/team-vendor-management`, still `precedes`.
4. **Q-067 Proposal edges confirmed by C-31 item 2** (`bss-people-enablement`'s): `bss:capability/recruiting-partner-search` `precedes` `bss:capability/vendor-security-requirements` and `bss:capability/external-training-programme-sourcing` `precedes` `bss:capability/vendor-security-requirements`, with the notes in ROUND-3-OUTCOME (Q-067); reword the note on `external-training-programme-sourcing` `precedes` `vendor-security-requirements-guidance` to "before the explanation of the check at stage 3".
5. **Not applied (C-31 B):** `bss:capability/sourcing-options-advice` `precedes` `bss:capability/vendor-security-requirements`. The existing `sourcing-options-advice` `precedes` `vendor-security-requirements-guidance` stays.
6. No journey stage of this domain changes beyond items 2 and 3. No capability node is added or removed.

## Error codes needed

For the Business Support steward (`knowledge-catalog/contracts/errors.md`). Q-100 says "the six check codes cited only by the removed operations retire with them"; this agent's round-1 list of six was written when `read-vendor-check-result` was also to go. With the read kept (Q-100, folded in) and other domains citing some of them, a grep gives:

| Code | Cited after this apply by | Action |
| --- | --- | --- |
| `bss.declined.vendor-check-result-not-accepted` | nothing | **Retire** (Q-100; second confirmation cycle, 10 December 2026). Replacement: `bss.declined.vendor-assessment-result-not-accepted` in `vendor-security-requirements` |
| `bss.not-ready.vendor-evidence-not-provided` | `vendor-security-requirements` contract and tool design | Keep (its row already names `vendor-security-requirements`) |
| `bss.undecided.vendor-evidence-acceptable` | `vendor-security-requirements` contract and tool design | Keep (row already names `vendor-security-requirements`) |
| `bss.not-ready.vendor-check-result-not-approved` | this domain's read and contract, the "Vendor management advice" cross-domain contract | Keep; **narrow** the meaning to "A vendor check result is to be relied on or explained before Security policy & risk has signed it off; nothing is explained as a result"; "what to do": "Wait for the sign-off in Security policy & risk"; source: scenario "A team that asks whether a vendor meets the requirements is pointed to the check in Security policy & risk" (the cited scenario "The result of a vendor check reaches the team only once it is approved" no longer exists); drop "graph mode reason" |
| `bss.not-found.no-vendor-check-result` | this domain's read; `recruiting-partner-engagement-support` (contract and tool design) | Keep; **reword** "none exists" to "none has been signed off in Security policy & risk"; "Ask for the check in Security policy & risk" |
| `bss.declined.vendor-check-is-not-a-purchase-decision` | this domain's read; `data-classification` (contract and tool design) | Keep; meaning unchanged (scenario "A result is not a purchase decision" kept) |

So one code retires, not six. If the steward reads Q-100 as retiring all six, the citations above would first have to be removed by their owners (`bss-data-management-security` for the evidence codes and `data-classification`; `bss-people-enablement` for `recruiting-partner-engagement-support`); that is listed, not chosen (Open points 1).

No code is added.

## Context-map links implied

None new from this domain. The row this apply rests on, Product Team Purchasing & outside services to Security policy & risk, two-way (W-15; Q-100), is between two subdomains outside Procurement Advisory and is drawn by the cartographer from ROUND-2-OUTCOME section 3 a. The existing rows "Vendor management advice" (Business Support to Purchasing & outside services) and "vendor security requirements" (Security policy & risk to Vendor management advice) stay; their wording does not name the check result (Open points 3).

## Other domains' files

| Owner | File | Change needed |
| --- | --- | --- |
| Business Support steward | `knowledge-catalog/glossary.md`, line "Vendor check result" | The term says the statement is "approved by a role ... given in Vendor management advice" and that its sameness with the Vendor assessment result "is not decided". After Q-100 (a) the result is made and signed off in Security policy & risk (the Vendor assessment result) and only explained in Vendor management advice. Reword, or mark it the same thing as Vendor assessment result; the choice is the steward's. Graph node `bss:term/vendor-check-result` follows |
| Business Support steward | `domain-models/competency-questions.md` (lines near 1072, 1392, 1419, 1428, 1429, 2284) | Cite the removed operations, event or retired code; update when the questions are next retested |
| Business Support steward / main session | `tools/permissions.yaml`, `tools/access-capabilities.yaml`, `tools/lexicon.yaml`, catalog indexes | Run `generate_tools.py` (three operations and their permissions removed, one output added) and `generate_catalog_index.py` (one scenario renamed) |
| `bss-data-management-security` | `knowledge-catalog/contracts/vendor-security-requirements.md`, `knowledge-catalog/capabilities/vendor-security-requirements.md` | Where they still say which of the two capabilities holds the assessment is open (contract open question 6), it is now settled (Q-100; C-27). Its tool design already says so (line 268) |
| `bss-people-enablement` | `knowledge-catalog/contracts/recruiting-partner-engagement-support.md` line 61, `tools/operations/recruiting-partner-engagement-support.yaml` line 171 | `bss.not-found.no-vendor-check-result`: "Asks for the check" now means in Security policy & risk; no code change needed |
| `pt-finance` | Product Team tool design of `outside-service-contracting` (`request-contract`) | Consumes Security policy & risk's signed-off result as a conditional input, never a precondition (Q-100); the earlier request to consume `bss:event/vendor-security-requirements-guidance/vendor-check-result` falls away, the event no longer exists |

## Open points

1. **"Six check codes" versus one.** The Q-100 wording retires "the six check codes cited only by the removed operations". Only `bss.declined.vendor-check-result-not-accepted` is cited only by them; the other five are cited by the kept read or by other domains' files (table above). Listed for the Business Support steward, not chosen.
2. **Two typed edges from the guidance** (`bss:capability/vendor-security-requirements-guidance` `precedes` `bss:capability/vendor-selection-guidance`, and `parallel_with` `bss:capability/data-protection-impact-checks` with its reverse). The Q-067 rule moves "typed edges that order the check" to the capability that holds it, but no source names these two. This agent's round-1 file proposed redrawing them from `bss:capability/vendor-security-requirements`; that needs `bss-data-management-security`'s agreement and is not applied. They stay in the contract's Related capabilities with a note.
3. **Which row carries the signed-off result to Vendor management advice for the read.** The row "vendor security requirements" (Security policy & risk to Vendor management advice) is worded for the published requirements only. Whether its contract (`security-policy-risk-to-vendor-management-vendor-security-requirements`) also exposes a signed-off result is for `bss-data-management-security`; no new row is proposed.
4. **Mode reason wording** for the graph (Graph changes 1) is not given by any source.
5. Carried, unchanged: role question on who signs off in Security policy & risk (Management open question 13); `bss.undecided.vendor-check-required` (Q-101, P, kept open by `bss-people-enablement` and `bss-data-management-security`); bss2-051; the doubtful codes kept open in the first carry-through.
