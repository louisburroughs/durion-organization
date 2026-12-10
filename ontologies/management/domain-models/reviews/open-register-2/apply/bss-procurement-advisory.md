---
id: mgmt:domain-model/review/open-register-2/apply/bss-procurement-advisory
status: draft
owner: Business Support Team (Procurement Advisory)
---

# Second open register, apply: bss-procurement-advisory

Carries the final answer of `FINAL-SET.md` that names `bss-procurement-advisory` first (bss2-052), and the W rows of `register-business-support.md` that name it first (bss2-051, bss2-053). No other item in the final set changes a file Procurement Advisory owns: mgmt2-052, pt2-005, pt2-018 and pt2-051 change other domains' graphs or files; the retest of `bss-vendor-exit-02` reads pt2-005 and pt2-051 as decided. Not answered, as they are P rows: bss2-048 (values missing for Procurement Advisory 3 and 4) and bss2-049 (the short fixed set of quote elements); bss2-050 is settled (S) and needs nothing. No shell was available: `validate_catalog.py`, `validate_tools.py`, `generate_tools.py` and `generate_catalog_index.py` were not run. No file changed here calls Governance a team (Board answer 10); the Board answers on founders, the TMLU original and the TMLU renegotiation rules change no Procurement Advisory file.

## Changed

Paths are under `ontologies/business-support/`.

