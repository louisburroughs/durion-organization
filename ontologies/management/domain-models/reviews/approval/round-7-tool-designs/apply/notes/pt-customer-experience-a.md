# Round 7 apply notes: pt-customer-experience-a

Files changed: 12 of 13 (`customer-experience-design.yaml` needed no change). After the edits: 52 operations (51 proposed, 1 decided) and 9 event entries (4 proposed, 5 decided).

Decided: `pt:operation/customer-breach-notice-delivery/read-breach-notice-delivery`, and the event entries `new-account-handed-over`, `off-boarding-tools-approved`, `published-off-boarding-process`, `setup-request` and `integration-request`.

## What was applied

- `customer-off-boarding.yaml`: `bss.not-permitted.departure-from-binding-off-boarding-part` added to `propose-off-boarding-case` and its open note reworded (Legal 13); `pt.not-permitted.retirement-closures-approved-as-a-set` added to `approve-off-boarding-case` (Customer Experience 9).
- `customer-onboarding.yaml`: `pt.not-ready.expansion-setup-not-requested` added to `record-onboarding-plan`; three codes and guarantee 12 added to `record-customer-acceptance`, its note on "The integrations built" and its open note reworded (Customer Experience 1, Product Development 9); `pt.not-ready.setup-not-accepted` added to `hand-over-to-customer-success`. All six codes are `accepted` in their error vocabularies and sit on decided rows of the contracts.
- `customer-breach-notice-delivery.yaml`: the open question on the missing event reworded (pt2-019).
- `help-content-currency.yaml`: a `consumes` entry for `pt:event/approved-knowledge-publishing/published-language-as-approved-knowledge` on `check-content-currency` (B27).
- B35, in twelve files. Three lines said only that the flags were unreviewed and took the agreed text whole (`account-expansion`, `customer-off-boarding`, `feedback-loop-closure`). Seven lines also state what the flags assume: the assumption was kept and the agreed text replaced only the "not reviewed" clause (`account-health-monitoring`, `customer-account-reviews`, `customer-breach-notice-delivery`, `customer-discovery-research`, `customer-onboarding`, `customer-training-delivery`, `feedback-collection-and-consolidation`). Three lines wait on an open cell and had only the reason reworded: the open question of `customer-need-synthesis` (contract open question 2), the open question of `help-content-currency` (contract open question 10), and the open note of `customer-discovery-research/record-new-use-consent`. CHANGES.md names only the two pure cases; keeping the assumption in the mixed lines is my reading, to be confirmed.

## (a) Changes other files need

- None to an error vocabulary, a glossary, a graph or a context map: every code added already exists and is `accepted`.
- `ontologies/product-team/tools/permissions.yaml` and `access-capabilities.yaml`: no fix to give. I did not read the hand-written descriptions of my files in full (B38) and found no wrong one.
- The rows on the assembled files in my worklist (`pt-go-to-market-b:100` to `103`, `pt-management-a:70` to `72`) are not in Customer Experience's domain; they belong to Go-to-Market and to Management (Product Team). Nothing noted here beyond that.
- `ontologies/product-team/tools/operations/approved-knowledge-publishing.yaml` (Product Ontology): its `emits` entry for `published-language-as-approved-knowledge` is now consumed by two files (`user-guide-and-help-content-authoring.yaml` and `help-content-currency.yaml`). No text change is needed there; the new entry needs agreement from `pt-product-ontology`, and I marked my side proposed because the contract between domains marks the row "That the published language has changed" *Proposed*.

## (b) Stale or mismatched text in accepted contracts (later work; not changed)

- `ontologies/product-team/knowledge-catalog/contracts/help-content-currency.md`, Inputs, "That the published language has changed" is a decided row, while `catalog-stewardship-change-control-to-customer-onboarding-education-approved-knowledge.md`, Exposed, marks the same fact "*Proposed.* That the published language has changed". The two accepted contracts differ on whether the fact is decided.
- `ontologies/product-team/knowledge-catalog/contracts/feedback-collection-and-consolidation.md`, Error behaviour: the row of `pt.not-found.consolidated-feedback-not-found` is marked *Proposed* while the code is `accepted` in the Product Team error vocabulary. Under A2 this keeps `list-feedback` proposed.

## (c) Rows not applied, and why

- `findings/pt-customer-experience-a.md`, the help-content-currency events row, its last sentence on `customer-training-delivery.yaml`: open (B27). No operation there is triggered by the change, so no `consumes` entry can be written from the record. `events: []` stays.
- `feedback-collection-and-consolidation/list-feedback` (my consent file's row to recheck): the row stands. A5 removes the personal-data cell as a ground, but the operation cites an accepted code on a *Proposed* error row (A2), so it is proposed whatever A3 gives. `open: true` and the note were left as they are.
- A3, the other operations with `open: true`: no point was moved. In each, the open point is the operation's own (an input or output row of its own that is *Proposed*, an `undecided` code it cites, a figure still to be set or evidence it rests on), and each stays proposed on a cited term or code as well. The one exception is in (d).
- Kind 1 rows change no file; they are in the marks file. Two of them changed under the one reading (A6 and A7, read again): `pt:event/feedback-collection-and-consolidation/improvement-feedback-evidence-issued`, which I had as decided, is proposed (its row is *Proposed* in part: the sending operation's id and the minimums of P-26; `pt-product-evolution:31`). `tech:event/.../off-boarding-tools-approved`, `bss:event/.../published-off-boarding-process`, `pt:event/customer-onboarding/setup-request`, `integration-request` and `new-account-handed-over` were read again and stay decided: their rows are decided, or have only a *Proposed* personal-data cell (A5; `pt-go-to-market-b:30`).
- A8: no flag was changed. No kind 5 or kind 6 row names one of these files, and the cells in question are open or *Proposed*.
- A9: nothing to fix. Each of the twelve unattended operations in these files already has `on_behalf_of: required`.
- B15: no realization note of these files has a row; none was reworded. The notes name kinds of tool only, no product or vendor.

## (d) `open: true` set to `false`

- `pt:operation/help-content-currency/propose-content-update` (A3 and A4). Its note named one settled point (steward survey, Product Ontology 14: this capability finds affected content and User guide and help content authoring rewrites it) and one point that is not the operation's own (whether the graph's mode reason is changed, which is the graph's question). The second moved to the file's `open_questions`. The operation is still proposed: it cites the draft code `pt.undecided.publication-outside-the-team`.
