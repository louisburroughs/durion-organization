# Round 7 apply notes: mgmt-risk-compliance-b

Files: 13. Operations: 57 (proposed 52, decided 5). Events: 14 (proposed 4, decided 10).

Decided operations: `lawsuit-and-claim-intake/read-claim`, `outside-counsel-instruction/read-counsel-engagement`, `regulatory-filings-and-inspections/read-filing-status`, `trade-compliance-programme/record-product-classification`, `trade-compliance-programme/read-product-classification`.

The findings counted 56 operations and 2 events as proposed. The differences come from the one reading: A3 makes four operations decided (part d), B3 and my consent file make `chargeback-handed-back` proposed, and A5 with A6 makes `screening-result` proposed.

## (a) Changes other files need

None with an exact old -> new text. Points for the files I may not edit:

- **Tool designs of other domains.** No tool design of the Management Team's Project management consumes `mgmt:event/risk-insight-sharing/risk-insight-issued` under `mgmt:catalog/contract/enterprise-risk-to-project-management-team-risk-report` (`findings/mgmt-team-management-a.md`, line 72). The accepted contract names `mgmt:operation/team-risk-reporting/record-risk-insight` as the operation that takes it in. The emitting entry here is unchanged and decided (its row is not *Proposed*). The consuming entry is Team Management's to add.
- **Assembled files.** The five rows on `access-capabilities.yaml` in my worklist (`mgmt:access/own-deadlock-handling`, `management-decision-record-keeping`, `team-decision-recording`, `team-hiring-within-procedures`, `team-risk-reporting`) are all bundles of Team Management, not of Risk & Compliance. I give no fix for them; the exact texts are in `findings/mgmt-team-management-b.md`, lines 46, 60, 61, 70 and 81. I read no hand-written description of my own domain's bundles in full and found none wrong (B38).
- **Graph, context map, glossary, error vocabulary.** Nothing needed by my edits.

## (b) Stale text in accepted contracts and entries (later work; not changed)

- `contracts/revenue-collection-billing-operations-to-disputes-claims-chargebacks-the-billing-provider-hands-back.md`, Owner: names `mgmt:capability/escalated-chargeback-takeover` as the receiving capability, while only `lawsuit-and-claim-intake/propose-claim-record` consumes `chargeback-handed-back` (B3, open).
- `contracts/outside-counsel-instruction.md`, Outputs, row "The engagement, as a purchase": names the context-map row "Engagement of outside counsel as a corporate purchase", while error row `mgmt.undecided.purchase-need-handover-not-agreed` still says no agreed message carries the need.
- `contracts/compliance-to-sales-customer-contracts-trade-screening.md`, Exposed, row "The decision on a match": its personal-data cell reads "as above", and the cell above carries "*Proposed:* Open: where and for how long". I read the row as not marked *Proposed*, so `match-decision` is decided; the cell should say which part it repeats.
- `contracts/compliance-to-product-engineering-trade-compliance-programme-and-classification.md`, error row for `mgmt.not-ready.classification-not-identified`: marked *Proposed* there, decided in `contracts/trade-compliance-programme.md`. `record-product-classification` follows its own contract and stays decided.
- `contracts/procurement-to-disputes-claims-contract-facts-for-a-vendor-claim.md`, Exposed, row "Contract facts for a vendor claim": the personal-data cell is *Proposed* for a shared vendor. In `lawsuit-and-claim-intake.yaml` the corporate-vendor event and the input fact are `false` and the shared-vendor event is `true`. No flag row was written on the file, so nothing was changed (A8: a *Proposed* cell changes nothing).
- Realization notes of `obligations-register-publication.yaml`, `outbound-disclosure-compliance-check.yaml`, `supplier-claim-pursuit.yaml` and `trade-compliance-programme.yaml` say outside legal expertise is instructed "through Business Support Legal". Who instructs counsel for the register is open (obligations register entry, open question 6), and counsel for a dispute is instructed from Disputes & claims (outside counsel instruction contract, guarantees 3 and 7). B15 names other files and gives no text for these four, so they stand.
- `outside-counsel-instruction.yaml`, `read-counsel-engagement`, `when_not_to_use`, and `supplier-claim-pursuit.yaml`, `read-pursuit`, `when_not_to_use`: each still says who else may read "is not recorded". True, and now also in `open_questions` for the first; no row gave a new text.

