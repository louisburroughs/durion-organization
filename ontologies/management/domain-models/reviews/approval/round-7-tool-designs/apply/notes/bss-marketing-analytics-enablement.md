# Round 7 apply notes: bss-marketing-analytics-enablement

Files changed: 8 of 10 (`analytics-data-use-guidance.yaml` and `market-and-competitor-research-methods.yaml` are unchanged). After the edits: 55 operations, 54 proposed and 1 decided (`marketing-compliance-guidance/approve-constraints`); 5 events, 1 proposed and 4 decided.

Short paths: `ops/` is `ontologies/business-support/tools/operations/`; `contracts/` is `ontologies/business-support/knowledge-catalog/contracts/`.

## A point for the coordinator: the ten archive operations

My findings took twelve operations as decided. Eleven were `open: true` only for the archive's retention figure, which is not yet set. My consent file (round 2) said I would move that point to `open_questions` and keep them decided, "if a point turns out to be the operation's own, that operation becomes proposed".

`CHANGES.md` A3 and the round 2 outcome say that a figure still to be set is the operation's own point and stays `open: true`. I followed that text: the ten withdraw and read-archived operations of the five library and training files keep `open: true` and are in the marks as proposed, each for the retention figure. (The eleventh, `marketing-method-library/propose-review-outcome`, is proposed under A6.)

This is a reading, not a finding. If the retention figure is held not to be these operations' own point (the move and the read do not wait for it, and each file's `open_questions` already carries it), the change is: `open: true` -> `open: false` on those ten operations and their ten rows leave the marks. Eight would then be decided (55 operations, 46 proposed). The two in `reporting-standards-definition.yaml` stay proposed either way, for their input rows.

## (a) Changes other files need

| File | Entry | Old -> new |
|---|---|---|
| `ontologies/business-support/tools/access-capabilities.yaml` | `bss:access/analytics-training-content-contributor`, `description` | "Put forward the method and reporting-standard content of analytics training for the trainer's approval." -> "Put forward and approve the method and reporting-standard content of analytics training, before the trainer approves its delivery." (contracts/analytics-training-delivery.md, Inputs row "Method content for the training"; Marketing & Analytics Enablement 7) |
| same file | `bss:access/marketing-training-content-contributor`, `description` | "Put forward the method content of marketing training for the trainer's approval." -> "Put forward and approve the method content of marketing training, before the trainer approves its delivery." (contracts/marketing-training-delivery.md, same rows) |
| `ontologies/business-support/tools/lexicon.yaml` (generated) | the fact "Approved review outcome" | Regenerate. The fact is now "Review marks" in four files (analytics method library, analytics training delivery, marketing template provision, marketing training delivery). It stays "Approved review outcome" in `ops/marketing-method-library.yaml`, where no row asked for a change. |
| `ontologies/business-support/tools/lexicon.yaml` (generated) | the fact "Report of an inconsistency between teams" | Regenerate: now "Report of an inconsistency" (`ops/reporting-standards-definition.yaml`). |

No change is needed to an error vocabulary, a glossary, a graph or a context map. The other rows of my worklist on the assembled files (Legal, Service Management, Team Management) are not in my domain; I leave them to those agents' notes.

## (b) Stale text in accepted contracts (later work, not changed)

- `contracts/analytics-method-library.md`, open questions 3 and 4: they still say the review marks and the legal question referral have no context-map row. The contract's own Outputs rows and the Business Support context map carry both.
- `contracts/reporting-standards-definition.md`, Outputs row "Archived reporting standard": it still says "bss5-037; Proposal", while guarantees 8 and 9 are decided terms.
- `contracts/marketing-compliance-guidance.md`, precondition 4: it uses the subdomain wording ("confirmed ... by Privacy & data protection and ... by Regulatory & compliance advisory"), while its Inputs rows name the Privacy officer and the Regulatory advisor. The tool design now names the two roles.
- Four contracts have no Outputs row "Proposed review outcome" though an operation produces it (analytics method library, analytics training delivery, marketing template provision, marketing training delivery), and the two training contracts have no Inputs row "Usage and satisfaction evidence" (only precondition 4 names it). The operations stay proposed for this reason alone, or with a draft decline code.
- `contracts/reporting-standards-definition.md`: no Inputs row "The measure to be reported" or "Approved retirement of a reporting standard".

