---
id: mgmt:review/open-register-3-apply/bss-marketing-analytics-enablement
status: draft
owner: Marketing & Analytics Enablement (Business Support Team)
---

# Apply 3: bss-marketing-analytics-enablement

The items that touch this domain are bss3-041 (T), mgmt3-054 (T; bss3-040 was its duplicate), P-02 (bss3-050), P-03 (bss3-051), R-04 (bss3-072), E-01 (bss3-084, bss3-087), E-04 and E-06 (bss3-088, bss3-084). The escalation path (E-0 to E-3) touches nothing here: no file in this domain sends a matter to Governance or The Board, or records a board referral or a board answer.

I could not run the checks because this pass had no shell. The main session or the steward should run `validate_catalog.py`, `validate_tools.py`, `generate_tools.py` (callers changed, see below) and `generate_catalog_index.py --check`.

## Changed

**bss3-041: how Legal's explained constraints and the published privacy requirements reach Marketing methods & training** (widen the two rows, no new row, no separate hand-over message).

- `ontologies/business-support/knowledge-catalog/contracts/marketing-compliance-guidance.md`:
  - The inputs "Explained legal constraints" and "Published privacy requirements" now name the two widened rows. The privacy half names `bss:event/privacy-requirements-publication/privacy-requirements-published`.
  - Removed the error row `bss.undecided.privacy-requirements-handover-message`.
  - The "Why" cells of the two `parallel_with` rows say the rows now exist. The edges are unchanged.
  - Rewrote the Links line.
  - Open question 1 is settled.
  - Open question 5 records mgmt3-054 (A or B, both with every consent; this file follows B until the choice is confirmed).
  - Open question 6 notes that E-01 is parked.
  - Added sources.
- `ontologies/business-support/knowledge-catalog/capabilities/marketing-compliance-guidance.md`:
  - Open question 1 is settled (bss3-041).
  - Open question 3: the confirmations cross on the widened rows.
  - Open question 7: E-01 is parked; E-04 added fightspam.gc.ca and crtc.gc.ca; E-06 accepted the note "Marketing and consent" after a licence check, and none is added yet.
  - Added sources.
- `ontologies/business-support/tools/operations/marketing-compliance-guidance.yaml`:
  - Input notes now name the widened rows and the event.
  - Removed `bss.undecided.privacy-requirements-handover-message` from the `errors` of `propose-constraints`.
  - Updated the open_note and the two open_questions (mgmt3-054 A/B; why no `consumes` entry is written for the privacy event, see Open points).

**P-02 (90 days, then the archive), P-03 (yearly from publication, early if usage reports show no use for six months) and R-04 (the Marketing methods steward for marketing items, the Analytics methods steward for analytics items; the trainer supplies delivery evidence for training offers).** Written as `draft` into the entries, contracts, specifications and tool designs of the capabilities they govern. No policy entry was created.

- Marketing method library: `capabilities/marketing-method-library.md`, `contracts/marketing-method-library.md`, `specifications/marketing-method-library.feature` and `tools/operations/marketing-method-library.yaml`.
  - Spec: one scenario outline added (the review point is reached) and one scenario added (goes to the archive after 90 days). The notice-period scenario now says 90 days.
- Analytics method library: the same four files.
  - Spec: two scenarios added (early review; archive).
- Marketing template provision: the same four files.
  - Spec: two scenarios added (early review; archive).
- Marketing training delivery and Analytics training delivery: entry, contract, specification and tool design.
  - Contract: new input "Delivery evidence for the training offer" from `bss:role/marketing-analytics-trainer`. Precondition 4 and guarantee 8 (analytics) or 9 (marketing) are reworded.
  - Spec: one archive scenario added to each.
- Goal and measure setting methods, and Market and competitor research methods: the entry's open question on revision and retirement, the contract's guarantee 5 and open question 3, and the contract's sources.
- Reporting standards definition: the entry. The "not recorded" bullet is replaced by a settled block, and a narrower open point is left (retiring a standard Standards approved).
- Callers changed in four tool designs, on `propose-review-outcome`: `marketing-method-library`, `analytics-method-library`, `marketing-template-provision`, `marketing-training-delivery`, `analytics-training-delivery`.
  - `bss:role/marketing-analytics-trainer` is removed as a caller. R-04 says each steward "proposes and approves the mark".
  - In the method and template files the trainer stays an input (feedback). In the two training files the trainer is a new input (delivery evidence).
  - The steward needs to rerun `python3 scripts/generate_tools.py`, because the permissions and access capabilities change.

**E items.**

- `capabilities/analytics-data-use-guidance.md` open question 1: E-01 is parked. E-06 notes on de-identification and on customer data in analysis are accepted after a licence check, and none is added yet.

## Graph changes needed

- `bss:journey/method-library-review`, stage 2 "Review of methods, templates, standards and training":
  - Remove the gap "The review may mark a method keep, revise or retire; which role marks it is a role question not yet agreed." R-04 answers it.
  - Optionally drop `bss:role/marketing-analytics-trainer` from the stage's roles or keep it as a contributor. R-04 keeps the trainer as the source of delivery evidence, so I recommend keeping it.