| Item | File | What changed |
| --- | --- | --- |
| bss2-052 | `tools/operations/renewal-and-exit-advice.yaml` | `issue-advice-not-ready-warning`: `mode: deterministic` added; `ai_agent: unattended` kept; approval now `required: false`, `moment: after_effect` (the Vendor relationship advisor, `bss:role/vendor-relationship-advisor`, reviews after it is sent); the `open_note` sentence on the approval replaced by the decision; the matching `open_questions` line updated. The approval before release of the advice (`propose-`, `approve-`, `decline-renewal-and-exit-advice`) is unchanged |
| bss2-052 | `knowledge-catalog/capabilities/renewal-and-exit-advice.md` | "How it is done": secondary mode deterministic for the warning, reviewed after it is sent; exception "The advice is not ready before the team's notice date" states the decision; source lines (bss2-051, bss2-052) |
| bss2-052 | `knowledge-catalog/contracts/renewal-and-exit-advice.md` | Guarantee 7 states the warning is the deterministic part, sent with no approval before it and reviewed after; "Rules enforced" adds the secondary mode; source lines |
| bss2-052 | `knowledge-catalog/specifications/renewal-and-exit-advice.feature` | Scenario "The team is warned before its notice date that the advice is not ready": two steps added (sent without waiting for a person's approval; reviewed after it is sent); header source |
| bss2-051 (W) | `knowledge-catalog/contracts/vendor-management-to-purchasing-outside-services-vendor-management-advice.md` | **New** cross-domain contract for the row "Vendor management advice" (Business Support map section 4; Product Team map, receiving row): supplier-risk guidance and checklist, on request, for a team's own vendor contract, out to the team, carried through `vendor-dependency-advice` with `vendor-security-requirements-guidance` for the security part; existing error codes only |
| bss2-051 (W) | `knowledge-catalog/capabilities/vendor-dependency-advice.md` | Open question 4: "not written yet" replaced by the link to the new contract; the rest of the advice still on "sourcing and vendor advice"; source line |
| bss2-051 (W) | `knowledge-catalog/contracts/vendor-dependency-advice.md` | Request input row names both rows; open question 4 settled in part; Links add the new contract; source lines |
| bss2-051 (W) | `knowledge-catalog/capabilities/vendor-security-requirements-guidance.md` | Contract section links the new contract; open question 3 settled in part (the row carries the security part out; no row for the request or evidence in); source line |
| bss2-051 (W) | `knowledge-catalog/contracts/vendor-security-requirements-guidance.md` | Links: both rows towards a Product Team; open question 3 settled in part; source lines (bss-022, bss2-051, new contract) |
| bss2-051 (W) | `knowledge-catalog/capabilities/vendor-selection-guidance.md`, `knowledge-catalog/contracts/vendor-selection-guidance.md` | "No row of its own" corrected: the subdomain has one row, which carries supplier-risk guidance and the checklist only, not this guidance; open question 2 reworded; source lines |
| bss2-051 (W) | `knowledge-catalog/capabilities/vendor-performance-review-guidance.md`, `knowledge-catalog/contracts/vendor-performance-review-guidance.md` | Same correction; open question 3 reworded; source lines |
| bss2-051 (W) | `knowledge-catalog/capabilities/renewal-and-exit-advice.md`, `knowledge-catalog/contracts/renewal-and-exit-advice.md` | Same correction; open question 3 reworded |
| bss2-051 (W) | `knowledge-catalog/contracts/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice.md` | "Vendor advice" exposed line and open question 2: supplier-risk guidance and the checklist cross on the row "Vendor management advice" (link to the new contract); this row left as it is; source line |
| bss2-053 (W) | `domain-models/competency-questions.md` | `bss-vendor-exit-02` retested against decision P2 and the Procurement row of the domain map: "Answered today" from no to partly; retest paragraph quotes the Procurement row; gaps (1) to (3) closed by Legal 11, the two context-map rows and pt2-005/pt2-051 (graph changes pending), gap (4) stands; the section's result line adds the count after retest (0 answered, 3 partly, 0 not) |

## Graph changes needed

| Item | Team graph | Change (exact ids) |
| --- | --- | --- |
| bss2-052 | business-support | Node `bss:capability/renewal-and-exit-advice` (existing): add `props.mode_secondary: [deterministic]`; `props.mode` stays `ai-led-human-approved`, `props.provider` stays `in-house`. No edge, `owned_by` or journey-stage change. Needed before `validate_tools.py` accepts the operation's `mode: deterministic` |
| bss2-051 (W) | business-support | Add node `bss:contract/vendor-management-to-purchasing-outside-services-vendor-management-advice`, type `Document`, label "Vendor management advice to Purchasing & outside services, supplier-risk guidance and checklist: cross-domain contract", `props: {status: draft, kind: contract, contract_kind: cross-domain}`, `sources: ["bss:catalog/contract/vendor-management-to-purchasing-outside-services-vendor-management-advice"]`; add edge `bss:subdomain/vendor-management` `documented_by` that node; add `relates_to` edges (`props.role: "shared-meaning"`) from it to `bss:term/advice-as-opposed-to-approval`, `mgmt:term/delegated-limits`, `mgmt:term/shared-vendor` and `bss:term/vendor-dependency`, following `bss:contract/sourcing-purchasing-to-purchasing-outside-services-sourcing-and-vendor-advice` |

## Error codes needed

None. The new contract and the changed operation use only codes already defined in `ontologies/business-support/knowledge-catalog/contracts/errors.md` (`bss.not-ready.vendor-dependency-not-stated`, `bss.not-permitted.shared-vendor-dependency-stays-with-procurement`, `bss.not-ready.vendor-dependency-advice-not-approved`, `bss.declined.dependency-preparation-stays-with-team`, `bss.not-ready.vendor-check-result-not-approved`, `bss.undecided.advice-for-other-teams`, `bss.not-ready.renewal-and-exit-advice-not-approved`). No code is settled or retired by these items.

## Context-map links implied

None. The row "Vendor management advice" is already in both maps (Business Support map section 4, Product Team map Business Support table, applied in the first register's stage 2); the new contract realizes it. If the maps cite cross-domain contracts in their row notes, the cartographer may add the new contract there; no row is added, removed or reworded.

## Domain map

None. The Procurement row of the Business Support domain map already states the supplier-risk guidance and checklist on request; nothing in it states an old position these items contradict.

## Other domains' files

| Item | Agent | File | What it needs |
| --- | --- | --- | --- |
| bss2-051 (W) | `pt-finance` | `ontologies/product-team/knowledge-catalog/contracts/team-vendor-management.md` (and entry) | Optional: cite the new cross-domain contract as the one under which supplier-risk guidance and the checklist arrive; not checked whether it already names a contract for that input |
| bss2-051, bss2-052 | main session or Business Support steward (`generate_tools.py`, `generate_catalog_index.py`) | `ontologies/business-support/tools/permissions.yaml`, `access-capabilities.yaml`, `lexicon.yaml`; catalog `index.md` files | Reassemble (the warning operation's approval changed) and index the new cross-domain contract. Not run: no shell |

## Open points

| Item | Why it could not be carried through |
| --- | --- |
| bss2-051 | The decision widens the row for supplier-risk guidance and the checklist only. Whether vendor selection guidance, vendor performance review guidance and renewal and exit advice move to the row "Vendor management advice" or stay on "sourcing and vendor advice" is not decided; each file keeps the question (new contract, open question 1). Needs agreement from `pt-finance` |
| bss2-051 | The event in `tools/operations/vendor-dependency-advice.yaml` still cites the "sourcing and vendor advice" contract; no operation is specific to the supplier-risk guidance and checklist, so no event was moved to the new contract. Where the checklist is published is not recorded |
| bss2-051 | "Supplier-risk guidance" is not a glossary term; proposed for the steward's glossary pass |
| bss2-053 | Gap (1) of `bss-vendor-exit-02` closes only once pt2-005 and pt2-051 are applied to the Product Team graph (stage 2); gap (4), which policy states data-return expectations, stands |
| bss2-052 | How long before the notice date the warning goes stays open (contract open question 11; values for Procurement Advisory 3 are P row bss2-048) |
| bss2-048, bss2-049 | P rows (policy content): left open, not answered |