## (c) Rows not applied, and why

| Row | Why |
|---|---|
| `ops/analytics-method-library.yaml`, `open_questions` item 4 | "Open" in the findings: the item is right for the method need and the catalog listing. Unchanged. |
| `ops/analytics-training-delivery.yaml`, `open_questions` item 1 | "Open, no text given". It is stale: the contract with Strategy no longer marks its training row Open (its open question 3 is closed). Whether an event for approved analytics training is then written is not in the record. Unchanged. |
| `ops/marketing-method-library.yaml`, `open_questions` item 4 | "Open, no text given". Stale for the Management Team: the contract with Brand & corporate communications exists and carries published marketing methods. Whether an event is then written is not in the record. Unchanged. |
| `ops/marketing-template-provision.yaml`, `open_questions` item 3 | "Open, no text given". Stale: that contract now lists templates. Unchanged. |
| `ops/market-and-competitor-research-methods.yaml`, `open_questions` item 1 | "Open, no text given". Stale in part: a contract for the row to Brand & corporate communications exists; whether it carries the research methods is not in the record. Unchanged. |
| `reporting-standards-definition/withdraw-retired-standard` and `read-archived-standard`, `open_note` ("Proposal, added in the fifth open register") | "Open, no text given". Unchanged; both stay proposed. |
| The two rows on `access-capabilities.yaml` | Assembled file, not edited: see (a). |
| A3 moves on operations that are proposed on other grounds | Not made. Many proposed operations carry an `open_note` that also names a point not their own (who else may read, a missing contract between domains). Moving it would not change a mark, and no row gives the text. They keep `open: true`. The four `approve-review-outcome` operations whose notes I reworded are among them: each is proposed for its draft decline code. |

Every other row of my findings and of my worklist's section on `marketing-compliance-guidance.yaml` is applied with the row's text. The rewording that names the Privacy officer and the Regulatory advisor is applied: Data Management & Security and Legal both consented (their consent files, B22).

No fix under A8 or A9 was needed: no flag row names my ten files, and every unattended operation already has `on_behalf_of: required`. No line in my files says the flags are unreviewed (B35).

## (d) `open: true` set to `false`

| Operation | Reading | Decision cited | Mark after |
|---|---|---|---|
| marketing-compliance-guidance/approve-constraints | A3: the open point was the missing contract between domains for the two confirmation rows (contract open question 2), not the operation's own. It moved to the file's `open_questions` as a new last item, and the clause "with no cross-domain contract yet" left the `open_note` | Marketing & Analytics Enablement 1 and 2; contract open question 4, settled (C-11 item 6) | Decided |
| marketing-method-library/propose-review-outcome | A4 (findings kind 3 row): the note names only settled points | P-02, P-03, R-04, bss4-077; contract open question 5, settled | Proposed under A6: guarantee 3 is *Proposed* in part. This is the one operation I read narrowly in my review |
| analytics-method-library/propose-review-outcome | A4: the note names only settled points | P-02, P-03, R-04, bss4-077; Marketing & Analytics Enablement 4 | Proposed (output row) |
| analytics-training-delivery/propose-review-outcome | A4 | P-02, P-03, R-04, bss4-077; Marketing & Analytics Enablement 4 and 5 | Proposed (input and output rows) |
| marketing-template-provision/propose-review-outcome | A4 | P-02, P-03, R-04, bss4-077; Marketing & Analytics Enablement 4 and 5 | Proposed (output row) |
| marketing-training-delivery/propose-review-outcome | A4 | P-02, P-03, R-04, bss4-077; Marketing & Analytics Enablement 4 and 5 | Proposed (input and output rows) |
| analytics-training-delivery/approve-training-release | A4: the note names only decided points | open register mgmt-086; Marketing & Analytics Enablement 7 | Proposed (terms and codes) |
| marketing-template-provision/approve-template-release | A4: the note names only settled points | Marketing & Analytics Enablement 3 and 5; contract open question 2, settled | Proposed (terms and decline code) |

The last six had no row asking for the change; I made it because A4 says to. Each note already cited its decisions, so only the flag changed.
