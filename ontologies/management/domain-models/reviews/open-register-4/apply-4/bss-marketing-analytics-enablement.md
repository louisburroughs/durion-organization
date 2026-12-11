---
id: mgmt:review/open-register-4-apply/bss-marketing-analytics-enablement
status: draft
owner: Business Support Team
---

# Apply 4: bss-marketing-analytics-enablement

Items carried through for Marketing & Analytics Enablement (Marketing methods & training; Business analytics methods & training): bss4-052 (T, option B), bss4-053 (T, option A, with the ROUND-2-OUTCOME section 6 note), R-04 (bss4-077, option A), and the W rows bss4-035 and bss4-011 (this domain's share). Checked and needing nothing in this domain's files: bss4-004 (S; settled by bss3-041, already written in `marketing-compliance-guidance.yaml`, open question 2), bss4-012 (no competency question of this domain is flagged for retest), P-19 (bss4-073; the billing row goes to the Product Team's Business analytics, not to a subdomain of this domain), P-39 (pt4-081; option A was chosen, so Business Support's analytics methods are not used for support measures), E-03 (bss4-093; hosts kept, read later), bss4-089 (E; parked under E-01). Everything written is `status: draft`. No figure was added: the 90 days are P-02's, the yearly review and six months are P-03's; how long the archive keeps an item is not given and stays open (C10).

## Changed

| Item | File | Change |
| --- | --- | --- |
| bss4-052 | `ontologies/business-support/knowledge-catalog/contracts/marketing-compliance-guidance.md` | "Related capabilities" privacy row: "kept `parallel_with` (fourth open register, bss4-052)", with the reason (needed only when personal data is touched; precondition 3 enforces it). Open question 1: the two edges are kept `parallel_with`. No graph edge changed. |
| bss4-035, bss4-053 | `ontologies/business-support/tools/operations/marketing-method-library.yaml` | Added `withdraw-retired-method` (command; moves a retired method to the archive 90 days after the retirement was approved; steward confirms before effect, as the AI-led, human-approved mode requires; guarantee 6) and `read-archived-method` (read-only query; no request, no approval; same callers as `read-published-method`; reuses `bss.not-found.no-marketing-method-published`; guarantee 10). Open notes and open question 1 updated. |
| bss4-035, bss4-053 | `ontologies/business-support/tools/operations/analytics-method-library.yaml` | Same pair: `withdraw-retired-method` (guarantee 5) and `read-archived-method` (guarantee 7; reuses `bss.not-found.no-analytics-method-published`). |
| bss4-035, bss4-053 | `ontologies/business-support/tools/operations/marketing-template-provision.yaml` | `withdraw-retired-template` (guarantee 5) and `read-archived-template` (guarantee 8; reuses `bss.not-found.no-marketing-template-published`). |
| bss4-035, bss4-053 | `ontologies/business-support/tools/operations/marketing-training-delivery.yaml` | `withdraw-retired-training-offer` (guarantee 9) and `read-archived-training-offer` (guarantee 10; reuses `bss.not-found.no-marketing-training-published`). |
| bss4-035, bss4-053 | `ontologies/business-support/tools/operations/analytics-training-delivery.yaml` | `withdraw-retired-training-offer` (guarantee 8) and `read-archived-training-offer` (guarantee 9; reuses `bss.not-found.no-analytics-training-published`). |
| bss4-053, R-04 | Contracts `marketing-method-library.md`, `analytics-method-library.md`, `marketing-template-provision.md`, `marketing-training-delivery.md`, `analytics-training-delivery.md` | New output row "Archived method / template / training offer"; new guarantee for reading an archived item for reference (10, 7, 8, 10, 9 respectively); the not-found error row for a retired item now points to the archive, and a new row reuses the same not-found code when the archive does not hold the item; the review precondition now says the steward records the review date at publication and brings it forward on six months without use (for training, the trainer contributes the delivery evidence); open questions on the archive and the review date updated; source `open-register-4/FINAL-SET.md` added. |
| bss4-053, R-04 | Specifications of the same five capabilities | Two scenarios each: "An archived ... can be read for reference" and "The ... steward sets ...'s review date" (10 scenarios in all); source line added. |
| bss4-053, R-04 | Capability entries of the same five capabilities | Exceptions: "Who sets the review date" and "The archive"; review-date open question marked settled; new open question on how long the archive keeps an item (C10, parked); source added. |
| R-04 | `contracts/goal-and-measure-setting-methods.md` (open question 3), `contracts/market-and-competitor-research-methods.md` (open question 3) | "Who sets the review date" settled: the Analytics methods steward (metric definitions and the goal method) and the Marketing methods steward (market-research methods). Source added. |
| bss4-011, bss4-053 | `ontologies/business-support/tools/permissions.yaml` | Wrote the 8 TODO descriptions of this domain (the review proposals and approvals of `analytics-method-library`, `analytics-training-delivery`, `marketing-template-provision`, `marketing-training-delivery`) and marked them `described: true`. Added the 10 new permissions by hand with `described: true` so the generator keeps their text. Widened `marketing-method-library/propose-review-outcome` to name "retire" as a mark. |
| bss4-011, bss4-053 | `ontologies/business-support/tools/access-capabilities.yaml` | Described the 4 TODO bundles of this domain (`bss:access/analytics-method-library`, `analytics-training-delivery`, `marketing-template-provision`, `marketing-training-delivery`), each now also holding the new withdraw and read-archived permissions. The two training bundles now name the methods steward (`basis: contributes`), not the trainer, because R-04 (third open register) made the steward the one who proposes and approves the marks. Added the read-archived permissions to the reader bundles (`marketing-method-use`, `marketing-template-use`, `marketing-training-taker`, `analytics-training-taker`, `methods-for-a-product-teams-own-analysis`, `methods-for-corporate-strategy`, `methods-for-training`, `marketing-analytics-training-author`) and the steward bundle `marketing-method-stewardship`. In `marketing-method-review-contribution` (trainer) removed `propose-review-outcome`, which the trainer no longer calls (third open register, R-04), and added `read-archived-method`. |

`python3 scripts/generate_tools.py` was not run (no shell in this pass); the main session runs it in Step 3. The hand-added permissions are `described: true`, so it keeps them, and every new permission is inside a described bundle, so no duplicate `bss:access/<capability>` bundle is drafted.

## Graph changes needed

None. R-04 names `bss:role/marketing-methods-steward`, `bss:role/analytics-methods-steward` and `bss:role/marketing-analytics-trainer`, all already in the graph. No edge, stage or role changes: bss4-052 keeps both `parallel_with` edges.

## Error codes needed

None. The read-archived operations reuse each capability's existing not-found code (as agreed in bss4-053). The withdraw operations list no error. A move asked for before the 90 days have passed has no code; none was added (see Open points).

## Context-map links implied

None new. An archived item is read on the existing rows "marketing methods, templates, training" and "analytics methods, training", Out to the team (Product Teams' Marketing and Business analytics; Management Team's Brand & corporate communications and Strategy). The move to the archive stays inside each subdomain.

## Other domains' files

- Business Support domain map (`ontologies/business-support/domain-models/domain-map.md`), open questions: add C10, "How long the archive keeps a retired method, template or training offer (policy content; may come under Records management & retention)", parked until a register puts it to The Board (ROUND-2-OUTCOME, C10). This is a domain-map edit, so `generate_agents.py` must be run after it.
- `bss-data-management-security`: none now. If Records management & retention takes the archive into its records schedule, only the retention note in the five withdraw and read-archived operations changes (bss4-053).

## W rows done and not done

- **bss4-035: done** for the five capabilities named in bss4-053 (one withdraw operation each, with its permission).
- **bss4-011: done** for this domain (8 permissions and 4 bundles). The other domains' TODOs are theirs.
- **bss4-012: nothing to do for this domain.** None of its competency questions carries a retest flag. Not retested: `bss-strategy-05` and `bss-library-review-04` still describe retirement without the archive operations; they are not flagged, so they were left.

## Open points

1. How long the archive keeps a retired item (C10): parked, as above. No figure written.
2. Reporting standards also retire to the archive after 90 days (`reporting-standards-definition` entry), but bss4-035 and bss4-053 name only the five tool designs, so no withdraw or read-archived operation was added there. Whether it needs the same pair is open.
3. The withdraw operations need the steward's confirmation before effect because the capabilities are AI-led and human-approved. If the move should run with no confirmation once the retirement is approved, the capability would need `deterministic` as a secondary mode in the graph (a graph change no source asks for, so not proposed here).
4. No error code covers a move asked for before the notice period has ended. If the main session wants one, a `bss.not-ready.notice-period-not-ended` code would be needed (not added).
5. `generate_tools.py` to be run in Step 3; `validate_tools.py` and `validate_catalog.py` not run in this pass.