## (c) Rows not applied, and why

- `findings/mgmt-risk-compliance-b.md`, line 69 (`chargeback-handed-back`, kind 2): open (B3). The consumes entry stays as it is and is marked proposed, as my consent file says.
- `findings/mgmt-risk-compliance-b.md`, line 75 (`approve-legal-hold-request`, input note, "Disputes & claims asks the Compliance officer", kind 4): open; the row gives no text. The accepted contract's own row uses the same words. The asking role is not named in what I read.
- `findings/mgmt-shared-operations-b.md`, line 47 (`shared-vendor-contract-ownership/contract-facts-handed-over`): no change. Under A5 a row whose only *Proposed* part is its personal-data cell leaves the event decided.
- `findings/bss-legal.md`, line 170, and `findings/bss-marketing-analytics-enablement.md`, line 75 (`register-version-published`): no file change; the event is marked proposed (B22).
- `findings/bss-legal.md`, line 173 (`new-or-changed-obligation`): no change needed here; the entry is decided, and the correction is on the Business Support file.
- `findings/mgmt-team-management-a.md`, line 72: no change here; see (a).
- B18: no event id is named for the classification hand-back, so no consumes entry was added to `trade-compliance-programme.yaml`.
- A3 not applied, because the open point is the operation's own or the note mixes it with one that is: `propose-legal-hold-request`, `record-reserved-matter-referral`, `read-required-condition-entry` (whether "the caller is a candidate" still holds after round 4a was not checked), `read-concentration-exposure`, `record-treatment-progress`, `read-risk-assessment`, `read-risk-insight` (its output row is *Proposed* on the same point), `read-screening-result`, `read-pursuit` (privilege), `record-referred-trade-matter`. All stay `open: true`.
- A6 re-read: `record-product-classification` stays decided (precondition 3, guarantees 4 and 5, both rows and both error rows are not marked). The 12 events the findings left decided were read again: 10 stay decided; `screening-result` becomes proposed (its row's *Proposed* part is retention); `chargeback-handed-back` becomes proposed (B3).
- A9: every unattended operation in the 13 files already has `on_behalf_of: required`. Nothing changed.

## (d) `open: true` set to `false`

Under A3 (The Board, 16 December 2026; `CONSENT.md`, round 2 outcome, A3-M), the point moved to the file's `open_questions`. None is an A4 case: no settling decision is cited, because the points stay open.

| Operation | Point moved | Result |
|---|---|---|
| `lawsuit-and-claim-intake/read-claim` | who may read a claim record (entry, open question 9) | decided |
| `outside-counsel-instruction/read-counsel-engagement` | who besides the coordinator may read an engagement (entry, open question 8) | decided |
| `regulatory-filings-and-inspections/read-filing-status` | which roles may read the status | decided |
| `trade-compliance-programme/read-product-classification` | how the classification is used in screening (screening contract, entry open question 9): another capability's question | decided |
| `obligations-register-publication/read-published-obligations` | who else may read: the caller list is not complete | still proposed (draft code `mgmt.undecided.jurisdictions-not-listed`) |
| `outbound-disclosure-compliance-check/read-check-outcome` | which other roles bring material and read the outcome (entry, open question 2) | still proposed (draft code `mgmt.undecided.material-changed-after-compliance-clearance`) |
| `regulator-relationship-management/read-regulator-history` | who else may read the history (contract open question 5) | still proposed (guarantee 4, part) |

## Other edits made

- Kind 3 rows of my findings, lines 70 to 74, 76 to 86: applied with the exact text.
- B35: the line "The personal-data flags need review by Data Management & Security (Business Support)." was replaced with the agreed sentence in `revenue-concentration-monitoring.yaml` and `sanctions-and-export-screening.yaml`.