- `bss:journey/method-library-review`, `props.trigger` "The domain's scheduled review point is reached": it may be reworded to "Once a year from publication of each method, template, standard or training offer, or earlier when usage reports show no use for six months" (P-03). This is optional wording, and the steward decides.
- No new role is needed. `bss:role/marketing-methods-steward`, `bss:role/analytics-methods-steward` and `bss:role/marketing-analytics-trainer` exist.
- No edge change is required by bss3-041. The two `parallel_with` edges (`marketing-compliance-guidance` with `legal-constraint-explanation` and with `privacy-requirements-publication`) stay as they are. Whether they become `requires` is not decided (Open points).

## Error codes needed

- **Narrow** `bss.undecided.privacy-requirements-handover-message` (Business Support `errors.md`) so that it no longer covers Marketing methods & training (bss3-041).
  - Cited now only by `privacy-requirements-publication` (contract and tool design) and `privacy-data-protection-to-knowledge-acquisition-practitioner-research-privacy-requirements` (contract).
  - It is still cited, so do not retire it.
- No code to add or retire for P-02, P-03 or R-04. The existing `bss.not-found.no-marketing-method-published`, `bss.not-found.no-analytics-method-published` and `bss.not-found.no-marketing-template-published` already cover "looked for after the notice period".

## Context-map links implied

Both rows are inside the Business Support Team's own map (Marketing & Analytics Enablement and Legal, and Marketing & Analytics Enablement and Data Management & Security). No other team's map changes.

- Widen "Regulatory & compliance advisory → Marketing methods & training" (Business Support `context-map.md`, line 102) from "confirmation of new or changed constraints" to **"explained constraints (on request) and confirmation of new or changed constraints"** (bss3-041).
- Widen "Privacy & data protection → Marketing methods & training" (line 103) to **"published privacy requirements; the Privacy officer's help on request; confirmation of new or changed constraints"** (bss3-041).

## Other domains' files

- `mgmt-risk-compliance`, `ontologies/management/knowledge-catalog/contracts/compliance-to-regulatory-compliance-advisory-legal-obligations.md`.
  - Under mgmt3-054 option B, the contract names the "Marketing obligations" output for Marketing methods & training among its direct readers (line 76 already names the subdomain).
  - Under option A, `mgmt-risk-compliance` writes `compliance-to-marketing-methods-training-marketing-obligations`. In that case I change only `cross_domain_contract` of the consumed event in `marketing-compliance-guidance.yaml`.
  - Which option is taken is a point to confirm (below).
- `bss-data-management-security`, `ontologies/business-support/knowledge-catalog/contracts/errors.md`: narrow `bss.undecided.privacy-requirements-handover-message` as above (steward's work).
- `bss-service-management`: nothing required. Service catalog & service levels already receives the review marks. P-02's 90 days may be shown in the service catalog entry for the method offer, but no source asks for it.

## Collisions with points to confirm

- **FINAL-SET section 9, point 12 (mgmt3-054).** Both options have every consent, and the record does not say which was chosen. The files follow B, which is the present state and my preference. If The Board or `mgmt-risk-compliance` confirms A, one field in one tool design changes, plus the contract's Links line and open question 5.
- **R-04 and the trainer as caller.** The earlier tool designs let the trainer propose review marks. R-04 ("each proposes and approves the mark") removes that. If the confirmation reads R-04 as letting the trainer still propose for training offers, restore the trainer as a caller of `propose-review-outcome` in the two training tool designs.
- No collision with the escalation answers E-0 to E-3. This domain holds no escalation wording.

## Open points

- **Who sets the review date** (P-03 gives the rule, not who applies it) is not recorded. It is left open in each entry and contract.
- **No operation moves a retired item to the archive** or answers a request for an archived item. P-02 now gives the period, so such an operation could be designed. Adding one is a tool-design change not made in this apply (each tool design's open_questions says so).
- **No `consumes` entry for `bss:event/privacy-requirements-publication/privacy-requirements-published`** in `marketing-compliance-guidance.yaml`.
  - The event is emitted only on the contract to Knowledge acquisition & practitioner research (Product Team).
  - bss3-041 writes no contract for the Privacy & data protection → Marketing methods & training row ("no separate hand-over message").
  - `validate_tools.py` rejects an event without an existing contract.
  - If a `consumes` entry is wanted, `bss-data-management-security` needs to write a contract for the row and emit on it. That needs a decision.
- **Whether the two `parallel_with` edges** from `marketing-compliance-guidance` become `requires`, now that the rows carry the inputs. No source decides it.
- **bss3-084 and bss3-088** stay open. E-01 is parked (no states or provinces). The E-06 notes, including "Marketing and consent (US federal, Canada federal)" and "Using customer data in analysis", wait for a licence check and the `add-rag-source` skill.
- **bss3-087** (named record of legally required training, by state) belongs to `bss-legal`. Nothing is changed here.
- **Competency questions** (bss3-009): `ontologies/business-support/domain-models/competency-questions.md` lines 290 and 299 cite `bss.undecided.privacy-requirements-handover-message` for Marketing methods & training. They need a retest against the new wording. They were not retested in this pass.
- **Tool descriptions still TODO** (bss3-008): not written in this pass.
